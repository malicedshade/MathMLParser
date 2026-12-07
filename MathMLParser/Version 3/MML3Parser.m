//
//  MML3Parser.m
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import "MML3Parser.h"
#import "MMLMathNode.h"
#import "MMLHelper.h"

static NSError *MML3ParseError(NSInteger code, NSString *description, NSError *underlyingError)
{
	NSMutableDictionary *details = [NSMutableDictionary dictionaryWithObject:description
																	 forKey:NSLocalizedDescriptionKey];
	details[NSUnderlyingErrorKey] = underlyingError;
	return [NSError errorWithDomain:MMLParseErrorDomain code:code userInfo:details];
}

@interface MML3Parser()

@property (readwrite) MML3ParsingOptions options;
@property (readwrite) MMLParsingMode mode;
@property (readwrite) NSURL *relativeLocation;
@property (strong) NSXMLParser *parser;
/// This just keeps track of what element name we're at.
@property (strong) NSMutableArray<NSString *> *tagStack;
/*
 These stacks are part of the building process. Since built nodes cannot be changed, we can only build at the end phase
 of data read.
 
 The Attribute and Data Stacks are FILO stacks that get called upon to build nodes when didEndElement:... is called.
 These two stacks must remain synced: they must contain an equal amount of elements as the attributes and data at the same indicies are used to build a node.
 Due to the sync between the Attr/Data stacks, empty slots should be represented by nil and multidata by an array or dictionary (whichever is most applicable)..
 The Build Stack is a FIFO stack that stores built nodes. Becuase of the FIFO nature, the index of a node is the inverse of the data/attrs used to build it in the respective stacks.
e.g.:
 attrStack : _ _ X
 dataStack : _ _ X
 buildStack: X _ _
 
 Element children are **always** represented with arrays becuase all elements can have either text or other elements as data. Even individual elements like <mo> can contain other elements.
 
 The foundCharacters:... method will mostly be the main entry point for the latter.
 Elements that contain other elements have their main entry point at didEndElement:...
 
 FIXME: I'm not sure if this will work the more I think about it. Take another look at it.
 The buildStack in particular may not be correct.
 */
@property (strong) NSMutableArray<NSDictionary *> *attrStack;
@property (strong) NSMutableArray<NSMutableArray *> *dataStack;
@property (strong) NSMutableArray<__kindof MMLNode *> *buildStack;

@end

@implementation MML3Parser

- (instancetype) initWithOptions:(MML3ParsingOptions)opts atLocation:(nullable NSURL *)relLoc
{
	self = [super init];
	
	if(self)
	{
		[self setOptions:opts];
		[self setRelativeLocation:relLoc];
	}
	
	return self;
}

+ (instancetype) createWithOptions:(MML3ParsingOptions)opts atLocation:(nullable NSURL *)relLoc
{
	return [[MML3Parser alloc] initWithOptions:opts atLocation:relLoc];
}

# pragma mark - Parsing

- (nullable MMLMathNode *)parse:(NSData *)xmlData
						   mode:(MMLParsingMode)mode
						  error:(NSError * _Nullable * _Nullable)err
{
	// Setup for a new parse.
	[self setParser:[[NSXMLParser alloc] initWithData:xmlData]];
	[self.parser setDelegate:self];
	[self setMode:mode];
	[self setTagStack:[NSMutableArray new]];
	[self setAttrStack:[NSMutableArray new]];
	[self setDataStack:[NSMutableArray new]];
	[self setBuildStack:[NSMutableArray new]];
	
	// Parse the XML before checking for the validation resource so malformed input
	// can be reported even when the host app has not supplied a DTD.
	NSError *xmlError = nil;
	NSXMLNodeOptions opts = NSXMLNodeCompactEmptyElement | NSXMLNodeLoadExternalEntitiesNever;
	NSXMLDocument *mathml3Doc = [[NSXMLDocument alloc] initWithData:xmlData
														   options:opts
															 error:&xmlError];
	if (!mathml3Doc)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML, @"The input is not well-formed XML.", xmlError);
		return nil;
	}

	NSURL *mathmlDTDurl = [NSBundle.mainBundle URLForResource:@"mathml3" withExtension:@"dtd"];
	NSError *dtdError = nil;
	NSXMLDTD *mathml3DTD = mathmlDTDurl
		? [[NSXMLDTD alloc] initWithContentsOfURL:mathmlDTDurl options:NSXMLNodeOptionsNone error:&dtdError]
		: nil;
	if (!mathml3DTD)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorValidationUnavailable, @"Could not load the MathML 3 DTD.", dtdError);
		return nil;
	}

	[mathml3Doc setDTD:mathml3DTD];
	NSError *validationError = nil;
	if (![mathml3Doc validateAndReturnError:&validationError])
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorVerificationFailed, @"The input failed MathML 3 DTD validation.", validationError);
		return nil;
	}

	if (![self.parser parse])
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML, @"The input is not well-formed XML.", self.parser.parserError);
		return nil;
	}

	// Building and returning a populated AST is a later milestone.
	if (err)
		*err = MML3ParseError(MMLParseErrorUnsupportedMarkup, @"MathML tree construction is not implemented yet.", nil);
	return nil;
}

#pragma mark - NSXMLParserDelegate

- (void) parserDidStartDocument:(NSXMLParser *)parser
{
	
}

