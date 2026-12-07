//
//  MMLcError.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcError.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcError

- (MMLcSymbol *)symbol
{
	return self.contents.firstObject;
}

- (NSArray<MMLContentNode *> *)context
{
	return [self.contents subarrayWithRange:NSMakeRange(1, self.contents.count - 1)];
}

+ (instancetype)createWithSymbol:(MMLcSymbol *)sym andContext:(NSArray<MMLContentNode *> *)context
{
	return [[self alloc] initWithSymbol:sym andContext:context];
}

- (instancetype)initWithSymbol:(MMLcSymbol *)sym andContext:(NSArray<MMLContentNode *> *)context
{
	if (![sym isKindOfClass:MMLcSymbol.class])
		return nil;
	// NOTE: A semantics element can wrap a Content expression in the context.
	NSArray *contents = [@[sym] arrayByAddingObjectsFromArray:context ?: @[]];
	return [self initWithExpressions:contents andAttributes:@{}];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	if (!MMLContentChildHasName(self.contents.firstObject, @"csymbol"))
		return @"cerror must begin with a csymbol.";
	return MMLContentChildrenAreExpressions(self.contents)
		? nil : @"cerror context must contain Content expressions.";
}

@end
