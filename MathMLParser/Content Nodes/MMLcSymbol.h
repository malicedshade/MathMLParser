//
//  MMLcSymbol.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcSymbol : MMLContentNode <MMLNodeCommonMethods>

// Strict
/// The spec says that this is XML type NCName. It's a special type of string with character limits.
@property (strong, nullable, readonly) NSString *cd;

// Full
@property (strong, nullable, readonly) NSString *type;
/**
 Follow this rule when not strict:
 @code
 csymbol.content = (text | mglyph | PresentationExpression)*
 @endcode
 So it will be represented by an array that contains either `MMLNode`'s or `NSString`.
 
 When strict, this must be an `NSString`, but it's XML type is `NCName`.
 */
@property (strong, nullable, readonly) id symbolName;

@end
