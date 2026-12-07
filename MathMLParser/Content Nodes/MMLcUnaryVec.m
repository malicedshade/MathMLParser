//
//  MMLcUnaryVec.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcUnaryVec.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcUnaryVec

- (instancetype)initWithType:(MMLUnaryVecType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLUnaryVecType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLUnaryVecType)type
{
	return (MMLUnaryVecType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
