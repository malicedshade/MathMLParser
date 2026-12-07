//
//  MMLcApply.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcApply : MMLContentNode <MMLNodeCommonMethods>
/**
 Follows the rule:
 @code
 apply.content = ContExp+ | (ContExp, BvarQ, Qualifier*, ContExp*)
 @endcode
 
 When in strict mode, it's just `ContExp+`.
 
 The first element is considered the "operator", while the following elements are considered the operands.
 */
@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *operands;

@property (strong, readonly, nonnull) MMLNode *operatorExpression;
@property (strong, readonly, nonnull) NSArray<MMLNode *> *boundVariables;
@property (strong, readonly, nonnull) NSArray<MMLNode *> *qualifiers;
@property (strong, readonly, nonnull) NSArray<MMLNode *> *arguments;

@end
