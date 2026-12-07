//
//  MMLpSub.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpSub.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpSub

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)subscript
{
	return self.contents[1];
}

- (NSNumber *)shift
{
	return [self numberForAttribute:MMLSubscriptShiftAttributeName];
}

@end
