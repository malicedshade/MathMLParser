//
//  MMLpStackRow.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLPresentationNode.h"

@interface MMLpStackRow : MMLPresentationNode

@property NSInteger position;

@property (strong, nullable, readonly) NSArray *stackExpression;

@end

