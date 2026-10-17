//
//  MMLcLambda.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 @code
 lambda = element lambda { CommonAtt, DefEncAtt, BvarQ, DomainQ, ContExp}
 BvarQ = bvar*
 bvar = element bvar {CommonAtt, (ci | semantics-ci)}
 DomainQ = (domainofapplication|condition|interval|(lowlimit,uplimit?))*
 @endcode
 
 If a lambda construct does not contain bound variables, then the lambda construct is superfluous and may be removed, unless it also contains a domainofapplication construct. In that case, if the last child of the lambda construct is itself a function, then the domainofapplication restricts its existing functional arguments, as in this example, which is a variant representation for the function above.
 
 I think the best way to build these is while parsing, once you hit an element that can't be within the rule we switch.
 */
@interface MMLcLambda : MMLContentNode

@property (strong, nullable, readonly) NSArray<__kindof MMLContentNode *> *boundVars;
@property (strong, nullable, readonly) NSArray<__kindof MMLContentNode *> *domain;
@property (strong, nullable, readonly) __kindof MMLContentNode *expression;

@end

