//
//  MMLcUnaryLinearAlgebra.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcUnaryLinearAlgebra.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcUnaryLinearAlgebra

- (instancetype)initWithType:(MMLUnaryLinAlgType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLUnaryLinAlgType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLUnaryLinAlgType)type
{
	return (MMLUnaryLinAlgType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
