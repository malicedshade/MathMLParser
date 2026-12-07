//
//  MMLcDomApp.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcDomApp.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcDomApp

- (MMLNode *)contExp
{
	return self.contents.firstObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end
