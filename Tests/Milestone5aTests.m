#import <XCTest/XCTest.h>
#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLcString.h"
#import "MMLpOperator.h"

static NSString * const W3CMathMLDoctype = @"<!DOCTYPE math PUBLIC '-//W3C//DTD MathML 3.0//EN' 'http://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>";

static NSString *MathDocument(NSString *body)
{
	return [NSString stringWithFormat:@"<math xmlns='%@'>%@</math>", MMLNamespaceValueString, body];
}

@interface Milestone5aTests : XCTestCase
@end

@implementation Milestone5aTests

- (void)testFullAndStrictParserResultsForOfflineGrammarFixtures
{
	NSURL *url = [[NSBundle bundleForClass:self.class]
		URLForResource:@"GrammarFixtures" withExtension:@"plist" subdirectory:@"MathML3"];
	XCTAssertNotNil(url);
	NSArray<NSDictionary *> *fixtures = url ? [NSArray arrayWithContentsOfURL:url] : nil;
	XCTAssertTrue(fixtures.count > 0);

	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	for (NSDictionary *fixture in fixtures)
	{
		NSString *document = fixture[@"xml"] ?: MathDocument(fixture[@"body"]);
		NSData *source = [document dataUsingEncoding:NSUTF8StringEncoding];
		NSArray<NSNumber *> *expectations = fixture[@"parser"] ?: fixture[@"schema"];
		for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
		{
			NSError *error = nil;
			MMLMathNode *root = [parser parse:source mode:mode error:&error];
			BOOL accepted = expectations[mode].boolValue;
			XCTAssertEqual(root != nil, accepted, @"%@ in mode %lu: %@", document, (unsigned long)mode, error);
			if (!accepted)
			{
				XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
				XCTAssertNotNil(error.userInfo[MMLParseErrorElementNameKey]);
				XCTAssertNotNil(error.userInfo[MMLParseErrorRuleKey]);
			}
		}
	}
}

- (void)testNamedReferencesMatchUnicodeAndNumericReferences
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSArray<NSString *> *spellings = @[@"\u2062", @"&#x2062;", @"&InvisibleTimes;"];
	for (NSString *spelling in spellings)
	{
		NSString *source = MathDocument([NSString stringWithFormat:@"<mo>%@</mo>", spelling]);
		if ([spelling isEqualToString:@"&InvisibleTimes;"])
			source = [W3CMathMLDoctype stringByAppendingString:source];
		NSError *error = nil;
		MMLMathNode *root = [parser parse:[source dataUsingEncoding:NSUTF8StringEncoding]
			mode:MMLParsingModeDefault error:&error];
		XCTAssertNotNil(root, @"%@", error);
		XCTAssertEqualObjects(((MMLpOperator *)root.contents.firstObject).text, @"\u2062");
	}
}

- (void)testNamedAndPredefinedReferencesInTextAndAttributes
{
	NSString *body = @"<?keep &NotDeclared;?>"
		"<m:math xmlns:m='http://www.w3.org/1998/Math/MathML' xmlns:meta='urn:meta'>"
		"<!-- &NotDeclared; --><m:cs meta:label='&quot;&AMP;&LT;&InvisibleTimes;&Tab;&NewLine;x'>"
		"A&InvisibleTimes;&NotEqualTilde;&Afr;&amp;<![CDATA[&InvisibleTimes; <!DOCTYPE literal>]]>Z</m:cs></m:math>";
	NSString *source = [@"<?xml version='1.0' encoding='UTF-16'?>"
		"<!DOCTYPE m:math SYSTEM 'https://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>" stringByAppendingString:body];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		NSError *error = nil;
		MMLMathNode *root = [parser parse:[source dataUsingEncoding:NSUTF16StringEncoding] mode:mode error:&error];
		XCTAssertNotNil(root, @"%@", error);
		MMLcString *token = root.contents.firstObject;
		XCTAssertEqualObjects(token.contents, (@[@"A\u2062\u2242\u0338\U0001D504&&InvisibleTimes; <!DOCTYPE literal>Z"]));
		XCTAssertEqualObjects(token.explicitAttributes[@"meta:label"], @"\"&<\u2062  x");
	}
}

