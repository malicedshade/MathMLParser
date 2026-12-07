//
//  MMLpToken.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpToken+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLpToken

+ (NSString *)tokenElementName
{
	return nil;
}

- (instancetype)initWithExpressions:(NSArray *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	NSString *name = [self.class tokenElementName];
	if (!name || !expressions)
		return nil;

	NSMutableString *text = [NSMutableString new];
	// NOTE: This subset handles text-only tokens. Glyphs and alignment markers are covered later.
	for (id item in expressions)
	{
		if (![item isKindOfClass:NSString.class])
			return nil;
		[text appendString:item];
	}

	NSCharacterSet *whitespace = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"];
	NSMutableArray<NSString *> *words = [NSMutableArray new];
	for (NSString *word in [text componentsSeparatedByCharactersInSet:whitespace])
	{
		if (word.length)
			[words addObject:word];
	}
	NSString *normalizedText = [words componentsJoinedByString:@" "];
	return [super initWithElementName:name
							 contents:normalizedText.length ? @[normalizedText] : @[]
						   attributes:attributes];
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
	return self.contents.firstObject ?: @"";
}

- (MMLpMathVariant)variant
{
	NSArray<NSString *> *variants = @[
		MMLNormalValueString, MMLBoldValueString, MMLItalicValueString,
		MMLBoldItalicValueString, MMLDoubleStruckValueString, MMLBoldFrakturValueString,
		MMLScriptValueString, MMLBoldScriptValueString, MMLFrakturValueString,
		MMLSansSerifValueString, MMLBoldSansSerifValueString, MMLSansSerifItalicValueString,
		MMLSansSerifBoldItalicValueString, MMLMonospaceValueString, MMLInitialValueString,
		MMLTailedValueString, MMLLoopedValueString, MMLStretchedValueString
	];
	id explicitVariant = self.explicitAttributes[MMLMathVariantAttributeName];
	NSUInteger index = explicitVariant ? [variants indexOfObject:explicitVariant] : NSNotFound;
	// NOTE: Contextual defaults and inheritance are part of later Presentation coverage.
	return index == NSNotFound ? MMLpMathVariantNormal : (MMLpMathVariant)index;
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
