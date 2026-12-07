//
//  MMLpStyle.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpStyle.h"
#import "MMLPresentationNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation NSValue (MMLpStyleAttributes)

+ (instancetype)valueWithMMLpCharSpacing:(MMLpCharSpacing)spacing
{
	return [self value:&spacing withObjCType:@encode(MMLpCharSpacing)];
}

- (MMLpCharSpacing)MMLpCharSpacing
{
	MMLpCharSpacing spacing;
	[self getValue:&spacing size:sizeof(spacing)];
	return spacing;
}

+ (instancetype)valueWithMMLpColumnWidth:(MMLpColumnWidth)width
{
	return [self value:&width withObjCType:@encode(MMLpColumnWidth)];
}

- (MMLpColumnWidth)MMLpColumnWidth
{
	MMLpColumnWidth width;
	[self getValue:&width size:sizeof(width)];
	return width;
}

+ (instancetype)valueWithMMLpCrossout:(MMLpCrossout)crossout
{
	return [self value:&crossout withObjCType:@encode(MMLpCrossout)];
}

- (MMLpCrossout)MMLpCrossout
{
	MMLpCrossout crossout;
	[self getValue:&crossout size:sizeof(crossout)];
	return crossout;
}

+ (instancetype)valueWithMMLpIndentAlignment:(MMLpIndentAlignment)alignment
{
	return [self value:&alignment withObjCType:@encode(MMLpIndentAlignment)];
}

- (MMLpIndentAlignment)MMLpIndentAlignment
{
	MMLpIndentAlignment alignment;
	[self getValue:&alignment size:sizeof(alignment)];
	return alignment;
}

@end

@implementation MMLpStyle

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

- (NSNumber *)scriptSizeMultiplier
{
	return [self numberForAttribute:MMLScriptSizeMultAttributeName];
}

- (NSNumber *)scriptMinSize
{
	return [self numberForAttribute:MMLScriptMinSizeAttributeName];
}

- (NSNumber *)depth
{
	return [self numberForAttribute:MMLDepthAttributeName];
}

- (NSNumber *)height
{
	return [self numberForAttribute:MMLHeightAttributeName];
}

- (NSNumber *)width
{
	return [self numberForAttribute:MMLWidthAttributeName];
}

- (NSNumber *)minLabelSpacing
{
	return [self numberForAttribute:MMLMinLabelSpacingAttributeName];
}

- (NSNumber *)maxSize
{
	return [self numberForAttribute:MMLMaxSizeAttributeName];
}

- (NSNumber *)minSize
{
	return [self numberForAttribute:MMLMinSizeAttributeName];
}

- (NSNumber *)leftOverhang
{
	return [self numberForAttribute:MMLLeftOverhangAttributeName];
}

- (NSNumber *)rightOverhang
{
	return [self numberForAttribute:MMLRightOverhangAttributeName];
}

- (NSNumber *)lSpace
{
	return [self numberForAttribute:MMLLeftSpaceAttributeName];
}

