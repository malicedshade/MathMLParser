//
//  MMLcSet.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcSet.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcSet

- (NSString *)type
{
	return self.explicitAttributes[MMLcTypeAttributeName];
}

- (NSArray<MMLcBindVar *> *)bounds
{
	return (NSArray *)self.boundVariableChildren;
}

- (NSArray *)domains
{
	return self.qualifierChildren;
}

- (NSArray<MMLNode *> *)expressions
{
	return self.argumentChildren;
}

@end
