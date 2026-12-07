//
//  MMLcApply.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcApply.h"
#import "MMLNode+Internal.h"

@interface MMLcApply()

@property (readwrite) NSArray<__kindof MMLNode *> *operands;

@end

@implementation MMLcApply

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcApply alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	self = [super initWithCommonAttributes:attrDict];
	
	if(self)
	{
		[self setOperands:exprs];
	}
	
	return self;
}

@end
