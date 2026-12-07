//
//  MMLpStack.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStyle.h"

@interface MMLpStack : MMLPresentationNode

/// Is either an `NSString` or an `NSValue` holding `MMLpVerticalAlign`.
@property (strong, nullable, readonly) id align;
@property (readonly) MMLpGroupAlignment stackAlign;
@property (readonly) MMLpAlign charAlign;
/// Is either an `NSNumber` or an `NSValue` holding `MMLpCharSpacing`.
@property (strong, nullable, readonly) __kindof NSValue *charSpacing;

/**
 Follows the rules:
 @code
 mstack = element mstack {mstack.attributes, MstackExpression*}
 MstackExpression = MathExpression|mscarries|msline|msrow|msgroup
 @endcode
 */
@property (strong, nullable, readonly) NSArray *stackExpression;

@end
