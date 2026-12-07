//
//  MMLpStackCarry.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStackCarry.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpStackCarry

- (MMLpCardinalDirection)location
{
	return MMLPresentationCarryLocation(self.explicitAttributes[MMLLocationAttributeName]);
}

- (NSArray<NSValue *> *)crossout
{
	return MMLPresentationCrossouts(self.explicitAttributes[MMLCrossoutAttributeName]);
}

- (NSArray *)expressions
{
	return self.contents;
}

@end
