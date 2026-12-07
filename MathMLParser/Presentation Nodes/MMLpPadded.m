//
//  MMLpPadded.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/14/24.
//

#import "MMLpPadded.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpPadded

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

- (NSNumber *)height
{
	return [self numberForAttribute:MMLHeightAttributeName];
}

- (NSNumber *)depth
{
	return [self numberForAttribute:MMLDepthAttributeName];
}

- (NSNumber *)width
{
	return [self numberForAttribute:MMLWidthAttributeName];
}

- (NSNumber *)lSpace
{
	return [self numberForAttribute:MMLLeftSpaceAttributeName];
}

- (NSNumber *)vOffset
{
	return [self numberForAttribute:MMLVertOffsetAttributeName];
}

@end
