#import <XCTest/XCTest.h>
#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLSemantics.h"
#import "MMLcApply.h"
#import "MMLcIdentifier.h"
#import "MMLpRow.h"

@interface Milestone6Tests : XCTestCase
@end

@implementation Milestone6Tests

- (MMLMathNode *)parseBody:(NSString *)body mode:(MMLParsingMode)mode error:(NSError **)error
{
	NSString *source = [NSString stringWithFormat:@"<math xmlns='%@' xmlns:o='urn:outer'>%@</math>",
		MMLNamespaceValueString, body];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0
		atLocation:[NSURL URLWithString:@"https://example.invalid/math/expr.xml"]];
	return [parser parse:[source dataUsingEncoding:NSUTF8StringEncoding] mode:mode error:error];
}

- (void)assertFullOnly:(NSString *)body strictOffender:(NSString *)name
{
	NSError *error = nil;
	XCTAssertNotNil([self parseBody:body mode:MMLParsingModeDefault error:&error], @"%@", error);
	error = nil;
	XCTAssertNil([self parseBody:body mode:MMLParsingModeStrict error:&error]);
	XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorElementNameKey], name);
	XCTAssertNotNil(error.userInfo[MMLParseErrorRuleKey]);
}

- (void)testStandaloneContentInPresentationAndPresentationInContentTokens
{
	NSString *body = @"<mrow><mi>x</mi><apply><csymbol cd='arith1'>plus</csymbol>"
		"<ci>a<msub><mi>x</mi><mn>0</mn></msub>b</ci></apply></mrow>";
	NSError *error = nil;
	MMLMathNode *root = [self parseBody:body mode:MMLParsingModeDefault error:&error];
	XCTAssertNotNil(root, @"%@", error);
	MMLpRow *row = (MMLpRow *)root.expressions.firstObject;
	XCTAssertTrue([row isKindOfClass:MMLpRow.class]);
	MMLcApply *apply = row.contents.lastObject;
	XCTAssertTrue([apply isKindOfClass:MMLcApply.class]);
	MMLcIdentifier *identifier = apply.contents.lastObject;
	XCTAssertEqual(identifier.contents.count, 3u);
	XCTAssertEqualObjects(identifier.contents.firstObject, @"a");
	XCTAssertEqualObjects([identifier.contents[1] localName], @"msub");
	XCTAssertEqualObjects(identifier.contents.lastObject, @"b");
	[self assertFullOnly:body strictOffender:@"mrow"];

	[self assertFullOnly:@"<ci>a<mi>x</mi>b</ci>" strictOffender:@"ci"];
	[self assertFullOnly:@"<cn type='integer'>1<mn>2</mn>3</cn>" strictOffender:@"cn"];
	[self assertFullOnly:@"<csymbol cd='arith1'>o<mi>x</mi>p</csymbol>" strictOffender:@"csymbol"];
	[self assertFullOnly:@"<csymbol cd='arith1'> <ci>x</ci> </csymbol>" strictOffender:@"csymbol"];
}

- (void)testSemanticsMakesPresentationAvailableInAContentExpression
{
	NSString *body = @"<apply><csymbol cd='arith1'>plus</csymbol>"
		"<semantics><mi>x</mi><annotation-xml encoding='MathML-Content'><ci>x</ci></annotation-xml>"
		"</semantics><cn type='integer'>1</cn></apply>";
	[self assertFullOnly:body strictOffender:@"mi"];
}

- (void)testFullAndStrictCheckThePrimaryAndMathMLAlternates
{
	[self assertFullOnly:@"<semantics><mi>x</mi><annotation>description</annotation></semantics>"
		strictOffender:@"mi"];
	[self assertFullOnly:@"<semantics><ci>x</ci><annotation-xml><mi>x</mi></annotation-xml></semantics>"
		strictOffender:@"mi"];
	[self assertFullOnly:@"<semantics><ci>x</ci><annotation-xml><set><ci>x</ci></set></annotation-xml></semantics>"
		strictOffender:@"set"];
	[self assertFullOnly:@"<semantics><ci>x</ci><annotation-xml>"
		"<semantics><ci>y</ci><annotation-xml><mi>y</mi></annotation-xml></semantics>"
		"</annotation-xml></semantics>" strictOffender:@"mi"];

	NSError *error = nil;
	XCTAssertNil([self parseBody:@"<semantics><ci>x</ci><annotation-xml><mi>x</mi></annotation-xml></semantics>"
		mode:MMLParsingModeStrict error:&error]);
	XCTAssertTrue([error.localizedFailureReason containsString:@"annotation-xml"]);
}

