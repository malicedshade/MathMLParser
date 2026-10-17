//
//  MMLpUnder.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpUnder : MMLPresentationNode

@property BOOL accent;
@property MMLpAlign align;

@property (strong, nullable, readonly) __kindof MMLPresentationNode *base;
@property (strong, nullable, readonly) __kindof MMLPresentationNode *underscript;

@end
