//
//  MMLcBytes.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcBytes : MMLContentNode

/// The spec says this has to a 64 bit binary number.
@property (strong, nonnull, readonly) NSNumber *base64;

- (nonnull instancetype)initWithBase64Binary:(NSUInteger)u64;
+ (nonnull instancetype)createWithBase64Binary:(NSUInteger)u64;
- (nonnull instancetype)initWithBase64Number:(nonnull NSNumber *)n64;
+ (nonnull instancetype)createWithBase64Number:(nonnull NSNumber *)n64;

@end
