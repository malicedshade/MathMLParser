//
//  MML3Parser.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import <Foundation/Foundation.h>
#import "MML3NodeNamesContent.h"
#import "MML3NodeNamesPresentation.h"
#import "MMLUniversal.h"
#import "MMLMathNode.h"

@class MathMLParser;

typedef NS_OPTIONS(NSUInteger, MML3ParsingOptions)
{
	MML3ParserIncludeAltText,
	MML3ParserIncludeAltImages,
	/// Ignore CSS directives during the parse.
	MML3ParserIgnoreStyling,
	/// If MML3ParserIncludeAltText is on, place the alt text at the end of the math. If off, defaults to start.
	MML3ParserAltTextAtEnd
};

NS_ASSUME_NONNULL_BEGIN

@interface MML3Parser : NSObject <NSXMLParserDelegate>

@property (readonly) MML3ParsingOptions options;
@property (readonly, nullable) NSURL *relativeLocation;

/**
 Creates a MathML3 parser.
 
 @param opts Parsing options.
 @param relLoc Relative location, useful for locating resources. Meant to be used in a package, where multiple files represent the xml data of interest and referenced resources.
 */
- (instancetype)initWithOptions:(MML3ParsingOptions)opts atLocation:(nullable NSURL *)relLoc;

/**
 Creates a MathML3 parser.
 
 @param opts Parsing options.
 @param relLoc Relative location, useful for locating resources. Meant to be used in a package, where multiple files represent the xml data of interest and referenced resources.
 */
+ (instancetype)createWithOptions:(MML3ParsingOptions)opts atLocation:(nullable NSURL *)relLoc;

/**
 Starts a new parse of the MathML.
 
 @param xmlData The MathML in question. Will be validated before parsing.
 @param mode Wether to parse in Full or Strict mode.
 @param err In the event of any error parsing immediately halts, and if nonnil the reason why is returned through this argument.
 
 If all goes well you'll get a tree starting with `MMLMathNode` as the root; otherwise nil.
 */
// NOTE: The default mode currently checks XML and the implemented Presentation subset.
// Strict Content validation will be added separately.
// NOTE: Presentation element construction is available for all Presentation tags.
// NOTE: The existing mode parameter now selects Full or Strict Content checks.
// NOTE: The parser checks XML well-formedness while building nodes, then validates the resulting tree.
// NOTE: The W3C MathML 3 DOCTYPE enables the embedded named character entities in either mode.
// Other DOCTYPEs and internal subsets are rejected. External identifiers are never fetched.
// NOTE: Input is a standalone document with a math root in the MathML namespace.
// Full mode accepts permitted Presentation, Content, and mixed markup. Strict mode checks
// all MathML expressions, including alternatives in annotation-xml, against Strict Content.
// Text annotations and foreign XML annotation payloads are supported in both modes.
// On failure, error uses MMLParseErrorDomain. Structural errors include the element name and rule.
- (nullable MMLMathNode *)parse:(NSData *)xmlData
						   mode:(MMLParsingMode)mode
						  error:(NSError * _Nullable * _Nullable)err;

@end

NS_ASSUME_NONNULL_END
