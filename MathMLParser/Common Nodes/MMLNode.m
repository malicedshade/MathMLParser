//
//  MMLNode.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLNode.h"

@implementation MMLNode

- (instancetype)init
{
	NSString *reason = [NSString stringWithFormat:@"%@ is an abstract class; do not init directly, use subclasses instead.", self.className];
	
	@throw [NSException exceptionWithName:NSInternalInconsistencyException
								   reason:reason
								 userInfo:nil];
}

@end
