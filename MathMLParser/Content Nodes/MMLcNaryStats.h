//
//  MMLcNaryStats.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNaryStatsType) {
	MMLNaryStatsMean,
	MMLNaryStatsStdDev,
	MMLNaryStatsVariance,
	MMLNaryStatsMedian,
	MMLNaryStatsMode
};

@interface MMLcNaryStats : MMLContentNode

@property (readonly) MMLNaryStatsType type;

- (nullable instancetype)initWithType:(MMLNaryStatsType)type;
+ (nullable instancetype)createWithType:(MMLNaryStatsType)type;

@end
