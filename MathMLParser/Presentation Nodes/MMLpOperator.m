//
//  MMLpOperator.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpOperator.h"
#import "MMLPresentationNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLpToken+Internal.h"

static BOOL MMLHasImpliedRow(NSString *name)
{
	return [@[MMLMathElementName, MMLRowElementName, MMLStyleElementName,
		MMLPaddedElementName, MMLPhantomElementName, MMLSqrtElementName,
		MMLErrorElementName, MMLEncloseElementName, MMLTableEntryElementName] containsObject:name];
}

static BOOL MMLIsSpaceLike(MMLNode *node)
{
	NSString *name = node.localName;
	if ([@[MMLTextElementName, MMLSpaceElementName, MMLAlignGroupElementName,
		MMLAlignMarkElementName] containsObject:name])
		return YES;

	if (![@[MMLRowElementName, MMLStyleElementName, MMLPaddedElementName,
		MMLPhantomElementName] containsObject:name])
		return NO;

	for (MMLNode *child in node.contents)
	{
		if (!MMLIsSpaceLike(child))
			return NO;
	}
	return YES;
}

static BOOL MMLIsScriptContainer(NSString *name)
{
	return [@[MMLSubscriptElementName, MMLSuperscriptElementName, MMLSubSupElementName,
		MMLUnderscriptElementName, MMLOverscriptElementName, MMLUnderOverscriptElementName,
		MMLMultiscriptElementName] containsObject:name];
}

@implementation MMLpOperator

+ (NSString *)tokenElementName
{
	return MMLOperatorElementName;
}

- (MMLpOperatorForm)form
{
	return [self formWithAncestors:@[]];
}

- (MMLpOperatorForm)formWithAncestors:(NSArray<MMLNode *> *)ancestors
{
	id form = self.explicitAttributes[MMLFormAttributeName];
	if ([form isKindOfClass:NSString.class])
		form = MMLTrimXMLWhitespace(form);
	if ([form isEqual:MMLPrefixValueString])
		return MMLpOperatorFormPrefix;
	if ([form isEqual:MMLPostfixValueString])
		return MMLpOperatorFormPostfix;
	if ([form isEqual:@"infix"])
		return MMLpOperatorFormInfix;

	MMLNode *expression = self;
	for (MMLNode *ancestor in ancestors.reverseObjectEnumerator)
	{
		NSUInteger index = [ancestor.contents indexOfObjectIdenticalTo:expression];
		if (index == NSNotFound)
			break;

		NSString *name = ancestor.localName;
		if (MMLHasImpliedRow(name))
		{
			MMLNode *first = nil;
			MMLNode *last = nil;
			NSUInteger termCount = 0;
			for (MMLNode *child in ancestor.contents)
			{
				if (!MMLIsSpaceLike(child))
				{
					first = first ?: child;
					last = child;
					termCount++;
				}
			}
			if (termCount > 1 || first != expression)
			{
				if (first == expression)
					return MMLpOperatorFormPrefix;
				if (last == expression)
					return MMLpOperatorFormPostfix;
				break;
			}
			if (![@[MMLRowElementName, MMLStyleElementName, MMLPaddedElementName,
				MMLPhantomElementName] containsObject:name])
				break;
		}
		else if (MMLIsScriptContainer(name))
		{
			if (index > 0)
				return MMLpOperatorFormPostfix;
		}
		else if ([name isEqualToString:MMLActionElementName])
		{
			NSNumber *selection = MMLNumberFromAttributeValue(ancestor.explicitAttributes[MMLSelectionAttributeName]) ?: @1;
			if (selection.unsignedIntegerValue != index + 1)
				break;
		}
		else if (index != 0 || ![@[MMLFracElementName, MMLSemanticsElementName] containsObject:name])
			break;

		expression = ancestor;
	}
	return MMLpOperatorFormInfix;
}

- (NSNumber *)maxSize
{
	return [self numberForAttribute:MMLMaxSizeAttributeName];
}

- (NSNumber *)minSize
{
	return [self numberForAttribute:MMLMinSizeAttributeName];
}

- (NSNumber *)lineLeading
{
	return [self numberForAttribute:MMLLineLeadingAttributeName];
}

- (NSNumber *)indentShift
{
	return [self numberForAttribute:MMLIndentShiftAttributeName];
}

- (NSNumber *)indentShiftFirst
{
	return [self numberForAttribute:MMLIndentShiftFirstAttributeName];
}

- (NSNumber *)indentShiftLast
{
	return [self numberForAttribute:MMLIndentShiftLastAttributeName];
}

- (BOOL)accent
{
	return [self booleanForAttribute:MMLAccentAttributeName defaultValue:NO];
}

- (BOOL)fence
{
	return [self booleanForAttribute:MMLFenceAttributeName defaultValue:NO];
}

- (BOOL)largeOp
{
	return [self booleanForAttribute:MMLLargeOperatorAttributeName defaultValue:NO];
}

- (BOOL)moveableLimits
{
	return [self booleanForAttribute:MMLMoveableLimitsAttributeName defaultValue:NO];
}

- (BOOL)separator
{
	return [self booleanForAttribute:MMLSeparatorAttributeName defaultValue:NO];
}

- (BOOL)stretchy
{
	return [self booleanForAttribute:MMLStretchyAttributeName defaultValue:NO];
}

- (BOOL)symmetric
{
	return [self booleanForAttribute:MMLSymmetricAttributeName defaultValue:YES];
}

- (NSString *)linebreakMultChar
{
	return self.explicitAttributes[MMLLinebreakMultiCharAttributeName];
}

- (NSString *)indentTarget
{
	return self.explicitAttributes[MMLIndentTargetAttributeName];
}

- (NSInteger)lspace
{
	return [self numberForAttribute:MMLLeftSpaceAttributeName].integerValue;
}

- (NSInteger)rspace
{
	return [self numberForAttribute:MMLRightSpaceAttributeName].integerValue;
}

- (MMLpLinebreak)linebreak
{
	return MMLPresentationLinebreak(self.explicitAttributes[MMLLinebreakAttributeName]);
}

- (MMLpLinebreakStyle)linebreakStyle
{
	return MMLPresentationLinebreakStyle(self.explicitAttributes[MMLLinebreakStyleAttributeName]);
}

- (MMLpIndentAlignment)indentAlign
{
	return MMLPresentationIndentAlignment(self.explicitAttributes[MMLIndentAlignmentAttributeName]);
}

- (MMLpIndentAlignmentMeta)indentAlignFirst
{
	return MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignFirstAttributeName]);
}

- (MMLpIndentAlignmentMeta)indentAlignLast
{
	return MMLPresentationIndentAlignmentOverride(self.explicitAttributes[MMLIndentAlignLastAttributeName]);
}

@end
