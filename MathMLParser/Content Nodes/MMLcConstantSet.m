//
//  MMLcConstantSet.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcConstantSet.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcConstantSet

- (instancetype)initWithType:(MMLConstantSetType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLConstantSetType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLConstantSetType)type
{
	return (MMLConstantSetType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
