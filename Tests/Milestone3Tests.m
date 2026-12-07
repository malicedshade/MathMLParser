#import <XCTest/XCTest.h>

#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLpFrac.h"
#import "MMLpIdentifier.h"
#import "MMLpNumber.h"
#import "MMLpOperator.h"
#import "MMLpRow.h"
#import "MMLpSup.h"

static MMLMathNode *Parse(MML3Parser *parser, NSString *xml, NSError **error)
{
	return [parser parse:[xml dataUsingEncoding:NSUTF8StringEncoding]
					 mode:MMLParsingModeDefault error:error];
}

static NSString *FractionXML(void)
{
	return
		@"<math xmlns='http://www.w3.org/1998/Math/MathML' href='example'>\n"
		@"  <mfrac numalign='left'>\n"
		@"    <mrow><msup><mi mathvariant='bold'> x </mi><mn>2</mn></msup>"
		@"<mo>+</mo><mn>1</mn></mrow>\n"
		@"    <mn>3</mn>\n"
		@"  </mfrac>\n"
		@"</math>";
}

@interface Milestone3Tests : XCTestCase
@end

@implementation Milestone3Tests

- (void)setUp
{
	[super setUp];
	self.continueAfterFailure = NO;
}

- (void)assertParser:(MML3Parser *)parser rejectsXML:(NSString *)xml errorCode:(NSInteger)code
{
	NSError *error = nil;
	XCTAssertNil(Parse(parser, xml, &error), @"%@", xml);
	XCTAssertEqualObjects(error.domain, MMLParseErrorDomain);
	XCTAssertEqual(error.code, code, @"%@", xml);
}

- (void)testParsesAndEditsStackedFraction
{
	NSURL *baseURL = [NSURL URLWithString:@"https://example.org/math/"];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:baseURL];
	NSString *xml = FractionXML();
	NSError *error = nil;
	MMLMathNode *root = Parse(parser, xml, &error);
	XCTAssertNotNil(root);
	XCTAssertNil(error);
	XCTAssertEqual(root.expressions.count, 1u);
	XCTAssertEqualObjects(root.namespaceURI, MMLNamespaceValueString);
	XCTAssertEqualObjects(root.href.absoluteString, @"https://example.org/math/example");
	XCTAssertEqualObjects(root.explicitAttributes[MMLHReferenceAttributeName], @"example");
	XCTAssertNil(root.explicitAttributes[MMLDisplayAttributeName]);
	XCTAssertEqual(root.display, MML3InlineDisplay);

	MMLpFrac *fraction = (MMLpFrac *)root.expressions.firstObject;
	XCTAssertTrue([fraction isKindOfClass:MMLpFrac.class]);
	XCTAssertEqual(fraction.numAlign, MMLpAlignLeft);
	MMLpRow *row = (MMLpRow *)fraction.num;
	MMLpNumber *denominator = (MMLpNumber *)fraction.denom;
	XCTAssertTrue([row isKindOfClass:MMLpRow.class]);
	XCTAssertEqual(row.expressions.count, 3u);
	XCTAssertTrue([denominator isKindOfClass:MMLpNumber.class]);
	XCTAssertEqualObjects(denominator.text, @"3");
	XCTAssertTrue(fraction.contents[0] == row && fraction.contents[1] == denominator);

	MMLpSup *power = (MMLpSup *)row.expressions[0];
	XCTAssertTrue([power isKindOfClass:MMLpSup.class]);
	MMLpIdentifier *identifier = (MMLpIdentifier *)power.base;
	MMLpNumber *exponent = (MMLpNumber *)power.superscript;
	XCTAssertTrue([identifier isKindOfClass:MMLpIdentifier.class]);
	XCTAssertEqualObjects(identifier.text, @"x");
	XCTAssertEqual(identifier.variant, MMLpMathVariantBold);
	XCTAssertTrue([exponent isKindOfClass:MMLpNumber.class]);
	XCTAssertEqualObjects(exponent.text, @"2");
	XCTAssertTrue(power.contents[0] == identifier && power.contents[1] == exponent);
	MMLpOperator *plus = (MMLpOperator *)row.expressions[1];
	MMLpNumber *one = (MMLpNumber *)row.expressions[2];
	XCTAssertTrue([plus isKindOfClass:MMLpOperator.class]);
	XCTAssertEqualObjects(plus.text, @"+");
	XCTAssertTrue([one isKindOfClass:MMLpNumber.class]);
	XCTAssertEqualObjects(one.text, @"1");

	MMLpNumber *four = [[MMLpNumber alloc] initWithExpressions:@[@"4"] andAttributes:@{}];
	MMLpSup *editedPower = [power nodeByReplacingChildAtIndex:1 withNode:four];
	MMLpRow *editedRow = [row nodeByReplacingChildAtIndex:0 withNode:editedPower];
	MMLpFrac *editedFraction = [fraction nodeByReplacingChildAtIndex:0 withNode:editedRow];
	MMLMathNode *editedRoot = [root nodeByReplacingChildAtIndex:0 withNode:editedFraction];
	XCTAssertTrue(editedRoot.contents.firstObject == editedFraction);
	XCTAssertEqualObjects(editedRoot.href.absoluteString, root.href.absoluteString);
	XCTAssertTrue(editedFraction.num == editedRow && editedFraction.denom == denominator);
	XCTAssertTrue(editedRow.contents[0] == editedPower && editedPower.contents[1] == four);
	XCTAssertTrue(power.superscript == exponent);
}

