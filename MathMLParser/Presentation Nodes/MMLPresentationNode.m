//
//  MMLPresentationNode.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode+Internal.h"
#import "MMLNode+Internal.h"
#import <dispatch/dispatch.h>
#import "MMLpIdentifier.h"
#import "MMLpNumber.h"
#import "MMLpOperator.h"
#import "MMLpText.h"
#import "MMLpSpace.h"
#import "MMLpString.h"
#import "MMLpGlyph.h"
#import "MMLpRow.h"
#import "MMLpFrac.h"
#import "MMLpSqrt.h"
#import "MMLpRoot.h"
#import "MMLpStyle.h"
#import "MMLpError.h"
#import "MMLpPadded.h"
#import "MMLpPhantom.h"
#import "MMLpFenced.h"
#import "MMLpEnclose.h"
#import "MMLpSub.h"
#import "MMLpSup.h"
#import "MMLpSubSup.h"
#import "MMLpUnder.h"
#import "MMLpOver.h"
#import "MMLpUnderOver.h"
#import "MMLpMultiscripts.h"
#import "MMLpPrescripts.h"
#import "MMLpNone.h"
#import "MMLpTable.h"
#import "MMLpTableRow.h"
#import "MMLpLabeledTableRow.h"
#import "MMLpTableData.h"
#import "MMLpAlignGroup.h"
#import "MMLpAlignMark.h"
#import "MMLpStack.h"
#import "MMLpLongDiv.h"
#import "MMLpStackGroup.h"
#import "MMLpStackRow.h"
#import "MMLpStackCarries.h"
#import "MMLpStackCarry.h"
#import "MMLpSLine.h"
#import "MMLpAction.h"

NSDictionary<NSString *, Class> *MMLPresentationNodeClasses(void)
{
	static NSDictionary<NSString *, Class> *classes;
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		classes = @{
			MMLpIdentifierElementName: MMLpIdentifier.class,
			MMLNumberElementName: MMLpNumber.class,
			MMLOperatorElementName: MMLpOperator.class,
			MMLTextElementName: MMLpText.class,
			MMLSpaceElementName: MMLpSpace.class,
			MMLStringElementName: MMLpString.class,
			MMLGlyphElementName: MMLpGlyph.class,
			MMLRowElementName: MMLpRow.class,
			MMLFracElementName: MMLpFrac.class,
			MMLSqrtElementName: MMLpSqrt.class,
			MMLpRootElementName: MMLpRoot.class,
			MMLStyleElementName: MMLpStyle.class,
			MMLErrorElementName: MMLpError.class,
			MMLPaddedElementName: MMLpPadded.class,
			MMLPhantomElementName: MMLpPhantom.class,
			MMLFencedElementName: MMLpFenced.class,
			MMLEncloseElementName: MMLpEnclose.class,
			MMLSubscriptElementName: MMLpSub.class,
			MMLSuperscriptElementName: MMLpSup.class,
			MMLSubSupElementName: MMLpSubSup.class,
			MMLUnderscriptElementName: MMLpUnder.class,
			MMLOverscriptElementName: MMLpOver.class,
			MMLUnderOverscriptElementName: MMLpUnderOver.class,
			MMLMultiscriptElementName: MMLpMultiscripts.class,
			MMLPrescriptElementName: MMLpPrescripts.class,
			MMLNoneElementName: MMLpNone.class,
			MMLTableElementName: MMLpTable.class,
			MMLTableRowElementName: MMLpTableRow.class,
			MMLLabeledTableRowElementName: MMLpLabeledTableRow.class,
			MMLTableEntryElementName: MMLpTableData.class,
			MMLAlignGroupElementName: MMLpAlignGroup.class,
			MMLAlignMarkElementName: MMLpAlignMark.class,
			MMLStackElementName: MMLpStack.class,
			MMLLongDivisionElementName: MMLpLongDiv.class,
			MMLSimiliarGroupElementName: MMLpStackGroup.class,
			MMLSimpleRowElementName: MMLpStackRow.class,
			MMLCarriesElementName: MMLpStackCarries.class,
			MMLCarryElementName: MMLpStackCarry.class,
			MMLHorizontalLineElementName: MMLpSLine.class,
			MMLActionElementName: MMLpAction.class
		};
	});
	return classes;
}

BOOL MMLPresentationNodeHasName(id item, NSString *name)
{
	return [item isKindOfClass:MMLPresentationNode.class] &&
		[[item namespaceURI] isEqualToString:MMLNamespaceValueString] &&
		[[item localName] isEqualToString:name];
}

NSArray<NSString *> *MMLPresentationAttributeWords(id value)
{
	if (![value isKindOfClass:NSString.class])
		return @[];

	NSCharacterSet *whitespace = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"];
	NSMutableArray<NSString *> *words = [NSMutableArray new];
	for (NSString *word in [value componentsSeparatedByCharactersInSet:whitespace])
	{
		if (word.length)
			[words addObject:word];
	}
	return words;
}

static BOOL MMLChildrenMatch(NSArray *contents, NSArray<NSString *> *otherNames, BOOL allowExpressions)
{
	for (id child in contents)
	{
		if (allowExpressions && MMLIsMathExpression(child))
			continue;
		if (![child isKindOfClass:MMLPresentationNode.class] ||
			![[child namespaceURI] isEqualToString:MMLNamespaceValueString] ||
			![otherNames containsObject:[child localName]])
			return NO;
	}
	return YES;
}

