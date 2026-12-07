//
//  MML3NodeNamesPresentation.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import "MML3NodeNamesCommon.h"

// This header is a list of node names that apply to Presentational MathMLv3.
#pragma mark - Element Names
// Token Elements
FOUNDATION_EXPORT NSString * const MMLpIdentifierElementName;
FOUNDATION_EXPORT NSString * const MMLNumberElementName;
FOUNDATION_EXPORT NSString * const MMLGlyphElementName;
FOUNDATION_EXPORT NSString * const MMLOperatorElementName;
FOUNDATION_EXPORT NSString * const MMLTextElementName;
FOUNDATION_EXPORT NSString * const MMLSpaceElementName;
FOUNDATION_EXPORT NSString * const MMLStringElementName;

// Layout
FOUNDATION_EXPORT NSString * const MMLRowElementName;
FOUNDATION_EXPORT NSString * const MMLFracElementName;
FOUNDATION_EXPORT NSString * const MMLSqrtElementName;
FOUNDATION_EXPORT NSString * const MMLpRootElementName;
FOUNDATION_EXPORT NSString * const MMLStyleElementName;
FOUNDATION_EXPORT NSString * const MMLErrorElementName;
FOUNDATION_EXPORT NSString * const MMLPaddedElementName;
FOUNDATION_EXPORT NSString * const MMLPhantomElementName;
FOUNDATION_EXPORT NSString * const MMLFencedElementName;
FOUNDATION_EXPORT NSString * const MMLEncloseElementName;

// Script
FOUNDATION_EXPORT NSString * const MMLSubscriptElementName;
FOUNDATION_EXPORT NSString * const MMLSuperscriptElementName;
FOUNDATION_EXPORT NSString * const MMLSubSupElementName;
FOUNDATION_EXPORT NSString * const MMLUnderscriptElementName;
FOUNDATION_EXPORT NSString * const MMLOverscriptElementName;
FOUNDATION_EXPORT NSString * const MMLUnderOverscriptElementName;
FOUNDATION_EXPORT NSString * const MMLMultiscriptElementName;
FOUNDATION_EXPORT NSString * const MMLPrescriptElementName;
FOUNDATION_EXPORT NSString * const MMLNoneElementName;

// Tabular
FOUNDATION_EXPORT NSString * const MMLTableElementName;
FOUNDATION_EXPORT NSString * const MMLTableRowElementName;
FOUNDATION_EXPORT NSString * const MMLLabeledTableRowElementName;
FOUNDATION_EXPORT NSString * const MMLTableEntryElementName;
FOUNDATION_EXPORT NSString * const MMLAlignGroupElementName;
FOUNDATION_EXPORT NSString * const MMLAlignMarkElementName;

// Elementary
FOUNDATION_EXPORT NSString * const MMLStackElementName;
FOUNDATION_EXPORT NSString * const MMLLongDivisionElementName;
FOUNDATION_EXPORT NSString * const MMLSimiliarGroupElementName;
FOUNDATION_EXPORT NSString * const MMLSimpleRowElementName;
FOUNDATION_EXPORT NSString * const MMLCarriesElementName;
FOUNDATION_EXPORT NSString * const MMLCarryElementName;
FOUNDATION_EXPORT NSString * const MMLHorizontalLineElementName;

// Actions
FOUNDATION_EXPORT NSString * const MMLActionElementName;

#pragma mark - Attribute Names
// Generic
FOUNDATION_EXPORT NSString * const MMLMathVariantAttributeName;
FOUNDATION_EXPORT NSString * const MMLMathSizeAttributeName;
FOUNDATION_EXPORT NSString * const MMLDirectionAttributeName;
FOUNDATION_EXPORT NSString * const MMLColorAttributeName;
FOUNDATION_EXPORT NSString * const MMLBackgroundColorAttributeName;
FOUNDATION_EXPORT NSString * const MMLMoveableLimitsAttributeName;
FOUNDATION_EXPORT NSString * const MMLAccentAttributeName;
FOUNDATION_EXPORT NSString * const MMLAccentUnderAttributeName;
FOUNDATION_EXPORT NSString * const MMLNotationAttributeName;
FOUNDATION_EXPORT NSString * const MMLCharSpacingAttributeName;
FOUNDATION_EXPORT NSString * const MMLongDivStyleAttributeName;
FOUNDATION_EXPORT NSString * const MMLCrossoutAttributeName;

