#import <XCTest/XCTest.h>
#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLSemantics.h"
#import "MMLpFrac.h"
#import "MMLpOperator.h"
#import "MMLpRow.h"
#import "MMLcApply.h"
#import "MMLcNumber.h"

static MMLNode *FindMathMLElement(MMLNode *node, NSString *localName)
{
	if ([node.localName isEqualToString:localName] && [node.namespaceURI isEqualToString:MMLNamespaceValueString])
		return node;
	for (id child in node.contents)
	{
		if (![child isKindOfClass:MMLNode.class])
			continue;
		MMLNode *match = FindMathMLElement(child, localName);
		if (match)
			return match;
	}
	return nil;
}

@interface Milestone7Tests : XCTestCase
@end

@implementation Milestone7Tests

- (void)setUp
{
	[super setUp];
	self.continueAfterFailure = NO;
}

- (void)testEachGrammarElementThroughThePublicParserInBothModes
{
	NSURL *url = [[NSBundle bundleForClass:self.class]
		URLForResource:@"ElementFixtures" withExtension:@"json" subdirectory:@"MathML3"];
	XCTAssertNotNil(url);
	NSData *data = [NSData dataWithContentsOfURL:url];
	XCTAssertNotNil(data);
	NSError *error = nil;
	NSArray<NSDictionary *> *fixtures = [NSJSONSerialization JSONObjectWithData:data options:0 error:&error];
	XCTAssertTrue([fixtures isKindOfClass:NSArray.class] && fixtures.count > 0, @"%@", error);

	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	for (NSDictionary *fixture in fixtures)
	{
		NSString *name = fixture[@"element"];
		NSString *source = [NSString stringWithFormat:@"<math xmlns='%@'>%@</math>",
			MMLNamespaceValueString, fixture[@"body"]];
		NSData *xml = [source dataUsingEncoding:NSUTF8StringEncoding];
		NSArray<NSNumber *> *expectations = fixture[@"parser"] ?: fixture[@"schema"];
		for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
		{
			error = nil;
			MMLMathNode *root = [parser parse:xml mode:mode error:&error];
			if (!expectations[mode].boolValue)
			{
				XCTAssertNil(root, @"%@ unexpectedly passed mode %lu", name, (unsigned long)mode);
				XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
				XCTAssertNotNil(error.userInfo[MMLParseErrorElementNameKey]);
				continue;
			}

			XCTAssertNotNil(root, @"%@ failed mode %lu: %@", name, (unsigned long)mode, error);
			XCTAssertNil(error);
			MMLNode *element = FindMathMLElement(root, name);
			XCTAssertNotNil(element, @"Missing <%@>", name);
			XCTAssertEqualObjects(NSStringFromClass(element.class), fixture[@"nodeClass"], @"%@", name);
		}
	}
}

