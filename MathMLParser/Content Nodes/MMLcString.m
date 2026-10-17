//
//  MMLcString.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcString.h"

@interface MMLcString()

@property (readwrite) NSString *text;

@end

@implementation MMLcString

+ (nullable instancetype)createWithString:(NSString *)str
{
	return [[MMLcString alloc] initWithString:str];
}

- (nullable instancetype)initWithString:(NSString *)str
{
	self = [super init];
	
	if(self)
	{
		[self setText:str];
	}
	
	return self;
}

@end
