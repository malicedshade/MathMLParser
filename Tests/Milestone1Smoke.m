#import "MML3Parser.h"

#include <assert.h>

#if defined(MML_CHECK_UNAVAILABLE_INITIALIZERS)
void CheckUnavailableInitializers(void)
{
	(void)[[MMLNode alloc] init];
	(void)[MMLNode new];
}
#endif

int main(void)
{
	@autoreleasepool
	{
		MMLMathNode *root = [[MMLMathNode alloc] initWithExpressions:@[]
			andAttributes:@{
				MMLIdentifierAttributeName: @"root",
				MMLNamespaceURIAttributeName: MMLNamespaceValueString
			}];
		assert(root != nil);
		assert(root.expressions.count == 0);
		assert([root.ID isEqualToString:@"root"]);
		assert([root.namespaceURI isEqualToString:MMLNamespaceValueString]);

		MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
		NSData *malformedXML = [@"<math><mi></math>" dataUsingEncoding:NSUTF8StringEncoding];
		NSError *error = nil;
		assert([parser parse:malformedXML mode:MMLParsingModeDefault error:&error] == nil);
		assert([error.domain isEqualToString:MMLParseErrorDomain]);
		assert(error.code == MMLParseErrorMalformedXML);
		assert([parser parse:malformedXML mode:MMLParsingModeDefault error:NULL] == nil);
	}
	return 0;
}
