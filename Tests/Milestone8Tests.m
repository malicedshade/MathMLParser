#import <XCTest/XCTest.h>
#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLpFrac.h"
#import "MMLpMultiscripts.h"
#import "MMLpSqrt.h"
#import "MMLpTable.h"
#import "MMLpTableRow.h"

static MMLNode *FirstCorpusElement(MMLNode *node, NSString *localName)
{
	if ([node.localName isEqualToString:localName] && [node.namespaceURI isEqualToString:MMLNamespaceValueString])
		return node;
	for (id child in node.contents)
	{
		if (![child isKindOfClass:MMLNode.class])
			continue;
		MMLNode *match = FirstCorpusElement(child, localName);
		if (match)
			return match;
	}
	return nil;
}

@interface Milestone8Tests : XCTestCase
@end

@implementation Milestone8Tests

- (id)fixtureResource:(NSString *)name subdirectory:(NSString *)subdirectory
{
	NSURL *url = [[NSBundle bundleForClass:self.class]
		URLForResource:name withExtension:@"json" subdirectory:subdirectory];
	XCTAssertNotNil(url, @"Missing fixture resource %@", name);
	NSData *data = url ? [NSData dataWithContentsOfURL:url] : nil;
	if (!data)
		return nil;

	NSError *error = nil;
	id fixture = [NSJSONSerialization JSONObjectWithData:data options:0 error:&error];
	XCTAssertNotNil(fixture, @"%@ could not be read: %@", name, error);
	return fixture;
}

- (void)assertNode:(MMLNode *)node matches:(NSArray *)expected
		   classes:(NSDictionary<NSString *, NSString *> *)classes path:(NSString *)path
{
	if (![node isKindOfClass:MMLNode.class])
	{
		XCTFail(@"Expected an AST node at %@", path);
		return;
	}
	BOOL mathML = [node.namespaceURI isEqualToString:MMLNamespaceValueString];
	NSString *name = mathML ? node.localName : [NSString stringWithFormat:@"{%@}%@", node.namespaceURI ?: @"", node.localName];
	XCTAssertEqualObjects(name, expected[0], @"Element at %@", path);
	XCTAssertEqualObjects(NSStringFromClass(node.class), mathML ? classes[name] : @"MMLForeignXMLNode",
		@"AST class at %@", path);
	XCTAssertEqualObjects(node.explicitAttributes, expected[1], @"Explicit attributes at %@", path);

	NSArray *children = expected[2];
	XCTAssertEqual(node.contents.count, children.count, @"Contents length at %@", path);
	for (NSUInteger i = 0; i < MIN(node.contents.count, children.count); i++)
	{
		NSString *childPath = [path stringByAppendingFormat:@"/%lu", (unsigned long)i];
		if ([children[i] isKindOfClass:NSString.class])
			XCTAssertEqualObjects(node.contents[i], children[i], @"Text at %@", childPath);
		else
			[self assertNode:node.contents[i] matches:children[i] classes:classes path:childPath];
	}
}

- (void)checkCorpus:(NSDictionary *)corpus
{
	NSArray<NSDictionary *> *elements = [self fixtureResource:@"ElementFixtures" subdirectory:@"MathML3"];
	NSMutableDictionary<NSString *, NSString *> *classes = [NSMutableDictionary new];
	for (NSDictionary *element in elements)
		classes[element[@"element"]] = element[@"nodeClass"];
	XCTAssertTrue(classes.count > 0);

	MML3Parser *parser = [MML3Parser createWithOptions:0 atLocation:nil];
	for (NSDictionary *fixture in corpus[@"cases"])
	{
		NSArray<NSNumber *> *expected = fixture[@"parser"] ?: fixture[@"schema"];
		NSData *xml = [fixture[@"xml"] dataUsingEncoding:NSUTF8StringEncoding];
		for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
		{
			NSString *profile = mode == MMLParsingModeDefault ? @"Full" : @"Strict";
			NSString *name = [NSString stringWithFormat:@"%@ [%@]", fixture[@"id"], profile];
			[XCTContext runActivityNamed:name block:^(id<XCTActivity> activity) {
				NSError *error = nil;
				MMLMathNode *root = [parser parse:xml mode:mode error:&error];
				if (!expected[mode].boolValue)
				{
					XCTAssertNil(root, @"%@ unexpectedly accepted", name);
					XCTAssertEqualObjects(error.domain, MMLParseErrorDomain);
					XCTAssertEqual(error.code, MMLParseErrorVerificationFailed, @"%@ %@", name, error);
					XCTAssertNotNil(error.userInfo[MMLParseErrorElementNameKey]);
					XCTAssertNotNil(error.userInfo[MMLParseErrorRuleKey]);
					return;
				}
				XCTAssertNotNil(root, @"%@ %@", name, error);
				XCTAssertNil(error);
				if (root)
					[self assertNode:root matches:fixture[@"tree"] classes:classes path:name];
			}];
		}
	}
}

