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
NSString * const MMLpIdentifierElementName = @"mi";
NSString * const MMLNumberElementName = @"mn";
NSString * const MMLGlyphElementName = @"mglyph";
NSString * const MMLOperatorElementName = @"mo";
NSString * const MMLTextElementName = @"mtext";
NSString * const MMLSpaceElementName = @"mspace";
NSString * const MMLStringElementName = @"ms";

// Layout
NSString * const MMLRowElementName = @"mrow";
NSString * const MMLFracElementName = @"mfrac";
NSString * const MMLSqrtElementName = @"msqrt";
NSString * const MMLpRootElementName = @"mroot";
NSString * const MMLStyleElementName = @"mstyle";
NSString * const MMLErrorElementName = @"merror";
NSString * const MMLPaddedElementName = @"mpadded";
NSString * const MMLPhantomElementName = @"mphantom";
NSString * const MMLFencedElementName = @"mfenced";
NSString * const MMLEncloseElementName = @"menclose";

// Script
NSString * const MMLSubscriptElementName = @"msub";
NSString * const MMLSuperscriptElementName = @"msup";
NSString * const MMLSubSupElementName = @"msubsup";
NSString * const MMLUnderscriptElementName = @"munder";
NSString * const MMLOverscriptElementName = @"mover";
NSString * const MMLUnderOverscriptElementName = @"munderover";
NSString * const MMLMultiscriptElementName = @"mmultiscripts";
NSString * const MMLPrescriptElementName = @"mprescripts";
NSString * const MMLNoneElementName = @"none";

// Tabular
NSString * const MMLTableElementName = @"mtable";
NSString * const MMLTableRowElementName = @"mtr";
NSString * const MMLLabeledTableRowElementName = @"mlabeledtr";
NSString * const MMLTableEntryElementName = @"mtd";
NSString * const MMLAlignGroupElementName = @"maligngroup";
NSString * const MMLAlignMarkElementName = @"malignmark";

// Elementary
NSString * const MMLStackElementName = @"mstack";
NSString * const MMLLongDivisionElementName = @"mlongdiv";
NSString * const MMLSimiliarGroupElementName = @"msgroup";
NSString * const MMLSimpleRowElementName = @"msrow";
NSString * const MMLCarriesElementName = @"mcarries";
NSString * const MMLCarryElementName = @"mscarry";
NSString * const MMLHorizontalLineElementName = @"mline";

// Actions
NSString * const MMLActionElementName = @"maction";

#pragma mark - Attribute Names
// Generic
NSString * const MMLMathVariantAttributeName = @"mathvariant";
NSString * const MMLMathSizeAttributeName = @"mathsize";
NSString * const MMLDirectionAttributeName = @"dir";
NSString * const MMLColorAttributeName = @"mathcolor";
NSString * const MMLBackgroundColorAttributeName = @"mathbackground";
NSString * const MMLMoveableLimitsAttributeName = @"movablelimits";
NSString * const MMLAccentAttributeName = @"accent";
NSString * const MMLAccentUnderAttributeName = @"accentunder";
NSString * const MMLNotationAttributeName = @"notation";
NSString * const MMLCharSpacingAttributeName = @"charspacing";
NSString * const MMLongDivStyleAttributeName = @"longdivstyle";
NSString * const MMLCrossoutAttributeName = @"crossout";

// Dimensions
NSString * const MMLWidthAttributeName = @"width";
NSString * const MMLHeightAttributeName = @"height";
/// Returns an NSNumber.
NSString * const MMLLengthAttributeName = @"length";
NSString * const MMLDepthAttributeName = @"depth";
NSString * const MMLVertOffsetAttributeName = @"voffset";
NSString * const MMLFormAttributeName = @"form";
NSString * const MMLStretchyAttributeName = @"stretchy";
NSString * const MMLSymmetricAttributeName = @"symmetric";
NSString * const MMLMaxSizeAttributeName = @"maxsize";
NSString * const MMLMinSizeAttributeName = @"minsize";
NSString * const MMLLargeOperatorAttributeName = @"largeop";
NSString * const MMLFrameAttributeName = @"frame";
NSString * const MMLFrameSpacingAttributeName = @"framespacing";
NSString * const MMLSideAttributeName = @"side";
NSString * const MMLMinLabelSpacingAttributeName = @"minlablespacing";
NSString * const MMLShiftAttributeName = @"shift";

