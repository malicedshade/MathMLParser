//
//  MMLpEnclose.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLpEnclose.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpEnclose

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

- (NSString *)notation
{
	return self.explicitAttributes[MMLNotationAttributeName] ?: @"longdiv";
}

@end
