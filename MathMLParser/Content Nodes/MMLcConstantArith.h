//
//  MMLcConstantArith.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLConstantArithType) {
	MMLConstantArithExponE,
	MMLConstantArithImagI,
	MMLConstantArithNaN,
	MMLConstantArithTRUE,
	MMLConstantArithFALSE,
	MMLConstantArithPI,
	MMLConstantArithEulerGAMMA,
	MMLConstantArithINFINITY
};

@interface MMLcConstantArith : MMLContentNode

@property (readonly) MMLConstantArithType type;

- (nullable instancetype)initWithType:(MMLConstantArithType)type;
+ (nullable instancetype)createWithType:(MMLConstantArithType)type;

@end
