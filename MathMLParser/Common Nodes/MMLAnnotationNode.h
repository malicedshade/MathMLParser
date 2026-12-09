//
//  MMLAnnotationNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/24/24.
//

#import "MMLNode.h"

/// Root abstract class for `MMLAnnotation` and `MMLAnnotationXML`.
@interface MMLAnnotationNode : MMLNode

@property (copy, nullable, readonly) NSString *cd;
@property (copy, nullable, readonly) NSString *name;
/// An annotation format label such as application/openmath+xml.
@property (copy, nullable, readonly) NSString *encoding;
@property (strong, nullable, readonly) NSURL *definitionURL;
@property (strong, nullable, readonly) NSURL *src;

@end
