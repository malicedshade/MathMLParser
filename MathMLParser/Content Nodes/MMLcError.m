//
//  MMLcError.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcError.h"
#import "MMLNode+Internal.h"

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
	self = [super initWithCommonAttributes:nil];
	
	if(self)
	{
		[self setSymbol:sym];
		[self setContext:context];
	}
	
	return self;
}

@end
