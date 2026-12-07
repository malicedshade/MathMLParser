//
//  MMLcBind.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBind.h"
#import "MMLNode+Internal.h"

@interface MMLcBind()

@property (readwrite) NSArray<__kindof MMLNode *> *expressions;

@end

@implementation MMLcBind

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcBind alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	self = [super initWithCommonAttributes:attrDict];
	
	if(self)
	{
		[self setExpressions:exprs];
	}
	
	return self;
}

@end
