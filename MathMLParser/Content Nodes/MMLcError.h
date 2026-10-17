//
//  MMLcError.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import "MMLcSymbol.h"

@interface MMLcError : MMLContentNode

/// The actual error itself, more specifically this symbol indicates the kind of error itself.
@property (strong, nonnull, readonly) MMLcSymbol *symbol;
/**
 This optional array indicate the context in which the error symbol occurs.
 
 This array can only contain the classes: `cNum`, `cIden`, `cSymbol`, `cApply`, `cBind`, `cError`, `cBytes`.
 */
@property (strong, nullable, readonly) NSArray<__kindof MMLContentNode *> *context;

+ (nullable instancetype)createWithSymbol:(nonnull MMLcSymbol *)sym 
							   andContext:(nullable NSArray<__kindof MMLContentNode *> *)context;
- (nullable instancetype)initWithSymbol:(nonnull MMLcSymbol *)sym
							 andContext:(nullable NSArray<__kindof MMLContentNode *> *)context;

@end
