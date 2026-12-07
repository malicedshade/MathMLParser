//
//  MMLpLabeledTableRow.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/21/24.
//

#import "MMLpLabeledTableRow.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpLabeledTableRow

- (MMLpTableData *)label
{
	return self.contents[0];
}

- (NSArray<MMLpTableData *> *)dataCells
{
	return [self.contents subarrayWithRange:NSMakeRange(1, self.contents.count - 1)];
}

@end
