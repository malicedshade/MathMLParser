//
//  MMLpSLine.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"

typedef NS_ENUM(NSUInteger, MMLpLineThickness) {
	MMLpLineThin,
	MMLpLineMedium,
	MMLpLineThick
};

@interface NSValue (MMLLineThickness)

+ (nullable instancetype)valueWithMMLpLineThickness:(MMLpLineThickness)thickness;
- (MMLpLineThickness)MMLpLineThickness;

@end

@interface MMLpSLine : MMLPresentationNode

@property (readonly) NSInteger position;
@property (readonly) NSUInteger length;
@property (strong, nullable, readonly) NSNumber *leftOverhang;
@property (strong, nullable, readonly) NSNumber *rightOverhang;
/// Either `NSValue` holding `MMLpLineThickness` or an `NSNumber`.
@property (readonly, nullable, readonly) id lineThickness;

@end

