//
//  MMLcLambda.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcLambda.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcLambda

- (NSArray<MMLNode *> *)boundVars
{
	return self.boundVariableChildren;
}

- (NSArray<MMLNode *> *)domain
{
	return self.qualifierChildren;
}

- (MMLNode *)expression
{
	return self.argumentChildren.lastObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentSequenceRuleViolation(self.contents, 0, NO, YES, 1);
}

@end
