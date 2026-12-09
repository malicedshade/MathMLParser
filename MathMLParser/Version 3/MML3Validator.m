#import "MML3Validator.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLPresentationNode+Internal.h"
#import "MMLSemantics.h"
#import "MMLcShare.h"

NSString * const MMLParseErrorElementNameKey = @"MMLParseErrorElementName";
NSString * const MMLParseErrorRuleKey = @"MMLParseErrorRule";

static NSError *MMLValidationError(MMLNode *node, NSString *rule, MMLParsingMode mode)
{
	NSString *name = node.localName ?: @"math";
	NSString *profile = mode == MMLParsingModeStrict ? @"Strict Content" : @"Full MathML 3";
	return [NSError errorWithDomain:MMLParseErrorDomain
							   code:MMLParseErrorVerificationFailed
						   userInfo:@{
		NSLocalizedDescriptionKey: [NSString stringWithFormat:@"%@ validation failed at <%@>. %@", profile, name, rule],
		MMLParseErrorElementNameKey: name,
		MMLParseErrorRuleKey: rule
	}];
}

static BOOL MMLInvalidAttributeToken(id value, NSArray<NSString *> *choices)
{
	return [value isKindOfClass:NSString.class] && ![choices containsObject:MMLTrimXMLWhitespace(value)];
}

static NSString *MMLCommonNodeAttributeViolation(MMLNode *node, MMLParsingMode mode)
{
	NSDictionary<NSString *, id> *attributes = node.explicitAttributes;
	NSArray<NSString *> *allowedStrictAttributes = nil;
	if ([node isKindOfClass:MMLMathNode.class])
	{
		if (MMLInvalidAttributeToken(attributes[MMLDisplayAttributeName], @[MMLBlockValueString, MMLInlineValueString]))
			return @"math display must be block or inline.";
		if (MMLInvalidAttributeToken(attributes[MMLOverflowAttributeName], @[MMLLinebreakValueString,
			MMLScrollValueString, MMLElideValueString, MMLTruncateValueString, MMLScaleValueString]))
			return @"math overflow is outside the allowed vocabulary.";
		allowedStrictAttributes = @[MMLDisplayAttributeName, MMLMaxWidthAttributeName, MMLOverflowAttributeName,
			MMLAltImageAttributeName, MMLAltImageWidthAttributeName, MMLAltImageHeightAttributeName,
			MMLAltImageVertAlignAttributeName, MMLAltTextAttributeName, MMLcdGroupAttributeName, @"mode", @"macros"];
	}
	else if ([node isKindOfClass:MMLSemantics.class] || [node isKindOfClass:MMLAnnotationNode.class])
	{
		for (NSString *name in @[@"cd", MMLNameAttributeName])
		{
			id value = attributes[name];
			if (value && (![value isKindOfClass:NSString.class] || !MMLIsXMLNCName(MMLTrimXMLWhitespace(value))))
				return [NSString stringWithFormat:@"The %@ attribute must be an XML NCName.", name];
		}
		allowedStrictAttributes = @[@"cd", MMLNameAttributeName, MMLEncodingAttributeName, MMLDefURLAttributeName];
		if ([node isKindOfClass:MMLAnnotationNode.class])
			allowedStrictAttributes = [allowedStrictAttributes arrayByAddingObject:MMLSourceAttributeName];
	}

	if (mode == MMLParsingModeStrict && allowedStrictAttributes)
		for (NSString *name in attributes)
			if (!MMLIsCommonMathMLAttribute(name) && ![allowedStrictAttributes containsObject:name])
				return [NSString stringWithFormat:@"The %@ attribute is outside this Strict Content production.", name];

	id variant = attributes[MMLMathVariantAttributeName];
	if (([node isKindOfClass:MMLPresentationNode.class] || [node isKindOfClass:MMLMathNode.class]) &&
		variant && !MMLPresentationMathVariant(variant))
		return @"The mathvariant attribute is outside the allowed vocabulary.";
	if ([node.localName isEqualToString:MMLOperatorElementName] && MMLInvalidAttributeToken(attributes[MMLFormAttributeName],
		@[MMLPrefixValueString, @"infix", MMLPostfixValueString]))
		return @"mo form must be prefix, infix, or postfix.";
	return nil;
}

