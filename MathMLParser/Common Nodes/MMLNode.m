//
//  MMLNode.m
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLNode

- (instancetype)initWithCommonAttributes:(NSDictionary<NSString *, id> *)attributes
{
	self = [super init];
	if (self)
	{
		if ([self class] == [MMLNode class])
		{
			[NSException raise:NSInternalInconsistencyException
						format:@"MMLNode is abstract. Construct a concrete subclass."];
		}

		_ID = [attributes[MMLIdentifierAttributeName] copy];
		_xref = [attributes[MMLXReferenceAttributeName] copy];
		_xmlClass = [attributes[MMLClassAttributeName] copy];
		_style = [attributes[MMLStyleAttributeName] copy];
		_href = [attributes[MMLHReferenceAttributeName] copy];
		_namespaceURI = [attributes[MMLNamespaceURIAttributeName] copy];
	}
	return self;
}

@end
