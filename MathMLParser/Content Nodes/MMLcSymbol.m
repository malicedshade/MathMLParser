//
//  MMLcSymbol.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcSymbol.h"
#import "MMLContentNode+Internal.h"

static BOOL MMLIsNCName(id value)
{
	NSString *nameStart = @"_A-Za-z\\x{C0}-\\x{D6}\\x{D8}-\\x{F6}\\x{F8}-\\x{2FF}"
		@"\\x{370}-\\x{37D}\\x{37F}-\\x{1FFF}\\x{200C}-\\x{200D}\\x{2070}-\\x{218F}"
		@"\\x{2C00}-\\x{2FEF}\\x{3001}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFFD}\\x{10000}-\\x{EFFFF}";
	NSString *nameCharacters = @"0-9.\\-\\x{B7}\\x{0300}-\\x{036F}\\x{203F}-\\x{2040}";
	return [value isKindOfClass:NSString.class] &&
		MMLContentTextMatchesPattern(value, [NSString stringWithFormat:@"\\A[%@][%@%@]*\\z", nameStart, nameStart, nameCharacters]);
}

@implementation MMLcSymbol

- (NSString *)type
{
	return self.explicitAttributes[MMLcTypeAttributeName];
}

- (NSString *)cd
{
	return self.explicitAttributes[@"cd"] ?: self.explicitAttributes[MMLcdGroupAttributeName];
}

- (id)symbolName
{
	// NOTE: A single item keeps its original type. Compound tokens expose every item.
	return self.contents.count > 1 ? self.contents : self.contents.firstObject;
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[@"cd"];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	id dictionary = self.explicitAttributes[@"cd"];
	if (mode == MMLParsingModeStrict)
	{
		if (!MMLContentChildrenAreText(self.contents))
			return @"A Strict Content token accepts text only.";

		NSString *text = MMLContentTrimXMLWhitespace([self.contents componentsJoinedByString:@""]);
		if (!MMLIsNCName(dictionary) || !MMLIsNCName(text))
			return @"Strict csymbol requires a cd and a symbol name, both XML NCNames.";
		return nil;
	}

	BOOL hasContent = NO;
	BOOL hasPresentationOrText = NO;
	for (id item in self.contents)
	{
		if ([item isKindOfClass:NSString.class])
			hasPresentationOrText |= MMLContentTrimXMLWhitespace(item).length > 0;
		else if (MMLIsPresentationTokenChild(item))
			hasPresentationOrText = YES;
		else if (MMLIsContentExpression(item))
			hasContent = YES;
		else
			return @"csymbol accepts text with Presentation markup or complete Content expressions.";
	}
	if (hasContent && hasPresentationOrText)
		return @"csymbol cannot combine Content expressions with text or Presentation markup.";
	if (dictionary && !MMLIsNCName(dictionary))
		return @"csymbol cd must be an XML NCName when supplied.";
	return nil;
}

@end
