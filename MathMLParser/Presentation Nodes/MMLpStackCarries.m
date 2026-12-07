//
//  MMLpStackCarries.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStackCarries.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpStackCarries

- (NSInteger)position
{
	return [self numberForAttribute:MMLPositionAttributeName].integerValue;
}

- (MMLpCardinalDirection)location
{
	return MMLPresentationCarryLocation(self.explicitAttributes[MMLLocationAttributeName]);
}

- (NSArray<NSValue *> *)crossout
{
	return MMLPresentationCrossouts(self.explicitAttributes[MMLCrossoutAttributeName]);
}

- (NSArray *)children
{
	return self.contents;
}

- (NSNumber *)scriptSizeMultiplier
{
	return [self numberForAttribute:MMLScriptSizeMultAttributeName] ?: @0.6;
}

@end
