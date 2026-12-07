//
//  MMLcNaryLogical.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcNaryLogical.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNaryLogical

- (instancetype)initWithType:(MMLNaryLogicalType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNaryLogicalType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNaryLogicalType)type
{
	return (MMLNaryLogicalType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
