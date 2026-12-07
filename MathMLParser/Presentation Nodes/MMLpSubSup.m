//
//  MMLpSubSup.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpSubSup.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpSubSup

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)subscript
{
	return self.contents[1];
}

- (MMLNode *)superscript
{
	return self.contents[2];
}

- (NSNumber *)subShift
{
	return [self numberForAttribute:MMLSubscriptShiftAttributeName];
}

- (NSNumber *)supShift
{
	return [self numberForAttribute:MMLSuperscriptShiftAttributeName];
}

@end
