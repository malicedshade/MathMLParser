//
//  MMLcBytes.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLContentNode.h"

@interface MMLcBytes : MMLContentNode

/// The spec says this has to a 64 bit binary number.
@property (copy, nonnull, readonly) NSString *base64Text;
@property (strong, nullable, readonly) NSData *data;

- (nullable instancetype)initWithBase64Text:(nonnull NSString *)text
							  andAttributes:(nonnull NSDictionary<NSString *, id> *)attributes;

@end
