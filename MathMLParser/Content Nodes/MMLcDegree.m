//
//  MMLcDegree.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/26/24.
//

#import "MMLcDegree.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcDegree

- (MMLNode *)contExp
{
	return self.contents.firstObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end
