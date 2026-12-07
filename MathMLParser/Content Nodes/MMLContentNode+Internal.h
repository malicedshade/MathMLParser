#import "MMLContentNode.h"

FOUNDATION_EXPORT Class _Nullable MMLContentClassForElement(NSString * _Nonnull name);
FOUNDATION_EXPORT NSArray<NSString *> * _Nonnull MMLContentElementNamesForClass(Class _Nonnull nodeClass);
FOUNDATION_EXPORT MMLContentNode * _Nullable MMLCreateContentNode(NSString * _Nonnull name,
	NSArray * _Nonnull contents, NSDictionary<NSString *, id> * _Nonnull attributes);
FOUNDATION_EXPORT BOOL MMLContentAllowsText(NSString * _Nonnull name);
FOUNDATION_EXPORT BOOL MMLIsContentExpression(id _Nullable item);
FOUNDATION_EXPORT BOOL MMLIsContentQualifier(id _Nullable item, BOOL domainOnly);
FOUNDATION_EXPORT BOOL MMLContentChildHasName(id _Nullable item, NSString * _Nonnull name);
FOUNDATION_EXPORT BOOL MMLContentChildrenAreExpressions(NSArray * _Nonnull contents);
FOUNDATION_EXPORT BOOL MMLContentChildrenAreText(NSArray * _Nonnull contents);
FOUNDATION_EXPORT BOOL MMLIsPresentationTokenChild(id _Nullable item);
FOUNDATION_EXPORT NSString * _Nonnull MMLContentTrimXMLWhitespace(NSString * _Nonnull text);
FOUNDATION_EXPORT BOOL MMLContentTextMatchesPattern(NSString * _Nullable text, NSString * _Nonnull pattern);
FOUNDATION_EXPORT NSString * _Nullable MMLContentExpressionCountViolation(NSArray * _Nonnull contents, NSUInteger count);
FOUNDATION_EXPORT NSString * _Nullable MMLContentSequenceRuleViolation(NSArray * _Nonnull contents,
	NSUInteger start, BOOL strict, BOOL domainOnly, NSUInteger requiredBodyCount);

@interface MMLContentNode ()

/// Nil identifies a Full-only node. An empty array allows Strict with common attributes.
- (nullable NSArray<NSString *> *)strictContentAttributeNames;
- (nullable NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode;

- (nonnull NSArray<MMLNode *> *)boundVariableChildren;
- (nonnull NSArray<MMLNode *> *)qualifierChildren;
- (nonnull NSArray<MMLNode *> *)argumentChildren;

@end
