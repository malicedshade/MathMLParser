//
//  MMLpUnderOver.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpUnderOver.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpUnderOver

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)underscript
{
	return self.contents[1];
}

- (MMLNode *)overscript
{
	return self.contents[2];
}

- (MMLpAlign)align
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (BOOL)accent
{
	return [self booleanForAttribute:MMLAccentAttributeName defaultValue:NO];
}

- (BOOL)accentUnder
{
	return [self booleanForAttribute:MMLAccentUnderAttributeName defaultValue:NO];
}

@end