- (void)testStaticLibraryConsumerCanParseAndInspectMixedAST
{
	NSString *source = @"<!DOCTYPE m:math SYSTEM 'https://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>"
		"<m:math xmlns:m='http://www.w3.org/1998/Math/MathML' display=' block ' maxwidth='12' "
		"overflow=' scroll ' altimg-valign='top'>"
		"<m:semantics><m:mfrac>"
		"<m:mrow><m:mi mathvariant=' bold '>x</m:mi><m:mo form=' postfix '>&InvisibleTimes;</m:mo>"
		"<m:mi>y</m:mi></m:mrow><m:mn>2</m:mn></m:mfrac>"
		"<m:annotation encoding='application/x-tex'> x y / 2 </m:annotation>"
		"<m:annotation-xml encoding='MathML-Content'>"
		"<m:apply><m:csymbol cd='arith1'>times</m:csymbol><m:ci>x</m:ci>"
		"<m:cn type='integer'>2</m:cn></m:apply></m:annotation-xml></m:semantics></m:math>";
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSError *error = nil;
	MMLMathNode *root = [parser parse:[source dataUsingEncoding:NSUTF8StringEncoding]
		mode:MMLParsingModeDefault error:&error];
	XCTAssertNotNil(root, @"%@", error);
	XCTAssertEqual(root.display, MML3BlockDisplay);
	XCTAssertEqual(root.length, 12u);
	XCTAssertEqual(root.overflow, MML3ScrollOverflow);
	XCTAssertEqualObjects(root.altImgVAlign, @"top");
	XCTAssertEqualObjects(root.explicitAttributes[@"display"], @" block ");
	XCTAssertEqualObjects(root.explicitAttributes[@"maxwidth"], @"12");

	MMLSemantics *semantics = (MMLSemantics *)root.expressions.firstObject;
	XCTAssertEqual(semantics, root.contents.firstObject);
	MMLpFrac *fraction = (MMLpFrac *)semantics.primaryExpression;
	XCTAssertEqual(fraction, semantics.contents.firstObject);
	XCTAssertEqual(fraction.num, fraction.contents[0]);
	XCTAssertEqual(fraction.denom, fraction.contents[1]);

	MMLpRow *numerator = (MMLpRow *)fraction.num;
	XCTAssertEqualObjects(numerator.expressions, numerator.contents);
	MMLpToken *identifier = numerator.contents[0];
	MMLpOperator *times = numerator.contents[1];
	XCTAssertEqual(identifier.variant, MMLpMathVariantBold);
	XCTAssertEqualObjects(identifier.explicitAttributes[@"mathvariant"], @" bold ");
	XCTAssertEqual(times.form, MMLpOperatorFormPostfix);
	XCTAssertEqualObjects(times.text, @"\u2062");
	XCTAssertEqualObjects(times.contents, (@[@"\u2062"]));

	MMLAnnotation *text = semantics.annotations[0];
	XCTAssertEqual(text, semantics.contents[1]);
	XCTAssertEqualObjects(text.text, @" x y / 2 ");
	MMLAnnotationXML *alternate = semantics.annotations[1];
	MMLcApply *apply = (MMLcApply *)alternate.model.firstObject;
	XCTAssertEqual(apply, alternate.contents.firstObject);
	XCTAssertEqual(apply.operatorExpression, apply.contents.firstObject);
	XCTAssertEqualObjects(apply.arguments, (@[apply.contents[1], apply.contents[2]]));

	MMLpFrac *editedFraction = [fraction nodeByReplacingChildAtIndex:1 withNode:identifier];
	XCTAssertNotNil(editedFraction);
	XCTAssertEqual(editedFraction.num, fraction.num);
	XCTAssertEqual(editedFraction.denom, identifier);
	XCTAssertNotEqual(fraction.denom, identifier);
	XCTAssertNil([fraction nodeByReplacingChildAtIndex:1 withNode:text]);

	MMLcNumber *three = [MMLcNumber createWithExpressions:@[@"3"] andAttributes:@{@"type": @"integer"}];
	XCTAssertNotNil(three);
	MMLcApply *editedApply = [apply nodeByReplacingChildAtIndex:2 withNode:three];
	XCTAssertNotNil(editedApply);
	XCTAssertEqual(editedApply.operatorExpression, apply.operatorExpression);
	XCTAssertEqual(editedApply.arguments.lastObject, three);
	XCTAssertNotEqual(apply.arguments.lastObject, three);
	XCTAssertNil([apply nodeByReplacingChildAtIndex:2 withNode:identifier]);

	MMLMathNode *contentTree = [MMLMathNode createWithExpressions:@[editedApply] andAttributes:@{}];
	XCTAssertTrue([MML3Validator validateMathNode:contentTree mode:MMLParsingModeStrict error:&error], @"%@", error);
	XCTAssertFalse([MML3Validator validateMathNode:root mode:MMLParsingModeStrict error:&error]);
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorElementNameKey], @"mfrac");
}

@end
