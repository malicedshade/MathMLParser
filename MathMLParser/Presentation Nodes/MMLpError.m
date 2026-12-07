//
//  MMLpError.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/14/24.
//

#import "MMLpError.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpError

- (NSArray<MMLNode *> *)impliedMrow
{
	return self.contents;
}

@end
