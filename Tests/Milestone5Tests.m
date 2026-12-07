#import <XCTest/XCTest.h>

#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLcApply.h"
#import "MMLcBind.h"
#import "MMLcBindVar.h"
#import "MMLcBytes.h"
#import "MMLcConstantSet.h"
#import "MMLcError.h"
#import "MMLcNaryConstructor.h"
#import "MMLcNumber.h"
#import "MMLcShare.h"
#import "MMLcString.h"
#import "MMLcSymbol.h"

static NSData *ContentDocument(NSString *body)
{
	NSString *xml = [NSString stringWithFormat:@"<math xmlns='%@'>%@</math>", MMLNamespaceValueString, body];
	return [xml dataUsingEncoding:NSUTF8StringEncoding];
}

static BOOL ContainsContentElement(MMLNode *node, NSString *name)
{
	if ([node.localName isEqual:name])
		return YES;
	for (id child in node.contents)
	{
		if ([child isKindOfClass:MMLNode.class] && ContainsContentElement(child, name))
			return YES;
	}
	return NO;
}

@interface Milestone5Tests : XCTestCase
@end

@implementation Milestone5Tests

- (void)setUp
{
	[super setUp];
	self.continueAfterFailure = NO;
}

- (MMLMathNode *)parseBody:(NSString *)body mode:(MMLParsingMode)mode
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSError *error = nil;
	MMLMathNode *root = [parser parse:ContentDocument(body) mode:mode error:&error];
	XCTAssertNotNil(root, @"%@ failed in mode %lu: %@", body, (unsigned long)mode, error);
	return root;
}

- (void)assertBody:(NSString *)body acceptsFull:(BOOL)full acceptsStrict:(BOOL)strict
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSData *source = ContentDocument(body);
	for (MMLParsingMode mode = MMLParsingModeDefault; mode <= MMLParsingModeStrict; mode++)
	{
		NSError *error = nil;
		MMLMathNode *root = [parser parse:source mode:mode error:&error];
		BOOL accepted = mode == MMLParsingModeDefault ? full : strict;
		if (accepted)
		{
			XCTAssertNotNil(root, @"%@ failed in mode %lu: %@", body, (unsigned long)mode, error);
			XCTAssertNil(error);
		}
		else
		{
			XCTAssertNil(root, @"%@ unexpectedly passed in mode %lu", body, (unsigned long)mode);
			XCTAssertEqual(error.code, MMLParseErrorVerificationFailed);
			XCTAssertNotNil(error.userInfo[MMLParseErrorElementNameKey]);
			XCTAssertNotNil(error.userInfo[MMLParseErrorRuleKey]);
		}
	}
}

- (void)testBothModesWithTheSameFixtures
{
	NSArray<NSString *> *both = @[
		@"<cn type='integer'>+12</cn>",
		@"<cn type='real'>-12.50</cn>",
		@"<cn type='double'>1.25e+2</cn>",
		@"<cn type='double'>NaN</cn>",
		@"<cn type='hexdouble'>000000000000F07F</cn>",
		@"<csymbol cd='arith1'>plus</csymbol>",
		@"<apply><csymbol cd='arith1'>plus</csymbol><ci>x</ci><cn type='integer'>1</cn></apply>",
		@"<bind><csymbol cd='fns1'>lambda</csymbol><bvar><ci>x</ci></bvar><ci>x</ci></bind>",
		@"<cerror><csymbol cd='aritherror'>DivisionByZero</csymbol><ci>x</ci></cerror>",
		@"<cs>  text  </cs><cbytes>AAEC AwQF BgcI CQoL</cbytes>",
		@"<ci id='operand'>x</ci><share src='#operand'/>",
		@"<ci id='operand'>x</ci><share href='#operand'/>",
		@"<share src='other.xml#operand'/>"
	];
	NSArray<NSString *> *fullOnly = @[
		@"<cn type='rational'>22<sep/>7</cn>",
		@"<cn type='e-notation'>1.3<sep/>4</cn>",
		@"<cn type='complex-cartesian'>3<sep/>4</cn>",
		@"<cn type='integer' base='16'>FF</cn>",
		@"<cn>2.5</cn>",
		@"<apply><plus/><cn type='integer'>2</cn></apply>",
		@"<apply><csymbol cd='arith1'>root</csymbol><degree><cn type='integer'>3</cn></degree><ci>x</ci></apply>",
		@"<bind><csymbol cd='fns1'>lambda</csymbol><bvar><degree><cn type='integer'>2</cn></degree><ci>x</ci></bvar><ci>x</ci></bind>",
		@"<set><bvar><ci>x</ci></bvar><condition><true/></condition><ci>x</ci></set>",
		@"<matrix><matrixrow><cn>1</cn><cn>2</cn></matrixrow></matrix>",
		@"<naturalnumbers/>",
		@"<mrow><mi>x</mi><apply><plus/><ci>y</ci><cn>1</cn></apply></mrow>"
	];
	NSArray<NSString *> *neither = @[
		@"<bvar><ci>x</ci></bvar>",
		@"<apply><bvar><ci>x</ci></bvar><ci>x</ci></apply>",
		@"<apply><ci>f</ci><ci>x</ci><degree><cn>2</cn></degree></apply>",
		@"<apply><ci>f</ci><uplimit><cn>2</cn></uplimit><ci>x</ci></apply>",
		@"<apply><ci>f</ci><cn type='integer'>1.2</cn></apply>",
		@"<cn type='integer' base='2'>102</cn>",
		@"<cn type='rational'>22</cn>",
		@"<ci><cn>1</cn></ci>",
		@"<cerror><cn>1</cn></cerror>",
		@"<cbytes>this!is!invalid</cbytes>",
		@"<piecewise><piece><ci>x</ci></piece></piecewise>",
		@"<piecewise><otherwise><ci>x</ci></otherwise><otherwise><ci>y</ci></otherwise></piecewise>",
		@"<share src='#missing'/>",
		@"<ci id='same'>x</ci><ci id='same'>y</ci>",
		@"<apply id='loop'><ci>f</ci><share src='#loop'/></apply>",
		@"<share id='left' src='#right'/><share id='right' src='#left'/>"
	];
	for (NSString *body in both)
		[self assertBody:body acceptsFull:YES acceptsStrict:YES];
	for (NSString *body in fullOnly)
		[self assertBody:body acceptsFull:YES acceptsStrict:NO];
	for (NSString *body in neither)
		[self assertBody:body acceptsFull:NO acceptsStrict:NO];
}

