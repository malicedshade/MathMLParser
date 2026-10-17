//
//  MMLcBinaryLogical.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLBinaryLogicType) {
	MMLBinaryLogicImplies,
	MMLBinaryLogicEquivalent
};

@interface MMLcBinaryLogical : MMLContentNode

@property (readonly) MMLBinaryLogicType type;

- (nullable instancetype)initWithType:(MMLBinaryLogicType)type;
+ (nullable instancetype)createWithType:(MMLBinaryLogicType)type;

@end
