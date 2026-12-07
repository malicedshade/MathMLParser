//
//  MMLcTendsTo.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcTendsTo.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcTendsTo

- (id)type
{
	return self.explicitAttributes[MMLcTypeAttributeName];
}

@end
