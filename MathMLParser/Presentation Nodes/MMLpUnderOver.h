//
//  MMLpUnderOver.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpUnderOver : MMLPresentationNode

@property (readonly) BOOL accent;
@property (readonly) BOOL accentUnder;
@property (readonly) MMLpAlign align;

@property (strong, nullable, readonly) MMLNode *base;
@property (strong, nullable, readonly) MMLNode *underscript;
@property (strong, nullable, readonly) MMLNode *overscript;

@end
