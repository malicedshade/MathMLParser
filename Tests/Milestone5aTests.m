#import <XCTest/XCTest.h>
#import <libxml/parser.h>
#import <libxml/relaxng.h>
#import "MML3Parser.h"
#import "MMLcString.h"
#import "MMLpOperator.h"

static NSString * const W3CMathMLDoctype = @"<!DOCTYPE math PUBLIC '-//W3C//DTD MathML 3.0//EN' 'http://www.w3.org/Math/DTD/mathml3/mathml3.dtd'>";

static NSString *MathDocument(NSString *body)
{
	return [NSString stringWithFormat:@"<math xmlns='%@'>%@</math>", MMLNamespaceValueString, body];
}

static void IgnoreSchemaDiagnostic(void *context, const char *message, ...)
{
	(void)context;
	(void)message;
}

@interface Milestone5aTests : XCTestCase
@end

@implementation Milestone5aTests

- (void)testOfflineFullAndStrictSchemasAgainstTheSameParserInputs
{
	// Each fixture lists Full and Strict schema expectations, then any different AST expectations.
	NSArray<NSArray *> *fixtures = @[
		@[@"<cn type='integer'>+12</cn>", @YES, @YES],
		@[@"<apply><csymbol cd='arith1'>plus</csymbol><ci>x</ci><cn type='integer'>1</cn></apply>", @YES, @YES],
		@[@"<bind><csymbol cd='fns1'>lambda</csymbol><bvar><ci>x</ci></bvar><ci>x</ci></bind>", @YES, @YES],
		@[@"<cn type='rational'>22<sep/>7</cn>", @YES, @NO],
		@[@"<apply><plus/><cn type='integer'>2</cn></apply>", @YES, @NO],
		@[@"<mfrac><mi>x</mi><mn>2</mn></mfrac>", @YES, @NO],
		@[@"<mrow><mi>x</mi><apply><plus/><ci>y</ci><cn>1</cn></apply></mrow>", @YES, @NO],
		@[@"<apply><bvar><ci>x</ci></bvar><ci>x</ci></apply>", @NO, @NO],
		@[@"<mfrac><mi>x</mi></mfrac>", @NO, @NO],
		// Appendix A uses text for the value of a typed cn. The AST checks its lexical form.
		@[@"<cn type='integer'>1.2</cn>", @YES, @YES, @NO, @NO],
		@[@"<cn type='integer' base='2'>102</cn>", @YES, @NO, @NO, @NO],
		@[@"<cn type='rational'>22</cn>", @YES, @NO, @NO, @NO],
		// Attribute datatypes are part of the milestone 7 coverage audit.
		@[@"<mi mathvariant='unknown'>x</mi>", @NO, @NO, @YES, @NO],
	];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSBundle *bundle = [NSBundle bundleForClass:self.class];
	NSArray<NSString *> *schemaNames = @[@"mathml3", @"strict-content"];
	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		NSURL *url = [bundle URLForResource:schemaNames[mode] withExtension:@"rng" subdirectory:@"MathML3"];
		XCTAssertNotNil(url);
		if (!url)
			return;
		xmlRelaxNGParserCtxtPtr schemaParser = xmlRelaxNGNewParserCtxt(url.fileSystemRepresentation);
		XCTAssertTrue(schemaParser != NULL);
		if (!schemaParser)
			return;
		xmlRelaxNGPtr schema = xmlRelaxNGParse(schemaParser);
		xmlRelaxNGFreeParserCtxt(schemaParser);
		XCTAssertTrue(schema != NULL);
		if (!schema)
			return;
		xmlRelaxNGValidCtxtPtr validator = xmlRelaxNGNewValidCtxt(schema);
		XCTAssertTrue(validator != NULL);
		if (validator)
		{
			xmlRelaxNGSetValidErrors(validator, IgnoreSchemaDiagnostic, IgnoreSchemaDiagnostic, NULL);
			for (NSArray *fixture in fixtures)
			{
				NSString *body = fixture[0];
				NSData *source = [MathDocument(body) dataUsingEncoding:NSUTF8StringEncoding];
				xmlDocPtr doc = xmlReadMemory(source.bytes, (int)source.length, NULL, NULL, XML_PARSE_NONET);
				XCTAssertTrue(doc != NULL, @"%@", body);
				if (!doc)
					continue;
				int status = xmlRelaxNGValidateDoc(validator, doc);
				xmlFreeDoc(doc);
				BOOL expectedSchema = [fixture[1 + mode] boolValue];
				BOOL expectedAST = fixture.count == 5 ? [fixture[3 + mode] boolValue] : expectedSchema;
				XCTAssertTrue(status >= 0, @"Schema evaluation failed for %@ in mode %lu", body, (unsigned long)mode);
				XCTAssertEqual(status == 0, expectedSchema, @"%@ in mode %lu", body, (unsigned long)mode);
				NSError *error = nil;
				MMLMathNode *root = [parser parse:source mode:mode error:&error];
				XCTAssertEqual(root != nil, expectedAST, @"%@ in mode %lu: %@", body, (unsigned long)mode, error);
				if (!expectedAST)
					XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
			}
			xmlRelaxNGFreeValidCtxt(validator);
		}
		xmlRelaxNGFree(schema);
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

@end
