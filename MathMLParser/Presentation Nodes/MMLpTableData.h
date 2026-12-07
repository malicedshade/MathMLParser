//
//  MMLpTableData.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLPresentationNode.h"

@interface MMLpTableData : MMLPresentationNode

@property (readonly) NSUInteger rowSpan;
@property (readonly) NSUInteger columnSpan;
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

@property (strong, nullable, readonly) NSArray<MMLNode *> *impliedMrow;

@end
