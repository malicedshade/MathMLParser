//
//  MMLpSubSup.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"

@interface MMLpSubSup : MMLPresentationNode

@property (strong, nullable, readonly) NSNumber *subShift;
@property (strong, nullable, readonly) NSNumber *supShift;

@property (strong, nullable, readonly) MMLNode *base;
@property (strong, nullable, readonly) MMLNode *subscript;
@property (strong, nullable, readonly) MMLNode *superscript;

@end

