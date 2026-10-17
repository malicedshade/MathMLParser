//
//  MMLcBinarySet.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLBinarySetType) {
	MMLBinarySetIn,
	MMLBinarySetNotIn,
	MMLBinarySetNotSubset,
	MMLBinarySetNotProperSubset,
	MMLBinarySetDifference
};

@interface MMLcBinarySet : MMLContentNode

@property (readonly) MMLBinarySetType type;

- (nullable instancetype)initWithType:(MMLBinarySetType)type;
+ (nullable instancetype)createWithType:(MMLBinarySetType)type;

@end
