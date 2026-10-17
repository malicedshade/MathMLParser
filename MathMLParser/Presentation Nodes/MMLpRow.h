//
//  MMLpRow.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

@interface MMLpRow : MMLPresentationNode

@property MMLpMathDirection dir;
@property (strong, nullable) NSArray<__kindof MMLPresentationNode *> *expressions;

@end

