#import <XCTest/XCTest.h>

#import "MMLMathNode.h"
#import "MMLcApply.h"
#import "MMLcBindVar.h"
#import "MMLcIdentifier.h"
#import "MMLcNaryArith.h"
#import "MMLpFrac.h"
#import "MMLpRow.h"

@interface Milestone2Tests : XCTestCase
@end

@implementation Milestone2Tests

- (void)setUp
{
	[super setUp];
	self.continueAfterFailure = NO;
}

- (void)testPresentationRowAcceptsAContentApplication
{
	MMLcIdentifier *x = [[MMLcIdentifier alloc] initWithExpressions:@[@"x"] andAttributes:@{}];
	MMLcIdentifier *y = [[MMLcIdentifier alloc] initWithExpressions:@[@"y"] andAttributes:@{}];
	MMLcNaryArith *plus = [[MMLcNaryArith alloc] initWithType:MMLNaryArithPlus
		andAttributes:@{MMLIdentifierAttributeName: @"operator"}];
	MMLcApply *sum = [[MMLcApply alloc] initWithExpressions:@[plus, x, y] andAttributes:@{}];
	MMLpRow *row = [[MMLpRow alloc] initWithExpressions:@[sum] andAttributes:@{}];
	XCTAssertEqualObjects(plus.localName, @"plus");
	XCTAssertEqualObjects(plus.ID, @"operator");
	XCTAssertEqualObjects([[MMLcNaryArith alloc] initWithType:MMLNaryArithTimes].localName, @"times");
	XCTAssertEqualObjects([[MMLcNaryArith alloc] initWithType:MMLNaryArithGCD].localName, @"gcd");
	XCTAssertEqualObjects([[MMLcNaryArith alloc] initWithType:MMLNaryArithLCM].localName, @"lcm");
	XCTAssertTrue(row.expressions == row.contents);
	XCTAssertTrue(row.expressions.firstObject == sum);
}

- (void)testFractionTraversalAndReplacementPreserveTheOriginalTree
{
	MMLcIdentifier *x = [[MMLcIdentifier alloc] initWithExpressions:@[@"x"] andAttributes:@{}];
	MMLcIdentifier *y = [[MMLcIdentifier alloc] initWithExpressions:@[@"y"] andAttributes:@{}];
	MMLpRow *row = [[MMLpRow alloc] initWithExpressions:@[x] andAttributes:@{}];
	NSMutableString *fractionID = [NSMutableString stringWithString:@"fraction"];
	NSMutableArray *children = [NSMutableArray arrayWithArray:@[row, y]];
	MMLpFrac *frac = [[MMLpFrac alloc] initWithExpressions:children
		andAttributes:@{MMLIdentifierAttributeName: fractionID}];
	children[0] = x;
	[fractionID appendString:@"-changed"];
	XCTAssertEqualObjects(frac.localName, MMLFracElementName);
	XCTAssertEqualObjects(frac.namespaceURI, MMLNamespaceValueString);
	XCTAssertEqualObjects(frac.ID, @"fraction");
	XCTAssertTrue(frac.num == row && frac.num == frac.contents[0]);
	XCTAssertTrue(frac.denom == y && frac.denom == frac.contents[1]);
	XCTAssertNil(frac.explicitAttributes[MMLNumeratorAlignAttributeName]);

	MMLMathNode *root = [[MMLMathNode alloc] initWithExpressions:@[frac] andAttributes:@{}];
	MMLpFrac *editedFraction = [frac nodeByReplacingChildAtIndex:0 withNode:x];
	MMLMathNode *editedRoot = [root nodeByReplacingChildAtIndex:0 withNode:editedFraction];
	XCTAssertTrue(editedFraction != frac && editedFraction.num == x && editedFraction.denom == y);
	XCTAssertEqualObjects(editedFraction.ID, frac.ID);
	XCTAssertTrue(frac.num == row);
	XCTAssertTrue(editedRoot.expressions.firstObject == editedFraction);
	XCTAssertTrue(root.expressions.firstObject == frac);
}

- (void)testIncompatibleChildrenAndInvalidIndicesAreRejected
{
	MMLcIdentifier *x = [[MMLcIdentifier alloc] initWithExpressions:@[@"x"] andAttributes:@{}];
	MMLcIdentifier *y = [[MMLcIdentifier alloc] initWithExpressions:@[@"y"] andAttributes:@{}];
	MMLpFrac *frac = [[MMLpFrac alloc] initWithExpressions:@[x, y] andAttributes:@{}];
	MMLcBindVar *bvar = [[MMLcBindVar alloc] initWithIdentifier:x degree:nil andAttributes:@{}];
	XCTAssertNotNil(bvar);
	XCTAssertTrue([bvar nodeByReplacingChildAtIndex:0 withNode:y].identifier == y);
	XCTAssertTrue(bvar.identifier == x);
	XCTAssertNil([bvar nodeByReplacingChildAtIndex:0 withNode:frac]);
	XCTAssertNil([frac nodeByReplacingChildAtIndex:0 withNode:bvar]);
	XCTAssertNil([frac nodeByReplacingChildAtIndex:2 withNode:x]);
	XCTAssertNil([[MMLpFrac alloc] initWithExpressions:@[x] andAttributes:@{}]);
}

- (void)testMixedContentsPreserveOrderAndCopyText
{
	MMLcIdentifier *x = [[MMLcIdentifier alloc] initWithExpressions:@[@"x"] andAttributes:@{}];
	MMLpRow *row = [[MMLpRow alloc] initWithExpressions:@[x] andAttributes:@{}];
	NSMutableString *text = [NSMutableString stringWithString:@"before"];
	MMLcIdentifier *mixed = [[MMLcIdentifier alloc]
		initWithExpressions:@[text, row, @"after"] andAttributes:@{}];
	[text appendString:@"-changed"];
	XCTAssertEqualObjects(mixed.contents[0], @"before");
	XCTAssertTrue(mixed.contents[1] == row);
	XCTAssertEqualObjects(mixed.contents[2], @"after");
	XCTAssertNil([mixed nodeByReplacingChildAtIndex:0 withNode:x]);
	MMLpRow *emptyRow = [[MMLpRow alloc] initWithExpressions:@[] andAttributes:@{}];
	MMLcIdentifier *editedMixed = [mixed nodeByReplacingChildAtIndex:1 withNode:emptyRow];
	XCTAssertTrue(editedMixed.contents[1] == emptyRow && mixed.contents[1] == row);
}

@end
