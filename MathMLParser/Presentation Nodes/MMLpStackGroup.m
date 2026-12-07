//
//  MMLpStackGroup.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStackGroup.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpStackGroup

- (NSInteger)position
{
	return [self numberForAttribute:MMLPositionAttributeName].integerValue;
}

- (NSInteger)shift
{
	return [self numberForAttribute:MMLShiftAttributeName].integerValue;
}

- (NSArray *)stackExpression
{
	return self.contents;
}

@end
