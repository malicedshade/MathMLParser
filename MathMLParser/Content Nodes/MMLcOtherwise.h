//
//  MMLcOtherwise.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

@interface MMLcOtherwise : MMLContentNode

@property (strong, nullable, readonly) __kindof MMLContentNode *expression;

@end
