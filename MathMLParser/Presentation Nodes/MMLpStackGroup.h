//
//  MMLpStackGroup.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLPresentationNode.h"

@interface MMLpStackGroup : MMLPresentationNode

@property NSInteger position;
@property NSInteger shift;

@property (strong, nullable, readonly) NSArray *stackExpression;

@end
