//
//  NSValue+MML3Common.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "NSValue+MML3Common.h"

@implementation NSValue (MML3Common)

+ (instancetype)valueWithMML3DisplayValue:(MML3DisplayValue)display
{
	return [NSValue value:&display withObjCType:@encode(MML3DisplayValue)];
}

- (MML3DisplayValue)MML3DisplayValue 
{
	MML3DisplayValue display;
	
	[self getValue:&display];
	
	return display;
}

+ (instancetype)valueWithMML3OverflowValue:(MML3OverflowValue)overflow
{
	return [NSValue value:&overflow withObjCType:@encode(MML3OverflowValue)];
}

- (MML3OverflowValue)MML3OverflowValue 
{
	MML3OverflowValue overflow;
	
	[self getValue:&overflow];
	
	return overflow;
}

@end
