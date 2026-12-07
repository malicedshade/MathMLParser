//
//  MMLcSetListConstructor.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcSetListConstructor.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcSetListConstructor

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentSequenceRuleViolation(self.contents, 0, NO, YES, 0);
}

@end
