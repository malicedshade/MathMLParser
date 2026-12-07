//
//  MMLpGlyph.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpGlyph.h"
#import "MMLPresentationNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLpGlyph

- (NSString *)alt
{
	return self.explicitAttributes[@"alt"];
}

- (NSURL *)src
{
	return [self resolvedURLForAttribute:MMLSourceAttributeName];
}

- (NSNumber *)length
{
	return [self numberForAttribute:MMLWidthAttributeName];
}

- (NSNumber *)height
{
	return [self numberForAttribute:MMLHeightAttributeName];
}

- (NSNumber *)vAlgin
{
	return [self numberForAttribute:MMLVertAlignAttributeName];
}

@end