- (NSNumber *)rSpace
{
	return [self numberForAttribute:MMLRightSpaceAttributeName];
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

- (NSNumber *)lineLeading
{
	return [self numberForAttribute:MMLLineLeadingAttributeName];
}

- (NSNumber *)position
{
	return [self numberForAttribute:MMLPositionAttributeName];
}

- (NSNumber *)subscriptShift
{
	return [self numberForAttribute:MMLSubscriptShiftAttributeName];
}

- (NSNumber *)superscriptShift
{
	return [self numberForAttribute:MMLSuperscriptShiftAttributeName];
}

- (NSNumber *)vAlign
{
	return [self numberForAttribute:MMLVertAlignAttributeName];
}

- (BOOL)accent
{
	return [self booleanForAttribute:MMLAccentAttributeName defaultValue:NO];
}

- (BOOL)accentUnder
{
	return [self booleanForAttribute:MMLAccentUnderAttributeName defaultValue:NO];
}

- (BOOL)bevelled
{
	return [self booleanForAttribute:MMLBevelledAttributeName defaultValue:NO];
}

- (BOOL)displayStyle
{
	return [self booleanForAttribute:MMLDisplayStyleAttributeName defaultValue:NO];
}

- (BOOL)equalColumns
{
	return [self booleanForAttribute:MMLEqualColumnsAttributeName defaultValue:NO];
}

- (BOOL)equalRows
{
	return [self booleanForAttribute:MMLEqualRowsAttributeName defaultValue:NO];
}

- (BOOL)fence
{
	return [self booleanForAttribute:MMLFenceAttributeName defaultValue:NO];
}

- (BOOL)largeOperator
{
	return [self booleanForAttribute:MMLLargeOperatorAttributeName defaultValue:NO];
}

- (BOOL)movableLimits
{
	return [self booleanForAttribute:MMLMoveableLimitsAttributeName defaultValue:NO];
}

- (BOOL)separator
{
	return [self booleanForAttribute:MMLSeparatorAttributeName defaultValue:NO];
}

- (BOOL)stretchy
{
	return [self booleanForAttribute:MMLStretchyAttributeName defaultValue:NO];
}

- (BOOL)symmetric
{
	return [self booleanForAttribute:MMLSymmetricAttributeName defaultValue:YES];
}

- (NSString *)close
{
	return self.explicitAttributes[MMLCloseAttributeName];
}

- (NSString *)open
{
	return self.explicitAttributes[MMLOpenAttributeName];
}

- (NSString *)lQuote
{
	return self.explicitAttributes[MMLLeftQuoteAttributeName];
}

- (NSString *)rQuote
{
	return self.explicitAttributes[MMLRightQuoteAttributeName];
}

- (NSString *)linebreakMultChar
{
	return self.explicitAttributes[MMLLinebreakMultiCharAttributeName];
}

- (NSString *)notation
{
	return self.explicitAttributes[MMLNotationAttributeName];
}

- (NSString *)separators
{
	return self.explicitAttributes[MMLSeparatorsAttributeName];
}

- (NSInteger)scriptLevel
{
	return [self numberForAttribute:MMLScriptLevelAttributeName].integerValue;
}

- (NSUInteger)length
{
	return [self numberForAttribute:MMLLengthAttributeName].unsignedIntegerValue;
}

- (NSUInteger)rowSpan
{
	return ([self numberForAttribute:MMLRowSpanAttributeName] ?: @(1)).unsignedIntegerValue;
}

- (NSUInteger)columnSpan
{
	return ([self numberForAttribute:MMLColumnSpanAttributeName] ?: @(1)).unsignedIntegerValue;
}

- (NSUInteger)selection
{
	return ([self numberForAttribute:MMLSelectionAttributeName] ?: @(1)).unsignedIntegerValue;
}

- (NSInteger)shift
{
	return [self numberForAttribute:MMLShiftAttributeName].integerValue;
}

- (MMLpLinebreak)linebreak
{
	return MMLPresentationLinebreak(self.explicitAttributes[MMLLinebreakAttributeName]);
}

- (MMLpLinebreakStyle)linebreakStyle
{
	return MMLPresentationLinebreakStyle(self.explicitAttributes[MMLLinebreakStyleAttributeName]);
}

- (MMLpGroupAlignment)stackAlignment
{
	return MMLPresentationGroupAlignment(self.explicitAttributes[MMLStackAlignAttributeName], MMLpGroupAlignmentDecimalPoint);
}

- (MMLpAlign)align
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (MMLpAlign)charAlign
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLCharAlignAttributeName]);
}

- (MMLpAlign)numAlign
{
	return MMLPresentationAlignment(self.explicitAttributes[MMLNumeratorAlignAttributeName]);
}

- (MMLpCardinalDirection)location
{
	return MMLPresentationCarryLocation(self.explicitAttributes[MMLLocationAttributeName]);
}

- (NSArray<NSValue *> *)crossout
{
	return MMLPresentationCrossouts(self.explicitAttributes[MMLCrossoutAttributeName]);
}

- (MMLpLongDivStyle)longDivStyle
{
	return MMLPresentationLongDivisionStyle(self.explicitAttributes[MMLongDivStyleAttributeName]);
}

- (MMLEdge)edge
{
	return [self.explicitAttributes[MMLEdgeAttributeName] isEqual:MMLRightValueString] ? MMLEdgeRight : MMLEdgeLeft;
}

- (id)lineThickness
{
	return MMLPresentationLineThickness(self.explicitAttributes[MMLLineThicknessAttributeName]);
}

