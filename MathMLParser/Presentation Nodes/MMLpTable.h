//
//  MMLpTable.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "NSValue+MML3Presentation.h"
#import "MMLpStyle.h"
#import "MMLpLabeledTableRow.h"

@interface MMLpTable : MMLPresentationNode

/**
 Follows the rule:
 @code
 {xsd:string {
 pattern ='\s*(top|bottom|center|baseline|axis)(\s+-?[0-9]+)?\s*'}}?
 @endcode
 So this will either be an `NSValue` or an `NSNumber`.
 */
@property (strong, nullable, readonly) id align;
/// Stores `NSValue`'s that hold `MMLpVerticalAlign`.
@property (strong, nullable, readonly) NSArray<NSValue *> *rowAlign;
/// Stores `NSValue`'s that hold `MMLpColumnAlign`.
@property (strong, nullable, readonly) NSArray<NSValue *> *columnAlign;
/**
 Follows these rules:
 @code
 group-alignment             = "left" | "right" | "center" | "decimalpoint"
 group-alignment-list        = group-alignment +
 group-alignment-list-list   = ( "{" group-alignment-list "}" ) +
 @endcode
 So this array needs at least one element, which is another array that needs at least 1 `NSValue`
 storing a `MMLpGroupAlignment` value.
 */
@property (strong, nullable, readonly) NSArray<NSArray<NSValue *> *> *groupAlign;
/**
 Follows the rule:
 @code
 alignmentscope {list {("true" | "false") +}}?
 @endcode
 So this array needs at least one `NSNumber` holding a `BOOL`.
 */
@property (strong, nullable, readonly) NSArray<NSNumber *> *alignmentScope;
/**
 Follows the rule:
 @code
 attribute columnwidth {list {("auto" | length | "fit") +}}?
 @endcode
 This array either holds an `NSNumber` or an `NSValue` holding a `MMLpColumnWidth`.
 */
@property (strong, nullable, readonly) NSArray<__kindof NSValue *> *columnWidth;
/// If this is `nil` that is equivalent to `auto`.
@property (strong, nullable, readonly) NSNumber *width;
/// This array needs at least 1 element.
@property (strong, nullable, readonly) NSArray<NSNumber *> *rowSpacing;
/// This array needs at least 1 element.
@property (strong, nullable, readonly) NSArray<NSNumber *> *columnSpacing;
/**
 Follows this rule:
 @code
 attribute rowlines {list {linestyle +}}?
 @endcode
 
 Stores `NSValue` wrapped `MMLpLinestyle` values. Needs at least 1 element.
 */
@property (strong, nullable, readonly) NSArray<NSValue *> *rowLines;
/**
 Follows this rule:
 @code
 attribute columnlines {list {linestyle +}}?
 @endcode
 
 Stores `NSValue` wrapped `MMLpLinestyle` values. Needs at least 1 element.
 */
@property (strong, nullable, readonly) NSArray<NSValue *> *columnLines;
/// Is attribute `frame` in RelaxNG rules. Renamed for clarity.
@property (readonly) MMLpLinestyle frameStyle;
/// This array contains arrays that hold exactly 2`NSNumbers`.
@property (strong, nullable, readonly) NSArray<NSArray<NSNumber *> *> *frameSpacing;
@property (readonly) BOOL equalRows;
@property (readonly) BOOL equalColumns;
@property (readonly) BOOL displayStyle;
@property (readonly) MMLpSide side;
@property (strong, nullable, readonly) NSNumber *minLabelSpacing;

/// Either `MMLpTableRow` or `MMLpLabeledTableRow`.
@property (strong, nullable, readonly) NSArray<__kindof MMLpTableRow *> *tableRowExpression;

@end
