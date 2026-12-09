#import "MMLPresentationNode+Internal.h"
#import "MMLNode+Internal.h"

static NSUInteger MMLAttributeIndex(id value, NSArray<NSString *> *values, NSUInteger fallback)
{
	NSUInteger index = value ? [values indexOfObject:value] : NSNotFound;
	return index == NSNotFound ? fallback : index;
}

MMLpAlign MMLPresentationAlignment(id value)
{
	return (MMLpAlign)MMLAttributeIndex(value, @[@"left", @"center", @"right"], MMLpAlignCenter);
}

MMLpGroupAlignment MMLPresentationGroupAlignment(id value, MMLpGroupAlignment fallback)
{
	if ([value isEqual:@"decimalpoint"])
		return MMLpGroupAlignmentDecimalPoint;
	return (MMLpGroupAlignment)MMLAttributeIndex(value, @[@"left", @"center", @"right"], fallback);
}

MMLpCardinalDirection MMLPresentationCarryLocation(id value)
{
	return (MMLpCardinalDirection)MMLAttributeIndex(value,
		@[@"w", @"nw", @"n", @"ne", @"e", @"se", @"s", @"sw"], MMLpCardinalNorth);
}

MMLpLongDivStyle MMLPresentationLongDivisionStyle(id value)
{
	return (MMLpLongDivStyle)MMLAttributeIndex(value, @[
		@"lefttop", @"stackedrightright", @"mediumstackedrightright", @"shortstackedrightright",
		@"righttop", @"left/\\right", @"left)(right", @":right=right",
		@"stackedleftleft", @"stackedleftlinetop"
	], MMLpLDivStyleLeftTop);
}

MMLpLinebreak MMLPresentationLinebreak(id value)
{
	return (MMLpLinebreak)MMLAttributeIndex(value,
		@[@"auto", @"newline", @"nobreak", @"goodbreak", @"badbreak", @"indentingnewline"], MMLpLinebreakAuto);
}

MMLpLinebreakStyle MMLPresentationLinebreakStyle(id value)
{
	return (MMLpLinebreakStyle)MMLAttributeIndex(value,
		@[@"before", @"after", @"duplicate", @"infixlinebreakstyle"], MMLpLinebreakStyleBefore);
}

MMLpIndentAlignment MMLPresentationIndentAlignment(id value)
{
	return (MMLpIndentAlignment)MMLAttributeIndex(value,
		@[@"left", @"center", @"right", @"auto", @"id"], MMLpIndentAlignAuto);
}

MMLpIndentAlignmentMeta MMLPresentationIndentAlignmentOverride(id value)
{
	return (MMLpIndentAlignmentMeta)MMLAttributeIndex(value,
		@[@"left", @"center", @"right", @"auto", @"id"], MMLpIndentAlign);
}

MMLpLinestyle MMLPresentationLineStyle(id value)
{
	return (MMLpLinestyle)MMLAttributeIndex(value, @[@"none", @"solid", @"dashed"], MMLpLinestyleNone);
}

static NSValue *MMLVerticalAlignment(id value)
{
	NSDictionary<NSString *, NSNumber *> *values = @{
		@"top": @(MMLpVerticalAlignTop), @"center": @(MMLpVerticalAlignCenter),
		@"bottom": @(MMLpVerticalAlignBottom), @"baseline": @(MMLpVerticalAlignBaseline),
		@"axis": @(MMLpVerticalAlignAxis)
	};
	NSNumber *alignment = values[value];
	return alignment ? [NSValue valueWithMMLpVerticalAlignment:(MMLpVerticalAlign)alignment.unsignedIntegerValue] : nil;
}

static NSArray *MMLPresentationValueList(id value, id (^convert)(NSString *))
{
	if ([value isKindOfClass:NSArray.class])
		return value;
	if (![value isKindOfClass:NSString.class])
		return nil;

	NSMutableArray *items = [NSMutableArray new];
	for (NSString *word in MMLPresentationAttributeWords(value))
	{
		id item = convert(word);
		if (!item)
			return nil;
		[items addObject:item];
	}
	return [items copy];
}

NSArray<NSValue *> *MMLPresentationCrossouts(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) {
		NSDictionary<NSString *, NSNumber *> *crossouts = @{
			@"none": @(MMLpCrossoutNone), @"updiagonalstrike": @(MMLpCrossoutUpDiagonalStrike),
			@"downdiagonalstrike": @(MMLpCrossoutDownDiagonalStrike),
			@"verticalstrike": @(MMLpCrossoutVerticalStrike), @"horizontalstrike": @(MMLpCrossoutHorizontalStrike)
		};
		NSNumber *entry = crossouts[word];
		if (!entry)
			return nil;
		return [NSValue valueWithMMLpCrossout:(MMLpCrossout)entry.unsignedIntegerValue];
	});
}

NSArray<NSValue *> *MMLPresentationRowAlignments(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) { return MMLVerticalAlignment(word); });
}

