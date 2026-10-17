//
//  MMLcIdentifier.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcIdentifier : MMLContentNode <MMLNodeCommonMethods>

/**
 This will either be a fixed string from `MML3NodeNamesContentStrict.h` when strict, or will be
 anything if not strict.
 */
@property (strong, nullable, readonly) NSString *type;
/**
 When strict, the content can only be `NSString`.
 
 Otherwise:
 @code
 ci.content = (text | mglyph | PresentationExpression)*
 @endcode
 So `NSString` or `__kindof MMLPresentationNode`.
 */
@property (strong, nullable, readonly) id content;

@end
