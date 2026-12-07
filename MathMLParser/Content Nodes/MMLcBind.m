//
//  MMLcBind.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBind.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcBind

- (NSArray<MMLNode *> *)expressions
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


- (MMLNode *)body
{
	return self.arguments.lastObject;
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	if (!MMLIsContentExpression(self.contents.firstObject))
		return @"The first child must be a Content operator expression.";

	BOOL strict = mode == MMLParsingModeStrict;
	return MMLContentSequenceRuleViolation(self.contents, 1, strict, NO, strict ? 1 : 0);
}

@end
