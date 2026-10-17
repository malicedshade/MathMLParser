//
//  MMLcNaryRelation.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNaryRelationType) {
	MMLNaryRelationTypeEquals,
	MMLNaryRelationTypeGreaterThan,
	MMLNaryRelationTypeLessThan,
	MMLNaryRelationTypeGreaterEquals,
	MMLNaryRelationTypeLessEquals
};

@interface MMLcNaryRelation : MMLContentNode

@property (readonly) MMLNaryRelationType type;

- (nullable instancetype)initWithType:(MMLNaryRelationType)type;
+ (nullable instancetype)createWithType:(MMLNaryRelationType)type;

@end