- (void)testEveryContentElementHasAnASTRepresentation
{
	NSArray<NSString *> *emptyElements = @[
		@"abs", @"and", @"approx", @"arccos", @"arccosh", @"arccot", @"arccoth", @"arccsc",
		@"arccsch", @"arcsec", @"arcsech", @"arcsin", @"arcsinh", @"arctan", @"arctanh", @"arg",
		@"card", @"cartesianproduct", @"ceiling", @"codomain", @"complexes", @"compose", @"conjugate", @"cos",
		@"cosh", @"cot", @"coth", @"csc", @"csch", @"curl", @"determinant", @"diff",
		@"divergence", @"divide", @"domain", @"emptyset", @"eq", @"equivalent", @"eulergamma", @"exists",
		@"exp", @"exponentiale", @"factorial", @"factorof", @"false", @"floor", @"forall", @"gcd",
		@"geq", @"grad", @"gt", @"ident", @"image", @"imaginary", @"imaginaryi", @"implies",
		@"in", @"infinity", @"int", @"integers", @"intersect", @"inverse", @"laplacian", @"lcm",
		@"leq", @"limit", @"list", @"ln", @"log", @"lt", @"matrix", @"matrixrow",
		@"max", @"mean", @"median", @"min", @"minus", @"mode", @"moment", @"naturalnumbers",
		@"neq", @"not", @"notanumber", @"notin", @"notprsubset", @"notsubset", @"or", @"outerproduct",
		@"partialdiff", @"pi", @"plus", @"power", @"primes", @"product", @"prsubset", @"quotient",
		@"rationals", @"real", @"reals", @"rem", @"root", @"scalarproduct", @"sdev", @"sec",
		@"sech", @"selector", @"set", @"setdiff", @"sin", @"sinh", @"subset", @"sum",
		@"tan", @"tanh", @"tendsto", @"times", @"transpose", @"true", @"union", @"variance",
		@"vector", @"vectorproduct", @"xor"
	];
	NSDictionary<NSString *, NSString *> *special = @{
		@"apply": @"<apply><ci>f</ci><ci>x</ci></apply>",
		@"bind": @"<bind><ci>f</ci><bvar><ci>x</ci></bvar><ci>x</ci></bind>",
		@"bvar": @"<apply><ci>f</ci><bvar><ci>x</ci></bvar><ci>x</ci></apply>",
		@"cbytes": @"<cbytes>AAEC</cbytes>",
		@"cerror": @"<cerror><csymbol cd='test'>error</csymbol></cerror>",
		@"ci": @"<ci>x</ci>",
		@"cn": @"<cn>1</cn>",
		@"condition": @"<apply><ci>f</ci><condition><cn>1</cn></condition><ci>x</ci></apply>",
		@"cs": @"<cs>text</cs>",
		@"csymbol": @"<csymbol cd='test'>s</csymbol>",
		@"declare": @"<declare><ci>x</ci></declare>",
		@"degree": @"<apply><ci>f</ci><degree><cn>1</cn></degree><ci>x</ci></apply>",
		@"domainofapplication": @"<apply><ci>f</ci><domainofapplication><cn>1</cn></domainofapplication><ci>x</ci></apply>",
		@"fn": @"<fn><ci>f</ci></fn>",
		@"interval": @"<interval><cn>1</cn><cn>2</cn></interval>",
		@"lambda": @"<lambda><bvar><ci>x</ci></bvar><ci>x</ci></lambda>",
		@"logbase": @"<apply><ci>f</ci><logbase><cn>1</cn></logbase><ci>x</ci></apply>",
		@"lowlimit": @"<apply><ci>f</ci><lowlimit><cn>1</cn></lowlimit><ci>x</ci></apply>",
		@"momentabout": @"<apply><ci>f</ci><momentabout><cn>1</cn></momentabout><ci>x</ci></apply>",
		@"otherwise": @"<piecewise><otherwise><ci>x</ci></otherwise></piecewise>",
		@"piece": @"<piecewise><piece><ci>x</ci><true/></piece></piecewise>",
		@"piecewise": @"<piecewise><piece><ci>x</ci><true/></piece></piecewise>",
		@"reln": @"<reln><eq/><cn>1</cn><cn>1</cn></reln>",
		@"sep": @"<cn type='rational'>1<sep/>2</cn>",
		@"share": @"<ci id='x'>x</ci><share src='#x'/>",
		@"uplimit": @"<apply><ci>f</ci><lowlimit><cn>0</cn></lowlimit><uplimit><cn>1</cn></uplimit><ci>x</ci></apply>"
	};
	for (NSString *name in emptyElements)
	{
		NSString *body = [NSString stringWithFormat:@"<%@/>", name];
		MMLMathNode *root = [self parseBody:body mode:MMLParsingModeDefault];
		XCTAssertEqualObjects(root.expressions.firstObject.localName, name);
	}
	for (NSString *name in special)
	{
		MMLMathNode *root = [self parseBody:special[name] mode:MMLParsingModeDefault];
		XCTAssertTrue(ContainsContentElement(root, name), @"Missing <%@>", name);
	}
}

