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
