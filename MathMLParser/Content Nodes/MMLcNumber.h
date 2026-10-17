//
//  MMLcNumber.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcNumber : MMLContentNode <MMLNodeCommonMethods>

@property (strong, nullable, readonly) NSString *type;
@property (readonly) NSUInteger base;
/**
 When strict, the content can only be `NSString`.
 
 Otherwise:
 @code
 cn.content = (text | mglyph | sep | PresentationExpression)*
 @endcode
 So the types will either be `NSString` or `__kindof MMLPresentationNode`.
 */
@property (strong, nullable, readonly) id content;

@end
