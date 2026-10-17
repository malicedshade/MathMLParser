//
//  MMLpFrac.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"
#import "MMLpSLine.h"

@interface MMLpFrac : MMLPresentationNode

/// Either `NSValue` holding MMLpLineThickness or an `NSNumber`.
@property (strong, nullable, readonly) id lineThickness;
@property (readonly) MMLpAlign numAlign;
@property (readonly) MMLpAlign denomAlign;
@property (readonly) BOOL bevelled;

@property (strong, nullable, readonly) __kindof MMLPresentationNode *num;
@property (strong, nullable, readonly) __kindof MMLPresentationNode *denom;

@end

