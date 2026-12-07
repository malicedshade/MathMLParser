//
//  MMLcNaryArith.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcNaryArith.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContent.h"

@implementation MMLcNaryArith

- (instancetype)initWithType:(MMLNaryArithType)type
{
	return [self initWithType:type andAttributes:@{}];
}

- (instancetype)initWithType:(MMLNaryArithType)type
			   andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (type >= names.count)
		return nil;
	return [super initWithElementName:names[type] contents:@[] attributes:attributes];
}

+ (instancetype)createWithType:(MMLNaryArithType)type
{
	return [[self alloc] initWithType:type];
}

- (MMLNaryArithType)type
{
	return (MMLNaryArithType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

@end
