//
//  MMLpLabeledTableRow.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpTableRow.h"

/**
 The only difference between this and its parent is that there must be at least 1
 element within `_tableCellExpression`.
 */
@interface MMLpLabeledTableRow : MMLpTableRow

@property (strong, readonly, nonnull) MMLpTableData *label;
@property (strong, readonly, nonnull) NSArray<MMLpTableData *> *dataCells;

@end
