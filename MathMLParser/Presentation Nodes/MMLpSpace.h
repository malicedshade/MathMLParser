//
//  MMLpSpace.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpOperator.h"

@interface MMLpSpace : MMLpToken

@property (strong, nullable, readonly) NSNumber *width;
@property (strong, nullable, readonly) NSNumber *height;
@property (strong, nullable, readonly) NSNumber *depth;
@property (readonly) MMLpLinebreak linebreak;
@property (readonly) MMLpIndentAlignment indentAlign;
@property (strong, nullable, readonly) NSNumber *indentShift;
@property (strong, nullable, readonly) NSString *indentTarget;
@property (readonly) MMLpIndentAlignmentMeta indentAlignFirst;
/// If `nil`, this is equal to `indentshift`.
@property (strong, nullable, readonly) NSNumber *indentShiftFirst;
@property (readonly) MMLpIndentAlignmentMeta indentAlignLast;
/// If `nil`, this is equal to `indentshift`.
@property (strong, nullable, readonly) NSNumber *indentShiftLast;

@end