- (void)testPrefixedNamespacesCDATAAndInvisibleOperators
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSString *prefix = @"<m:math xmlns:m='http://www.w3.org/1998/Math/MathML'>";
	NSString *prefixedXML = [prefix stringByAppendingString:
		@"<m:mi> a<![CDATA[β]]>&#x3B3; \t d&#xA0;e </m:mi><m:mo>&#x2062;</m:mo><m:mi/></m:math>"];
	MMLMathNode *prefixedRoot = Parse(parser, prefixedXML, NULL);
	XCTAssertNotNil(prefixedRoot);
	XCTAssertEqual(prefixedRoot.expressions.count, 3u);
	MMLpIdentifier *coalesced = (MMLpIdentifier *)prefixedRoot.expressions[0];
	MMLpOperator *invisible = (MMLpOperator *)prefixedRoot.expressions[1];
	MMLpIdentifier *empty = (MMLpIdentifier *)prefixedRoot.expressions[2];
	XCTAssertEqualObjects(coalesced.text, @"aβγ d\u00A0e");
	XCTAssertEqual(coalesced.contents.count, 1u);
	XCTAssertEqualObjects(invisible.text, @"\u2062");
	XCTAssertTrue(empty.text.length == 0 && empty.contents.count == 0);
}

- (void)testClassifiesInvalidInputAndCanBeReusedAfterFailure
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSString *prefix = @"<m:math xmlns:m='http://www.w3.org/1998/Math/MathML'>";
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:mi></m:math>"] errorCode:MMLParseErrorMalformedXML];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:mfrac><m:mn>1</m:mn></m:mfrac></m:math>"] errorCode:MMLParseErrorVerificationFailed];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:msup><m:mi>x</m:mi></m:msup></m:math>"] errorCode:MMLParseErrorVerificationFailed];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:mi><m:mn>1</m:mn></m:mi></m:math>"] errorCode:MMLParseErrorVerificationFailed];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:mrow>text</m:mrow></m:math>"] errorCode:MMLParseErrorVerificationFailed];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<m:unknown/></m:math>"] errorCode:MMLParseErrorUnsupportedMarkup];
	[self assertParser:parser rejectsXML:[prefix stringByAppendingString:@"<mi xmlns='urn:other'>x</mi></m:math>"] errorCode:MMLParseErrorUnexpectedElement];
	[self assertParser:parser rejectsXML:@"<mi xmlns='http://www.w3.org/1998/Math/MathML'>x</mi>" errorCode:MMLParseErrorUnexpectedElement];
	XCTAssertNotNil(Parse(parser, FractionXML(), NULL));
}

- (void)testStrictContentRejectsPresentation
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSError *error = nil;
	XCTAssertNil([parser parse:[FractionXML() dataUsingEncoding:NSUTF8StringEncoding]
					mode:MMLParsingModeStrict error:&error]);
	XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorElementNameKey], @"mfrac");
}

@end