// Dimensions
FOUNDATION_EXPORT NSString * const MMLWidthAttributeName;
FOUNDATION_EXPORT NSString * const MMLHeightAttributeName;
/// Returns an NSNumber.
FOUNDATION_EXPORT NSString * const MMLLengthAttributeName;
FOUNDATION_EXPORT NSString * const MMLDepthAttributeName;
FOUNDATION_EXPORT NSString * const MMLVertOffsetAttributeName;
FOUNDATION_EXPORT NSString * const MMLFormAttributeName;
FOUNDATION_EXPORT NSString * const MMLStretchyAttributeName;
FOUNDATION_EXPORT NSString * const MMLSymmetricAttributeName;
FOUNDATION_EXPORT NSString * const MMLMaxSizeAttributeName;
FOUNDATION_EXPORT NSString * const MMLMinSizeAttributeName;
FOUNDATION_EXPORT NSString * const MMLLargeOperatorAttributeName;
FOUNDATION_EXPORT NSString * const MMLFrameAttributeName;
FOUNDATION_EXPORT NSString * const MMLFrameSpacingAttributeName;
FOUNDATION_EXPORT NSString * const MMLSideAttributeName;
FOUNDATION_EXPORT NSString * const MMLMinLabelSpacingAttributeName;
FOUNDATION_EXPORT NSString * const MMLShiftAttributeName;

// Position
FOUNDATION_EXPORT NSString * const MMLLocationAttributeName;
FOUNDATION_EXPORT NSString * const MMLPositionAttributeName;

// Tabular
FOUNDATION_EXPORT NSString * const MMLColumnWidthAttributeName;
FOUNDATION_EXPORT NSString * const MMLRowSpacingAttributeName;
FOUNDATION_EXPORT NSString * const MMLColumnSpacingAttributeName;
FOUNDATION_EXPORT NSString * const MMLRowLinesAttributeName;
FOUNDATION_EXPORT NSString * const MMLColumnLinesAttributeName;
FOUNDATION_EXPORT NSString * const MMLEqualRowsAttributeName;
FOUNDATION_EXPORT NSString * const MMLEqualColumnsAttributeName;
FOUNDATION_EXPORT NSString * const MMLRowSpanAttributeName;
FOUNDATION_EXPORT NSString * const MMLColumnSpanAttributeName;

// Alignment
FOUNDATION_EXPORT NSString * const MMLAlignAttributeName;
/// Returns an `id` that should resolve to either `NSNumber` or `NSString`.
FOUNDATION_EXPORT NSString * const MMLVertAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLGroupAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLAlignmentScopeAttributeName;
FOUNDATION_EXPORT NSString * const MMLRowAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLColumnAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLStackAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLCharAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLEdgeAttributeName;

// Linebreaks
FOUNDATION_EXPORT NSString * const MMLLinebreakAttributeName;
FOUNDATION_EXPORT NSString * const MMLLineLeadingAttributeName;
FOUNDATION_EXPORT NSString * const MMLLinebreakStyleAttributeName;
FOUNDATION_EXPORT NSString * const MMLLinebreakMultiCharAttributeName;

// Indentation
FOUNDATION_EXPORT NSString * const MMLIndentAlignmentAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentShiftAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentTargetAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentAlignFirstAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentShiftFirstAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentAlignLastAttributeName;
FOUNDATION_EXPORT NSString * const MMLIndentShiftLastAttributeName;

// Left Right
FOUNDATION_EXPORT NSString * const MMLLeftQuoteAttributeName;
FOUNDATION_EXPORT NSString * const MMLRightQuoteAttributeName;
FOUNDATION_EXPORT NSString * const MMLLeftSpaceAttributeName;
FOUNDATION_EXPORT NSString * const MMLRightSpaceAttributeName;
FOUNDATION_EXPORT NSString * const MMLFenceAttributeName;
FOUNDATION_EXPORT NSString * const MMLSeparatorAttributeName;
FOUNDATION_EXPORT NSString * const MMLSeparatorsAttributeName;
FOUNDATION_EXPORT NSString * const MMLOpenAttributeName;
FOUNDATION_EXPORT NSString * const MMLCloseAttributeName;
FOUNDATION_EXPORT NSString * const MMLLeftOverhangAttributeName;
FOUNDATION_EXPORT NSString * const MMLRightOverhangAttributeName;

// Fraction
FOUNDATION_EXPORT NSString * const MMLLineThicknessAttributeName;
FOUNDATION_EXPORT NSString * const MMLMSLineThicknessAttributeName;
FOUNDATION_EXPORT NSString * const MMLNumeratorAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLDenominatorAlignAttributeName;
FOUNDATION_EXPORT NSString * const MMLBevelledAttributeName;

