//
//  MMLpSqrt.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpSqrt.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpSqrt

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

@end