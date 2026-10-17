//
//  MMLpUnderOver.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpUnderOver : MMLPresentationNode

@property BOOL accent;
@property BOOL accentUnder;
@property MMLpAlign align;

@property (strong, nullable, readonly) __kindof MMLPresentationNode *base;
@property (strong, nullable, readonly) __kindof MMLPresentationNode *underscript;
@property (strong, nullable, readonly) __kindof MMLPresentationNode *overscript;

@end
