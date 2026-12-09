//
//  MMLcSymbol.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcSymbol.h"
#import "MMLContentNode+Internal.h"

#import "MMLNode+Internal.h"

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
	if ([dictionary isKindOfClass:NSString.class])
		dictionary = MMLTrimXMLWhitespace(dictionary);
	if (mode == MMLParsingModeStrict)
	{
		if (!MMLContentChildrenAreText(self.contents))
			return @"A Strict Content token accepts text only.";

		NSString *text = MMLTrimXMLWhitespace([self.contents componentsJoinedByString:@""]);
		if (!MMLIsXMLNCName(dictionary) || !MMLIsXMLNCName(text))
			return @"Strict csymbol requires a cd and a symbol name, both XML NCNames.";
		return nil;
	}

	BOOL hasContent = NO;
	BOOL hasPresentationOrText = NO;
	for (id item in self.contents)
	{
		if ([item isKindOfClass:NSString.class])
			hasPresentationOrText |= MMLTrimXMLWhitespace(item).length > 0;
		else if (MMLIsPresentationTokenChild(item))
			hasPresentationOrText = YES;
		else if (MMLIsContentExpression(item))
			hasContent = YES;
		else
			return @"csymbol accepts text with Presentation markup or complete Content expressions.";
	}
	if (hasContent && hasPresentationOrText)
		return @"csymbol cannot combine Content expressions with text or Presentation markup.";
	if (dictionary && !MMLIsXMLNCName(dictionary))
		return @"csymbol cd must be an XML NCName when supplied.";
	return nil;
}

@end
