//
//  MMLpAlignMark.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

typedef NS_ENUM(NSUInteger, MMLEdge) {
	MMLEdgeLeft = MMLpAlignLeft,
	MMLEdgeRight = MMLpAlignRight
};

@interface MMLpAlignMark : MMLPresentationNode

@property (readonly) MMLEdge edge;

@end
