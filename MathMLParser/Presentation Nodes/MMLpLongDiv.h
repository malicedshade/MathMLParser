//
//  MMLpLongDiv.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpStack.h"

@interface MMLpLongDiv : MMLPresentationNode

@property (readonly) MMLpLongDivStyle longDivStyle;

@property (strong, nullable, readonly) id divisor;
@property (strong, nullable, readonly) id result;
/// This must contain at least 1 element.
@property (strong, nullable, readonly) NSArray *stackExpression;
@property (strong, readonly, nonnull) MMLNode *dividend;

@end
