//
//  MMLcShare.m
//  MathMLParser
//
//  Created by Alice Roldán on 1/13/24.
//

#import "MMLcShare.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

@interface MMLcShare()

@property (readwrite) NSURL *src;

@end

@implementation MMLcShare

- (nullable instancetype)createWithSource:(nullable NSURL *)src 
							andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcShare alloc] initWithSource:src andAttributes:attrDict];
}

- (nullable instancetype)initWithSource:(nullable NSURL *)src 
						  andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	self = [super initWithElementName:MMLcShareElementName contents:@[] attributes:attrDict];
	
	if(self)
	{
		[self setSrc:src];
	}
	
	return self;
}

@end
