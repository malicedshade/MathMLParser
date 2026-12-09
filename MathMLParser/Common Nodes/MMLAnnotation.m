//
//  MMLAnnotation.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLAnnotation.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLAnnotation

// FIXME: Make work.
// NOTE: Text annotations keep their character data in the shared ordered contents.
- (NSString *)text
{
	return [self.contents componentsJoinedByString:@""];
}

+ (instancetype)createWithText:(NSString *)text andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [[self alloc] initWithText:text andAttributes:attrDict];
}

- (instancetype)initWithText:(NSString *)text andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return text ? [self initWithExpressions:text.length ? @[text] : @[] andAttributes:attrDict] : nil;
}

+ (instancetype)createWithExpressions:(NSArray *)exprs andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [[self alloc] initWithExpressions:exprs andAttributes:attrDict];
}

- (instancetype)initWithExpressions:(NSArray *)exprs andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	for (id entry in exprs)
		if (![entry isKindOfClass:NSString.class])
			return nil;
	return [super initWithElementName:MMLAnnotationElementName contents:exprs attributes:attrDict];
}

@end