- (void)testOrderedTokenContentsAndByteData
{
	MMLMathNode *root = [self parseBody:@"<cn type='rational'>22<sep/>7</cn>"
		@"<ci>left<msup><mi>x</mi><mn>2</mn></msup>right</ci>"
		@"<csymbol cd='demo'>left<mi>x</mi>right</csymbol>"
		@"<cs>  literal  </cs><cbytes>AAEC AwQF BgcI CQoL</cbytes>"
		mode:MMLParsingModeDefault];
	MMLcNumber *rational = (MMLcNumber *)root.expressions[0];
	XCTAssertEqual(rational.contents.count, 3u);
	XCTAssertEqualObjects(rational.content, rational.contents);
	XCTAssertEqualObjects(rational.contents[0], @"22");
	XCTAssertEqualObjects(((MMLNode *)rational.contents[1]).localName, @"sep");
	XCTAssertEqualObjects(rational.contents[2], @"7");
	XCTAssertEqual(rational.base, 10u);
	XCTAssertEqual(root.expressions[1].contents.count, 3u);
	XCTAssertEqualObjects(root.expressions[1].contents[2], @"right");
	MMLcSymbol *symbol = (MMLcSymbol *)root.expressions[2];
	XCTAssertEqualObjects(symbol.cd, @"demo");
	XCTAssertEqualObjects(symbol.symbolName, symbol.contents);
	XCTAssertEqualObjects(((MMLcString *)root.expressions[3]).text, @"  literal  ");
	MMLcBytes *bytes = (MMLcBytes *)root.expressions[4];
	static const unsigned char expected[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};
	XCTAssertEqualObjects(bytes.base64Text, @"AAEC AwQF BgcI CQoL");
	XCTAssertEqualObjects(bytes.data, [NSData dataWithBytes:expected length:sizeof(expected)]);
}

