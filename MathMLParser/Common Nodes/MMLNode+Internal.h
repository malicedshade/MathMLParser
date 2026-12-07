#import "MMLNode.h"

@interface MMLNode ()

- (nullable instancetype)initWithElementName:(nonnull NSString *)localName
									contents:(nonnull NSArray *)contents
								  attributes:(nullable NSDictionary<NSString *, id> *)attributes NS_DESIGNATED_INITIALIZER;

- (nullable instancetype)nodeWithReplacementContents:(nonnull NSArray *)contents;
- (nonnull NSDictionary<NSString *, id> *)constructionAttributes;

@end

BOOL MMLContentsAreMathExpressions(NSArray * _Nonnull contents);
