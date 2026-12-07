//
//  MMLcNaryStats.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcNaryStats.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNaryStats

- (instancetype)initWithType:(MMLNaryStatsType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNaryStatsType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNaryStatsType)type
{
	return (MMLNaryStatsType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
