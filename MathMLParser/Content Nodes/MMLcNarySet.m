//
//  MMLcNarySet.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcNarySet.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNarySet

- (instancetype)initWithType:(MMLNarySetType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNarySetType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNarySetType)type
{
	return (MMLNarySetType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
