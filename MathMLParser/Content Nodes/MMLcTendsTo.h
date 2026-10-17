//
//  MMLcTendsTo.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLcBinaryRelation.h"

@interface MMLcTendsTo : MMLcBinaryRelation

/// Is either an `NSString` or `NSNumber`.
@property (strong, nullable, readonly) id type;

@end
