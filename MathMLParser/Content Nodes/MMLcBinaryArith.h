//
//  MMLcBinaryArith.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLBinaryArithType) {
	MMLBinaryArithQuotient,
	MMLBinaryArithDivide,
	MMLBinaryArithMinus,
	MMLBinaryArithPower,
	MMLBinaryArithRem,
	MMLBinaryArithRoot
};

/**
 This is an abstract class mean to represent the rule:
 @code
 binary-arith.class = quotient | divide | minus | power | rem | root
 @endcode
 */
@interface MMLcBinaryArith : MMLContentNode

@property (readonly) MMLBinaryArithType type;

- (nullable instancetype)initWithType:(MMLBinaryArithType)type;
+ (nullable instancetype)createWithType:(MMLBinaryArithType)type;

@end
