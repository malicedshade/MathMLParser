#import "MMLForeignXMLNode.h"
#import "MML3NodeNamesCommon.h"
#import "MMLNode+Internal.h"

@implementation MMLForeignXMLNode

- (instancetype)initWithLocalName:(NSString *)localName
					qualifiedName:(NSString *)qualifiedName
					namespaceURI:(NSString *)namespaceURI
					namespaceBindings:(NSDictionary<NSString *, NSString *> *)namespaceBindings
					contents:(NSArray *)contents
					attributes:(NSDictionary<NSString *, id> *)attributes
{
	if (!qualifiedName.length || !namespaceURI || [namespaceURI isEqualToString:MMLNamespaceValueString])
		return nil;
	for (id child in contents)
		if (![child isKindOfClass:NSString.class] && ![child isKindOfClass:MMLForeignXMLNode.class])
			return nil;

	NSMutableDictionary *source = [attributes mutableCopy] ?: [NSMutableDictionary new];
	source[MMLNodeSourceNamespaceKey] = namespaceURI;
	self = [super initWithElementName:localName contents:contents attributes:source];
	if (self)
	{
		_qualifiedName = [qualifiedName copy];
		_namespaceBindings = [[NSDictionary alloc] initWithDictionary:namespaceBindings copyItems:YES];
	}
	return self;
}

- (instancetype)nodeWithReplacementContents:(NSArray *)contents
{
	return [[[self class] alloc] initWithLocalName:self.localName qualifiedName:self.qualifiedName
		namespaceURI:self.namespaceURI ?: @"" namespaceBindings:self.namespaceBindings
		contents:contents attributes:[self constructionAttributes]];
}

@end
