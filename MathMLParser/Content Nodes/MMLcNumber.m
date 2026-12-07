//
//  MMLcNumber.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcNumber.h"
#import "MMLNode+Internal.h"

@interface MMLcNumber()

@property (readwrite) NSString *type;
@property (readwrite) NSUInteger base;
@property (readwrite) id content;

@end

@implementation MMLcNumber

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcNumber alloc] initWithExpressions:exprs
									 andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{ 
	self = [super initWithCommonAttributes:attrDict];
	
	if(self)
	{
		[self setContent:exprs.firstObject];
		[self setType:[attrDict objectForKey:MMLcTypeAttributeName]];
		[self setBase:[[attrDict objectForKey:MMLBaseAttributeName] unsignedIntegerValue]];
	}
	
	return self;
}

@end
