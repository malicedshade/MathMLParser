//
//  MMLpStyle.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLPresentationNode.h"
#import "MMLpToken.h"
#import "MMLpAlignMark.h"
#import "MMLpSLine.h"

typedef NS_ENUM(NSUInteger, MMLpCharSpacing) {
	MMLpCharSpacingLoose,
	MMLpCharSpacingMedium,
	MMLpCharSpacingTight
};

typedef NS_ENUM(NSUInteger, MMLpColumnWidth) {
	MMLpColumnWidthAuto,
	MMLpColumnWidthFit
};

typedef NS_ENUM(NSUInteger, MMLpCrossout) {
	MMLpCrossoutNone,
	MMLpCrossoutUpDiagonalStrike = MMLpNotationStyleUpDiagonalStrike,
	MMLpCrossoutDownDiagonalStrike = MMLpNotationStyleDownDiagonalStrike,
	MMLpCrossoutVerticalStrike = MMLpNotationStyleVerticalStrike,
	MMLpCrossoutHorizontalStrike = MMLpNotationStyleHorizontalStrike
};

typedef NS_ENUM(NSUInteger, MMLpCardinalDirection) {
	MMLpCardinalWest,
	MMLpCardinalNorthWest,
	MMLpCardinalNorth,
	MMLpCardinalNorthEast,
	MMLpCardinalEast,
	MMLpCardinalSouthEast,
	MMLpCardinalSouth,
	MMLpCardinalSouthWest
};

typedef NS_ENUM(NSUInteger, MMLpLongDivStyle) {
	MMLpLDivStyleLeftTop,
	MMLpLDivStyleStackedRightRight,
	MMLpLDivStyleMediumStackedRightRight,
	MMLpLDivStyleShortStackedRightRight,
	MMLpLDivStyleRightTop,
	/// `left/\right`
	MMLpLDivStyleLeftRightAngle,
	/// `left)(right`
	MMLpLDivStyleLeftRightCurve,
	/// `:right=right`
	MMLpLDivStyleRightEqual,
	MMLpLDivStyleStackedLeftLeft,
	MMLpLDivStyleStackedLeftLinetop
};

@interface NSValue (MMLpStyleAttributes)

+ (nullable instancetype)valueWithMMLpCharSpacing:(MMLpCharSpacing)spacing;
- (MMLpCharSpacing)MMLpCharSpacing;
+ (nullable instancetype)valueWithMMLpColumnWidth:(MMLpColumnWidth)colWidth;
- (MMLpColumnWidth)MMLpColumnWidth;
+ (nullable instancetype)valueWithMMLpCrossout:(MMLpCrossout)crossout;
- (MMLpCrossout)MMLpCrossout;
+ (nullable instancetype)valueWithMMLpIndentAlignment:(MMLpIndentAlignment)iAlign;
- (MMLpIndentAlignment)MMLpIndentAlignment;

@end

@interface MMLpStyle : MMLPresentationNode

#pragma mark - Specific Attributes
@property (readonly) NSInteger scriptLevel;
@property (readonly) BOOL displayStyle;
@property (strong, nullable, readonly) NSNumber *scriptSizeMultiplier;
@property (strong, nullable, readonly) NSNumber *scriptMinSize;
@property (readonly) MMLpLinebreakStyle infixLinebreakStyle;
@property (readonly) unichar decimalPoint;

