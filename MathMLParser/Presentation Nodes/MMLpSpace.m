//
//  MMLpSpace.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpSpace.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpSpace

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

- (NSNumber *)indentShift
{
	return [self numberForAttribute:MMLIndentShiftAttributeName];
}

- (NSNumber *)indentShiftFirst
{
	return [self numberForAttribute:MMLIndentShiftFirstAttributeName];
}

- (NSNumber *)indentShiftLast
{
	return [self numberForAttribute:MMLIndentShiftLastAttributeName];
}

- (NSString *)indentTarget
{
	return self.explicitAttributes[MMLIndentTargetAttributeName];
}

- (MMLpLinebreak)linebreak
{
	return MMLPresentationLinebreak(self.explicitAttributes[MMLLinebreakAttributeName]);
}

- (MMLpIndentAlignment)indentAlign
{
	return MMLPresentationIndentAlignment(self.explicitAttributes[MMLIndentAlignmentAttributeName]);
}

- (MMLpIndentAlignmentMeta)indentAlignFirst
{
	return MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignFirstAttributeName]);
}

- (MMLpIndentAlignmentMeta)indentAlignLast
{
	return MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignLastAttributeName]);
}

@end