- (void)testMixedAnnotationPayloadAndMetadataInBothModes
{
	NSString *body = @"<semantics cd='mathmlkeys' name='meaning' encoding='MathML' definitionURL='#key'>"
		"<ci id='primary'>x</ci>"
		"<annotation cd='mathmlkeys' name='alternate-representation' encoding='application/x-tex' "
		"src='other.tex' definitionURL='symbols.xml#key'> x<![CDATA[<&>]]> + y </annotation>"
		"<annotation-xml encoding='application/openmath+xml' src='alt.xml'>"
		"<ci xref='primary'>y</ci>"
		"<o:apply o:type='foreign'> before <o:item xmlns:o='urn:inner'/> between "
		"<item xmlns=''/> after <o:item/> </o:apply>"
		"<share src='#primary'/>"
		"</annotation-xml></semantics>";

	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		NSError *error = nil;
		MMLMathNode *root = [self parseBody:body mode:mode error:&error];
		XCTAssertNotNil(root, @"%@", error);
		if (!root)
			continue;
		MMLSemantics *semantics = (MMLSemantics *)root.expressions.firstObject;
		XCTAssertTrue([semantics isKindOfClass:MMLSemantics.class]);
		XCTAssertEqualObjects(semantics.primaryExpression.ID, @"primary");
		XCTAssertEqual(semantics.content.count, 1u);
		XCTAssertEqual(semantics.content.firstObject, semantics.primaryExpression);
		XCTAssertEqualObjects(semantics.name, @"meaning");
		XCTAssertEqualObjects(semantics.cd, @"mathmlkeys");
		XCTAssertEqualObjects(semantics.encoding, @"MathML");
		XCTAssertEqualObjects(semantics.definitionURL.relativeString, @"#key");
		XCTAssertEqual(semantics.annotations.count, 2u);
		if (semantics.annotations.count != 2)
			continue;

		MMLAnnotation *text = semantics.annotations[0];
		XCTAssertTrue([text isKindOfClass:MMLAnnotation.class]);
		XCTAssertEqualObjects(text.text, @" x<&> + y ");
		XCTAssertEqualObjects(text.name, @"alternate-representation");
		XCTAssertEqualObjects(text.cd, @"mathmlkeys");
		XCTAssertEqualObjects(text.encoding, @"application/x-tex");
		XCTAssertEqualObjects(text.src.absoluteString, @"https://example.invalid/math/other.tex");
		XCTAssertEqualObjects(text.explicitAttributes[@"src"], @"other.tex");
		XCTAssertEqualObjects(text.definitionURL.relativeString, @"symbols.xml#key");

		MMLAnnotationXML *alternate = semantics.annotations[1];
		XCTAssertTrue([alternate isKindOfClass:MMLAnnotationXML.class]);
		XCTAssertEqualObjects(alternate.encoding, @"application/openmath+xml");
		XCTAssertEqualObjects(alternate.src.relativeString, @"alt.xml");
		XCTAssertEqual(alternate.model.count, 3u);
		if (alternate.model.count != 3)
			continue;
		XCTAssertEqualObjects(alternate.model.firstObject.xref, @"primary");
		XCTAssertEqualObjects(alternate.model.lastObject.localName, @"share");
		MMLForeignXMLNode *payload = alternate.model[1];
		XCTAssertTrue([payload isKindOfClass:MMLForeignXMLNode.class]);
		XCTAssertEqualObjects(payload.qualifiedName, @"o:apply");
		XCTAssertEqualObjects(payload.namespaceURI, @"urn:outer");
		XCTAssertEqualObjects(payload.namespaceBindings[@"o"], @"urn:outer");
		XCTAssertEqualObjects(payload.explicitAttributes[@"o:type"], @"foreign");
		XCTAssertEqual(payload.contents.count, 7u);
		if (payload.contents.count != 7)
			continue;
		XCTAssertEqualObjects(payload.contents[0], @" before ");
		XCTAssertEqualObjects(payload.contents[2], @" between ");
		XCTAssertEqualObjects(payload.contents[4], @" after ");
		XCTAssertEqualObjects(payload.contents[6], @" ");
		MMLForeignXMLNode *inner = payload.contents[1];
		MMLForeignXMLNode *unqualified = payload.contents[3];
		MMLForeignXMLNode *outerAgain = payload.contents[5];
		XCTAssertEqualObjects(inner.namespaceURI, @"urn:inner");
		XCTAssertEqualObjects(inner.namespaceBindings[@"o"], @"urn:inner");
		XCTAssertEqualObjects(unqualified.namespaceURI, @"");
		XCTAssertEqualObjects(unqualified.namespaceBindings[@""], @"");
		XCTAssertEqualObjects(outerAgain.namespaceURI, @"urn:outer");
		XCTAssertEqualObjects(outerAgain.namespaceBindings[@"o"], @"urn:outer");
	}
}

