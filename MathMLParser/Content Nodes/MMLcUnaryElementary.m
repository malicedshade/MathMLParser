//
//  MMLcUnaryElementary.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcUnaryElementary.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcUnaryElementary

- (instancetype)initWithType:(MMLUnaryElementaryType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLUnaryElementaryType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLUnaryElementaryType)type
{
	return (MMLUnaryElementaryType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
