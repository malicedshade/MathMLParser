//
//  MMLcUnaryLinearAlgebra.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLUnaryLinAlgType) {
	MMLUnaryLinAlgDeterminant,
	MMLUnaryLinAlgTranspose
};

@interface MMLcUnaryLinearAlgebra : MMLContentNode

@property (readonly) MMLUnaryLinAlgType type;

- (nullable instancetype)initWithType:(MMLUnaryLinAlgType)type;
+ (nullable instancetype)createWithType:(MMLUnaryLinAlgType)type;

@end
