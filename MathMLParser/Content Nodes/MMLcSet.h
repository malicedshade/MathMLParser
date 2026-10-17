//
//  MMLcSet.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcSetListConstructor.h"
#import "MMLcBindVar.h"

@interface MMLcSet : MMLcSetListConstructor

@property (strong, nullable, readonly) NSString *type;

/// Actual content.
@property (strong, nullable, readonly) NSArray<__kindof MMLContentNode *> *expressions;
@property (strong, nullable, readonly) NSArray<__kindof MMLcBindVar *> *bounds;
/**
 @code
 DomainQ = (domainofapplication|condition|interval|(lowlimit,uplimit?))*
 @endcode
 */
@property (strong, nullable, readonly) NSArray *domains;

@end
