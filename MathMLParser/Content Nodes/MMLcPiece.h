//
//  MMLcPiece.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

@interface MMLcPiece : MMLContentNode

@property (strong, nullable, readonly) MMLNode *result;
@property (strong, nullable, readonly) MMLNode *caseExp;

@end
