//
//  MMLcConstantArith.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcConstantArith.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcConstantArith

- (instancetype)initWithType:(MMLConstantArithType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLConstantArithType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLConstantArithType)type
{
	return (MMLConstantArithType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
