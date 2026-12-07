//
//  MMLpFenced.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/19/24.
//

#import "MMLpFenced.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpFenced

- (NSArray<MMLNode *> *)expressions
{
	return self.contents;
}

- (NSString *)open
{
	NSString *value = self.explicitAttributes[MMLOpenAttributeName] ?: @"(";
	return [MMLPresentationAttributeWords(value) componentsJoinedByString:@" "];
}

- (NSString *)close
{
	NSString *value = self.explicitAttributes[MMLCloseAttributeName] ?: @")";
	return [MMLPresentationAttributeWords(value) componentsJoinedByString:@" "];
}

- (NSArray<NSString *> *)separators
{
	NSString *value = self.explicitAttributes[MMLSeparatorsAttributeName] ?: @",";
	NSString *characters = [MMLPresentationAttributeWords(value) componentsJoinedByString:@""];
	NSMutableArray<NSString *> *separators = [NSMutableArray new];
	for (NSUInteger index = 0; index < characters.length;)
	{
		unichar first = [characters characterAtIndex:index];
		NSUInteger length = first >= 0xD800 && first <= 0xDBFF && index + 1 < characters.length ? 2 : 1;
		[separators addObject:[characters substringWithRange:NSMakeRange(index, length)]];
		index += length;
	}
	return [separators copy];
}

- (NSString *)separatorAfterExpressionAtIndex:(NSUInteger)index
{
	if (self.contents.count < 2 || index >= self.contents.count - 1)
		return nil;
	NSArray<NSString *> *separators = self.separators;
	return index < separators.count ? separators[index] : separators.lastObject;
}

@end