- (void)testMozillaTortureCorpus
{
	NSDictionary *corpus = [self fixtureResource:@"MozillaFixtures" subdirectory:@"MathML3/Corpora"];
	NSMutableIndexSet *formulas = [NSMutableIndexSet indexSet];
	for (NSDictionary *fixture in corpus[@"cases"])
		[formulas addIndex:[fixture[@"formula"] unsignedIntegerValue]];
	NSUInteger expectedCount = [corpus[@"numberedFormulaCount"] unsignedIntegerValue];
	XCTAssertTrue(expectedCount > 0);
	XCTAssertEqualObjects(formulas, [NSIndexSet indexSetWithIndexesInRange:NSMakeRange(1, expectedCount)]);
	[self checkCorpus:corpus];
}

- (void)testW3CContentAndAnnotationCorpus
{
	NSDictionary *corpus = [self fixtureResource:@"W3CFixtures" subdirectory:@"MathML3/Corpora"];
	NSArray *cases = corpus[@"cases"];
	XCTAssertTrue(cases.count > 0);
	XCTAssertEqual(cases.count, [corpus[@"reviewedCaseCount"] unsignedIntegerValue]);
	[self checkCorpus:corpus];
}

- (void)testMozillaNamedChildRoles
{
	NSDictionary *corpus = [self fixtureResource:@"MozillaFixtures" subdirectory:@"MathML3/Corpora"];
	MML3Parser *parser = [MML3Parser createWithOptions:0 atLocation:nil];
	NSMutableDictionary<NSString *, MMLMathNode *> *roots = [NSMutableDictionary new];
	NSArray *caseIDs = @[@"02", @"06", @"13", @"24"];
	for (NSDictionary *fixture in corpus[@"cases"])
	{
		NSString *name = fixture[@"id"];
		if (![caseIDs containsObject:name])
			continue;
		NSError *error = nil;
		roots[name] = [parser parse:[fixture[@"xml"] dataUsingEncoding:NSUTF8StringEncoding]
			mode:MMLParsingModeDefault error:&error];
		XCTAssertNotNil(roots[name], @"%@ %@", name, error);
	}
	XCTAssertEqual(roots.count, caseIDs.count);

	MMLpMultiscripts *scripts = (MMLpMultiscripts *)FirstCorpusElement(roots[@"02"], @"mmultiscripts");
	XCTAssertEqualObjects(scripts.base.contents, (@[@"F"]));
	XCTAssertEqualObjects(scripts.postscriptPairs.firstObject.firstObject.contents, (@[@"3"]));
	XCTAssertEqualObjects(scripts.prescriptPairs.firstObject.firstObject.contents, (@[@"2"]));
	XCTAssertEqualObjects(scripts.prescriptPairs.firstObject.lastObject.localName, @"none");
	XCTAssertEqualObjects([scripts.prescripts.firstObject localName], @"mprescripts");

	NSUInteger fractionCount = 0;
	for (MMLpFrac *fraction = (MMLpFrac *)FirstCorpusElement(roots[@"06"], @"mfrac"); fraction;
		 fraction = (MMLpFrac *)FirstCorpusElement(fraction.denom, @"mfrac"))
	{
		XCTAssertEqualObjects(fraction.num.contents, (@[@"1"]));
		XCTAssertEqual(fraction.num, fraction.contents.firstObject);
		XCTAssertEqual(fraction.denom, fraction.contents.lastObject);
		fractionCount++;
	}
	XCTAssertEqual(fractionCount, 4u);

	NSUInteger radicalCount = 0;
	MMLpSqrt *radical = (MMLpSqrt *)FirstCorpusElement(roots[@"13"], @"msqrt");
	while (radical)
	{
		XCTAssertEqualObjects(radical.impliedMrow, radical.contents);
		MMLNode *inner = radical.impliedMrow.lastObject;
		radical = [inner isKindOfClass:MMLpSqrt.class] ? (MMLpSqrt *)inner : nil;
		if (!radical)
			XCTAssertEqualObjects(inner.contents, (@[@"x"]));
		radicalCount++;
	}
	XCTAssertEqual(radicalCount, 7u);

	MMLpTable *table = (MMLpTable *)FirstCorpusElement(roots[@"24"], @"mtable");
	XCTAssertEqual(table.tableRowExpression.count, 5u);
	for (MMLpTableRow *row in table.tableRowExpression)
	{
		XCTAssertEqual(row.tableCellExpression.count, 5u);
		XCTAssertEqualObjects(row.tableCellExpression, row.contents);
		XCTAssertEqualObjects(row.tableCellExpression.firstObject.localName, @"mtd");
	}
}

@end
