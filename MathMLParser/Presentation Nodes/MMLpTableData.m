//
//  MMLpTableData.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpTableData.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpTableData

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

- (NSUInteger)rowSpan
{
	return ([self numberForAttribute:MMLRowSpanAttributeName] ?: @(1)).unsignedIntegerValue;
}

- (NSUInteger)columnSpan
{
	return ([self numberForAttribute:MMLColumnSpanAttributeName] ?: @(1)).unsignedIntegerValue;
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

@end
