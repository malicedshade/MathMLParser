//
//  MMLcNaryMinMax.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNaryMinMaxType) {
	MMLNaryMin,
	MMLNaryMax
};

@interface MMLcNaryMinMax : MMLContentNode

@property (readonly) MMLNaryMinMaxType type;

- (nullable instancetype)initWithType:(MMLNaryMinMaxType)type;
+ (nullable instancetype)createWithType:(MMLNaryMinMaxType)type;

@end