NSArray<NSValue *> *MMLPresentationColumnAlignments(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) {
		return [NSValue valueWithMMLpColumnAlignment:(MMLpColumnAlign)MMLPresentationAlignment(word)];
	});
}

NSArray<NSArray<NSValue *> *> *MMLPresentationGroupAlignments(id value)
{
	if ([value isKindOfClass:NSArray.class])
		return value;
	if (![value isKindOfClass:NSString.class])
		return nil;

	NSMutableArray *groups = [NSMutableArray new];
	NSArray *parts = [value componentsSeparatedByString:@"}"];
	if (MMLPresentationAttributeWords(parts.lastObject).count)
		return nil;
	for (NSString *part in parts)
	{
		NSArray *pieces = [part componentsSeparatedByString:@"{"];
		if (pieces.count == 1 && !MMLPresentationAttributeWords(part).count)
			continue;
		if (pieces.count != 2 || MMLPresentationAttributeWords(pieces.firstObject).count)
			return nil;
		NSArray *group = MMLPresentationValueList(pieces.lastObject, ^id(NSString *word) {
			return [NSValue valueWithMMLpGroupAlignment:MMLPresentationGroupAlignment(word, MMLpGroupAlignmentLeft)];
		});
		if (!group.count)
			return nil;
		[groups addObject:group];
	}
	return [groups copy];
}

NSArray<NSValue *> *MMLPresentationLineStyles(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) {
		return [NSValue valueWithMMLpLinestyle:MMLPresentationLineStyle(word)];
	});
}

NSArray<NSNumber *> *MMLPresentationNumbers(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) { return MMLNumberFromAttributeValue(word); });
}

NSArray<NSNumber *> *MMLPresentationBooleans(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) {
		if ([word isEqual:@"true"])
			return @YES;
		return [word isEqual:@"false"] ? @NO : nil;
	});
}

NSArray<NSValue *> *MMLPresentationColumnWidths(id value)
{
	return MMLPresentationValueList(value, ^id(NSString *word) {
		NSUInteger index = MMLAttributeIndex(word, @[@"auto", @"fit"], NSNotFound);
		if (index == NSNotFound)
			return MMLNumberFromAttributeValue(word);
		return [NSValue valueWithMMLpColumnWidth:(MMLpColumnWidth)index];
	});
}

id MMLPresentationLineThickness(id value)
{
	if ([value isKindOfClass:NSValue.class])
		return value;
	NSUInteger index = MMLAttributeIndex(value, @[@"thin", @"medium", @"thick"], NSNotFound);
	return index == NSNotFound ? MMLNumberFromAttributeValue(value) : [NSValue valueWithMMLpLineThickness:(MMLpLineThickness)index];
}

id MMLPresentationCharacterSpacing(id value)
{
	if ([value isKindOfClass:NSValue.class])
		return value;
	NSUInteger index = MMLAttributeIndex(value, @[@"loose", @"medium", @"tight"], NSNotFound);
	if (index == NSNotFound)
		return MMLNumberFromAttributeValue(value);
	return [NSValue valueWithMMLpCharSpacing:(MMLpCharSpacing)index];
}

id MMLPresentationTableAlignment(id value)
{
	if ([value isKindOfClass:NSValue.class])
		return value;
	return MMLVerticalAlignment(MMLPresentationAttributeWords(value).firstObject ?: @"axis");
}

id MMLPresentationMathSize(id value)
{
	NSUInteger index = MMLAttributeIndex(value, @[@"small", @"normal", @"big"], NSNotFound);
	if (index == NSNotFound)
		return MMLNumberFromAttributeValue(value);
	MMLpMathSize size = (MMLpMathSize)index;
	return [NSValue value:&size withObjCType:@encode(MMLpMathSize)];
}

NSValue *MMLPresentationMathVariant(id value)
{
	if ([value isKindOfClass:NSNumber.class])
	{
		NSUInteger variant = [value unsignedIntegerValue];
		return variant <= MMLpMathVariantStretched ? [NSValue valueWithMMLpMathVariant:(MMLpMathVariant)variant] : nil;
	}
	if ([value isKindOfClass:NSValue.class])
		return value;
	if ([value isKindOfClass:NSString.class])
		value = MMLTrimXMLWhitespace(value);
	NSUInteger index = MMLAttributeIndex(value, @[
		MMLNormalValueString, MMLBoldValueString, MMLItalicValueString,
		MMLBoldItalicValueString, MMLDoubleStruckValueString, MMLBoldFrakturValueString,
		MMLScriptValueString, MMLBoldScriptValueString, MMLFrakturValueString,
		MMLSansSerifValueString, MMLBoldSansSerifValueString, MMLSansSerifItalicValueString,
		MMLSansSerifBoldItalicValueString, MMLMonospaceValueString, MMLInitialValueString,
		MMLTailedValueString, MMLLoopedValueString, MMLStretchedValueString
	], NSNotFound);
	return index == NSNotFound ? nil : [NSValue valueWithMMLpMathVariant:(MMLpMathVariant)index];
}
