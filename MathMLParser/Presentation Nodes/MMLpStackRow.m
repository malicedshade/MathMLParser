//
//  MMLpStackRow.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStackRow.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpStackRow

- (NSInteger)position
{
	return [self numberForAttribute:MMLPositionAttributeName].integerValue;
}

- (NSArray *)stackExpression
{
	return self.contents;
}

@end
