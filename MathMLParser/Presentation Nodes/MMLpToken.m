//
//  MMLpToken.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpToken+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLPresentationNode+Internal.h"

static void MMLAppendTokenText(NSMutableArray *contents, NSString *text, BOOL last)
{
	if (!text.length)
		return;

	NSString *normalized = [text stringByReplacingOccurrencesOfString:@"[ \t\r\n]+"
													  withString:@" "
														 options:NSRegularExpressionSearch
														   range:NSMakeRange(0, text.length)];
	if (!contents.count && [normalized hasPrefix:@" "])
		normalized = [normalized substringFromIndex:1];
	if (last && [normalized hasSuffix:@" "])
		normalized = [normalized substringToIndex:normalized.length - 1];
	if (normalized.length)
		[contents addObject:normalized];
}

@implementation MMLpToken

+ (NSString *)tokenElementName
{
	return [self presentationElementName];
}

- (instancetype)initWithExpressions:(NSArray *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	NSString *name = [self.class tokenElementName];
	if (!name || !expressions)
		return nil;

	if ([name isEqualToString:MMLSpaceElementName] && expressions.count)
		return nil;

	NSMutableArray *contents = [NSMutableArray new];
	NSMutableString *text = [NSMutableString new];
	// NOTE: This subset handles text-only tokens. Glyphs and alignment markers are covered later.
	// NOTE: Tokens now retain glyph and alignment children in source order.
	for (id item in expressions)
	{
		if ([item isKindOfClass:NSString.class])
			[text appendString:item];
		else if (MMLPresentationNodeHasName(item, MMLGlyphElementName) ||
				 MMLPresentationNodeHasName(item, MMLAlignMarkElementName))
		{
			MMLAppendTokenText(contents, text, NO);
			[contents addObject:item];
			[text setString:@""];
		}
		else
			return nil;
	}

	MMLAppendTokenText(contents, text, YES);
	return [super initWithElementName:name contents:contents attributes:attributes];
}

+ (instancetype)createWithExpressions:(NSArray *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (NSArray *)content
{
	return self.contents;
}

- (NSString *)text
{
	NSMutableString *text = [NSMutableString new];

	for (id item in self.contents)
	{
		if ([item isKindOfClass:NSString.class])
			[text appendString:item];
	}

	return [text copy];
}

- (MMLpMathVariant)variant
{
	return [self variantWithAncestors:@[]];
}

- (MMLpMathVariant)variantWithAncestors:(NSArray<MMLNode *> *)ancestors
{
	NSValue *variant = MMLPresentationMathVariant([self presentationAttribute:MMLMathVariantAttributeName
																		  withAncestors:ancestors]);
	// NOTE: Contextual defaults and inheritance are part of later Presentation coverage.
	// NOTE: Resolve the inherited value through the supplied ancestor path.
	if (variant)
		return variant.MMLpMathVariant;

	if ([self.localName isEqualToString:MMLpIdentifierElementName])
	{
		NSString *text = self.text;
		BOOL oneCharacter = text.length == 1 ||
			(text.length == 2 && [text characterAtIndex:0] >= 0xD800 && [text characterAtIndex:0] <= 0xDBFF);
		NSUInteger glyphCount = 0;
		for (id item in self.contents)
		{
			if (MMLPresentationNodeHasName(item, MMLGlyphElementName))
				glyphCount++;
		}
		if ((oneCharacter && glyphCount == 0) || (!text.length && glyphCount == 1))
			return MMLpMathVariantItalic;
	}
	return MMLpMathVariantNormal;
}

- (MMLpMathSize)size
{
	id size = self.explicitAttributes[MMLMathSizeAttributeName];
	if ([size isEqual:MMLSmallValueString])
		return MMLpMathSizeSmall;
	if ([size isEqual:MMLBigValueString])
		return MMLpMathSizeBig;
	return MMLpMathSizeNormal;
}

- (MMLpMathDirection)direction
{
	return [self.explicitAttributes[MMLDirectionAttributeName] isEqual:MMLRtLValueString]
		? MMLpDirectionRightToLeft : MMLpDirectionLeftToRight;
}

@end
