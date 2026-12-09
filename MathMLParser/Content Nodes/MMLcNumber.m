//
//  MMLcNumber.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcNumber.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

static BOOL MMLHasNumericDigits(NSString *text, NSUInteger radix, BOOL allowPoint)
{
	if (radix > 36)
		return text.length > 0;

	BOOL digitSeen = NO;
	for (NSUInteger index = 0; index < text.length; index++)
	{
		unichar character = [text characterAtIndex:index];
		if (index == 0 && (character == '+' || character == '-'))
			continue;
		if (character == '.' && allowPoint)
		{
			allowPoint = NO;
			continue;
		}
		NSUInteger digit = NSNotFound;
		if (character >= '0' && character <= '9')
			digit = character - '0';
		else if (character >= 'a' && character <= 'z')
			digit = character - 'a' + 10;
		else if (character >= 'A' && character <= 'Z')
			digit = character - 'A' + 10;
		if (digit >= radix)
			return NO;
		digitSeen = YES;
	}
	return digitSeen;
}

@implementation MMLcNumber

- (NSString *)type
{
	return self.explicitAttributes[MMLcTypeAttributeName] ?: @"real";
}

- (id)content
{
	// NOTE: A single item keeps its original type. Compound tokens expose every item.
	return self.contents.count > 1 ? self.contents : self.contents.firstObject;
}

- (NSUInteger)base
{
	id base = self.explicitAttributes[MMLBaseAttributeName];
	return base ? (NSUInteger)[[base description] longLongValue] : 10;
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[MMLcTypeAttributeName];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	BOOL strict = mode == MMLParsingModeStrict;
	NSString *type = self.explicitAttributes[MMLcTypeAttributeName];
	if ([type isKindOfClass:NSString.class])
		type = MMLTrimXMLWhitespace(type);
	NSArray *strictTypes = @[@"integer", @"real", @"double", @"hexdouble"];
	if (strict && (!type || ![strictTypes containsObject:type]))
		return @"Strict cn requires type integer, real, double, or hexdouble.";

	type = type ?: @"real";
	id base = self.explicitAttributes[MMLBaseAttributeName];
	NSString *baseText = base ? MMLTrimXMLWhitespace([base description]) : @"10";
	long long baseValue = baseText.longLongValue;
	if (baseValue < 2 || !MMLContentTextMatchesPattern(baseText, @"\\A\\+?[0-9]+\\z"))
		return @"cn base must be an integer of at least two.";
	NSUInteger radix = (NSUInteger)baseValue;

	NSMutableArray<NSString *> *parts = [NSMutableArray new];
	NSMutableString *text = [NSMutableString new];
	BOOL hasPresentation = NO;
	for (id item in self.contents)
	{
		if ([item isKindOfClass:NSString.class])
			[text appendString:item];
		else if (!strict && MMLContentChildHasName(item, @"sep"))
		{
			[parts addObject:MMLTrimXMLWhitespace(text)];
			[text setString:@""];
		}
		else if (!strict && MMLIsPresentationTokenChild(item))
			hasPresentation = YES;
		else
			return strict ? @"Strict cn accepts text only." : @"cn accepts text, sep, or Presentation expressions.";
	}
	[parts addObject:MMLTrimXMLWhitespace(text)];

	BOOL pair = [@[@"rational", @"e-notation", @"complex-cartesian", @"complex-polar"] containsObject:type];
	if (pair && parts.count != 2)
		return @"This cn type requires two components separated by one sep.";
	if (!pair && [strictTypes containsObject:type] && parts.count != 1)
		return @"This cn type requires a single component.";

	if (hasPresentation)
		return nil;
	NSString *first = parts.firstObject;
	NSString *second = parts.lastObject;
	BOOL valid = YES;
	if ([type isEqual:@"integer"])
		valid = MMLHasNumericDigits(first, radix, NO);
	else if ([type isEqual:@"real"])
		valid = MMLHasNumericDigits(first, radix, YES);
	else if ([type isEqual:@"double"])
		valid = MMLContentTextMatchesPattern(first, @"\\A(?:[+-]?(?:[0-9]+(?:\\.[0-9]*)?|\\.[0-9]+)(?:[eE][+-]?[0-9]+)?|INF|-INF|NaN)\\z");
	else if ([type isEqual:@"hexdouble"])
		valid = MMLContentTextMatchesPattern(first, @"\\A[0-9A-Fa-f]{16}\\z");
	else if ([type isEqual:@"rational"])
		valid = MMLHasNumericDigits(first, radix, NO) && MMLHasNumericDigits(second, radix, NO);
	else if ([type isEqual:@"e-notation"])
		valid = MMLHasNumericDigits(first, 10, YES) && MMLHasNumericDigits(second, 10, NO);
	else if (pair)
		valid = MMLHasNumericDigits(first, 10, YES) && MMLHasNumericDigits(second, 10, YES);
	return valid ? nil : @"The cn text does not match its numeric type and base.";
}

@end