static NSError *MMLCheckTree(MMLNode *node, MMLParsingMode mode, NSMutableDictionary<NSString *, MMLNode *> *identifiers,
							NSMutableArray<MMLcShare *> *shares)
{
	if ([node isKindOfClass:MMLForeignXMLNode.class])
		return nil; // The foreign node constructor allows only foreign descendants and text.

	if (![node.namespaceURI isEqualToString:MMLNamespaceValueString])
		return MMLValidationError(node, @"Expected the MathML namespace.", mode);

	NSString *rule = MMLCommonNodeAttributeViolation(node, mode);
	if (rule)
		return MMLValidationError(node, rule, mode);

	id rawID = node.explicitAttributes[MMLIdentifierAttributeName];
	if (rawID)
	{
		NSString *identifier = [rawID isKindOfClass:NSString.class] ? MMLTrimXMLWhitespace(rawID) : nil;
		if (!MMLIsXMLNCName(identifier))
			return MMLValidationError(node, @"The id attribute must be an XML NCName.", mode);
		if (identifiers[identifier])
			return MMLValidationError(node, @"The id occurs more than once in this math tree.", mode);
		identifiers[identifier] = node;
	}

	if ([node isKindOfClass:MMLContentNode.class])
	{
		NSString *contentRule = [(MMLContentNode *)node validationRuleViolationForMode:mode];
		if (contentRule)
			return MMLValidationError(node, contentRule, mode);
		if ([node isKindOfClass:MMLcShare.class])
			[shares addObject:(MMLcShare *)node];
	}
	else if (mode == MMLParsingModeStrict && ![node isKindOfClass:MMLMathNode.class] &&
			 ![node isKindOfClass:MMLSemantics.class] && ![node isKindOfClass:MMLAnnotationNode.class])
		return MMLValidationError(node, @"Presentation markup is outside the Strict Content expression tree.", mode);

	for (id child in node.contents)
	{
		if ([child isKindOfClass:MMLNode.class])
		{
			NSError *error = MMLCheckTree(child, mode, identifiers, shares);
			if (error)
			{
				if ([node isKindOfClass:MMLAnnotationXML.class] && !error.userInfo[NSLocalizedFailureReasonErrorKey])
				{
					NSMutableDictionary *details = [error.userInfo mutableCopy];
					details[NSLocalizedFailureReasonErrorKey] = @"The element is within an annotation-xml branch.";
					return [NSError errorWithDomain:error.domain code:error.code userInfo:details];
				}
				return error;
			}
		}
	}
	return nil;
}

static NSString *MMLLocalFragment(MMLcShare *share)
{
	NSURL *reference = share.src;
	NSString *relative = reference.relativeString;
	if ([relative hasPrefix:@"#"])
		return [[relative substringFromIndex:1] stringByRemovingPercentEncoding];

	NSURL *baseURL = [share constructionAttributes][MMLNodeBaseURLKey];
	if (!baseURL)
		return nil;
	NSURLComponents *target = [NSURLComponents componentsWithURL:reference resolvingAgainstBaseURL:YES];
	NSURLComponents *document = [NSURLComponents componentsWithURL:baseURL resolvingAgainstBaseURL:YES];
	if (!document || !target.fragment)
		return nil;

	NSString *fragment = target.fragment;
	target.fragment = nil;
	document.fragment = nil;
	return [target.URL isEqual:document.URL] ? fragment : nil;
}

static MMLNode *MMLFirstCycle(MMLNode *node, NSMapTable<MMLNode *, MMLNode *> *targets,
							  NSHashTable<MMLNode *> *visiting, NSHashTable<MMLNode *> *finished)
{
	if ([visiting containsObject:node])
		return node;
	if ([finished containsObject:node])
		return nil;

	[visiting addObject:node];
	MMLNode *target = [targets objectForKey:node];
	if (target && MMLFirstCycle(target, targets, visiting, finished))
		return node;
	for (id child in node.contents)
	{
		if ([child isKindOfClass:MMLNode.class])
		{
			MMLNode *cycle = MMLFirstCycle(child, targets, visiting, finished);
			if (cycle)
				return cycle;
		}
	}
	[visiting removeObject:node];
	[finished addObject:node];
	return nil;
}

@implementation MML3Validator

+ (BOOL)validateMathNode:(MMLMathNode *)root mode:(MMLParsingMode)mode error:(NSError **)error
{
	if (![root isKindOfClass:MMLMathNode.class] ||
		(mode != MMLParsingModeDefault && mode != MMLParsingModeStrict))
	{
		if (error)
			*error = MMLValidationError(root, @"Expected a math root and a known validation profile.", mode);
		return NO;
	}

	NSMutableDictionary<NSString *, MMLNode *> *identifiers = [NSMutableDictionary new];
	NSMutableArray<MMLcShare *> *shares = [NSMutableArray new];
	NSError *failure = MMLCheckTree(root, mode, identifiers, shares);
	if (failure)
	{
		if (error)
			*error = failure;
		return NO;
	}

	NSMapTable<MMLNode *, MMLNode *> *targets = [NSMapTable strongToStrongObjectsMapTable];
	for (MMLcShare *share in shares)
	{
		NSString *fragment = MMLLocalFragment(share);
		if (!fragment)
			continue;
		MMLNode *target = identifiers[fragment];
		if (!MMLIsContentExpression(target))
		{
			if (error)
				*error = MMLValidationError(share, @"The local share target must resolve to a Content expression by id.", mode);
			return NO;
		}
		[targets setObject:target forKey:share];
	}

	if (targets.count)
	{
		MMLNode *cycle = MMLFirstCycle(root, targets, [NSHashTable hashTableWithOptions:NSHashTableObjectPointerPersonality],
			[NSHashTable hashTableWithOptions:NSHashTableObjectPointerPersonality]);
		if (cycle)
		{
			if (error)
				*error = MMLValidationError(cycle, @"The local share references create a cycle.", mode);
			return NO;
		}
	}
	return YES;
}

@end
