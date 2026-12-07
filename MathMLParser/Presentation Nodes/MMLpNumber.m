//
//  MMLpNumber.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpNumber.h"
#import "MMLpToken+Internal.h"

@implementation MMLpNumber

+ (NSString *)tokenElementName
{
	return MMLNumberElementName;
}

@end
