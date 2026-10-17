//
//  MMLpEnclose.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpEnclose : MMLPresentationNode

@property (strong, nullable, readonly) NSString *notation;

@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *impliedMrow;

@end

