//
//  MMLpFrac.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"
#import "MMLpSLine.h"
#import "MMLNodeCommonMethods.h"

@interface MMLpFrac : MMLPresentationNode <MMLNodeCommonMethods>

/// Either `NSValue` holding MMLpLineThickness or an `NSNumber`.
@property (strong, nullable, readonly) id lineThickness;
@property (readonly) MMLpAlign numAlign;
@property (readonly) MMLpAlign denomAlign;
@property (readonly) BOOL bevelled;

@property (strong, nonnull, readonly) MMLNode *num;
@property (strong, nonnull, readonly) MMLNode *denom;

@end

