//
//  MMLcPiece.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcPiece.h"
#import "MMLContentNode+Internal.h"

@implementation MMLcPiece

- (MMLNode *)result
{
	return self.contents[0];
}

- (MMLNode *)caseExp
{
	return self.contents[1];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 2);
}

@end
