//
//  MMLpError.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/14/24.
//

#import "MMLPresentationNode.h"

NS_ASSUME_NONNULL_BEGIN

@interface MMLpError : MMLPresentationNode

@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *impliedMrow;

@end

NS_ASSUME_NONNULL_END
