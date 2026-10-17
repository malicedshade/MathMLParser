//
//  MMLcPiecewise.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"
#import "MMLcPiece.h"
#import "MMLcOtherwise.h"

@interface MMLcPiecewise : MMLContentNode

@property (strong, nullable, readonly) NSArray<MMLcPiece *> *pieces;
@property (strong, nullable, readonly) MMLcOtherwise *otherwise;

@end
