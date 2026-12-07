#import <XCTest/XCTest.h>

#import "MML3Parser.h"
#import "MMLpAction.h"
#import "MMLpFenced.h"
#import "MMLpGlyph.h"
#import "MMLpLabeledTableRow.h"
#import "MMLpLongDiv.h"
#import "MMLpMultiscripts.h"
#import "MMLpOperator.h"
#import "MMLpRoot.h"
#import "MMLpSqrt.h"
#import "MMLpStackCarries.h"

static NSString *Document(NSString *body)
{
	return [NSString stringWithFormat:@"<math xmlns='%@'>%@</math>", MMLNamespaceValueString, body];
}

static MMLNode *FindElement(MMLNode *node, NSString *name)
{
	if ([node.localName isEqualToString:name])
		return node;
	for (id child in node.contents)
	{
		if ([child isKindOfClass:MMLNode.class])
		{
			MMLNode *match = FindElement(child, name);
			if (match)
				return match;
		}
	}
	return nil;
}

@interface Milestone4Tests : XCTestCase
@end

@implementation Milestone4Tests

- (void)setUp
{
	[super setUp];
	self.continueAfterFailure = NO;
}

- (MMLMathNode *)parseBody:(NSString *)body
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSData *xml = [Document(body) dataUsingEncoding:NSUTF8StringEncoding];
	NSError *error = nil;
	MMLMathNode *root = [parser parse:xml mode:MMLParsingModeDefault error:&error];
	XCTAssertNotNil(root, @"%@ failed: %@", body, error);
	return root;
}

