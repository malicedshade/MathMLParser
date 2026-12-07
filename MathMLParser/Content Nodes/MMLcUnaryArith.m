//
//  MMLcUnaryArith.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcUnaryArith.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcUnaryArith

- (instancetype)initWithType:(MMLUnaryArithType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLUnaryArithType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLUnaryArithType)type
{
	return (MMLUnaryArithType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
