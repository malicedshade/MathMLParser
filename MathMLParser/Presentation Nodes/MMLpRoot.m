//
//  MMLpRoot.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpRoot.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpRoot

- (NSArray<MMLNode *> *)radicand
{
	return @[self.contents[0]];
}

- (NSArray<MMLNode *> *)index
{
	return @[self.contents[1]];
}

@end