#import <XCTest/XCTest.h>

#import "MML3Parser.h"

@interface Milestone1Tests : XCTestCase
@end

@implementation Milestone1Tests

- (void)testPublicInitializerConstructsMathRoot
{
	MMLMathNode *root = [[MMLMathNode alloc] initWithExpressions:@[]
		andAttributes:@{
			MMLIdentifierAttributeName: @"root",
			MMLNamespaceURIAttributeName: MMLNamespaceValueString
		}];
	XCTAssertNotNil(root);
	XCTAssertEqual(root.expressions.count, 0);
	XCTAssertEqualObjects(root.ID, @"root");
	XCTAssertEqualObjects(root.namespaceURI, MMLNamespaceValueString);
}

- (void)testMalformedXMLWithOrWithoutAnErrorPointer
{
	MML3Parser *parser = [[MML3Parser alloc] initWithOptions:0 atLocation:nil];
	NSData *malformedXML = [@"<math><mi></math>" dataUsingEncoding:NSUTF8StringEncoding];
	NSError *error = nil;
	XCTAssertNil([parser parse:malformedXML mode:MMLParsingModeDefault error:&error]);
	XCTAssertEqualObjects(error.domain, MMLParseErrorDomain);
	XCTAssertEqual(error.code, MMLParseErrorMalformedXML);
	XCTAssertNil([parser parse:malformedXML mode:MMLParsingModeDefault error:NULL]);
}

@end
