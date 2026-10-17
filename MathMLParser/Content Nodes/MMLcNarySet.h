//
//  MMLcNarySet.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNarySetType) {
	MMLNarySetUnion,
	MMLNarySetIntersection,
	MMLNarySetCartesianProduct
};

@interface MMLcNarySet : MMLContentNode

@property (readonly) MMLNarySetType type;

- (nullable instancetype)initWithType:(MMLNarySetType)type;
+ (nullable instancetype)createWithType:(MMLNarySetType)type;

@end
