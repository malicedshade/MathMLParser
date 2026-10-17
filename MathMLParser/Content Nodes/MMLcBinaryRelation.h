//
//  MMLcBinaryRelation.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

/**
 Becuase the elements of this class don't all match, this is an abstract class to relate all the concrete classes. This is done in order to match the rule:
 @code
 binary-reln.class = neq | approx | factorof | tendsto
 @endcode
 */
@interface MMLcBinaryRelation : MMLContentNode

@end