- (void)testParsesEveryPresentationElementIntoItsNodeClass
{
	NSArray<NSArray<NSString *> *> *fixtures = @[
		@[@"mi", @"MMLpIdentifier", @"<mi>x</mi>"],
		@[@"mn", @"MMLpNumber", @"<mn>2</mn>"],
		@[@"mo", @"MMLpOperator", @"<mo>+</mo>"],
		@[@"mtext", @"MMLpText", @"<mtext>word</mtext>"],
		@[@"mspace", @"MMLpSpace", @"<mspace width='1em'/>"],
		@[@"ms", @"MMLpString", @"<ms>quoted</ms>"],
		@[@"mglyph", @"MMLpGlyph", @"<mi><mglyph src='glyph.svg' alt='symbol'/></mi>"],
		@[@"mrow", @"MMLpRow", @"<mrow><mi>x</mi></mrow>"],
		@[@"mfrac", @"MMLpFrac", @"<mfrac><mn>1</mn><mn>2</mn></mfrac>"],
		@[@"msqrt", @"MMLpSqrt", @"<msqrt><mi>x</mi><mo>+</mo><mn>1</mn></msqrt>"],
		@[@"mroot", @"MMLpRoot", @"<mroot><mi>x</mi><mn>3</mn></mroot>"],
		@[@"mstyle", @"MMLpStyle", @"<mstyle mathvariant='bold'><mi>x</mi></mstyle>"],
		@[@"merror", @"MMLpError", @"<merror><mtext>error</mtext></merror>"],
		@[@"mpadded", @"MMLpPadded", @"<mpadded width='+1em'><mi>x</mi></mpadded>"],
		@[@"mphantom", @"MMLpPhantom", @"<mphantom><mi>x</mi></mphantom>"],
		@[@"mfenced", @"MMLpFenced", @"<mfenced><mi>x</mi><mi>y</mi></mfenced>"],
		@[@"menclose", @"MMLpEnclose", @"<menclose notation='box'><mi>x</mi></menclose>"],
		@[@"msub", @"MMLpSub", @"<msub><mi>x</mi><mn>1</mn></msub>"],
		@[@"msup", @"MMLpSup", @"<msup><mi>x</mi><mn>2</mn></msup>"],
		@[@"msubsup", @"MMLpSubSup", @"<msubsup><mi>x</mi><mn>1</mn><mn>2</mn></msubsup>"],
		@[@"munder", @"MMLpUnder", @"<munder><mo>∑</mo><mi>i</mi></munder>"],
		@[@"mover", @"MMLpOver", @"<mover><mi>x</mi><mo>¯</mo></mover>"],
		@[@"munderover", @"MMLpUnderOver", @"<munderover><mo>∑</mo><mn>1</mn><mi>n</mi></munderover>"],
		@[@"mmultiscripts", @"MMLpMultiscripts", @"<mmultiscripts><mi>x</mi><none/><mn>1</mn></mmultiscripts>"],
		@[@"mprescripts", @"MMLpPrescripts", @"<mmultiscripts><mi>x</mi><mprescripts/><mn>1</mn><none/></mmultiscripts>"],
		@[@"none", @"MMLpNone", @"<mmultiscripts><mi>x</mi><mn>1</mn><none/></mmultiscripts>"],
		@[@"mtable", @"MMLpTable", @"<mtable><mtr><mtd><mi>x</mi></mtd></mtr></mtable>"],
		@[@"mtr", @"MMLpTableRow", @"<mtable><mtr><mtd/></mtr></mtable>"],
		@[@"mlabeledtr", @"MMLpLabeledTableRow", @"<mtable><mlabeledtr><mtd><mn>1</mn></mtd></mlabeledtr></mtable>"],
		@[@"mtd", @"MMLpTableData", @"<mtable><mtr><mtd rowspan='2'/></mtr></mtable>"],
		@[@"maligngroup", @"MMLpAlignGroup", @"<mtable><mtr><mtd><maligngroup/><mn>1</mn></mtd></mtr></mtable>"],
		@[@"malignmark", @"MMLpAlignMark", @"<mn>1<malignmark edge='right'/>2</mn>"],
		@[@"mstack", @"MMLpStack", @"<mstack><mn>31</mn><msline/><mn>4</mn></mstack>"],
		@[@"mlongdiv", @"MMLpLongDiv", @"<mlongdiv><mn>3</mn><mn>4</mn><mn>12</mn></mlongdiv>"],
		@[@"msgroup", @"MMLpStackGroup", @"<mstack><msgroup shift='1'><mn>31</mn></msgroup></mstack>"],
		@[@"msrow", @"MMLpStackRow", @"<mstack><msrow><none/><mn>1</mn></msrow></mstack>"],
		@[@"mscarries", @"MMLpStackCarries", @"<mstack><mscarries><mn>1</mn></mscarries><mn>23</mn></mstack>"],
		@[@"mscarry", @"MMLpStackCarry", @"<mstack><mscarries><mscarry><none/></mscarry></mscarries><mn>1</mn></mstack>"],
		@[@"msline", @"MMLpSLine", @"<mstack><mn>31</mn><msline length='2'/></mstack>"],
		@[@"maction", @"MMLpAction", @"<maction actiontype='toggle'><mi>x</mi><mi>y</mi></maction>"]
	];

	for (NSArray<NSString *> *fixture in fixtures)
	{
		MMLNode *node = FindElement([self parseBody:fixture[2]], fixture[0]);
		XCTAssertNotNil(node, @"Missing <%@>", fixture[0]);
		XCTAssertEqualObjects(NSStringFromClass(node.class), fixture[1]);
	}
}

