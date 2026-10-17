//
//  MMLcBinaryLinearAlgebra.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLBinaryLinAlgType) {
	MMLBinaryLinAlgVectorProduct,
	MMLBinaryLinAlgScalarProduct,
	MMLBinaryLinAlgOuterProduct
};

@interface MMLcBinaryLinearAlgebra : MMLContentNode

@property (readonly) MMLBinaryLinAlgType type;

- (nullable instancetype)initWithType:(MMLBinaryLinAlgType)type;
+ (nullable instancetype)createWithType:(MMLBinaryLinAlgType)type;

@end
