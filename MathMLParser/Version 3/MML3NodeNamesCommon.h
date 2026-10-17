//
//  MML3NodeNamesCommon.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import <Foundation/Foundation.h>

// This header is a list of node names that apply to both forms of MathMLv3.
#pragma mark - Element Names
NSString * const MMLMathElementName = @"math";
NSString * const MMLAnnotationElementName = @"annotation";
NSString * const MMLAnnotationXMLElementName = @"annotation-xml";
NSString * const MMLSemanticsElementName = @"semantics";

#pragma mark - Attribute Names
/// Returns an `NSString`.
NSString * const MMLIdentifierAttributeName = @"id";
/// Returns an `NSURL`.
NSString * const MMLXReferenceAttributeName = @"xref";
/// Returns an `NSString`.
NSString * const MMLClassAttributeName = @"class";
/// Returns an `NSString`.
NSString * const MMLStyleAttributeName = @"style";
/// Returns an `NSURL`.
NSString * const MMLHReferenceAttributeName = @"href";
/// This is only used for creating Node objects. There are no xml attributes that correspond with this attribute name.
NSString * const MMLNamespaceURIAttributeName = @"namespaceURI";

// Dimensions
/// Returns an `NSValue`.
NSString * const MMLDisplayAttributeName = @"display";
/// Returns an `NSNumber`.
NSString * const MMLMaxWidthAttributeName = @"maxwidth";
/// Returns an `NSValue`.
NSString * const MMLOverflowAttributeName = @"overflow";
/// Returns an `NSURL`.
NSString * const MMLAltImageAttributeName = @"altimg";
/// Returns an `NSNumber`.
NSString * const MMLAltImageWidthAttributeName = @"altimg-width";
/// Returns an `NSNumber`.
NSString * const MMLAltImageHeightAttributeName = @"altimg-height";
/// Returns an `NSString`.
NSString * const MMLAltImageVertAlignAttributeName = @"altimg-valign";
/// Returns an `NSString`.
NSString * const MMLAltTextAttributeName = @"alttext";
/// Returns an `NSString`.
NSString * const MMLNameAttributeName = @"name";
/// Returns an `NSURL`.
NSString * const MMLcdGroupAttributeName = @"cdgroup";
/// Returns an `NSURL`.
NSString * const MMLSourceAttributeName = @"src";

// XML
/// Returns `NSStringEncoding` stored using an `NSNumber`.
NSString * const MMLEncodingAttributeName = @"encoding";
/// Returns an `NSURL`.
NSString * const MMLDefURLAttributeName = @"definitionURL";

#pragma mark - Fixed String Values
NSString * const MMLNamespaceValueString = @"http://www.w3.org/1998/Math/MathML";
NSString * const MMLBlockValueString = @"block";
NSString * const MMLInlineValueString = @"inline";
NSString * const MMLLinebreakValueString = @"linebreak";
NSString * const MMLScrollValueString = @"scroll";
NSString * const MMLElideValueString = @"elide";
NSString * const MMLTruncateValueString = @"truncate";
NSString * const MMLScaleValueString = @"scale";
NSString * const MMLTopValueString = @"top";
NSString * const MMLMiddleValueString = @"middle";
NSString * const MMLBottomValueString = @"bottom";

#pragma mark - Escape Strings
// XML
NSString * const MMLQuoteEscape = @"&quot";
NSString * const MMLApostrophyEscape = @"&apos";
NSString * const MMLLessThanEscape = @"&lt";
NSString * const MMLGreaterThanEscape = @"&gt";
NSString * const MMLAmpersandEscape = @"&amp";

// MathML
NSString * const MMLPiEscape = @"&pi";
NSString * const MMLNaturalExponentEscape1 = @"&ExponentialE";
NSString * const MMLNaturalExponentEscape2 = @"&ee";
NSString * const MMLImaginaryUnitEscape1 = @"&ImaginaryI";
NSString * const MMLImaginaryUnitEscape2 = @"&ii";
NSString * const MMLEulersConstantEscape = @"&gamma";
NSString * const MMLInfinityEscape1 = @"&infin";
NSString * const MMLInfinityEscape2 = @"&infty";
