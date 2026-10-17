//
//  MMLcUnaryVec.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLUnaryVecType) {
	MMLUnaryVecDivergence,
	MMLUnaryVecGradient,
	MMLUnaryVecCurl,
	MMLUnaryVecLaplacian
};

@interface MMLcUnaryVec : MMLContentNode

@property (readonly) MMLUnaryVecType type;

- (nullable instancetype)initWithType:(MMLUnaryVecType)type;
+ (nullable instancetype)createWithType:(MMLUnaryVecType)type;

@end
