//
//  MMLpTableRow.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpTableRow.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpTableRow

- (NSArray<MMLpTableData *> *)tableCellExpression
{
	return self.contents;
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
