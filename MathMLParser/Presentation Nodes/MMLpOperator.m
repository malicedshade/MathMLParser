//
//  MMLpOperator.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpOperator.h"
#import "MMLpToken+Internal.h"

@implementation MMLpOperator

+ (NSString *)tokenElementName
{
	return MMLOperatorElementName;
}

- (MMLpOperatorForm)form
{
	id form = self.explicitAttributes[MMLFormAttributeName];
	if ([form isEqual:MMLPrefixValueString])
		return MMLpOperatorFormPrefix;
	if ([form isEqual:MMLPostfixValueString])
		return MMLpOperatorFormPostfix;
	return MMLpOperatorFormInfix;
}

@end
