//
//  MMLpPhantom.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/19/24.
//

#import "MMLpPhantom.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpPhantom

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

@end
