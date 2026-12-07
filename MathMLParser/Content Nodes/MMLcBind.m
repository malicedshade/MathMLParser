//
//  MMLcBind.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBind.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

@implementation MMLcBind

- (NSArray<MMLNode *> *)expressions
{
	return self.contents;
}

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcBind alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [super initWithElementName:MMLcBindElementName contents:exprs attributes:attrDict];
}

@end
