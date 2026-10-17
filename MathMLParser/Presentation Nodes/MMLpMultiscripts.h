//
//  MMLpMultiscripts.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/20/24.
//

#import "MMLPresentationNode.h"
#import "MMLpPrescripts.h"

@interface MMLpMultiscripts : MMLPresentationNode

@property (strong, nullable, readonly) NSNumber *subShift;
@property (strong, nullable, readonly) NSNumber *supShift;

@property (strong, nullable, readonly) __kindof MMLPresentationNode *base;
@property (strong, nullable, readonly) NSArray<__kindof MMLPresentationNode *> *multiScriptExpression;

/**
 Follows the rules
 @code
 [ <mprescripts/> (presubscript presuperscript)* ]
 @endcode
 So index 0 needs to be a MMLpPrescripts node and maybe an array like multiScriptExpression.
 Or nil.
 */
@property (strong, nullable, readonly) NSArray *prescripts;

@end
