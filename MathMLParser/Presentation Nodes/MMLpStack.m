//
//  MMLpStack.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStack.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpStack

- (MMLpGroupAlignment)stackAlign
{
	return MMLPresentationGroupAlignment(self.explicitAttributes[MMLStackAlignAttributeName], MMLpGroupAlignmentDecimalPoint);
}

- (MMLpAlign)charAlign
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLCharAlignAttributeName]);
}

- (NSArray *)stackExpression
{
	return self.contents;
}

- (id)align
{
	return MMLPresentationTableAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (id)charSpacing
{
	return MMLPresentationCharacterSpacing(self.explicitAttributes[MMLCharSpacingAttributeName]);
}

@end
