//
//  MMLpOperator.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpToken.h"

/// Castable to `MMLpIndentAlignment`.
typedef NS_ENUM(NSUInteger, MMLpIndentAlignmentMeta) {
	MMLpIndentAlign = 5
};

@interface MMLpOperator : MMLpToken

@property (readonly) MMLpOperatorForm form;
@property (readonly) BOOL fence;
@property (readonly) BOOL separator;
@property (readonly) NSInteger lspace;
@property (readonly) NSInteger rspace;
@property (readonly) BOOL stretchy;
@property (readonly) BOOL symmetric;
/// If `nil`, this is equal to `infinity`.
@property (strong, nullable, readonly) NSNumber *maxSize;
@property (strong, nullable, readonly) NSNumber *minSize;
@property (readonly) BOOL largeOp;
@property (readonly) BOOL moveableLimits;
@property (readonly) BOOL accent;
@property (readonly) MMLpLinebreak linebreak;
@property (strong, nullable, readonly) NSNumber *lineLeading;
@property (readonly) MMLpLinebreakStyle linebreakStyle;
@property (strong, nullable, readonly) NSString *linebreakMultChar;
@property (readonly) MMLpIndentAlignment indentAlign;
@property (strong, nullable, readonly) NSNumber *indentShift;
@property (strong, nullable, readonly) NSString *indentTarget;
@property (readonly) MMLpIndentAlignmentMeta indentAlignFirst;
/// If `nil`, this is equal to `indentshift`.
@property (strong, nullable, readonly) NSNumber *indentShiftFirst;
@property (readonly) MMLpIndentAlignmentMeta indentAlignLast;
/// If `nil`, this is equal to `indentshift`.
@property (strong, nullable, readonly) NSNumber *indentShiftLast;

/// Resolve the operator's role using its ancestors in root-to-parent order.
/// Use a path where each node occurs only once among its siblings.
- (MMLpOperatorForm)formWithAncestors:(nonnull NSArray<MMLNode *> *)ancestors;

@end

