//
//  MMLAnnotation.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLAnnotationNode.h"
#import "MMLNodeCommonMethods.h"

/// This element holds non-XML markup for extra representations within a `semantics` element.
@interface MMLAnnotation : MMLAnnotationNode <MMLNodeCommonMethods>

@property (strong, nonnull, readonly) NSString *text;

- (nullable instancetype)initWithText:(nonnull NSString *)text
						andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;
+ (nullable instancetype)createWithText:(nonnull NSString *)text
						  andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;

@end
