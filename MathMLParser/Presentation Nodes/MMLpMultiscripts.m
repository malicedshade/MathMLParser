//
//  MMLpMultiscripts.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpMultiscripts.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpMultiscripts

- (MMLNode *)base
{
	return self.contents[0];
}

- (NSNumber *)subShift
{
	return [self numberForAttribute:MMLSubscriptShiftAttributeName];
}

- (NSNumber *)supShift
{
	return [self numberForAttribute:MMLSuperscriptShiftAttributeName];
}

- (NSUInteger)prescriptsIndex
{
	for (NSUInteger index = 1; index < self.contents.count; index++)
	{
		if (MMLPresentationNodeHasName(self.contents[index], MMLPrescriptElementName))
			return index;
	}
	return self.contents.count;
}

- (NSArray<MMLNode *> *)multiScriptExpression
{
	return [self.contents subarrayWithRange:NSMakeRange(1, [self prescriptsIndex] - 1)];
}

- (NSArray *)prescripts
{
	NSUInteger index = [self prescriptsIndex];
	return index < self.contents.count
		? [self.contents subarrayWithRange:NSMakeRange(index, self.contents.count - index)] : nil;
}

- (NSArray<NSArray<MMLNode *> *> *)pairsFromIndex:(NSUInteger)start toIndex:(NSUInteger)end
{
	NSMutableArray<NSArray<MMLNode *> *> *pairs = [NSMutableArray new];
	for (NSUInteger index = start; index < end; index += 2)
		[pairs addObject:@[self.contents[index], self.contents[index + 1]]];
	return [pairs copy];
}

- (NSArray<NSArray<MMLNode *> *> *)postscriptPairs
{
	return [self pairsFromIndex:1 toIndex:[self prescriptsIndex]];
}

- (NSArray<NSArray<MMLNode *> *> *)prescriptPairs
{
	return [self pairsFromIndex:[self prescriptsIndex] + 1 toIndex:self.contents.count];
}

@end
