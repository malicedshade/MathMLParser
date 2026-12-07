//
//  MMLcOtherwise.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcOtherwise.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcOtherwise

- (MMLNode *)expression
{
	return self.contents.firstObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end
