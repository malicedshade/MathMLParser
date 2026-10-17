//
//  MMLpPadded.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/14/24.
//

#import "MMLPresentationNode.h"

@interface MMLpPadded : MMLPresentationNode

@property (strong, nullable, readonly) NSNumber *height;
@property (strong, nullable, readonly) NSNumber *depth;
@property (strong, nullable, readonly) NSNumber *width;
@property (strong, nullable, readonly) NSNumber *lSpace;
@property (strong, nullable, readonly) NSNumber *vOffset;

@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *impliedMrow;

@end
