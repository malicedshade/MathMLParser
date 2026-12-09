#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLPresentationNode.h"
#import "MMLSemantics.h"

BOOL MMLContentChildHasName(id item, NSString *name)
{
	return [item isKindOfClass:MMLNode.class] && [[item localName] isEqualToString:name];
}

BOOL MMLContentChildrenAreExpressions(NSArray *items)
{
	for (id item in items)
	{
		if (!MMLIsContentExpression(item))
			return NO;
	}
	return YES;
}

BOOL MMLContentChildrenAreText(NSArray *items)
{
	for (id item in items)
	{
		if (![item isKindOfClass:NSString.class])
			return NO;
	}
	return YES;
}

NSString *MMLContentTrimXMLWhitespace(NSString *text)
{
	return [text stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"]];
}

BOOL MMLContentTextMatchesPattern(NSString *text, NSString *pattern)
{
	return text && [text rangeOfString:pattern options:NSRegularExpressionSearch].location != NSNotFound;
}

BOOL MMLIsPresentationTokenChild(id item)
{
	if ([item isKindOfClass:MMLSemantics.class])
		return MMLIsMathExpression(item) && MMLIsPresentationTokenChild([(MMLSemantics *)item primaryExpression]);
	return [item isKindOfClass:MMLPresentationNode.class] &&
		(MMLIsMathExpression(item) || MMLContentChildHasName(item, @"mglyph"));
}

NSString *MMLContentExpressionCountViolation(NSArray *contents, NSUInteger count)
{
	if (contents.count == count && MMLContentChildrenAreExpressions(contents))
		return nil;
	return count == 1 ? @"Expected one Content expression." : @"Expected two Content expressions.";
}

NSString *MMLContentSequenceRuleViolation(NSArray *contents, NSUInteger start, BOOL strict, BOOL domainOnly,
								  NSUInteger requiredBodyCount)
{
	if (contents.count < start + requiredBodyCount)
		return @"A required operator or body is missing.";

	NSUInteger index = start;
	NSUInteger limit = contents.count - requiredBodyCount;
	while (index < limit && MMLContentChildHasName(contents[index], @"bvar"))
		index++;

	if (!strict)
	{
		BOOL afterLowLimit = NO;
		while (index < limit && MMLIsContentQualifier(contents[index], domainOnly))
		{
			id qualifier = contents[index++];
			if (MMLContentChildHasName(qualifier, @"uplimit") && !afterLowLimit)
				return @"uplimit must immediately follow lowlimit.";
			afterLowLimit = MMLContentChildHasName(qualifier, @"lowlimit");
		}
	}

	if (requiredBodyCount && index != limit)
		return @"Only bound variables or permitted qualifiers may precede the body.";
	for (; index < contents.count; index++)
	{
		if (!MMLIsContentExpression(contents[index]))
			return strict ? @"Expected a Strict Content expression after the bound variables."
				: @"Bound variables and qualifiers must precede the arguments.";
	}
	return nil;
}
