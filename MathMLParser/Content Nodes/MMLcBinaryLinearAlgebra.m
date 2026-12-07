//
//  MMLcBinaryLinearAlgebra.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcBinaryLinearAlgebra.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcBinaryLinearAlgebra

- (instancetype)initWithType:(MMLBinaryLinAlgType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLBinaryLinAlgType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLBinaryLinAlgType)type
{
	return (MMLBinaryLinAlgType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
