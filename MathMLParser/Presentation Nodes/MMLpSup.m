//
//  MMLpSup.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpSup.h"
#import "MMLNode+Internal.h"

@implementation MMLpSup

- (instancetype)initWithExpressions:(NSArray *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	if (expressions.count != 2 || !MMLContentsAreMathExpressions(expressions))
		return nil;
	return [super initWithElementName:MMLSuperscriptElementName contents:expressions attributes:attributes];
}

+ (instancetype)createWithExpressions:(NSArray *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (MMLNode *)base
{
	return self.contents[0];
}

- (MMLNode *)superscript
{
	return self.contents[1];
}

- (NSNumber *)shift
{
	return MMLNumberFromAttributeValue(self.explicitAttributes[MMLSuperscriptShiftAttributeName]);
}

@end
