//
//  MMLpGlyph.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

@interface MMLpGlyph : MMLPresentationNode

@property (strong, nullable, readonly) NSURL *src;
@property (readonly, nullable, readonly) NSNumber *length;
@property (readonly, nullable, readonly) NSNumber *height;
@property (readonly, nullable, readonly) NSNumber *vAlgin;
@property (readonly, nullable, readonly) NSString *alt;

@end

