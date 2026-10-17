//
//  MMLcDeclare.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

typedef NS_ENUM(NSUInteger, MMLOccurrence) {
	MMLOccurrencePrefix,
	MMLOccurrenceInfix,
	MMLOccurrenceFunctionModel
};

@interface MMLcDeclare : MMLContentNode

@property (strong, nullable, readonly) NSString *type;
@property (strong, nullable, readonly) NSString *scope;
@property (readonly) NSUInteger nargs;
@property (readonly) MMLOccurrence occurrence;

/// Must have at least one expression within.
@property (strong, nonnull, readonly) NSArray<__kindof MMLContentNode *> *entries;

@end

