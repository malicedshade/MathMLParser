//
//  MMLAnnotationXML.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLAnnotationXML.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLAnnotationXML

- (NSArray<MMLNode *> *)model { return self.contents; }

+ (instancetype)createWithExpressions:(NSArray *)exprs andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [[self alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (instancetype)initWithExpressions:(NSArray *)exprs andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	for (id child in exprs)
		if (![child isKindOfClass:MMLForeignXMLNode.class] && !MMLIsMathExpression(child))
			return nil;
	return [super initWithElementName:MMLAnnotationXMLElementName contents:exprs attributes:attrDict];
}

@end
