//
//  MMLcBinaryLogical.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcBinaryLogical.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcBinaryLogical

- (instancetype)initWithType:(MMLBinaryLogicType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLBinaryLogicType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLBinaryLogicType)type
{
	return (MMLBinaryLogicType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
