//
//  MMLpString.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpToken.h"

@interface MMLpString : MMLpToken

@property (strong, nullable, readonly) NSString *lQuote;
@property (strong, nullable, readonly) NSString *rQuote;

@end

