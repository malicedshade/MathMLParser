#import "MMLNode.h"

NS_ASSUME_NONNULL_BEGIN

/// An XML element outside the MathML namespace, preserved within an XML annotation.
@interface MMLForeignXMLNode : MMLNode

@property (copy, readonly) NSString *qualifiedName;

/// In-scope prefix bindings at this element. The empty key denotes the default namespace.
@property (copy, readonly) NSDictionary<NSString *, NSString *> *namespaceBindings;

- (nullable instancetype)initWithLocalName:(NSString *)localName
							 qualifiedName:(NSString *)qualifiedName
							 namespaceURI:(NSString *)namespaceURI
							namespaceBindings:(NSDictionary<NSString *, NSString *> *)namespaceBindings
								   contents:(NSArray *)contents
								 attributes:(NSDictionary<NSString *, id> *)attributes;

@end

NS_ASSUME_NONNULL_END
