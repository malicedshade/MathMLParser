//
//  MMLcUnaryArith.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLUnaryArithType) {
	MMLUnaryArithFactorial,
	MMLUnaryArithAbs,
	MMLUnaryArithConjugate,
	MMLUnaryArithArg,
	MMLUnaryArithReal,
	MMLUnaryArithImaginary,
	MMLUnaryArithFloor,
	MMLUnaryArithCeiling,
	MMLUnaryArithExp
};

@interface MMLcUnaryArith : MMLContentNode

@property (readonly) MMLUnaryArithType type;

- (nullable instancetype)initWithType:(MMLUnaryArithType)type;
+ (nullable instancetype)createWithType:(MMLUnaryArithType)type;

@end
