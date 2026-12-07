//
//  MMLpTable.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpTable.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpTable

- (NSNumber *)width
{
	return [self numberForAttribute:MMLWidthAttributeName];
}

- (NSNumber *)minLabelSpacing
{
	return [self numberForAttribute:MMLMinLabelSpacingAttributeName];
}

- (BOOL)equalRows
{
	return [self booleanForAttribute:MMLEqualRowsAttributeName defaultValue:NO];
}

- (BOOL)equalColumns
{
	return [self booleanForAttribute:MMLEqualColumnsAttributeName defaultValue:NO];
}

- (BOOL)displayStyle
{
	return [self booleanForAttribute:MMLDisplayStyleAttributeName defaultValue:NO];
}

- (NSArray<__kindof MMLpTableRow *> *)tableRowExpression
{
	return self.contents;
}

- (MMLpLinestyle)frameStyle
{
	return MMLPresentationLineStyle(self.explicitAttributes[MMLFrameAttributeName]);
}

- (MMLpSide)side
{
	return [self.explicitAttributes[MMLSideAttributeName] isEqual:MMLLeftValueString] ? MMLpSideLeft : MMLpSideRight;
}

- (id)align
{
	return MMLPresentationTableAlignment(self.explicitAttributes[MMLAlignAttributeName]);
}

- (NSArray<NSValue *> *)rowAlign
{
	return MMLPresentationRowAlignments(self.explicitAttributes[MMLRowAlignAttributeName]);
}

- (NSArray<NSValue *> *)columnAlign
{
	return MMLPresentationColumnAlignments(self.explicitAttributes[MMLColumnAlignAttributeName]);
}

- (NSArray<NSArray<NSValue *> *> *)groupAlign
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

- (NSArray<NSArray<NSNumber *> *> *)frameSpacing
{
	NSArray<NSNumber *> *pair = MMLPresentationNumbers(self.explicitAttributes[MMLFrameSpacingAttributeName]);
	return pair.count == 2 ? @[pair] : nil;
}

@end