#pragma mark - General Attributes
@property (readonly) BOOL accent;
@property (readonly) BOOL accentUnder;
@property (readonly) MMLpAlign align;
/** 
Follows this rule:
@code
attribute alignmentscope {list {("true" | "false") +}}?
@endcode
I'm not sure if this means it requires an `MMLcList` node OR if it means an array of bool values with at least 1 bool.
I'm going to treat it as the later.
*/
@property (strong, nullable, readonly) NSArray<NSNumber *> *alignmentScope;
@property (readonly) BOOL bevelled;
@property (readonly) MMLpAlign charAlign;
/// Either an `NSValue` holding `MMLpCharSpacing`, or an `NSNumber`.
@property (strong, nullable, readonly) id charSpacing;
@property (strong, nullable, readonly) NSString *close;
/** 
Stores `MMLpColumnAlign` wrapped in `NSValue`.

If nonnil, must have at least 1 element.
*/
@property (strong, nullable, readonly) NSArray<NSValue *> *columnAlign;
/** 
Stores `MMLpLinestyle` wrapped in `NSValue`.

If nonnil, must have at least 1 element.
*/
@property (strong, nullable, readonly) NSArray<NSValue *> *columnLines;
/// If nonnil, must have at least 1 element.
@property (strong, nullable, readonly) NSArray<NSNumber *> *columnSpacing;
@property (readonly) NSUInteger columnSpan;
/**
Follows this rule:
@code
attribute columnwidth {list {("auto" | length | "fit") +}}?
@endcode

If nonnil, must have at least 1 element.
*/
@property (strong, nullable, readonly) NSArray<__kindof NSValue *> *columnWidth;
/// Stores `MMLpCrossout` wrapped in `NSValue`.
@property (strong, nullable, readonly) NSArray<NSValue *> *crossout;
/// Stores `MMLpAlign` wrapped in `NSValue`.
@property (strong, nullable, readonly) NSArray<NSValue *> *denomAlign;
@property (strong, nullable, readonly) NSNumber *depth;
@property (readonly) MMLpMathDirection dir;
@property (readonly) MMLEdge edge;
@property (readonly) BOOL equalColumns;
@property (readonly) BOOL equalRows;
@property (readonly) BOOL fence;
@property (readonly) MMLpLinestyle frame;
/**
Follows this rule:
@code
attribute framespacing {list {length, length}}?,
@endcode

I'm going to treat this as an array of exactly 2 elements, both `NSNumber`'s.
*/
@property (strong, nullable, readonly) NSArray<NSNumber *> *frameSpacing;
/**
Okay now this definition is really crazy.
@code
attribute groupalign {group-alignment-list-list}?,

group-alignment = "left" | "center" | "right" | "decimalpoint"
group-alignment-list = list {group-alignment+}
group-alignment-list-list = xsd:string {
	pattern = '(\s*\{\s*(left|center|right|decimalpoint)(\s+(left|center|right|decimalpoint))*\})*\s*' }
@endcode

FIXME: You really need to figure out how to best represent this definition.
*/
@property (strong, nullable, readonly) id groupAlign;
@property (strong, nullable, readonly) NSNumber *height;
@property (readonly) MMLpIndentAlignment indentAlign;
/// Stores wrapped `MMLpIndentAlignment` values. If nil, it is equal to `indentalign`.
@property (strong, nullable, readonly) NSValue *indentAlignFirst;
/// Stores wrapped `MMLpIndentAlignment` values. If nil, it is equal to `indentalign`.
@property (strong, nullable, readonly) NSValue *indentAlignLast;
@property (strong, nullable, readonly) NSNumber *indentShift;
/// If nil, it is equal to `indentShift`.
@property (strong, nullable, readonly) NSNumber *indentShiftFirst;
/// If nil, it is equal to `indentShift`.
@property (strong, nullable, readonly) NSNumber *indentShiftLast;
@property (strong, nullable, readonly) NSURL *indentTarget;
@property (readonly) BOOL largeOperator;
@property (strong, nullable, readonly) NSNumber *leftOverhang;
@property (readonly) NSUInteger length;
@property (readonly) MMLpLinebreak linebreak;
@property (strong, nullable, readonly) NSString *linebreakMultChar;
@property (readonly) MMLpLinebreakStyle linebreakStyle;
@property (strong, nullable, readonly) NSNumber *lineLeading;
/// Is either `NSValue` wrapped `MMLpLineThickness` or `NSNumber`.
@property (strong, nullable, readonly) id lineThickness;
@property (readonly) MMLpCardinalDirection location;
@property (readonly) MMLpLongDivStyle longDivStyle;
@property (strong, nullable, readonly) NSString *lQuote;
@property (strong, nullable, readonly) NSNumber *lSpace;
/// Is either `NSValue` wrapped `MMLpMathSize` or `NSNumber`.
@property (strong, nullable, readonly) id mathSize;
/// Stores `NSValue` wrapped `MMLpMathVariant`.
@property (strong, nullable, readonly) NSValue *mathVariant;
@property (strong, nullable, readonly) NSNumber *maxSize;
@property (strong, nullable, readonly) NSNumber *minLabelSpacing;
@property (strong, nullable, readonly) NSNumber *minSize;
@property (readonly) BOOL movableLimits;
/// Is either `NSValue` wrapped `MMLpLineThickness` or `NSNumber`.
@property (strong, nullable, readonly) id msLineThickness;
@property (strong, nullable, readonly) NSString *notation;
@property (readonly) MMLpAlign numAlign;
@property (strong, nullable, readonly) NSString *open;
/// NSInteger
@property (strong, nullable, readonly) NSNumber *position;
@property (strong, nullable, readonly) NSNumber *rightOverhang;
/**
Follows this rule:
@code
attribute rowalign {list {verticalalign+} }?
@endcode

Stores `NSValue` wrapped `MMLpVerticalAlign` values.
*/
@property (strong, nullable, readonly) NSArray<NSValue *> *rowAlign;
/**
Follows this rule:
@code
attribute rowlines {list {linestyle +}}?
@endcode

Stores `NSValue` wrapped `MMLpLinestyle` values.
*/
@property (strong, nullable, readonly) NSArray<NSValue *> *rowLines;
/**
Follows this rule:
@code
attribute rowspacing {list {(length) +}}?
@endcode
*/
@property (strong, nullable, readonly) NSArray<NSNumber *> *rowSpacing;
@property (readonly) NSUInteger rowSpan;
@property (strong, nullable, readonly) NSString *rQuote;
@property (strong, nullable, readonly) NSNumber *rSpace;
@property (readonly) NSUInteger selection;
@property (readonly) BOOL separator;
@property (strong, nullable, readonly) NSString *separators;
@property (readonly) NSInteger shift;
@property (readonly) MMLpSide side;
@property (readonly) MMLpGroupAlignment stackAlignment;
@property (readonly) BOOL stretchy;
@property (strong, nullable, readonly) NSNumber *subscriptShift;
@property (strong, nullable, readonly) NSNumber *superscriptShift;
@property (readonly) BOOL symmetric;
@property (strong, nullable, readonly) NSNumber *vAlign;
@property (strong, nullable, readonly) NSNumber *width;

#pragma mark - Children
@property (strong, nullable, readonly) NSArray<__kindof MMLPresentationNode *> *impliedMrow;

@end
