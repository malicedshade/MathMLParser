//
//  MMLpOver.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpOver.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpOver

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)overscript
{
	return self.contents[1];
}

- (MMLpAlign)align
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (BOOL)accent
{
	return [self booleanForAttribute:MMLAccentAttributeName defaultValue:NO];
}

@end