- (void) parser:(NSXMLParser *)parser
didStartElement:(NSString *)elementName
   namespaceURI:(NSString *)namespaceURI
  qualifiedName:(NSString *)qName
	 attributes:(NSDictionary<NSString *, NSString *> *)attributeDict
{
	[_tagStack addObject:elementName];
	
	NSMutableDictionary *fixedAttrs = [NSMutableDictionary new];
	NSString *hrefAttr = [attributeDict objectForKey:MMLHReferenceAttributeName];
	
	fixedAttrs[MMLIdentifierAttributeName] = attributeDict[MMLIdentifierAttributeName];
	fixedAttrs[MMLXReferenceAttributeName] = attributeDict[MMLXReferenceAttributeName];
	fixedAttrs[MMLClassAttributeName] = attributeDict[MMLClassAttributeName];
	fixedAttrs[MMLStyleAttributeName] = attributeDict[MMLStyleAttributeName];
	fixedAttrs[MMLHReferenceAttributeName] = hrefAttr
		? [NSURL URLWithString:hrefAttr relativeToURL:_relativeLocation] : nil;
	fixedAttrs[MMLNamespaceURIAttributeName] = namespaceURI;

	if ([elementName isEqualToString:MMLMathElementName])
	{
		NSString *length = attributeDict[MMLLengthAttributeName];
		NSString *overflow = attributeDict[MMLOverflowAttributeName];
		NSString *altImage = attributeDict[MMLAltImageAttributeName];
		NSString *altImageWidth = attributeDict[MMLAltImageWidthAttributeName];
		NSString *altImageHeight = attributeDict[MMLAltImageHeightAttributeName];
		NSString *altImageAlign = attributeDict[MMLVertAlignAttributeName];
		NSString *cdGroup = attributeDict[MMLcdGroupAttributeName];
		MMLHelper *helper = MMLHelper.summon;

		fixedAttrs[MMLDisplayAttributeName] = attributeDict[MMLDisplayAttributeName] ?: MMLInlineValueString;
		fixedAttrs[MMLLengthAttributeName] = length ? [helper.numFormatter numberFromString:length] : nil;
		fixedAttrs[MMLOverflowAttributeName] = overflow ? [helper convertOverflowStringToValue:overflow] : nil;
		fixedAttrs[MMLAltImageAttributeName] = altImage ? [NSURL URLWithString:altImage relativeToURL:_relativeLocation] : nil;
		fixedAttrs[MMLAltImageWidthAttributeName] = altImageWidth ? [helper.numFormatter numberFromString:altImageWidth] : nil;
		fixedAttrs[MMLAltImageHeightAttributeName] = altImageHeight ? [helper.numFormatter numberFromString:altImageHeight] : nil;
		fixedAttrs[MMLVertAlignAttributeName] = altImageAlign ? [helper convertAltImageAlignValueToObject:altImageAlign] : nil;
		fixedAttrs[MMLAltTextAttributeName] = attributeDict[MMLAltTextAttributeName];
		fixedAttrs[MMLcdGroupAttributeName] = cdGroup ? [NSURL URLWithString:cdGroup relativeToURL:_relativeLocation] : nil;
	}
	else if ([elementName isEqualToString:MMLSemanticsElementName] ||
			 [elementName isEqualToString:MMLAnnotationElementName] ||
			 [elementName isEqualToString:MMLAnnotationXMLElementName])
	{
		NSString *encoding = attributeDict[MMLEncodingAttributeName];
		NSString *definitionURL = attributeDict[MMLDefURLAttributeName];
		NSString *source = attributeDict[MMLSourceAttributeName];

		fixedAttrs[MMLNameAttributeName] = attributeDict[MMLNameAttributeName];
		fixedAttrs[MMLcdGroupAttributeName] = attributeDict[MMLcdGroupAttributeName];
		fixedAttrs[MMLEncodingAttributeName] = encoding
			? @([MMLHelper.summon convertEncodingStringToStringEncoding:encoding]) : nil;
		fixedAttrs[MMLDefURLAttributeName] = definitionURL ? [NSURL URLWithString:definitionURL] : nil;
		if (![elementName isEqualToString:MMLSemanticsElementName] && source)
			fixedAttrs[MMLSourceAttributeName] = [NSURL URLWithString:source relativeToURL:_relativeLocation];
	}

	[_attrStack addObject:fixedAttrs];
	[_dataStack addObject:[NSMutableArray new]];
}

- (void) parser:(NSXMLParser *)parser foundCharacters:(NSString *)string
{
	if([_tagStack.lastObject isEqualToString:MMLNumberElementName] ||
	   [_tagStack.lastObject isEqualToString:MMLOperatorElementName] ||
	   [_tagStack.lastObject isEqualToString:MMLIdentifierElementName])
	{
		[_dataStack.lastObject addObject:string.copy];
	}
}

- (void) parser:(NSXMLParser *)parser
  didEndElement:(NSString *)elementName
   namespaceURI:(NSString *)namespaceURI
  qualifiedName:(NSString *)qName
{
	if([_tagStack.lastObject isEqualToString:MMLMathElementName])
	{
		MMLMathNode *root = [MMLMathNode createWithExpressions:[_dataStack.lastObject copy]
												 andAttributes:[_attrStack.lastObject copy]];
		
		[_buildStack addObject:root];
	}
	
	[_dataStack removeLastObject];
	[_attrStack removeLastObject];
	[_tagStack removeLastObject];
}



#pragma mark - Helper Methods

- (BOOL) isCurrentlyWithinNode:(NSString *)nodeName
{
	for(NSUInteger currentNodeIndex = (_tagStack.count - 1);
		currentNodeIndex >= 0;
		currentNodeIndex--)
	{
		NSString *currentNodeStr = [_tagStack objectAtIndex:currentNodeIndex];
		
		if([currentNodeStr isEqualToString:nodeName])
		{
			return YES;
		}
	}
	
	return NO;
}

- (BOOL) parserOptionIsOn:(MML3ParsingOptions)option
{
	if((_options & option) == option)
	{
		return YES;
	}
	
	return NO;
}

@end
