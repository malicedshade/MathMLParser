#import "MMLMathNode.h"
#import "MMLcApply.h"
#import "MMLcBindVar.h"
#import "MMLcIdentifier.h"
#import "MMLcNaryArith.h"
#import "MMLpFrac.h"
#import "MMLpRow.h"

#include <assert.h>

int main(void)
{
	@autoreleasepool
	{
		MMLcIdentifier *x = [[MMLcIdentifier alloc] initWithExpressions:@[@"x"] andAttributes:@{}];
		MMLcIdentifier *y = [[MMLcIdentifier alloc] initWithExpressions:@[@"y"] andAttributes:@{}];
		MMLcNaryArith *plus = [[MMLcNaryArith alloc] initWithType:MMLNaryArithPlus
			andAttributes:@{MMLIdentifierAttributeName: @"operator"}];
		MMLcApply *sum = [[MMLcApply alloc] initWithExpressions:@[plus, x, y] andAttributes:@{}];
		MMLpRow *row = [[MMLpRow alloc] initWithExpressions:@[sum] andAttributes:@{}];
		assert([plus.localName isEqualToString:@"plus"]);
		assert([plus.ID isEqualToString:@"operator"]);
		assert([[[MMLcNaryArith alloc] initWithType:MMLNaryArithTimes].localName isEqualToString:@"times"]);
		assert([[[MMLcNaryArith alloc] initWithType:MMLNaryArithGCD].localName isEqualToString:@"gcd"]);
		assert([[[MMLcNaryArith alloc] initWithType:MMLNaryArithLCM].localName isEqualToString:@"lcm"]);
		assert(row.expressions == row.contents);
		assert(row.expressions.firstObject == sum);

		NSMutableString *fractionID = [NSMutableString stringWithString:@"fraction"];
		NSMutableArray *children = [NSMutableArray arrayWithArray:@[row, y]];
		MMLpFrac *frac = [[MMLpFrac alloc] initWithExpressions:children
			andAttributes:@{MMLIdentifierAttributeName: fractionID}];
		children[0] = x;
		[fractionID appendString:@"-changed"];
		assert([frac.localName isEqualToString:MMLFracElementName]);
		assert([frac.namespaceURI isEqualToString:MMLNamespaceValueString]);
		assert([frac.ID isEqualToString:@"fraction"]);
		assert(frac.num == row && frac.num == frac.contents[0]);
		assert(frac.denom == y && frac.denom == frac.contents[1]);
		assert(frac.explicitAttributes[MMLNumeratorAlignAttributeName] == nil);

		MMLMathNode *root = [[MMLMathNode alloc] initWithExpressions:@[frac] andAttributes:@{}];
		MMLpFrac *editedFraction = [frac nodeByReplacingChildAtIndex:0 withNode:x];
		MMLMathNode *editedRoot = [root nodeByReplacingChildAtIndex:0 withNode:editedFraction];
		assert(editedFraction != frac && editedFraction.num == x && editedFraction.denom == y);
		assert([editedFraction.ID isEqualToString:frac.ID]);
		assert(frac.num == row);
		assert(editedRoot.expressions.firstObject == editedFraction);
		assert(root.expressions.firstObject == frac);

		MMLcBindVar *bvar = [[MMLcBindVar alloc] initWithIdentifier:x degree:nil andAttributes:@{}];
		assert(bvar != nil);
		assert([bvar nodeByReplacingChildAtIndex:0 withNode:y].identifier == y);
		assert(bvar.identifier == x);
		assert([bvar nodeByReplacingChildAtIndex:0 withNode:frac] == nil);
		assert([frac nodeByReplacingChildAtIndex:0 withNode:bvar] == nil);
		assert([frac nodeByReplacingChildAtIndex:2 withNode:x] == nil);
		assert([[MMLpFrac alloc] initWithExpressions:@[x] andAttributes:@{}] == nil);

		NSMutableString *text = [NSMutableString stringWithString:@"before"];
		MMLcIdentifier *mixed = [[MMLcIdentifier alloc]
			initWithExpressions:@[text, row, @"after"] andAttributes:@{}];
		[text appendString:@"-changed"];
		assert([mixed.contents[0] isEqual:@"before"]);
		assert(mixed.contents[1] == row);
		assert([mixed.contents[2] isEqual:@"after"]);
		assert([mixed nodeByReplacingChildAtIndex:0 withNode:x] == nil);
		MMLpRow *emptyRow = [[MMLpRow alloc] initWithExpressions:@[] andAttributes:@{}];
		MMLcIdentifier *editedMixed = [mixed nodeByReplacingChildAtIndex:1 withNode:emptyRow];
		assert(editedMixed.contents[1] == emptyRow && mixed.contents[1] == row);
	}
	return 0;
}
