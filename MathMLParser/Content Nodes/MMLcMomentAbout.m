//
//  MMLcMomentAbout.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcMomentAbout.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcMomentAbout

- (MMLNode *)contExp
{
	return self.contents.firstObject;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end
