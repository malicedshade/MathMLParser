//
//  MMLcNaryConstructor.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLcNaryConstructor.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcNaryConstructor

- (MMLNaryConstructorType)type
{
	return (MMLNaryConstructorType)[MMLContentElementNamesForClass(self.class) indexOfObject:self.localName];
}

- (NSArray<MMLcBindVar *> *)bounds
{
	return (NSArray *)self.boundVariableChildren;
}

- (NSArray *)domains
{
	return self.qualifierChildren;
}

- (NSArray<MMLNode *> *)expressions
{
	return self.argumentChildren;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentSequenceRuleViolation(self.contents, 0, NO, YES, 0);
}

@end