- (id)msLineThickness
{
	return MMLPresentationLineThickness(self.explicitAttributes[MMLMSLineThicknessAttributeName]);
}

- (MMLpLinestyle)frame
{
	return MMLPresentationLineStyle(self.explicitAttributes[MMLFrameAttributeName]);
}

- (MMLpSide)side
{
	return [self.explicitAttributes[MMLSideAttributeName] isEqual:MMLLeftValueString] ? MMLpSideLeft : MMLpSideRight;
}

- (NSArray<NSValue *> *)rowAlign
{
	return MMLPresentationRowAlignments(self.explicitAttributes[MMLRowAlignAttributeName]);
}

- (NSArray<NSValue *> *)columnAlign
{
	return MMLPresentationColumnAlignments(self.explicitAttributes[MMLColumnAlignAttributeName]);
}

- (id)groupAlign
{
	return MMLPresentationGroupAlignments(self.explicitAttributes[MMLGroupAlignAttributeName]);
}

- (NSArray<NSNumber *> *)rowSpacing
{
	return MMLPresentationNumbers(self.explicitAttributes[MMLRowSpacingAttributeName]);
}

- (NSArray<NSNumber *> *)columnSpacing
{
	return MMLPresentationNumbers(self.explicitAttributes[MMLColumnSpacingAttributeName]);
}

- (NSArray<NSValue *> *)rowLines
{
	return MMLPresentationLineStyles(self.explicitAttributes[MMLRowLinesAttributeName]);
}

- (NSArray<NSValue *> *)columnLines
{
	return MMLPresentationLineStyles(self.explicitAttributes[MMLColumnLinesAttributeName]);
}

- (NSArray<NSNumber *> *)alignmentScope
{
	return MMLPresentationBooleans(self.explicitAttributes[MMLAlignmentScopeAttributeName]);
}

- (NSArray<__kindof NSValue *> *)columnWidth
{
	return MMLPresentationColumnWidths(self.explicitAttributes[MMLColumnWidthAttributeName]);
}

- (NSArray<NSNumber *> *)frameSpacing
{
	return MMLPresentationNumbers(self.explicitAttributes[MMLFrameSpacingAttributeName]);
}

- (id)charSpacing
{
	return MMLPresentationCharacterSpacing(self.explicitAttributes[MMLCharSpacingAttributeName]);
}

- (MMLpIndentAlignment)indentAlign
{
	return MMLPresentationIndentAlignment(self.explicitAttributes[MMLIndentAlignmentAttributeName]);
}

- (NSValue *)indentAlignFirst
{
	return [NSValue valueWithMMLpIndentAlignment:(MMLpIndentAlignment)MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignFirstAttributeName])];
}

- (NSValue *)indentAlignLast
{
	return [NSValue valueWithMMLpIndentAlignment:(MMLpIndentAlignment)MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignLastAttributeName])];
}

- (NSURL *)indentTarget
{
	return [self resolvedURLForAttribute:MMLIndentTargetAttributeName];
}

- (MMLpMathDirection)dir
{
	return [self.explicitAttributes[MMLDirectionAttributeName] isEqual:MMLRtLValueString] ? MMLpDirectionRightToLeft : MMLpDirectionLeftToRight;
}

- (MMLpLinebreakStyle)infixLinebreakStyle
{
	return MMLPresentationLinebreakStyle(self.explicitAttributes[MMLInfixLinebreakStyleAttributeName]);
}

- (id)mathSize
{
	return MMLPresentationMathSize(self.explicitAttributes[MMLMathSizeAttributeName]);
}

- (NSValue *)mathVariant
{
	return MMLPresentationMathVariant(self.explicitAttributes[MMLMathVariantAttributeName]);
}

- (NSArray<NSValue *> *)denomAlign
{
	return self.explicitAttributes[MMLDenominatorAlignAttributeName] ?
		@[@(MMLPresentationAlignment(self.explicitAttributes[MMLDenominatorAlignAttributeName]))] : nil;
}

- (unichar)decimalPoint
{
	NSString *value = self.explicitAttributes[MMLDecimalPointAttributeName];
	return value.length ? [value characterAtIndex:0] : '.';
}

@end