- (void)testAnnotatedBoundIdentifierAndAnnotationReferences
{
	NSString *body = @"<bind><csymbol cd='fns1'>lambda</csymbol>"
		"<bvar><semantics><ci>x</ci><annotation src='text.txt'/></semantics></bvar>"
		"<semantics><ci>x</ci><annotation-xml src='markup.xml'/></semantics></bind>";
	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		NSError *error = nil;
		MMLMathNode *root = [self parseBody:body mode:mode error:&error];
		XCTAssertNotNil(root, @"%@", error);
		MMLNode *binding = root.expressions.firstObject;
		MMLSemantics *identifier = [binding.contents[1] contents].firstObject;
		MMLAnnotation *text = identifier.annotations.firstObject;
		MMLSemantics *expression = binding.contents.lastObject;
		MMLAnnotationXML *alternate = expression.annotations.firstObject;
		XCTAssertEqualObjects(text.text, @"");
		XCTAssertEqualObjects(text.src.relativeString, @"text.txt");
		XCTAssertEqual(alternate.model.count, 0u);
		XCTAssertEqualObjects(alternate.src.relativeString, @"markup.xml");
	}
}

- (void)testDisallowedMixingAndMalformedAnnotationStructure
{
	NSArray<NSString *> *invalid = @[
		@"<mrow><bvar><ci>x</ci></bvar></mrow>",
		@"<mrow><degree><cn>2</cn></degree></mrow>",
		@"<mi><ci>x</ci></mi>",
		@"<ci><apply><plus/><ci>x</ci></apply></ci>",
		@"<apply><ci>f</ci><mi>x</mi></apply>",
		@"<csymbol><ci>x</ci><mi>x</mi></csymbol>",
		@"<csymbol>x<ci>y</ci></csymbol>",
		@"<annotation/>",
		@"<semantics/>",
		@"<semantics><annotation>x</annotation><ci>x</ci></semantics>",
		@"<semantics><ci>x</ci><ci>y</ci></semantics>",
		@"<semantics><ci>x</ci><annotation><mi>x</mi></annotation></semantics>",
		@"<semantics><ci>x</ci><annotation-xml>text</annotation-xml></semantics>",
		@"<semantics><ci>x</ci><annotation-xml><bvar><ci>x</ci></bvar></annotation-xml></semantics>",
		@"<semantics><ci>x</ci><annotation-xml><o:item><mi>x</mi></o:item></annotation-xml></semantics>",
		@"<mrow><o:item/></mrow>",
	];
	for (NSString *body in invalid)
	{
		for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
		{
			NSError *error = nil;
			XCTAssertNil([self parseBody:body mode:mode error:&error], @"%@", body);
			XCTAssertNotNil(error, @"%@", body);
		}
	}
}

@end