static BOOL MMLMultiscriptsArePaired(NSArray *contents)
{
	if (!contents.count || !MMLIsMathExpression(contents.firstObject))
		return NO;

	BOOL hasPrescripts = NO;
	NSUInteger scriptCount = 0;
	for (NSUInteger index = 1; index < contents.count; index++)
	{
		id child = contents[index];
		if (MMLPresentationNodeHasName(child, MMLPrescriptElementName))
		{
			if (hasPrescripts || scriptCount % 2)
				return NO;
			hasPrescripts = YES;
			scriptCount = 0;
		}
		else if (MMLIsMathExpression(child) || MMLPresentationNodeHasName(child, MMLNoneElementName))
			scriptCount++;
		else
			return NO;
	}
	return scriptCount % 2 == 0;
}

static BOOL MMLPresentationContentsAreValid(NSString *name, NSArray *contents, NSDictionary *attributes)
{
	NSArray *emptyElements = @[MMLGlyphElementName, MMLAlignGroupElementName, MMLAlignMarkElementName,
		MMLNoneElementName, MMLPrescriptElementName, MMLHorizontalLineElementName];
	if ([emptyElements containsObject:name])
		return contents.count == 0;

	NSArray *twoExpressions = @[MMLpRootElementName, MMLSubscriptElementName,
		MMLUnderscriptElementName, MMLOverscriptElementName];
	if ([twoExpressions containsObject:name])
		return contents.count == 2 && MMLContentsAreMathExpressions(contents);
	if ([name isEqualToString:MMLSubSupElementName] || [name isEqualToString:MMLUnderOverscriptElementName])
		return contents.count == 3 && MMLContentsAreMathExpressions(contents);
	if ([name isEqualToString:MMLMultiscriptElementName])
		return MMLMultiscriptsArePaired(contents);

	if ([name isEqualToString:MMLTableElementName])
		return MMLChildrenMatch(contents, @[MMLTableRowElementName, MMLLabeledTableRowElementName], NO);
	if ([name isEqualToString:MMLTableRowElementName] || [name isEqualToString:MMLLabeledTableRowElementName])
		return ([name isEqualToString:MMLTableRowElementName] || contents.count > 0) &&
			MMLChildrenMatch(contents, @[MMLTableEntryElementName], NO);

	BOOL stack = [name isEqualToString:MMLStackElementName];
	BOOL longDivision = [name isEqualToString:MMLLongDivisionElementName];
	if (stack || longDivision || [name isEqualToString:MMLSimiliarGroupElementName])
	{
		if ((longDivision && contents.count < 3) ||
			((stack || longDivision) && MMLPresentationNodeHasName(contents.lastObject, MMLCarriesElementName)))
			return NO;
		return MMLChildrenMatch(contents, @[MMLCarriesElementName, MMLHorizontalLineElementName,
			MMLSimpleRowElementName, MMLSimiliarGroupElementName], YES);
	}
	if ([name isEqualToString:MMLSimpleRowElementName] || [name isEqualToString:MMLCarryElementName])
		return MMLChildrenMatch(contents, @[MMLNoneElementName], YES);
	if ([name isEqualToString:MMLCarriesElementName])
		return MMLChildrenMatch(contents, @[MMLNoneElementName, MMLCarryElementName], YES);

	if ([name isEqualToString:MMLActionElementName])
	{
		id selection = attributes[MMLSelectionAttributeName];
		NSNumber *number = selection ? MMLNumberFromAttributeValue(selection) : @1;
		return [attributes[MMLActionTypeAttributeName] isKindOfClass:NSString.class] &&
			number.doubleValue >= 1 && number.doubleValue <= contents.count &&
			number.doubleValue == number.unsignedIntegerValue && MMLContentsAreMathExpressions(contents);
	}

	return MMLContentsAreMathExpressions(contents);
}

@implementation MMLPresentationNode

+ (NSString *)presentationElementName
{
	NSDictionary<NSString *, Class> *classes = MMLPresentationNodeClasses();
	for (NSString *name in classes)
	{
		if (classes[name] == self)
			return name;
	}
	return nil;
}

- (instancetype)initWithExpressions:(NSArray *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	NSString *name = [self.class presentationElementName];
	if (!name || !expressions || !MMLPresentationContentsAreValid(name, expressions, attributes))
		return nil;
	return [super initWithElementName:name contents:expressions attributes:attributes];
}

+ (instancetype)createWithExpressions:(NSArray *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (id)presentationAttribute:(NSString *)name withAncestors:(NSArray<MMLNode *> *)ancestors
{
	id value = self.explicitAttributes[name];
	if (value)
		return value;

	for (MMLNode *ancestor in ancestors.reverseObjectEnumerator)
	{
		if ([ancestor.localName isEqualToString:MMLStyleElementName] ||
			[ancestor.localName isEqualToString:MMLMathElementName])
		{
			value = ancestor.explicitAttributes[name];
			if (value)
				return value;
		}
	}
	return nil;
}

- (NSNumber *)numberForAttribute:(NSString *)name
{
	return MMLNumberFromAttributeValue(self.explicitAttributes[name]);
}

- (BOOL)booleanForAttribute:(NSString *)name defaultValue:(BOOL)defaultValue
{
	id value = self.explicitAttributes[name];
	if ([value isKindOfClass:NSNumber.class])
		return [value boolValue];
	if ([value isEqual:MMLTrueValueString])
		return YES;
	if ([value isEqual:MMLFalseValueString])
		return NO;
	return defaultValue;
}

- (NSColor *)mathColor
{
	id color = self.explicitAttributes[MMLColorAttributeName];
	return [color isKindOfClass:NSColor.class] ? color : nil;
}

- (NSColor *)mathBackgroundColor
{
	id color = self.explicitAttributes[MMLBackgroundColorAttributeName];
	return [color isKindOfClass:NSColor.class] ? color : nil;
}

@end
