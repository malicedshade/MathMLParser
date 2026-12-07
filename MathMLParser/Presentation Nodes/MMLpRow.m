//
//  MMLpRow.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpRow.h"
#import "MMLNode+Internal.h"

@implementation MMLpRow

- (instancetype)initWithExpressions:(NSArray<MMLNode *> *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	if (!MMLContentsAreMathExpressions(expressions))
		return nil;

	return [super initWithElementName:MMLRowElementName contents:expressions attributes:attributes];
}

+ (instancetype)createWithExpressions:(NSArray<MMLNode *> *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (NSArray<MMLNode *> *)expressions
{
	return self.contents;
}

- (MMLpMathDirection)dir
{
	id direction = self.explicitAttributes[MMLDirectionAttributeName];
	if ([direction isKindOfClass:NSValue.class] && ![direction isKindOfClass:NSNumber.class])
		return [direction MMLpMathDirection];
	return [direction isEqual:MMLRtLValueString] ? MMLpDirectionRightToLeft : MMLpDirectionLeftToRight;
}

@end
