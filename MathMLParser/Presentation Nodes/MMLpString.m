//
//  MMLpString.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpString.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpString

- (NSString *)lQuote
{
	return self.explicitAttributes[MMLLeftQuoteAttributeName] ?: @"\"";
}

- (NSString *)rQuote
{
	return self.explicitAttributes[MMLRightQuoteAttributeName] ?: @"\"";
}

@end
