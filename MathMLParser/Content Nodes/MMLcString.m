//
//  MMLcString.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcString.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

@implementation MMLcString

- (NSString *)text
{
	return self.contents.firstObject;
}

+ (nullable instancetype)createWithString:(NSString *)str
{
	return [[MMLcString alloc] initWithString:str];
}

- (nullable instancetype)initWithString:(NSString *)str
{
	return [super initWithElementName:MMLcStringElementName contents:@[str] attributes:nil];
}

@end
