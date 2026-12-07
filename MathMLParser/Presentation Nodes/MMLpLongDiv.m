//
//  MMLpLongDiv.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpLongDiv.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpLongDiv

- (MMLpLongDivStyle)longDivStyle
{
	return MMLPresentationLongDivisionStyle(self.explicitAttributes[MMLongDivStyleAttributeName]);
}

- (id)divisor
{
	return self.contents[0];
}

- (id)result
{
	return self.contents[1];
}

- (MMLNode *)dividend
{
	return self.contents[2];
}

- (NSArray *)stackExpression
{
	return [self.contents subarrayWithRange:NSMakeRange(2, self.contents.count - 2)];
}

@end
