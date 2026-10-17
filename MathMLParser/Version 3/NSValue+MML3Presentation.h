//
//  NSValue+MML3Presentation.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import <Foundation/Foundation.h>
#import "MML3NodeNamesPresentation.h"

typedef NS_ENUM(NSUInteger, MMLpLinestyle) {
	MMLpLinestyleNone,
	MMLpLinestyleSolid,
	MMLpLinestyleDashed
};

typedef NS_ENUM(NSUInteger, MMLpAlign) {
	MMLpAlignLeft = 0,
	MMLpAlignCenter = 1,
	MMLpAlignRight = 2
} ;

typedef NS_ENUM(NSUInteger, MMLpVerticalAlign) {
	MMLpVerticalAlignTop = 3,
	MMLpVerticalAlignCenter = MMLpAlignCenter,
	MMLpVerticalAlignBottom = 4,
	MMLpVerticalAlignBaseline = 5,
	MMLpVerticalAlignAxis = 6
};

typedef NS_ENUM(NSUInteger, MMLpColumnAlign) {
	MMLpColumnAlignLeft = MMLpAlignLeft,
	MMLpColumnAlignCenter = MMLpAlignCenter,
	MMLpColumnAlignRight = MMLpAlignRight
};

typedef NS_ENUM(NSUInteger, MMLpNotationStyle) {
	MMLpNotationStyleLongDiv,
	MMLpNotationStyleActuarial,
	MMLpNotationStyleRadical,
	MMLpNotationStyleBox,
	MMLpNotationStyleRoundedBox,
	MMLpNotationStyleCircle,
	MMLpNotationStyleLeft,
	MMLpNotationStyleRight,
	MMLpNotationStyleTop,
	MMLpNotationStyleBottom,
	MMLpNotationStyleUpDiagonalStrike,
	MMLpNotationStyleDownDiagonalStrike,
	MMLpNotationStyleVerticalStrike,
	MMLpNotationStyleHorizontalStrike,
	MMLpNotationStyleMadruwb
};

typedef NS_ENUM(NSUInteger, MMLpMathVariant) {
	MMLpMathVariantNormal,
	MMLpMathVariantBold,
	MMLpMathVariantItalic,
	MMLpMathVariantBoldItalic,
	MMLpMathVariantDoubleStruck,
	MMLpMathVariantBoldFraktur,
	MMLpMathVariantScript,
	MMLpMathVariantBoldScript,
	MMLpMathVariantFraktur,
	MMLpMathVariantSansSerif,
	MMLpMathVariantBoldSansSerif,
	MMLpMathVariantSansSerifItalic,
	MMLpMathVariantSansSerifBoldItalic,
	MMLpMathVariantMonospace,
	MMLpMathVariantInitial,
	MMLpMathVariantTailed,
	MMLpMathVariantLooped,
	MMLpMathVariantStretched
};

typedef NS_ENUM(NSUInteger, MMLpMathSize) {
	MMLpMathSizeSmall,
	MMLpMathSizeNormal,
	MMLpMathSizeBig
};

typedef NS_ENUM(NSUInteger, MMLpMathDirection) {
	MMLpDirectionLeftToRight,
	MMLpDirectionRightToLeft
};

typedef NS_ENUM(NSUInteger, MMLpGroupAlignment) {
	MMLpGroupAlignmentLeft = MMLpAlignLeft,
	MMLpGroupAlignmentCenter = MMLpAlignCenter,
	MMLpGroupAlignmentRight = MMLpAlignRight,
	MMLpGroupAlignmentDecimalPoint = 7
};

typedef NS_ENUM(NSUInteger, MMLpSide) {
	MMLpSideLeft = MMLpAlignLeft,
	MMLpSideRight = MMLpAlignRight,
	MMLpSideLeftOverlap = 8,
	MMLpSideRightOverlap = 9
};

@interface NSValue (MML3Presentation)

+ (instancetype)valueWithMMLpLinestyle:(MMLpLinestyle)dir;
- (MMLpLinestyle)MMLpLinestyle;
+ (instancetype)valueWithMMLpVerticalAlignment:(MMLpVerticalAlign)vAli;
- (MMLpVerticalAlign)MMLpVerticalAlignment;
+ (instancetype)valueWithMMLpColumnAlignment:(MMLpColumnAlign)cAli;
- (MMLpColumnAlign)MMLpColumnAlignment;
+ (instancetype)valueWithMMLpNotationStyle:(MMLpNotationStyle)style;
- (MMLpNotationStyle)MMLpNotationStyle;
+ (instancetype)valueWithMMLpMathVariant:(MMLpMathVariant)variant;
- (MMLpMathVariant)MMLpMathVariant;
+ (instancetype)valueWithMMLpMathSize:(MMLpMathSize)size;
- (MMLpMathSize)MMLpMathSize;
+ (instancetype)valueWithMMLpMathDirection:(MMLpMathDirection)dir;
- (MMLpMathDirection)MMLpMathDirection;
+ (instancetype)valueWithMMLpGroupAlignment:(MMLpGroupAlignment)gAli;
- (MMLpGroupAlignment)MMLpGroupAlignment;

@end
