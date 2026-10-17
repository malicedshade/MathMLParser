//
//  MMLAnnotationNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/24/24.
//

#import "MMLNode.h"

/// Root abstract class for `MMLAnnotation` and `MMLAnnotationXML`.
@interface MMLAnnotationNode : MMLNode

@property (strong, nullable) NSString *cd;
@property (strong, nullable) NSString *name;
@property NSStringEncoding encoding;
@property (strong, nullable) NSURL *definitionURL;
@property (strong, nullable) NSURL *src;

@end