// Scripts
FOUNDATION_EXPORT NSString * const MMLScriptLevelAttributeName;
FOUNDATION_EXPORT NSString * const MMLDisplayStyleAttributeName;
FOUNDATION_EXPORT NSString * const MMLScriptMinSizeAttributeName;
FOUNDATION_EXPORT NSString * const MMLInfixLinebreakStyleAttributeName;
FOUNDATION_EXPORT NSString * const MMLDecimalPointAttributeName;
FOUNDATION_EXPORT NSString * const MMLSubscriptShiftAttributeName;
FOUNDATION_EXPORT NSString * const MMLSuperscriptShiftAttributeName;
FOUNDATION_EXPORT NSString * const MMLScriptSizeMultAttributeName;

// Actions
FOUNDATION_EXPORT NSString * const MMLActionTypeAttributeName;
FOUNDATION_EXPORT NSString * const MMLSelectionAttributeName;

#pragma mark - Fixed String Values
// Generic
FOUNDATION_EXPORT NSString * const MMLTrueValueString;
FOUNDATION_EXPORT NSString * const MMLFalseValueString;
FOUNDATION_EXPORT NSString * const MMLInfinityValueString;
FOUNDATION_EXPORT NSString * const MMLTransparentValueString;
FOUNDATION_EXPORT NSString * const MMLDecimalPointValueString;

// Form
FOUNDATION_EXPORT NSString * const MMLPrefixValueString;
FOUNDATION_EXPORT NSString * const MMLInfixValueString;
FOUNDATION_EXPORT NSString * const MMLPostfixValueString;

// Linebreak
FOUNDATION_EXPORT NSString * const MMLAutoValueString;
FOUNDATION_EXPORT NSString * const MMLNewlineValueString;
FOUNDATION_EXPORT NSString * const MMLNoBreakValueString;
FOUNDATION_EXPORT NSString * const MMLGoodBreakValueString;
FOUNDATION_EXPORT NSString * const MMLBadBreakValueString;
FOUNDATION_EXPORT NSString * const MMLIndentingNewlineValueString;

// Linebreak Style
FOUNDATION_EXPORT NSString * const MMLBeforeValueString;
FOUNDATION_EXPORT NSString * const MMLAfterValueString;
FOUNDATION_EXPORT NSString * const MMLDuplicateValueString;
FOUNDATION_EXPORT NSString * const MMLInfixLineBreakStyleValueString;

// Div Style
FOUNDATION_EXPORT NSString * const MMLLeftTopValueString;
FOUNDATION_EXPORT NSString * const MMLStackRightRightValueString;
FOUNDATION_EXPORT NSString * const MMLMedStackRightRightValueString;
FOUNDATION_EXPORT NSString * const MMLShrStackRightRightValueString;
FOUNDATION_EXPORT NSString * const MMLRightTopValueString;
FOUNDATION_EXPORT NSString * const MMLLeftARightValueString;
FOUNDATION_EXPORT NSString * const MMLLeftORightValueString;
FOUNDATION_EXPORT NSString * const MMLRightZRightValueString;
FOUNDATION_EXPORT NSString * const MMLStackLeftLeftValueString;
FOUNDATION_EXPORT NSString * const MMLStackLeftLineTopValueString;

// Indent Align
FOUNDATION_EXPORT NSString * const MMLIdValueString;
FOUNDATION_EXPORT NSString * const MMLIndentAlignValueString;
FOUNDATION_EXPORT NSString * const MMLIndentShiftValueString;

// Line Style
FOUNDATION_EXPORT NSString * const MMLNoneValueString;
FOUNDATION_EXPORT NSString * const MMLSolidValueString;
FOUNDATION_EXPORT NSString * const MMLDashedValueString;

// Vertical Align
FOUNDATION_EXPORT NSString * const MMLCenterValueString;
FOUNDATION_EXPORT NSString * const MMLBaselineValueString;
FOUNDATION_EXPORT NSString * const MMLAxisValueString;

// Column Align Style
FOUNDATION_EXPORT NSString * const MMLLeftValueString;
FOUNDATION_EXPORT NSString * const MMLRightValueString;

// Notation Style
FOUNDATION_EXPORT NSString * const MMLLongDivValueString;
FOUNDATION_EXPORT NSString * const MMLActuarialValueString;
FOUNDATION_EXPORT NSString * const MMLRadicalValueString;
FOUNDATION_EXPORT NSString * const MMLPhaseOrAngleValueString;
FOUNDATION_EXPORT NSString * const MMLBoxValueString;
FOUNDATION_EXPORT NSString * const MMLRoundedBoxValueString;
FOUNDATION_EXPORT NSString * const MMLCircleValueString;
FOUNDATION_EXPORT NSString * const MMLUpDiagonalStrikeValueString;
FOUNDATION_EXPORT NSString * const MMLDownDiagonalStrikeValueString;
FOUNDATION_EXPORT NSString * const MMLVerticalStrikeValueString;
FOUNDATION_EXPORT NSString * const MMLHorizontalStrikeValueString;
FOUNDATION_EXPORT NSString * const MMLMadruwbValueString;

