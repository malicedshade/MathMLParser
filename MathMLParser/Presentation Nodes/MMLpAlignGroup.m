//
//  MMLpAlignGroup.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpAlignGroup.h"
#import "MMLPresentationNode+Internal.h"

@implementation MMLpAlignGroup

- (MMLpGroupAlignment)groupAlign
{
	return MMLPresentationGroupAlignment(self.explicitAttributes[MMLGroupAlignAttributeName], MMLpGroupAlignmentLeft);
}

@end