- (void)testMixedTokenContentsAndContextualAttributes
{
	MMLMathNode *root = [self parseBody:@"<mstyle mathvariant='bold'><mrow><mspace/><mo>−</mo>"
		@"<mi> a <mglyph src='g.svg' alt='symbol'/> b<malignmark/>c </mi><mo form='infix'>!</mo>"
		@"</mrow><mi mathvariant='normal'>y</mi></mstyle><mi>x</mi>"];
	MMLNode *style = root.expressions[0];
	MMLNode *row = style.contents[0];
	MMLpOperator *minus = row.contents[1];
	MMLpToken *token = row.contents[2];
	MMLpOperator *explicitOperator = row.contents[3];
	MMLpToken *localVariant = style.contents[1];
	MMLpToken *defaultVariant = (MMLpToken *)root.expressions[1];
	NSArray *ancestors = @[root, style, row];

	XCTAssertEqual(token.contents.count, 5u);
	XCTAssertEqualObjects(token.contents[0], @"a ");
	MMLpGlyph *glyph = token.contents[1];
	XCTAssertEqualObjects(glyph.alt, @"symbol");
	XCTAssertEqualObjects(token.contents[2], @" b");
	XCTAssertEqualObjects(((MMLNode *)token.contents[3]).localName, @"malignmark");
	XCTAssertEqualObjects(token.contents[4], @"c");
	XCTAssertNil(token.explicitAttributes[MMLMathVariantAttributeName]);
	XCTAssertEqual([token variantWithAncestors:ancestors], MMLpMathVariantBold);
	NSArray *styleAncestors = @[root, style];
	XCTAssertEqual([localVariant variantWithAncestors:styleAncestors], MMLpMathVariantNormal);
	XCTAssertEqual(defaultVariant.variant, MMLpMathVariantItalic);
	XCTAssertEqual([minus formWithAncestors:ancestors], MMLpOperatorFormPrefix);
	XCTAssertEqual([explicitOperator formWithAncestors:ancestors], MMLpOperatorFormInfix);

	MMLMathNode *scriptRoot = [self parseBody:@"<msub><mi>x</mi><mrow><mo>+</mo></mrow></msub>"];
	MMLNode *sub = scriptRoot.expressions[0];
	MMLNode *scriptRow = sub.contents[1];
	MMLpOperator *scriptOperator = scriptRow.contents[0];
	NSArray *scriptAncestors = @[scriptRoot, sub, scriptRow];
	XCTAssertEqual([scriptOperator formWithAncestors:scriptAncestors], MMLpOperatorFormPostfix);
}

- (void)testPreservesFencesRootsAndScriptRoles
{
	MMLMathNode *root = [self parseBody:@"<msqrt><mi>x</mi><mn>2</mn></msqrt>"
		@"<mroot><mi>x</mi><mn>3</mn></mroot>"
		@"<mfenced open=' [ ' separators=' ; '><mi>a</mi><mi>b</mi><mi>c</mi></mfenced>"
		@"<mfenced><mi>x</mi><mi>y</mi></mfenced><mfenced separators=''><mi>x</mi><mi>y</mi></mfenced>"
		@"<mmultiscripts><mi>x</mi><none/><mn>1</mn><mprescripts/><mn>2</mn><none/></mmultiscripts>"];
	MMLpSqrt *square = (MMLpSqrt *)root.expressions[0];
	MMLpRoot *radical = (MMLpRoot *)root.expressions[1];
	MMLpFenced *fenced = (MMLpFenced *)root.expressions[2];
	MMLpFenced *defaults = (MMLpFenced *)root.expressions[3];
	MMLpFenced *empty = (MMLpFenced *)root.expressions[4];
	MMLpMultiscripts *scripts = (MMLpMultiscripts *)root.expressions[5];

	XCTAssertTrue(square.impliedMrow == square.contents);
	XCTAssertTrue(radical.radicand.firstObject == radical.contents[0]);
	XCTAssertTrue(radical.index.firstObject == radical.contents[1]);
	XCTAssertEqualObjects(fenced.open, @"[");
	XCTAssertEqualObjects(fenced.explicitAttributes[MMLOpenAttributeName], @" [ ");
	XCTAssertEqualObjects([fenced separatorAfterExpressionAtIndex:0], @";");
	XCTAssertEqualObjects([fenced separatorAfterExpressionAtIndex:1], @";");
	XCTAssertNil([fenced separatorAfterExpressionAtIndex:2]);
	XCTAssertEqualObjects(defaults.close, @")");
	XCTAssertEqualObjects([defaults separatorAfterExpressionAtIndex:0], @",");
	XCTAssertNil([empty separatorAfterExpressionAtIndex:0]);
	XCTAssertTrue(scripts.base == scripts.contents[0]);
	XCTAssertTrue(scripts.postscriptPairs[0][0] == scripts.contents[1]);
	XCTAssertTrue(scripts.prescripts.firstObject == scripts.contents[3]);
	XCTAssertTrue(scripts.prescriptPairs[0][1] == scripts.contents[5]);
}

