//
//  MMLcBindVar.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBindVar.h"
#import "MMLSemantics.h"
#import "MMLContentNode+Internal.h"

#import "MMLcIdentifier.h"

static BOOL MMLIsIdentifierExpression(id item)
{
	if ([item isKindOfClass:MMLSemantics.class])
		return MMLIsIdentifierExpression([item contents].firstObject);
	return MMLContentChildHasName(item, @"ci") && MMLIsContentExpression(item);
}

@implementation MMLcBindVar

- (id)identifier
{
	for (MMLNode *child in self.contents)
	{
		if (![child isKindOfClass:MMLcDegree.class])
			return child;
	}
	return nil;
}

- (MMLcDegree *)degree
{
	for (MMLNode *child in self.contents)
	{
		if ([child isKindOfClass:MMLcDegree.class])
			return (MMLcDegree *)child;
	}
	return nil;
}

+ (instancetype)createWithIdentifier:(id)iden
							 degree:(MMLcDegree *)degree
					  andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	return [[self alloc] initWithIdentifier:iden degree:degree andAttributes:attrDict];
}

- (instancetype)initWithIdentifier:(id)iden
							degree:(MMLcDegree *)degree
					 andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	if (!iden || (degree && ![degree isKindOfClass:MMLcDegree.class]))
		return nil;
	return [self initWithExpressions:degree ? @[iden, degree] : @[iden] andAttributes:attrDict];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	NSArray *contents = self.contents;
	if (mode == MMLParsingModeStrict)
		return contents.count == 1 && MMLIsIdentifierExpression(contents.firstObject)
			? nil : @"Strict bvar requires exactly one identifier.";

	NSUInteger identifiers = 0;
	NSUInteger degrees = 0;
	for (id child in contents)
	{
		if (MMLIsIdentifierExpression(child))
			identifiers++;
		else if (MMLContentChildHasName(child, @"degree"))
			degrees++;
		else
			return @"bvar accepts an identifier and an optional degree.";
	}
	return identifiers == 1 && degrees <= 1 ? nil : @"bvar requires an identifier and at most one degree.";
}

@end
