//
//  MMLcConstantSet.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLConstantSetType) {
	MMLConstantSetIntegers,
	MMLConstantSetReals,
	MMLConstantSetRationals,
	MMLConstantSetNaturalNumbers,
	MMLConstantSetComplexes,
	MMLConstantSetPrimes,
	MMLConstantSetEmptySet
};

@interface MMLcConstantSet : MMLContentNode

@property (readonly) MMLConstantSetType type;

- (nullable instancetype)initWithType:(MMLConstantSetType)type;
+ (nullable instancetype)createWithType:(MMLConstantSetType)type;

@end
