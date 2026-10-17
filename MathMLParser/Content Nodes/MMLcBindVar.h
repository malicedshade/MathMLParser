//
//  MMLcBindVar.h
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLContentNode.h"
#import "MMLSemantics.h"
#import "MMLcDegree.h"

/// @warning When providing the content through your array make sure that you have the identifier at index 0, and the degree at index 1, if it exists.
@interface MMLcBindVar : MMLContentNode

// Strict
/// Either `MMLcIdentifier` or 'MMLSemantics'.
@property (strong, nullable, readonly) id identifier;

// Full
@property (strong, nullable, readonly) MMLcDegree *degree;

+ (nullable instancetype)createWithIdentifier:(nullable id)iden
									   degree:(nullable MMLcDegree *)degree
								andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict;
- (nullable instancetype)initWithIdentifier:(nullable id)iden
									 degree:(nullable MMLcDegree *)degree
							  andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict;

@end
