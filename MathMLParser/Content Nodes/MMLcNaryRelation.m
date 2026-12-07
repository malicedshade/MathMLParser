//
//  MMLcNaryRelation.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcNaryRelation.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNaryRelation

- (instancetype)initWithType:(MMLNaryRelationType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNaryRelationType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNaryRelationType)type
{
	return (MMLNaryRelationType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
