//
//  MMLcShare.h
//  MathMLParser
//
//  Created by Alice Roldán on 1/13/24.
//

#import "MMLContentNode.h"

@interface MMLcShare : MMLContentNode

@property (strong, nullable, readonly) NSURL *src;

- (nullable instancetype)createWithSource:(nullable NSURL *)src
							andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;

- (nullable instancetype)initWithSource:(nullable NSURL *)src
						  andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;

@end
