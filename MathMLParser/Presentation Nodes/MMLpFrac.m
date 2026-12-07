//
//  MMLpFrac.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpFrac.h"
#import "MMLNode+Internal.h"
#import "MMLPresentationNode+Internal.h"

static MMLpAlign MMLFractionAlignment(id alignment)
{
	if ([alignment isEqual:MMLLeftValueString])
		return MMLpAlignLeft;
	if ([alignment isEqual:MMLRightValueString])
		return MMLpAlignRight;
	return MMLpAlignCenter;
}

@implementation MMLpFrac

- (instancetype)initWithExpressions:(NSArray<MMLNode *> *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	if (expressions.count != 2 || !MMLContentsAreMathExpressions(expressions))
		return nil;

	return [super initWithElementName:MMLFracElementName contents:expressions attributes:attributes];
}

+ (instancetype)createWithExpressions:(NSArray<MMLNode *> *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (MMLNode *)num
{
	return self.contents[0];
}

- (MMLNode *)denom
{
	return self.contents[1];
}

- (id)lineThickness
{
	// NOTE: The explicit attribute also retains length strings with units.
	return MMLPresentationLineThickness(self.explicitAttributes[MMLLineThicknessAttributeName] ?: MMLMediumValueString);
}

- (MMLpAlign)numAlign
{
	return MMLFractionAlignment(self.explicitAttributes[MMLNumeratorAlignAttributeName]);
}

- (MMLpAlign)denomAlign
{
	return MMLFractionAlignment(self.explicitAttributes[MMLDenominatorAlignAttributeName]);
}

- (BOOL)bevelled
{
	id bevelled = self.explicitAttributes[MMLBevelledAttributeName];
	if ([bevelled isKindOfClass:NSNumber.class])
		return [bevelled boolValue];
	return [bevelled isEqual:MMLTrueValueString];
}

@end
