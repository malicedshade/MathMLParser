//
//  MMLpStackCarry.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStyle.h"

@interface MMLpStackCarry : MMLPresentationNode

@property (readonly) MMLpCardinalDirection location;
/**
 Follows the rule:
 @code
 attribute crossout {list {("none" | "updiagonalstrike" | "downdiagonalstrike" | "verticalstrike" | "horizontalstrike")*}}?
 @endcode
 The array stores `NSValue`'s holding `MMLpCrossout`.
 */
@property (strong, nullable, readonly) NSArray<NSValue *> *crossout;

/**
 Follows the rule:
 @code
 mscarry = element mscarry {mscarry.attributes, MsrowExpression*}
 @endcode
 */
@property (strong, nullable, readonly) NSArray *expressions;

@end
