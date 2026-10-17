//
//  MMLHelper.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/29/24.
//

#import "MMLHelper.h"

@interface MMLHelper()

@property (readwrite) NSNumberFormatter *numFormatter;

@end

@implementation MMLHelper

+ (instancetype)summon
{
	static dispatch_once_t onceToken = 0;
	static id _helper = nil;
	dispatch_once(&onceToken, ^{
		_helper = [self new];
	});
	
	return _helper;
}

- (instancetype)init
{
	self = [super init];
	
	if(self)
	{
		[self setNumFormatter:[NSNumberFormatter new]];
		[_numFormatter setNumberStyle:NSNumberFormatterDecimalStyle];
	}
	
	return self;
}

#pragma mark - MathNode
- (NSValue *)convertOverflowStringToValue:(NSString *)str
{
	NSDictionary *matchDict = @{
		MMLLinebreakValueString: [NSValue valueWithMML3OverflowValue:MMLpLinebreakOverflow],
		MMLScrollValueString: [NSValue valueWithMML3OverflowValue:MML3ScrollOverflow],
		MMLElideValueString: [NSValue valueWithMML3OverflowValue:MML3ElideOverflow],
		MMLTruncateValueString: [NSValue valueWithMML3OverflowValue:MML3TruncateOverflow],
		MMLScaleValueString: [NSValue valueWithMML3OverflowValue:MML3ScaleOverflow]
	};
	
	return ([matchDict objectForKey:str] ?: [matchDict objectForKey:MMLLinebreakValueString]);
}

- (id)convertAltImageAlignValueToObject:(NSString *)alignStr
{
	NSArray<NSString *> *allowedStrs = @[MMLTopValueString, MMLMiddleValueString, MMLBottomValueString];
	
	if([allowedStrs containsObject:alignStr.lowercaseString])
	{
		return alignStr.lowercaseString;
	}
	
	NSNumber *num = [_numFormatter numberFromString:alignStr];
	
	return (num ? num : @(0));
}

- (NSStringEncoding)convertEncodingStringToStringEncoding:(NSString *)encoding
{
	
	
	return NSUTF8StringEncoding;
}

#pragma mark - General
- (BOOL)stringIsEmpty:(NSString *)str
{
	return ((str == nil || [str isEqualToString:@""]) ? YES : NO);
}

@end
