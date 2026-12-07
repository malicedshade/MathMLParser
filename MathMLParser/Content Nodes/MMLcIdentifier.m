//
//  MMLcIdentifier.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcIdentifier.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContent.h"

@interface MMLcIdentifier()

@property (readwrite) NSString *type;
@property (readwrite) id content;

@end

@implementation MMLcIdentifier

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcIdentifier alloc] initWithExpressions:exprs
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
	}
	
	return self;
}

@end
