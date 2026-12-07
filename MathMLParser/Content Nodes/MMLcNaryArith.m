//
//  MMLcNaryArith.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcNaryArith.h"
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
	NSArray<NSString *> *elementNames = @[
		MMLPlusElementName, MMLTimesElementName, MMLGCDElementName, MMLLCMElementName
	];
	if (type >= elementNames.count)
		return nil;

	self = [super initWithElementName:elementNames[type] contents:@[] attributes:attributes];
	if (self)
		_type = type;
	return self;
}

+ (instancetype)createWithType:(MMLNaryArithType)type
{
	return [[self alloc] initWithType:type];
}

@end
