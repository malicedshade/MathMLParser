//
//  MMLcError.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcError.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"
#import "MMLSemantics.h"

@interface MMLcError()

@property (readwrite) MMLcSymbol *symbol;
@property (readwrite) NSArray<__kindof MMLContentNode *> *context;

@end

@implementation MMLcError

+ (nullable instancetype)createWithSymbol:(nonnull MMLcSymbol *)sym
							   andContext:(nullable NSArray<__kindof MMLContentNode *> *)context
{
	return [[MMLcError alloc] initWithSymbol:sym andContext:context];
}

- (nullable instancetype)initWithSymbol:(nonnull MMLcSymbol *)sym
							 andContext:(nullable NSArray<__kindof MMLContentNode *> *)context
{
	if (![sym isKindOfClass:MMLcSymbol.class])
		return nil;
	// NOTE: A semantics element can wrap a Content expression in the context.
	for (id item in context)
	{
		if (![item isKindOfClass:MMLContentNode.class] && ![item isKindOfClass:MMLSemantics.class])
			return nil;
	}

	NSArray *contents = [@[sym] arrayByAddingObjectsFromArray:context ?: @[]];
	self = [super initWithElementName:MMLcErrorElementName contents:contents attributes:nil];
	
	if(self)
	{
		[self setSymbol:sym];
		[self setContext:[context copy]];
	}
	
	return self;
}

- (instancetype)nodeWithReplacementContents:(NSArray *)contents
{
	NSRange contextRange = NSMakeRange(1, contents.count - 1);
	NSArray *context = self.context ? [contents subarrayWithRange:contextRange] : nil;
	return [[[self class] alloc] initWithSymbol:contents.firstObject andContext:context];
}

@end