// Position
NSString * const MMLLocationAttributeName = @"location";
NSString * const MMLPositionAttributeName = @"position";

// Tabular
NSString * const MMLColumnWidthAttributeName = @"columnwidth";
NSString * const MMLRowSpacingAttributeName = @"rowspacing";
NSString * const MMLColumnSpacingAttributeName = @"columnspacing";
NSString * const MMLRowLinesAttributeName = @"rowlines";
NSString * const MMLColumnLinesAttributeName = @"columnlines";
NSString * const MMLEqualRowsAttributeName = @"equalrows";
NSString * const MMLEqualColumnsAttributeName = @"equalcolumns";
NSString * const MMLRowSpanAttributeName = @"rowspan";
NSString * const MMLColumnSpanAttributeName = @"columnspan";

// Alignment
NSString * const MMLAlignAttributeName = @"align";
/// Returns an `id` that should resolve to either `NSNumber` or `NSString`.
NSString * const MMLVertAlignAttributeName = @"valign";
NSString * const MMLGroupAlignAttributeName = @"groupalign";
NSString * const MMLAlignmentScopeAttributeName = @"alignmentscope";
NSString * const MMLRowAlignAttributeName = @"rowalign";
NSString * const MMLColumnAlignAttributeName = @"columnalign";
NSString * const MMLStackAlignAttributeName = @"stackalign";
NSString * const MMLCharAlignAttributeName = @"charalign";
NSString * const MMLEdgeAttributeName = @"edge";

// Linebreaks
NSString * const MMLLinebreakAttributeName = MMLLinebreakValueString;
NSString * const MMLLineLeadingAttributeName = @"lineleading";
NSString * const MMLLinebreakStyleAttributeName = @"linebreakstyle";
NSString * const MMLLinebreakMultiCharAttributeName = @"linebreakmultchar";

// Indentation
NSString * const MMLIndentAlignmentAttributeName = @"indentalign";
NSString * const MMLIndentShiftAttributeName = @"indentshift";
NSString * const MMLIndentTargetAttributeName = @"indenttarget";
NSString * const MMLIndentAlignFirstAttributeName = @"indentalignfirst";
NSString * const MMLIndentShiftFirstAttributeName = @"indentshiftfirst";
NSString * const MMLIndentAlignLastAttributeName = @"indentalignlast";
NSString * const MMLIndentShiftLastAttributeName = @"indentshiftlast";

// Left Right
NSString * const MMLLeftQuoteAttributeName = @"lquote";
NSString * const MMLRightQuoteAttributeName = @"rquote";
NSString * const MMLLeftSpaceAttributeName = @"lspace";
NSString * const MMLRightSpaceAttributeName = @"rspace";
NSString * const MMLFenceAttributeName = @"fence";
NSString * const MMLSeparatorAttributeName = @"separator";
NSString * const MMLSeparatorsAttributeName = @"separators";
NSString * const MMLOpenAttributeName = @"open";
NSString * const MMLCloseAttributeName = @"close";
NSString * const MMLLeftOverhangAttributeName = @"leftoverhang";
NSString * const MMLRightOverhangAttributeName = @"rightoverhang";

// Fraction
NSString * const MMLLineThicknessAttributeName = @"linethickness";
NSString * const MMLMSLineThicknessAttributeName = @"mslinethickness";
NSString * const MMLNumeratorAlignAttributeName = @"numalign";
NSString * const MMLDenominatorAlignAttributeName = @"denomalign";
NSString * const MMLBevelledAttributeName = @"bevelled";

