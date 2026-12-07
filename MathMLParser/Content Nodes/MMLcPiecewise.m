//
//  MMLcPiecewise.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcPiecewise.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcPiecewise

- (NSArray<MMLcPiece *> *)pieces
{
	NSMutableArray<MMLcPiece *> *pieces = [NSMutableArray new];
	for (MMLNode *child in self.contents)
	{
		if ([child isKindOfClass:MMLcPiece.class])
			[pieces addObject:(MMLcPiece *)child];
	}
	return [pieces copy];
}

- (MMLcOtherwise *)otherwise
{
	for (MMLNode *child in self.contents)
	{
		if ([child isKindOfClass:MMLcOtherwise.class])
			return (MMLcOtherwise *)child;
	}
	return nil;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	BOOL hasOtherwise = NO;
	for (id child in self.contents)
	{
		if (MMLContentChildHasName(child, @"piece"))
			continue;
		if (hasOtherwise || !MMLContentChildHasName(child, @"otherwise"))
			return @"piecewise accepts piece children and at most one otherwise.";
		hasOtherwise = YES;
	}
	return nil;
}

@end
