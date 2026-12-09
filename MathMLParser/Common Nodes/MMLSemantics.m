//
//  MMLSemantics.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLSemantics.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLSemantics

- (NSString *)name { return self.explicitAttributes[MMLNameAttributeName]; }
- (NSString *)cd { return self.explicitAttributes[@"cd"]; }
- (NSString *)encoding { return self.explicitAttributes[MMLEncodingAttributeName]; }
- (NSURL *)definitionURL { return [self resolvedURLForAttribute:MMLDefURLAttributeName]; }

- (MMLNode *)primaryExpression { return self.contents.firstObject; }
- (NSArray<MMLNode *> *)content { return @[self.primaryExpression]; }
- (NSArray<MMLAnnotationNode *> *)annotations
{
	return [self.contents subarrayWithRange:NSMakeRange(1, self.contents.count - 1)];
}

+ (instancetype)createWithExpressions:(NSArray *)exprs
						andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [[self alloc] initWithExpressions:exprs
										   andAttributes:attrDict];
}

- (instancetype)initWithExpressions:(NSArray *)exprs
					  andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	if (!exprs.count || !MMLIsMathExpression(exprs.firstObject))
		return nil;
	for (NSUInteger i = 1; i < exprs.count; i++)
	{
		id child = exprs[i];
		if ((![child isKindOfClass:MMLAnnotation.class] && ![child isKindOfClass:MMLAnnotationXML.class]) ||
			![[child namespaceURI] isEqualToString:MMLNamespaceValueString])
			return nil;
	}
	return [super initWithElementName:MMLSemanticsElementName contents:exprs attributes:attrDict];
}

@end
