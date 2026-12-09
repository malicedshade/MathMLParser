#import "MMLNode.h"

FOUNDATION_EXPORT NSString * const MMLNodeSourceNamespaceKey;
FOUNDATION_EXPORT NSString * const MMLNodeBaseURLKey;

@interface MMLNode ()

- (nullable instancetype)initWithElementName:(nonnull NSString *)localName
									contents:(nonnull NSArray *)contents
								  attributes:(nullable NSDictionary<NSString *, id> *)attributes NS_DESIGNATED_INITIALIZER;

- (nullable instancetype)nodeWithReplacementContents:(nonnull NSArray *)contents;
- (nonnull NSDictionary<NSString *, id> *)constructionAttributes;
- (nullable NSURL *)resolvedURLForAttribute:(nonnull NSString *)key;

@end

BOOL MMLContentsAreMathExpressions(NSArray * _Nonnull contents);
BOOL MMLIsMathExpression(id _Nonnull item);
NSNumber * _Nullable MMLNumberFromAttributeValue(id _Nullable value);
NSString * _Nonnull MMLTrimXMLWhitespace(NSString * _Nonnull text);
BOOL MMLIsXMLNCName(id _Nullable value);
BOOL MMLIsCommonMathMLAttribute(NSString * _Nonnull name);
