//
//  MMLNode.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLNode+Internal.h"
#import "MML3NodeNamesContent.h"
#import "MMLContentNode+Internal.h"
#import "MMLPresentationNode.h"
#import "MMLSemantics.h"
#import <dispatch/dispatch.h>

NSString * const MMLNodeSourceNamespaceKey = @"#mmlSourceNamespace";
NSString * const MMLNodeBaseURLKey = @"#mmlBaseURL";

@interface MMLNode ()

@property (copy, nullable) NSURL *baseURL;

@end

NSNumber *MMLNumberFromAttributeValue(id value)
{
	if ([value isKindOfClass:NSNumber.class])
		return value;
	if (![value isKindOfClass:NSString.class])
		return nil;

	NSScanner *scanner = [NSScanner scannerWithString:value];
	scanner.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
	double number;
	return [scanner scanDouble:&number] && scanner.isAtEnd ? @(number) : nil;
}

NSString *MMLTrimXMLWhitespace(NSString *text)
{
	return [text stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"]];
}

BOOL MMLIsXMLNCName(id value)
{
	NSString *nameStart = @"_A-Za-z\\x{C0}-\\x{D6}\\x{D8}-\\x{F6}\\x{F8}-\\x{2FF}"
		@"\\x{370}-\\x{37D}\\x{37F}-\\x{1FFF}\\x{200C}-\\x{200D}\\x{2070}-\\x{218F}"
		@"\\x{2C00}-\\x{2FEF}\\x{3001}-\\x{D7FF}\\x{F900}-\\x{FDCF}\\x{FDF0}-\\x{FFFD}\\x{10000}-\\x{EFFFF}";
	NSString *nameCharacters = @"0-9.\\-\\x{B7}\\x{0300}-\\x{036F}\\x{203F}-\\x{2040}";
	return [value isKindOfClass:NSString.class] &&
		[value rangeOfString:[NSString stringWithFormat:@"\\A[%@][%@%@]*\\z", nameStart, nameStart, nameCharacters] options:NSRegularExpressionSearch].location != NSNotFound;
}

BOOL MMLIsCommonMathMLAttribute(NSString *name)
{
	return [name containsString:@":"] ||
		[@[MMLIdentifierAttributeName, MMLXReferenceAttributeName, MMLClassAttributeName,
			MMLStyleAttributeName, MMLHReferenceAttributeName, @"other"] containsObject:name];
}

static id MMLCopyAttributeValue(id value)
{
	if ([value isKindOfClass:NSArray.class])
	{
		NSMutableArray *items = [NSMutableArray arrayWithCapacity:[value count]];
		for (id item in value)
			[items addObject:MMLCopyAttributeValue(item)];
		return [items copy];
	}
	if ([value isKindOfClass:NSDictionary.class])
	{
		NSMutableDictionary *entries = [NSMutableDictionary new];
		for (id key in value)
			entries[key] = MMLCopyAttributeValue(value[key]);
		return [entries copy];
	}
	return [value copy];
}

BOOL MMLIsMathExpression(id item)
{
	if ([item isKindOfClass:MMLContentNode.class])
		return MMLIsContentExpression(item);
	if (![item isKindOfClass:MMLPresentationNode.class] &&
		![item isKindOfClass:MMLSemantics.class])
		return NO;

	static NSArray<NSString *> *structuralElements;
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		structuralElements = @[
			MMLGlyphElementName, MMLNoneElementName, MMLPrescriptElementName,
			MMLTableRowElementName, MMLLabeledTableRowElementName, MMLTableEntryElementName,
			MMLSimiliarGroupElementName, MMLSimpleRowElementName, MMLCarryElementName,
			MMLCarriesElementName, MMLHorizontalLineElementName
		];
	});

	MMLNode *node = item;
	return [node.namespaceURI isEqualToString:MMLNamespaceValueString] &&
		![structuralElements containsObject:node.localName];
}

BOOL MMLContentsAreMathExpressions(NSArray *contents)
{
	for (id item in contents)
	{
		if (!MMLIsMathExpression(item))
			return NO;
	}
	return YES;
}

@implementation MMLNode

- (instancetype)initWithElementName:(NSString *)localName
						   contents:(NSArray *)contents
						 attributes:(NSDictionary<NSString *, id> *)attributes
{
	self = [super init];
	if (self)
	{
		if ([self class] == [MMLNode class])
		{
			[NSException raise:NSInternalInconsistencyException
						format:@"MMLNode is abstract. Construct a concrete subclass."];
		}

		if (localName.length == 0 || !contents)
			return nil;

		NSMutableArray *orderedContents = [NSMutableArray arrayWithCapacity:contents.count];
		for (id item in contents)
		{
			if ([item isKindOfClass:NSString.class])
				[orderedContents addObject:[item copy]];
			else if ([item isKindOfClass:MMLNode.class])
				[orderedContents addObject:item];
			else
				return nil;
		}

		_localName = [localName copy];
		_contents = [orderedContents copy];
		NSString *sourceNamespace = attributes[MMLNodeSourceNamespaceKey];
		NSString *namespaceURI = sourceNamespace ?: attributes[MMLNamespaceURIAttributeName];
		_namespaceURI = [namespaceURI copy] ?: MMLNamespaceValueString;
		_baseURL = [attributes[MMLNodeBaseURLKey] copy];

		NSMutableDictionary *sourceAttributes = [NSMutableDictionary new];
		for (NSString *key in attributes)
		{
			if ([key isEqualToString:MMLNodeSourceNamespaceKey] ||
				[key isEqualToString:MMLNodeBaseURLKey] ||
				(!sourceNamespace && [key isEqualToString:MMLNamespaceURIAttributeName]))
				continue;
			sourceAttributes[key] = MMLCopyAttributeValue(attributes[key]);
		}
		_explicitAttributes = [sourceAttributes copy];
		_ID = _explicitAttributes[MMLIdentifierAttributeName];
		_xref = _explicitAttributes[MMLXReferenceAttributeName];
		_xmlClass = _explicitAttributes[MMLClassAttributeName];
		_style = _explicitAttributes[MMLStyleAttributeName];
		_href = [self resolvedURLForAttribute:MMLHReferenceAttributeName];
	}
	return self;
}

- (instancetype)nodeByReplacingChildAtIndex:(NSUInteger)index withNode:(MMLNode *)node
{
	if (index >= self.contents.count ||
		![self.contents[index] isKindOfClass:MMLNode.class] ||
		![node isKindOfClass:MMLNode.class])
		return nil;

	NSMutableArray *contents = [self.contents mutableCopy];
	contents[index] = node;
	return [self nodeWithReplacementContents:contents];
}

- (instancetype)nodeWithReplacementContents:(NSArray *)contents
{
	if (![self conformsToProtocol:@protocol(MMLNodeCommonMethods)])
		return nil;

	return [(id<MMLNodeCommonMethods>)[[self class] alloc] initWithExpressions:contents
															 andAttributes:[self constructionAttributes]];
}

- (NSDictionary<NSString *, id> *)constructionAttributes
{
	NSMutableDictionary *attributes = [self.explicitAttributes mutableCopy];
	attributes[MMLNodeSourceNamespaceKey] = self.namespaceURI;
	attributes[MMLNodeBaseURLKey] = self.baseURL;
	return attributes;
}

- (NSURL *)resolvedURLForAttribute:(NSString *)key
{
	id value = self.explicitAttributes[key];
	if ([value isKindOfClass:NSURL.class])
		return value;
	return [value isKindOfClass:NSString.class] ? [NSURL URLWithString:value relativeToURL:self.baseURL] : nil;
}

@end
