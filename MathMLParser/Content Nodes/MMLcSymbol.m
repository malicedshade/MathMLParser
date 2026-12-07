//
//  MMLcSymbol.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcSymbol.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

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
	self = [super initWithElementName:MMLcSymbolElementName contents:exprs attributes:attrDict];
	
	if(self)
	{
		[self setCd:[self.explicitAttributes objectForKey:MMLcdGroupAttributeName]];
		[self setType:[self.explicitAttributes objectForKey:MMLcTypeAttributeName]];
		[self setSymbolName:self.contents.firstObject];
	}
	
	return self;
}

@end
