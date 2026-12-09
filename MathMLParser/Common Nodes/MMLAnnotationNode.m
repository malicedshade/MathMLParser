//
//  MMLAnnotationNode.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/24/24.
//

#import "MMLAnnotationNode.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@implementation MMLAnnotationNode

- (NSString *)cd { return self.explicitAttributes[@"cd"]; }
- (NSString *)name { return self.explicitAttributes[MMLNameAttributeName]; }
- (NSString *)encoding { return self.explicitAttributes[MMLEncodingAttributeName]; }
- (NSURL *)definitionURL { return [self resolvedURLForAttribute:MMLDefURLAttributeName]; }
- (NSURL *)src { return [self resolvedURLForAttribute:MMLSourceAttributeName]; }

@end
