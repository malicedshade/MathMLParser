//
//  MMLpStackGroup.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLPresentationNode.h"

@interface MMLpStackGroup : MMLPresentationNode

@property (readonly) NSInteger position;
@property (readonly) NSInteger shift;

@property (strong, nullable, readonly) NSArray *stackExpression;

@end
