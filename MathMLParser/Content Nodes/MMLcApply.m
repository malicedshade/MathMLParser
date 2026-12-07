//
//  MMLcApply.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcApply.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcApply

- (NSArray<MMLNode *> *)operands
{
	return self.contents;
}

- (MMLNode *)operatorExpression
{
	return self.contents.firstObject;
}

- (NSArray<MMLNode *> *)boundVariables
{
	return self.boundVariableChildren;
}

- (NSArray<MMLNode *> *)qualifiers
{
	return self.qualifierChildren;
}

- (NSArray<MMLNode *> *)arguments
{
	return self.argumentChildren;
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	if (!MMLIsContentExpression(self.contents.firstObject))
		return @"The first child must be a Content operator expression.";

	if (mode == MMLParsingModeStrict)
		return MMLContentChildrenAreExpressions(self.contents)
			? nil : @"Strict apply accepts an operator followed by Content arguments.";
	return MMLContentSequenceRuleViolation(self.contents, 1, NO, NO, 0);
}

@end
