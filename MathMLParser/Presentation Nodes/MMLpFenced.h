//
//  MMLpFenced.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/19/24.
//

#import "MMLPresentationNode.h"

@interface MMLpFenced : MMLPresentationNode

@property (strong, nullable, readonly) NSString *open;
@property (strong, nullable, readonly) NSString *close;
@property (strong, nullable, readonly) NSArray<NSString *> *separators;

@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *expressions;

- (nullable NSString *)separatorAfterExpressionAtIndex:(NSUInteger)index;

@end

