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
	self = [super initWithElementName:MMLcIdentifiertifierElementName contents:exprs attributes:attrDict];
	
	if(self)
	{
		[self setContent:self.contents.firstObject];
		[self setType:[self.explicitAttributes objectForKey:MMLcTypeAttributeName]];
	}
	
	return self;
}

@end
