//
//  MMLcNaryArith.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

typedef NS_ENUM(NSUInteger, MMLNaryArithType) {
	MMLNaryArithPlus,
	MMLNaryArithTimes,
	MMLNaryArithGCD,
	MMLNaryArithLCM
};

@interface MMLcNaryArith : MMLContentNode

@property (readonly) MMLNaryArithType type;

- (nullable instancetype)initWithType:(MMLNaryArithType)type;
+ (nullable instancetype)createWithType:(MMLNaryArithType)type;
- (nullable instancetype)initWithType:(MMLNaryArithType)type
					   andAttributes:(nonnull NSDictionary<NSString *, id> *)attributes;

@end
