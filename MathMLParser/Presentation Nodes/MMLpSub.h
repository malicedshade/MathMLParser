//
//  MMLpSub.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpSub : MMLPresentationNode

@property (strong, nullable, readonly) NSNumber *shift;

@property (strong, nullable, readonly) __kindof MMLPresentationNode *base;
@property (strong, nullable, readonly) __kindof MMLPresentationNode *subscript;

@end

