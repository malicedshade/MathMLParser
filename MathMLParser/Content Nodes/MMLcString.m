//
//  MMLcString.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcString.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcString

- (NSString *)text
{
	return [self.contents componentsJoinedByString:@""];
}

+ (instancetype)createWithString:(NSString *)str
{
	return [[self alloc] initWithString:str];
}

- (instancetype)initWithString:(NSString *)str
{
	return [self initWithExpressions:@[str] andAttributes:@{}];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentChildrenAreText(self.contents) ? nil : @"cs accepts text only.";
}

@end
