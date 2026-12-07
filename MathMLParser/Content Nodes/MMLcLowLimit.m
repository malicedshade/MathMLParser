//
//  MMLcLowLimit.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcLowLimit.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcLowLimit

- (MMLNode *)contExp
{
	return self.contents.firstObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end