- (void)testPreservesTableLabelsLongDivisionAndActionSelection
{
	MMLMathNode *root = [self parseBody:@"<mtable><mlabeledtr><mtd><mn>1</mn></mtd>"
		@"<mtd columnspan='2'><mi>x</mi></mtd></mlabeledtr></mtable>"
		@"<mlongdiv><mn>2</mn><mn>6</mn><mn>12</mn><mscarries position='2'>"
		@"<mscarry><none/></mscarry></mscarries><msrow><mn>1</mn></msrow><msline length='2'/></mlongdiv>"
		@"<maction actiontype='toggle' selection='2'><mi>x</mi><mi>y</mi></maction>"];
	MMLpLabeledTableRow *row = (MMLpLabeledTableRow *)FindElement(root, @"mlabeledtr");
	MMLpLongDiv *division = (MMLpLongDiv *)root.expressions[1];
	MMLpStackCarries *carries = (MMLpStackCarries *)FindElement(division, @"mscarries");
	MMLpAction *action = (MMLpAction *)root.expressions[2];

	XCTAssertTrue(row.label == row.contents[0]);
	XCTAssertEqual(row.dataCells.count, 1u);
	XCTAssertEqual(row.dataCells.firstObject.columnSpan, 2u);
	XCTAssertTrue(division.divisor == division.contents[0]);
	XCTAssertTrue(division.result == division.contents[1]);
	XCTAssertTrue(division.dividend == division.stackExpression[0]);
	XCTAssertEqual(carries.position, 2);
	XCTAssertEqualObjects(((MMLNode *)carries.children[0]).localName, @"mscarry");
	XCTAssertEqual(action.selection, 2u);
	XCTAssertTrue(action.subExpressions == action.contents);
}

- (void)testRejectsInvalidPresentationShapes
{
	NSArray<NSString *> *invalid = @[
		@"<mroot><mi>x</mi></mroot>",
		@"<msubsup><mi>x</mi><mn>1</mn></msubsup>",
		@"<mmultiscripts><mi>x</mi><mn>1</mn><mprescripts/><none/></mmultiscripts>",
		@"<mmultiscripts><mi>x</mi><mprescripts/><mprescripts/></mmultiscripts>",
		@"<mrow><none/></mrow>",
		@"<mrow><mprescripts/></mrow>",
		@"<mrow><mglyph/></mrow>",
		@"<mi><mtext>x</mtext></mi>",
		@"<mspace>x</mspace>",
		@"<mtable><mtd/></mtable>",
		@"<mtable><mlabeledtr/></mtable>",
		@"<mlongdiv><mn>2</mn><mn>4</mn></mlongdiv>",
		@"<mstack><mscarries/></mstack>",
		@"<mstack><msrow><mscarry/></msrow></mstack>",
		@"<maction actiontype='toggle' selection='2'><mi>x</mi></maction>"
	];
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	for (NSString *body in invalid)
	{
		NSError *error = nil;
		NSData *xml = [Document(body) dataUsingEncoding:NSUTF8StringEncoding];
		XCTAssertNil([parser parse:xml mode:MMLParsingModeDefault error:&error], @"%@", body);
		XCTAssertEqualObjects(error.domain, MMLParseErrorDomain);
		XCTAssertEqual(error.code, MMLParseErrorVerificationFailed, @"%@", body);
	}
}

@end
