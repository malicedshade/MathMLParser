//
//  MMLcNaryMinMax.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcNaryMinMax.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNaryMinMax

- (instancetype)initWithType:(MMLNaryMinMaxType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNaryMinMaxType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNaryMinMaxType)type
{
	return (MMLNaryMinMaxType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
