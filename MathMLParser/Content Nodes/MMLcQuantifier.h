//
//  MMLcQuantifier.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLQuantifierType) {
	MMLQuantifierForAll,
	MMLQuantifierExists
};

@interface MMLcQuantifier : MMLContentNode

@property (readonly) MMLQuantifierType type;

- (nullable instancetype)initWithType:(MMLQuantifierType)type;
+ (nullable instancetype)createWithType:(MMLQuantifierType)type;

@end
