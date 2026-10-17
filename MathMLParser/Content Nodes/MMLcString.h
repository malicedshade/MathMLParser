//
//  MMLcString.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/// Node for the element `cs` or String Literal.
@interface MMLcString : MMLContentNode

@property (strong, nonnull, readonly) NSString *text;

+ (nullable instancetype)createWithString:(NSString *)str;
- (nullable instancetype)initWithString:(NSString *)str;

@end
