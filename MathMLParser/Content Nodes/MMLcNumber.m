//
//  MMLcNumber.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcNumber.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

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
	self = [super initWithElementName:MMLcNumberberElementName contents:exprs attributes:attrDict];
	
	if(self)
	{
		[self setContent:self.contents.firstObject];
		[self setType:[self.explicitAttributes objectForKey:MMLcTypeAttributeName]];
		[self setBase:[[self.explicitAttributes objectForKey:MMLBaseAttributeName] unsignedIntegerValue]];
	}
	
	return self;
}

@end
