//
//  MMLcBind.h
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLContentNode.h"

@interface MMLcBind : MMLContentNode <MMLNodeCommonMethods>

/**
 Follows the following rule when strict:
 @code
 bind.content = ContExp, bvar*, ContExp
 @endcode
 
 Otherwise:
 @code
 bind.content = ContExp+ | (ContExp, BvarQ, Qualifier*, ContExp*)
 @endcode
 */
@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *expressions;

@end

