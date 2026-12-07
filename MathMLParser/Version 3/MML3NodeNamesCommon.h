//
//  MML3NodeNamesCommon.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import <Foundation/Foundation.h>

// This header is a list of node names that apply to both forms of MathMLv3.
#pragma mark - Element Names
FOUNDATION_EXPORT NSString * const MMLMathElementName;
FOUNDATION_EXPORT NSString * const MMLAnnotationElementName;
FOUNDATION_EXPORT NSString * const MMLAnnotationXMLElementName;
FOUNDATION_EXPORT NSString * const MMLSemanticsElementName;

#pragma mark - Attribute Names
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLIdentifierAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLXReferenceAttributeName;
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLClassAttributeName;
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLStyleAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLHReferenceAttributeName;
/// This is only used for creating Node objects. There are no xml attributes that correspond with this attribute name.
FOUNDATION_EXPORT NSString * const MMLNamespaceURIAttributeName;

// Dimensions
/// Returns an `NSValue`.
FOUNDATION_EXPORT NSString * const MMLDisplayAttributeName;
/// Returns an `NSNumber`.
FOUNDATION_EXPORT NSString * const MMLMaxWidthAttributeName;
/// Returns an `NSValue`.
FOUNDATION_EXPORT NSString * const MMLOverflowAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLAltImageAttributeName;
/// Returns an `NSNumber`.
FOUNDATION_EXPORT NSString * const MMLAltImageWidthAttributeName;
/// Returns an `NSNumber`.
FOUNDATION_EXPORT NSString * const MMLAltImageHeightAttributeName;
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLAltImageVertAlignAttributeName;
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLAltTextAttributeName;
/// Returns an `NSString`.
FOUNDATION_EXPORT NSString * const MMLNameAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLcdGroupAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLSourceAttributeName;

// XML
/// Returns `NSStringEncoding` stored using an `NSNumber`.
FOUNDATION_EXPORT NSString * const MMLEncodingAttributeName;
/// Returns an `NSURL`.
FOUNDATION_EXPORT NSString * const MMLDefURLAttributeName;

#pragma mark - Fixed String Values
FOUNDATION_EXPORT NSString * const MMLNamespaceValueString;
FOUNDATION_EXPORT NSString * const MMLBlockValueString;
FOUNDATION_EXPORT NSString * const MMLInlineValueString;
FOUNDATION_EXPORT NSString * const MMLLinebreakValueString;
FOUNDATION_EXPORT NSString * const MMLScrollValueString;
FOUNDATION_EXPORT NSString * const MMLElideValueString;
FOUNDATION_EXPORT NSString * const MMLTruncateValueString;
FOUNDATION_EXPORT NSString * const MMLScaleValueString;
FOUNDATION_EXPORT NSString * const MMLTopValueString;
FOUNDATION_EXPORT NSString * const MMLMiddleValueString;
FOUNDATION_EXPORT NSString * const MMLBottomValueString;

#pragma mark - Escape Strings
// XML
FOUNDATION_EXPORT NSString * const MMLQuoteEscape;
FOUNDATION_EXPORT NSString * const MMLApostrophyEscape;
FOUNDATION_EXPORT NSString * const MMLLessThanEscape;
FOUNDATION_EXPORT NSString * const MMLGreaterThanEscape;
FOUNDATION_EXPORT NSString * const MMLAmpersandEscape;

// MathML
FOUNDATION_EXPORT NSString * const MMLPiEscape;
FOUNDATION_EXPORT NSString * const MMLNaturalExponentEscape1;
FOUNDATION_EXPORT NSString * const MMLNaturalExponentEscape2;
FOUNDATION_EXPORT NSString * const MMLImaginaryUnitEscape1;
FOUNDATION_EXPORT NSString * const MMLImaginaryUnitEscape2;
FOUNDATION_EXPORT NSString * const MMLEulersConstantEscape;
FOUNDATION_EXPORT NSString * const MMLInfinityEscape1;
FOUNDATION_EXPORT NSString * const MMLInfinityEscape2;