// Scripts
NSString * const MMLScriptLevelAttributeName = @"scriptlevel";
NSString * const MMLDisplayStyleAttributeName = @"displaystyle";
NSString * const MMLScriptMinSizeAttributeName = @"scriptminsize";
NSString * const MMLInfixLinebreakStyleAttributeName = @"infixlinebreakstyle";
NSString * const MMLDecimalPointAttributeName = @"decimalpoint";
NSString * const MMLSubscriptShiftAttributeName = @"subscriptshift";
NSString * const MMLSuperscriptShiftAttributeName = @"superscriptshift";
NSString * const MMLScriptSizeMultAttributeName = @"scriptsizemultiplier";

// Actions
NSString * const MMLActionTypeAttributeName = @"actiontype";
NSString * const MMLSelectionAttributeName = @"selection";

#pragma mark - Fixed String Values
// Generic
NSString * const MMLTrueValueString = @"true";
NSString * const MMLFalseValueString = @"false";
NSString * const MMLInfinityValueString = @"infinity";
NSString * const MMLTransparentValueString = @"transparent";
NSString * const MMLDecimalPointValueString = MMLDecimalPointAttributeName;

// Form
NSString * const MMLPrefixValueString = @"prefix";
NSString * const MMLInfixValueString = @"infix";
NSString * const MMLPostfixValueString = @"postfix";

// Linebreak
NSString * const MMLAutoValueString = @"auto";
NSString * const MMLNewlineValueString = @"newline";
NSString * const MMLNoBreakValueString = @"nobreak";
NSString * const MMLGoodBreakValueString = @"goodbreak";
NSString * const MMLBadBreakValueString = @"badbreak";
NSString * const MMLIndentingNewlineValueString = @"indentingnewline";

// Linebreak Style
NSString * const MMLBeforeValueString = @"before";
NSString * const MMLAfterValueString = @"after";
NSString * const MMLDuplicateValueString = @"duplicate";
NSString * const MMLInfixLineBreakStyleValueString = @"infixlinebreakstyle";

// Div Style
NSString * const MMLLeftTopValueString = @"lefttop";
NSString * const MMLStackRightRightValueString = @"stackedrightright";
NSString * const MMLMedStackRightRightValueString = @"mediumstackedrightright";
NSString * const MMLShrStackRightRightValueString = @"shortstackedrightright";
NSString * const MMLRightTopValueString = @"righttop";
NSString * const MMLLeftARightValueString = @"left/\right";
NSString * const MMLLeftORightValueString = @"left)(right";
NSString * const MMLRightZRightValueString = @":right=right";
NSString * const MMLStackLeftLeftValueString = @"stackedleftleft";
NSString * const MMLStackLeftLineTopValueString = @"stackedleftlinetop";

// Indent Align
NSString * const MMLIdValueString = @"id";
NSString * const MMLIndentAlignValueString = @"indentalign";
NSString * const MMLIndentShiftValueString = @"indentshift";

// Line Style
NSString * const MMLNoneValueString = @"none";
NSString * const MMLSolidValueString = @"solid";
NSString * const MMLDashedValueString = @"dashed";

// Vertical Align
NSString * const MMLCenterValueString = @"center";
NSString * const MMLBaselineValueString = @"baseline";
NSString * const MMLAxisValueString = @"axis";

// Column Align Style
NSString * const MMLLeftValueString = @"left";
NSString * const MMLRightValueString = @"right";

// Notation Style
NSString * const MMLLongDivValueString = @"longdiv";
NSString * const MMLActuarialValueString = @"actuarial";
NSString * const MMLRadicalValueString = @"radical";
NSString * const MMLPhaseOrAngleValueString = @"phaseorangle";
NSString * const MMLBoxValueString = @"box";
NSString * const MMLRoundedBoxValueString = @"roundedbox";
NSString * const MMLCircleValueString = @"circle";
NSString * const MMLUpDiagonalStrikeValueString = @"updiagonalstrike";
NSString * const MMLDownDiagonalStrikeValueString = @"downdiagonalstrike";
NSString * const MMLVerticalStrikeValueString = @"verticalstrike";
NSString * const MMLHorizontalStrikeValueString = @"horizontalstrike";
NSString * const MMLMadruwbValueString = @"madruwb";

