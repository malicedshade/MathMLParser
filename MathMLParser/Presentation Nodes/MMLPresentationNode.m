//
//  MMLPresentationNode.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

@implementation MMLPresentationNode

- (NSColor *)mathColor
{
	id color = self.explicitAttributes[MMLColorAttributeName];
	return [color isKindOfClass:NSColor.class] ? color : nil;
}

- (NSColor *)mathBackgroundColor
{
	id color = self.explicitAttributes[MMLBackgroundColorAttributeName];
	return [color isKindOfClass:NSColor.class] ? color : nil;
}

@end
