//
//  MMLpPhantom.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/19/24.
//

#import "MMLPresentationNode.h"

@interface MMLpPhantom : MMLPresentationNode

@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *impliedMrow;

@end

