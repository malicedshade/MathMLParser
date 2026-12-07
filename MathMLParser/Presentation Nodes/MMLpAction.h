//
//  MMLpAction.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLPresentationNode.h"

@interface MMLpAction : MMLPresentationNode

@property (strong, nullable, readonly) NSString *actionType;
@property (readonly) NSUInteger selection;

/// This array must have at least 1 element.
@property (strong, nullable, readonly) NSArray *subExpressions;

@end
