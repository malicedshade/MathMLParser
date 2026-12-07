//
//  MMLpIdentifier.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLpIdentifier.h"
#import "MMLpToken+Internal.h"

@implementation MMLpIdentifier

+ (NSString *)tokenElementName
{
	return MMLpIdentifierElementName;
}

@end
