//
//  MMLpRow.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"
#import "MMLNodeCommonMethods.h"

@interface MMLpRow : MMLPresentationNode <MMLNodeCommonMethods>

@property (readonly) MMLpMathDirection dir;
@property (strong, nonnull, readonly) NSArray<MMLNode *> *expressions;

@end

