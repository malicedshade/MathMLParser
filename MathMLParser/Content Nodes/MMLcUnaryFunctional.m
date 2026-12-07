//
//  MMLcUnaryFunctional.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcUnaryFunctional.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcUnaryFunctional

- (instancetype)initWithType:(MMLUnaryFunctionalType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLUnaryFunctionalType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLUnaryFunctionalType)type
{
	return (MMLUnaryFunctionalType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
