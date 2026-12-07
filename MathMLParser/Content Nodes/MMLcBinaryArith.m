//
//  MMLcBinaryArith.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcBinaryArith.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcBinaryArith

- (instancetype)initWithType:(MMLBinaryArithType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLBinaryArithType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLBinaryArithType)type
{
	return (MMLBinaryArithType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
