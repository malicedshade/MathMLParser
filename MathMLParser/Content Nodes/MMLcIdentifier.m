//
//  MMLcIdentifier.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcIdentifier.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcIdentifier

- (NSString *)type
{
	return self.explicitAttributes[MMLcTypeAttributeName];
}

- (id)content
{
	// NOTE: A single item keeps its original type. Compound tokens expose every item.
	return self.contents.count > 1 ? self.contents : self.contents.firstObject;
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[MMLcTypeAttributeName];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	if (mode == MMLParsingModeStrict)
	{
		if (!MMLContentChildrenAreText(self.contents))
			return @"A Strict Content token accepts text only.";

		id type = self.explicitAttributes[MMLcTypeAttributeName];
		if ([type isKindOfClass:NSString.class])
			type = MMLTrimXMLWhitespace(type);
		if (type && ![@[@"integer", @"rational", @"real", @"complex", @"complex-polar",
			@"complex-cartesian", @"constant", @"function", @"vector", @"list", @"set", @"matrix"] containsObject:type])
			return @"The ci type is outside the Strict Content vocabulary.";
		return nil;
	}

	for (id item in self.contents)
	{
		if (![item isKindOfClass:NSString.class] && !MMLIsPresentationTokenChild(item))
			return @"This Content token accepts text or Presentation expressions.";
	}
	return nil;
}

@end
