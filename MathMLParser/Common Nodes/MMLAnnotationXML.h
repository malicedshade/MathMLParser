//
//  MMLAnnotationXML.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLAnnotationNode.h"
#import "MMLForeignXMLNode.h"
#import "MMLNodeCommonMethods.h"

/// This element holds XML based markup for extra representations within a `semantics` element.
@interface MMLAnnotationXML : MMLAnnotationNode <MMLNodeCommonMethods>

/// `annotation-xml.model = (MathExpression | anyElement)*`
@property (strong, nonnull, readonly) NSArray<__kindof MMLNode *> *model;

@end
