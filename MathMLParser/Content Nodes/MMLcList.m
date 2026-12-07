//
//  MMLcList.m
//  MathMLParser
//
//  Created by some pathetic loser on 5/4/24.
//

#import "MMLcList.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcList

- (MMLcBindVar *)bVarQ
{
	return (MMLcBindVar *)self.boundVariableChildren.firstObject;
}

- (id)domainQ
{
	return self.qualifierChildren;
}

- (id)contentExpression
{
	return self.argumentChildren;
}

- (MMLcOrder)order
{
	return [self.explicitAttributes[@"order"] isEqual:@"lexicographic"] ? MMLcOrderLexicographic : MMLcOrderNumeric;
}

@end