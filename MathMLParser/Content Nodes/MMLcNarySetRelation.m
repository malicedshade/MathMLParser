//
//  MMLcNarySetRelation.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcNarySetRelation.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNarySetRelation

- (instancetype)initWithType:(MMLNarySetRelationType)type
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:nil];
}

+ (instancetype)createWithType:(MMLNarySetRelationType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNarySetRelationType)type
{
	return (MMLNarySetRelationType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
