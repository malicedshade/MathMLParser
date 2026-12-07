//
//  MMLcSymbol.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcSymbol.h"
#import "MMLNode+Internal.h"

@interface MMLcSymbol()

@property (readwrite) NSString *cd;
@property (readwrite) NSString *type;
@property (readwrite) id symbolName;

@end

@implementation MMLcSymbol

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcSymbol alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	self = [super initWithCommonAttributes:attrDict];
	
	if(self)
	{
		[self setCd:[attrDict objectForKey:MMLcdGroupAttributeName]];
		[self setType:[attrDict objectForKey:MMLcTypeAttributeName]];
		[self setSymbolName:exprs.firstObject];
	}
	
	return self;
}

@end
