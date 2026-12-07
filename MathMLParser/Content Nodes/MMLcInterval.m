//
//  MMLcInterval.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcInterval.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcInterval

- (MMLNode *)lower
{
	return self.contents[0];
}

- (MMLNode *)upper
{
	return self.contents[1];
}

- (MMLIntervalType)closure
{
	id closure = self.explicitAttributes[MMLClosureAttributeName];
	NSArray *values = @[@"open", @"closed", @"open-closed", @"closed-open"];
	NSUInteger index = closure ? [values indexOfObject:closure] : NSNotFound;
	return index == NSNotFound ? MMLIntervalTypeClosed : (MMLIntervalType)index;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 2);
}

@end