// Direction
FOUNDATION_EXPORT NSString * const MMLUpArrowValueString;
FOUNDATION_EXPORT NSString * const MMLRightArrowValueString;
FOUNDATION_EXPORT NSString * const MMLDownArrowValueString;
FOUNDATION_EXPORT NSString * const MMLLeftArrowValueString;
FOUNDATION_EXPORT NSString * const MMLWestArrowValueString;
FOUNDATION_EXPORT NSString * const MMLNorthWestArrowValueString;
FOUNDATION_EXPORT NSString * const MMLNorthArrowValueString;
FOUNDATION_EXPORT NSString * const MMLNorthEastArrowValueString;
FOUNDATION_EXPORT NSString * const MMLEastArrowValueString;
FOUNDATION_EXPORT NSString * const MMLSouthEastArrowValueString;
FOUNDATION_EXPORT NSString * const MMLSouthArrowValueString;
FOUNDATION_EXPORT NSString * const MMLSouthWestArrowValueString;
FOUNDATION_EXPORT NSString * const MMLWestValueString;
FOUNDATION_EXPORT NSString * const MMLNorthWestValueString;
FOUNDATION_EXPORT NSString * const MMLNorthValueString;
FOUNDATION_EXPORT NSString * const MMLNorthEastValueString;
FOUNDATION_EXPORT NSString * const MMLEastValueString;
FOUNDATION_EXPORT NSString * const MMLSouthEastValueString;
FOUNDATION_EXPORT NSString * const MMLSouthValueString;
FOUNDATION_EXPORT NSString * const MMLSouthWestValueString;
FOUNDATION_EXPORT NSString * const MMLUpDownArrowValueString;
FOUNDATION_EXPORT NSString * const MMLLeftRightArrowValueString;
FOUNDATION_EXPORT NSString * const MMLNW_SEArrowValueString;
FOUNDATION_EXPORT NSString * const MMLNE_SWArrowValueString;

// Math Variant
FOUNDATION_EXPORT NSString * const MMLNormalValueString;
FOUNDATION_EXPORT NSString * const MMLBoldValueString;
FOUNDATION_EXPORT NSString * const MMLItalicValueString;
FOUNDATION_EXPORT NSString * const MMLBoldItalicValueString;
FOUNDATION_EXPORT NSString * const MMLDoubleStruckValueString;
FOUNDATION_EXPORT NSString * const MMLBoldFrakturValueString;
FOUNDATION_EXPORT NSString * const MMLScriptValueString;
FOUNDATION_EXPORT NSString * const MMLBoldScriptValueString;
FOUNDATION_EXPORT NSString * const MMLFrakturValueString;
FOUNDATION_EXPORT NSString * const MMLSansSerifValueString;
FOUNDATION_EXPORT NSString * const MMLBoldSansSerifValueString;
FOUNDATION_EXPORT NSString * const MMLSansSerifItalicValueString;
FOUNDATION_EXPORT NSString * const MMLSansSerifBoldItalicValueString;
FOUNDATION_EXPORT NSString * const MMLMonospaceValueString;
FOUNDATION_EXPORT NSString * const MMLInitialValueString;
FOUNDATION_EXPORT NSString * const MMLTailedValueString;
FOUNDATION_EXPORT NSString * const MMLLoopedValueString;
FOUNDATION_EXPORT NSString * const MMLStretchedValueString;

// Math Size
FOUNDATION_EXPORT NSString * const MMLSmallValueString;
FOUNDATION_EXPORT NSString * const MMLBigValueString;

// Line Thickness
FOUNDATION_EXPORT NSString * const MMLThinValueString;
FOUNDATION_EXPORT NSString * const MMLMediumValueString;
FOUNDATION_EXPORT NSString * const MMLThickValueString;

// Spacing
FOUNDATION_EXPORT NSString * const MMLLooseValueString;
FOUNDATION_EXPORT NSString * const MMLTightValueString;

// Direction
FOUNDATION_EXPORT NSString * const MMLLtRValueString;
FOUNDATION_EXPORT NSString * const MMLRtLValueString;

// Supported CSS Directives
FOUNDATION_EXPORT NSString * const MMLBackgroundColorCSS;
FOUNDATION_EXPORT NSString * const MMLColorColorCSS;
FOUNDATION_EXPORT NSString * const MMLFontSizeColorCSS;
FOUNDATION_EXPORT NSString * const MMLFontStyleColorCSS;
FOUNDATION_EXPORT NSString * const MMLFontWeightColorCSS;
