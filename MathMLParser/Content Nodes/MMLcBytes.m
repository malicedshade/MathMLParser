//
//  MMLcBytes.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcBytes.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcBytes

- (NSString *) base64Text
{
	return [self.contents componentsJoinedByString:@""];
}

- (NSData *) data
{
	NSCharacterSet *whitespace = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"];
	NSString *encoded = [[self.base64Text componentsSeparatedByCharactersInSet:whitespace] componentsJoinedByString:@""];

	return [[NSData alloc] initWithBase64EncodedString:encoded options:0];
}

- (instancetype) initWithBase64Text:(NSString *)text andAttributes:(NSDictionary<NSString *,id> *)attributes
{
	return [self initWithExpressions:@[text] andAttributes:attributes];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentChildrenAreText(self.contents) && self.data ? nil : @"cbytes requires valid Base64 text.";
}

@end
