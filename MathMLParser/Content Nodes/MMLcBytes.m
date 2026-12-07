//
//  MMLcBytes.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcBytes.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"

@interface MMLcBytes()

@property (readwrite) NSNumber *base64;

@end

@implementation MMLcBytes

// NOTE: The legacy numeric constructors have no XML Base64 text to preserve.

+ (nonnull instancetype)createWithBase64Binary:(NSUInteger)u64
{
	return [[MMLcBytes alloc] initWithBase64Binary:u64];
}

- (nonnull instancetype)initWithBase64Binary:(NSUInteger)u64
{
	self = [super initWithElementName:MMLcBytesElementName contents:@[] attributes:nil];
	
	if(self)
	{
		[self setBase64:@(u64)];
	}
	
	return self;
}

+ (nonnull instancetype)createWithBase64Number:(nonnull NSNumber *)n64
{
	return [[MMLcBytes alloc] initWithBase64Number:n64];
}

- (nonnull instancetype)initWithBase64Number:(nonnull NSNumber *)n64
{
	self = [super initWithElementName:MMLcBytesElementName contents:@[] attributes:nil];
	
	if(self)
	{
		[self setBase64:n64];
	}
	
	return self;
}

@end
