//
//  MMLpAction.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpAction.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpAction

- (NSString *)actionType
{
	return self.explicitAttributes[MMLActionTypeAttributeName];
}

- (NSUInteger)selection
{
	return ([self numberForAttribute:MMLSelectionAttributeName] ?: @(1)).unsignedIntegerValue;
}

- (NSArray *)subExpressions
{
	return self.contents;
}

@end
