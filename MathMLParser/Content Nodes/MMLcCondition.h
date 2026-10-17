//
//  MMLcCondition.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

@interface MMLcCondition : MMLContentNode

@property (strong, nullable, readonly) __kindof MMLContentNode *contExp;

@end
