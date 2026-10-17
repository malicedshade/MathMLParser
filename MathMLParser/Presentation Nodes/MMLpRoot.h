//
//  MMLpRoot.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

@interface MMLpRoot : MMLPresentationNode

@property (strong, nullable, readonly) NSArray<__kindof MMLPresentationNode *> *index;
@property (strong, nullable, readonly) NSArray<__kindof MMLPresentationNode *> *radicand;

@end