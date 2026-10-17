//
//  MMLcList.h
//  MathMLParser
//
//  Created by some pathetic loser on 5/4/24.
//

#import "MMLcSetListConstructor.h"
#import "MMLcBindVar.h"

typedef NS_ENUM(NSUInteger, MMLcOrder) {
	MMLcOrderNumeric,
	MMLcOrderLexicographic
};

@interface MMLcList : MMLcSetListConstructor

@property (readonly) MMLcOrder order;
@property (strong, nullable, readonly) MMLcBindVar *bVarQ;
@property (strong, nullable, readonly) id domainQ;
/// `ContExp = semantics-contexp | cn | ci | csymbol | apply | bind | share | cerror | cbytes | cs`
@property (strong, nullable, readonly) id contentExpression;

@end