// Direction
NSString * const MMLUpArrowValueString = @"uparrow";
NSString * const MMLRightArrowValueString = @"rightarrow";
NSString * const MMLDownArrowValueString = @"downarrow";
NSString * const MMLLeftArrowValueString = @"leftarrow";
NSString * const MMLWestArrowValueString = @"west";
NSString * const MMLNorthWestArrowValueString = @"northwestarrow";
NSString * const MMLNorthArrowValueString = @"north";
NSString * const MMLNorthEastArrowValueString = @"northeastarrow";
NSString * const MMLEastArrowValueString = @"east";
NSString * const MMLSouthEastArrowValueString = @"southeastarrow";
NSString * const MMLSouthArrowValueString = @"south";
NSString * const MMLSouthWestArrowValueString = @"southwestarrow";
NSString * const MMLWestValueString = @"w";
NSString * const MMLNorthWestValueString = @"nw";
NSString * const MMLNorthValueString = @"n";
NSString * const MMLNorthEastValueString = @"ne";
NSString * const MMLEastValueString = @"e";
NSString * const MMLSouthEastValueString = @"se";
NSString * const MMLSouthValueString = @"s";
NSString * const MMLSouthWestValueString = @"sw";
NSString * const MMLUpDownArrowValueString = @"updownarrow";
NSString * const MMLLeftRightArrowValueString = @"leftrightarrow";
NSString * const MMLNW_SEArrowValueString = @"northwestsoutheastarrow";
NSString * const MMLNE_SWArrowValueString = @"northeastsouthwestarrow";

// Math Variant
NSString * const MMLNormalValueString = @"normal";
NSString * const MMLBoldValueString = @"bold";
NSString * const MMLItalicValueString = @"italic";
NSString * const MMLBoldItalicValueString = @"bold-italic";
NSString * const MMLDoubleStruckValueString = @"double-struck";
NSString * const MMLBoldFrakturValueString = @"bold-fraktur";
NSString * const MMLScriptValueString = @"script";
NSString * const MMLBoldScriptValueString = @"bold-script";
NSString * const MMLFrakturValueString = @"fraktur";
NSString * const MMLSansSerifValueString = @"sans-serif";
NSString * const MMLBoldSansSerifValueString = @"bold-sans-serif";
NSString * const MMLSansSerifItalicValueString = @"sans-serif-italic";
NSString * const MMLSansSerifBoldItalicValueString = @"sans-serif-bold-italic";
NSString * const MMLMonospaceValueString = @"monospace";
NSString * const MMLInitialValueString = @"initial";
NSString * const MMLTailedValueString = @"tailed";
NSString * const MMLLoopedValueString = @"looped";
NSString * const MMLStretchedValueString = @"stretched";

// Math Size
NSString * const MMLSmallValueString = @"small";
NSString * const MMLBigValueString = @"big";

// Line Thickness
NSString * const MMLThinValueString = @"thin";
NSString * const MMLMediumValueString = @"medium";
NSString * const MMLThickValueString = @"thick";

// Spacing
NSString * const MMLLooseValueString = @"loose";
NSString * const MMLTightValueString = @"tight";

// Direction
NSString * const MMLLtRValueString = @"ltr";
NSString * const MMLRtLValueString = @"rtl";

// Supported CSS Directives
NSString * const MMLBackgroundColorCSS = @"background";
NSString * const MMLColorColorCSS = @"color";
NSString * const MMLFontSizeColorCSS = @"fontsize";
NSString * const MMLFontStyleColorCSS = @"fontstyle";
NSString * const MMLFontWeightColorCSS = @"fontweight";
