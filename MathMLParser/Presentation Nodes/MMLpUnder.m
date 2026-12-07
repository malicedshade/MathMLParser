//
//  MMLpUnder.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpUnder.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpUnder

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)underscript
{
	return self.contents[1];
}

- (MMLpAlign)align
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (BOOL)accent
{
	return [self booleanForAttribute:MMLAccentUnderAttributeName defaultValue:NO];
}

@end
