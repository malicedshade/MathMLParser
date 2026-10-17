//
//  MMLcNarySetRelation.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNarySetRelationType) {
	MMLNarySetRelationSubset,
	MMLNarySetRelationProperSubset
};

@interface MMLcNarySetRelation : MMLContentNode

@property (readonly) MMLNarySetRelationType type;

- (nullable instancetype)initWithType:(MMLNarySetRelationType)type;
+ (nullable instancetype)createWithType:(MMLNarySetRelationType)type;

@end