- (void)testContentRolesAndLocalReferences
{
	MMLMathNode *root = [self parseBody:@"<apply><int/><bvar><ci>x</ci></bvar>"
		@"<lowlimit><cn>0</cn></lowlimit><uplimit><cn>1</cn></uplimit><ci id='term'>x</ci></apply>"
		@"<bind><csymbol cd='fns1'>lambda</csymbol><bvar><ci>y</ci></bvar><ci>y</ci></bind>"
		@"<vector><cn>1</cn><cn>2</cn></vector><naturalnumbers/>"
		@"<share src='#term' xref='alternate'/>" mode:MMLParsingModeDefault];
	MMLcApply *apply = (MMLcApply *)root.expressions[0];
	MMLcBind *bind = (MMLcBind *)root.expressions[1];
	MMLcNaryConstructor *vector = (MMLcNaryConstructor *)root.expressions[2];
	MMLcConstantSet *naturals = (MMLcConstantSet *)root.expressions[3];
	MMLcShare *share = (MMLcShare *)root.expressions[4];

	XCTAssertEqualObjects(apply.operatorExpression.localName, @"int");
	XCTAssertEqual(apply.boundVariables.count, 1u);
	XCTAssertEqual(apply.qualifiers.count, 2u);
	XCTAssertEqual(apply.arguments.count, 1u);
	XCTAssertTrue(apply.arguments[0] == apply.contents.lastObject);
	XCTAssertEqualObjects(((MMLcSymbol *)bind.operatorExpression).symbolName, @"lambda");
	XCTAssertEqual(bind.boundVariables.count, 1u);
	XCTAssertTrue(bind.body == bind.contents.lastObject);
	XCTAssertEqual(vector.type, MMLNaryConstructorVector);
	XCTAssertEqual(vector.expressions.count, 2u);
	XCTAssertEqual(naturals.type, MMLConstantSetNaturalNumbers);
	XCTAssertEqualObjects(share.explicitAttributes[MMLSourceAttributeName], @"#term");
	XCTAssertEqualObjects(share.xref, @"alternate");
	XCTAssertEqualObjects(share.localName, @"share");
	XCTAssertEqual(share.contents.count, 0u);
}

- (void)testValidatorRechecksEditedTrees
{
	MMLMathNode *strictTree = [self parseBody:@"<cn type='integer'>2</cn>" mode:MMLParsingModeStrict];
	MMLContentNode *separator = [MMLContentNode contentElementWithName:@"sep" contents:@[] attributes:@{}];
	XCTAssertNotNil(separator);
	MMLcNumber *rational = [[MMLcNumber alloc] initWithExpressions:@[@"22", separator, @"7"]
												   andAttributes:@{MMLcTypeAttributeName: @"rational"}];
	XCTAssertNotNil(rational);
	XCTAssertNil([rational validationRuleViolationForMode:MMLParsingModeDefault]);
	NSString *strictRule = [rational validationRuleViolationForMode:MMLParsingModeStrict];
	XCTAssertEqualObjects(strictRule, @"Strict cn requires type integer, real, double, or hexdouble.");
	MMLMathNode *editedTree = [strictTree nodeByReplacingChildAtIndex:0 withNode:rational];
	XCTAssertTrue([MML3Validator validateMathNode:strictTree mode:MMLParsingModeStrict error:NULL]);
	XCTAssertTrue([MML3Validator validateMathNode:editedTree mode:MMLParsingModeDefault error:NULL]);
	NSError *error = nil;
	XCTAssertTrue(![MML3Validator validateMathNode:editedTree mode:MMLParsingModeStrict error:&error]);
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorElementNameKey], @"cn");
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorRuleKey], strictRule);

	MMLMathNode *withShare = [self parseBody:@"<ci id='target'>x</ci><share src='#target'/>" mode:MMLParsingModeStrict];
	MMLcShare *share = (MMLcShare *)withShare.expressions.lastObject;
	MMLMathNode *missingTarget = [withShare nodeByReplacingChildAtIndex:0 withNode:strictTree.expressions.firstObject];
	XCTAssertTrue(missingTarget.expressions.lastObject == share);
	XCTAssertNil([share validationRuleViolationForMode:MMLParsingModeStrict]);
	error = nil;
	XCTAssertTrue(![MML3Validator validateMathNode:missingTarget mode:MMLParsingModeStrict error:&error]);
	XCTAssertEqualObjects(error.userInfo[MMLParseErrorElementNameKey], @"share");
}

- (void)testApplicationChecksQualifierPlacementLocally
{
	MMLMathNode *root = [self parseBody:@"<apply><csymbol cd='arith1'>root</csymbol>"
		@"<degree><cn type='integer'>3</cn></degree><ci>x</ci></apply>" mode:MMLParsingModeDefault];
	MMLcApply *application = (MMLcApply *)root.expressions.firstObject;
	MMLNode *degree = application.qualifiers.firstObject;
	MMLNode *operand = application.arguments.firstObject;

	XCTAssertNil([application validationRuleViolationForMode:MMLParsingModeDefault]);
	XCTAssertEqualObjects([application validationRuleViolationForMode:MMLParsingModeStrict],
		@"Strict apply accepts an operator followed by Content arguments.");

	NSArray *misorderedChildren = @[application.operatorExpression, operand, degree];
	XCTAssertNil([[MMLcApply alloc] initWithExpressions:misorderedChildren andAttributes:@{}]);
	XCTAssertNil([application nodeByReplacingChildAtIndex:0 withNode:degree]);
}

@end
