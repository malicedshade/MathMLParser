//
//  MMLpUnder.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpUnder : MMLPresentationNode

@property (readonly) BOOL accent;
@property (readonly) MMLpAlign align;

@property (strong, nullable, readonly) MMLNode *base;
@property (strong, nullable, readonly) MMLNode *underscript;

@end
