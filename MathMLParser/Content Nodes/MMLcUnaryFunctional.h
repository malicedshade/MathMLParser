//
//  MMLcUnaryFunctional.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLUnaryFunctionalType) {
	MMLUnaryFunctionalInverse,
	MMLUnaryFunctionalIdentity,
	MMLUnaryFunctionalDomain,
	MMLUnaryFunctionalCodomain,
	MMLUnaryFunctionalImage,
	MMLUnaryFunctionalLn,
	MMLUnaryFunctionalLog,
	MMLUnaryFunctionalMoment
};

/**
 This is an abstract class mean to represent the rule:
 @code
 unary-functional.class = inverse | ident | domain | codomain | image | ln | log | moment
 @endcode
 */
@interface MMLcUnaryFunctional : MMLContentNode

@property (readonly) MMLUnaryFunctionalType type;

- (nullable instancetype)initWithType:(MMLUnaryFunctionalType)type;
+ (nullable instancetype)createWithType:(MMLUnaryFunctionalType)type;

@end
