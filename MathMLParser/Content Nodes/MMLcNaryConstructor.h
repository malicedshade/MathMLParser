//
//  MMLcNaryConstructor.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"
#import "MMLcBindVar.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLNaryConstructorType) {
	MMLNaryConstructorVector,
	MMLNaryConstructorMatrix,
	MMLNaryConstructorMatrixRow
};

@interface MMLcNaryConstructor : MMLContentNode

@property (readonly) MMLNaryConstructorType type;

@property (strong, nullable, readonly) NSArray<MMLcBindVar *> *bounds;
@property (strong, nullable, readonly) NSArray *domains;
/// `ContExp = semantics-contexp | cn | ci | csymbol | apply | bind | share | cerror | cbytes | cs`
@property (strong, nullable, readonly) NSArray<__kindof MMLContentNode *> *expressions;

@end