- (void)testUndeclaredEntitiesAndUnsupportedDoctypesAreErrorsInBothModes
{
	NSString *allowedSystemID = @"<!DOCTYPE math SYSTEM 'https://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>";
	NSArray<NSString *> *sources = @[
		MathDocument(@"<cs>&InvisibleTimes;</cs>"),
		MathDocument(@"<cs href='&InvisibleTimes;'>x</cs>"),
		[W3CMathMLDoctype stringByAppendingString:MathDocument(@"<cs>&NotDeclared;</cs>")],
		[@"<!DOCTYPE math SYSTEM 'file:///tmp/mathml3.dtd'>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE math SYSTEM 'https://example.invalid/mathml3.dtd'>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE math PUBLIC '-//W3C//DTD MathML 3.0//EN' 'file:///tmp/mathml3.dtd'>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE math PUBLIC '-//other//DTD MathML 3.0//EN' 'http://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE math SYSTEM 'http://www.w3.org/Math/DTD/mathml3/mathml3.dtd' []>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE math [<!ENTITY secret SYSTEM 'file:///tmp/mathml3.dtd'>]>" stringByAppendingString:MathDocument(@"<cs>&secret;</cs>")],
		[@"<!DOCTYPE math [<!ENTITY % test SYSTEM 'https://example.invalid/dtd'>%test;]>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<!DOCTYPE m:math SYSTEM 'https://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<?xml version='1.0' standalone='yes'?>" stringByAppendingString:
			[W3CMathMLDoctype stringByAppendingString:MathDocument(@"<cs>&InvisibleTimes;</cs>")]],
		MathDocument(@"<unbound:ci>x</unbound:ci>"),
		[W3CMathMLDoctype stringByAppendingString:[allowedSystemID stringByAppendingString:MathDocument(@"<ci>x</ci>")]],
		[@"<!-- malformed -- comment -->" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
		[@"<?xml version='1.0' encoding='UTF-7'?>" stringByAppendingString:MathDocument(@"<ci>x</ci>")],
	];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		for (NSString *source in sources)
		{
			NSError *error = nil;
			XCTAssertNil([parser parse:[source dataUsingEncoding:NSUTF8StringEncoding] mode:mode error:&error], @"%@", source);
			XCTAssertEqualObjects(error.domain, MMLParseErrorDomain);
			XCTAssertEqual(error.code, MMLParseErrorMalformedXML, @"%@", source);
		}
		NSString *ordinary = [@"<!-- <!DOCTYPE ignored> &NotDeclared; -->" stringByAppendingString:MathDocument(@"<cs>&lt;&amp;&gt;</cs>")];
		MMLMathNode *root = [parser parse:[ordinary dataUsingEncoding:NSUTF8StringEncoding] mode:mode error:NULL];
		XCTAssertNotNil(root);
		MMLNode *token = root.contents.firstObject;
		XCTAssertEqualObjects(token.contents, (@[@"<&>"]));
	}
}

- (void)testPrologPreservesEncodingAndSkipsCommentsAndProcessingInstructions
{
	NSString *prolog = @"<?xml version='1.0' encoding='ISO-8859-1'?>"
		"<!-- <!DOCTYPE math SYSTEM 'file:///unused.dtd'> -->"
		"<?fixture <!DOCTYPE ignored> ?>";
	NSString *xml = [prolog stringByAppendingString:
		[W3CMathMLDoctype stringByAppendingString:MathDocument(@"<cs>caf\u00E9&InvisibleTimes;</cs>")]];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSError *error = nil;
	MMLMathNode *root = [parser parse:[xml dataUsingEncoding:NSISOLatin1StringEncoding]
		mode:MMLParsingModeStrict error:&error];
	XCTAssertNotNil(root, @"%@", error);
	XCTAssertEqualObjects(((MMLcString *)root.contents.firstObject).text, @"caf\u00E9\u2062");
}

@end
