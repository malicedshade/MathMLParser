//
//  MMLpSup.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"
#import "MMLNodeCommonMethods.h"

@interface MMLpSup : MMLPresentationNode <MMLNodeCommonMethods>

@property (strong, nullable, readonly) NSNumber *shift;

@property (strong, nonnull, readonly) MMLNode *base;
@property (strong, nonnull, readonly) MMLNode *superscript;

@end

