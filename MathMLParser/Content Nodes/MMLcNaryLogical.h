//
//  MMLcNaryLogical.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

typedef NS_ENUM(NSUInteger, MMLNaryLogicalType) {
	MMLNaryLogicalAND,
	MMLNaryLogicalOR,
	MMLNaryLogicalXOR
};

@interface MMLcNaryLogical : MMLContentNode

@property (readonly) MMLNaryLogicalType type;

- (nullable instancetype)initWithType:(MMLNaryLogicalType)type;
+ (nullable instancetype)createWithType:(MMLNaryLogicalType)type;

@end
