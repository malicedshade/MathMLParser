//
//  MMLpStackCarries.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStackCarry.h"

/**
 The mscarries element is used for various annotations such as carries, borrows, and crossouts that occur in elementary math. The children are associated with elements in the following row of the mstack.
 
 @warning It is an error for mscarries to be the last element of an mstack or mlongdiv element.
 */
@interface MMLpStackCarries : MMLPresentationNode

@property (readonly) NSInteger position;
@property (readonly) MMLpCardinalDirection location;
/**
 Follows the rule:
 @code
 attribute crossout {list {("none" | "updiagonalstrike" | "downdiagonalstrike" | "verticalstrike" | "horizontalstrike")*}}?
 @endcode
 The array stores `NSValue`'s holding `MMLpCrossout`.
 */
@property (strong, nullable, readonly) NSArray<NSValue *> *crossout;
@property (strong, nullable, readonly) NSNumber *scriptSizeMultiplier;

/**
 Follows the rule:
 @code
 mscarries = element mscarries {mscarries.attributes, (MsrowExpression|mscarry)*}
 @endcode
 */
@property (strong, nullable, readonly) NSArray *children;

@end
