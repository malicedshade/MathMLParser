//
//  MMLcApply.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcApply.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"
#import "MMLSemantics.h"

@implementation MMLcApply

- (NSArray<MMLNode *> *)operands
{
	return self.contents;
}

+ (nullable instancetype)createWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
								 andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcApply alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (nullable instancetype)initWithExpressions:(nonnull NSArray<__kindof MMLNode *> *)exprs 
							   andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	MMLNode *operatorNode = exprs.firstObject;
	if ((![operatorNode isKindOfClass:MMLContentNode.class] &&
		 ![operatorNode isKindOfClass:MMLSemantics.class]) ||
		!MMLContentsAreMathExpressions(@[operatorNode]))
		return nil;

	for (id item in exprs)
	{
		if (![item isKindOfClass:MMLContentNode.class] && ![item isKindOfClass:MMLSemantics.class])
			return nil;
	}

	return [super initWithElementName:MMLcApplyElementName contents:exprs attributes:attrDict];
}

@end
