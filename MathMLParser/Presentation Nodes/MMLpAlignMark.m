//
//  MMLpAlignMark.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpAlignMark.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpAlignMark

- (MMLEdge)edge
{
	return [self.explicitAttributes[MMLEdgeAttributeName] isEqual:MMLRightValueString] ? MMLEdgeRight : MMLEdgeLeft;
}

@end
