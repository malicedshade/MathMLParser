//
//  MMLcDeclare.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcDeclare.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcDeclare

- (NSString *)type
{
	return self.explicitAttributes[MMLcTypeAttributeName];
}

- (NSString *)scope
{
	return self.explicitAttributes[MMLScopeAttributeName];
}

- (NSUInteger)nargs
{
	return (NSUInteger)[[self.explicitAttributes[MMLNargsAttributeName] description] longLongValue];
}

- (MMLOccurrence)occurrence
{
	id value = self.explicitAttributes[MMLOccursAttributeName];
	if ([value isEqual:@"infix"])
		return MMLOccurrenceInfix;
	return [value isEqual:@"function-model"] ? MMLOccurrenceFunctionModel : MMLOccurrencePrefix;
}

- (NSArray<MMLContentNode *> *)entries
{
	return self.contents;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return self.contents.count && MMLContentChildrenAreExpressions(self.contents)
		? nil : @"Expected Content expressions.";
}

@end
