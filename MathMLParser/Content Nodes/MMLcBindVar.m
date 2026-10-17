//
//  MMLcBindVar.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBindVar.h"

@interface MMLcBindVar()

@property (readwrite) id identifier;
@property (readwrite) MMLcDegree *degree;

@end

@implementation MMLcBindVar

+ (nullable instancetype)createWithIdentifier:(nullable id)iden
									   degree:(nullable MMLcDegree *)degree
								andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcBindVar alloc] initWithIdentifier:iden degree:degree andAttributes:attrDict];
}

- (nullable instancetype)initWithIdentifier:(nullable id)iden
									 degree:(nullable MMLcDegree *)degree
							  andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	self = [super init];
	
	if(self)
	{
		[self setIdentifier:iden];
		[self setDegree:degree];
	}
	
	return self;
}

@end
