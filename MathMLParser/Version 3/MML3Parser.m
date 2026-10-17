//
//  MML3Parser.m
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import "MML3Parser.h"
#import "MMLMathNode.h"
#import "MMLHelper.h"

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
						  error:( NSError * _Nullable *)err
{
	// Setup for a new parse.
	[self setParser:[[NSXMLParser alloc] initWithData:xmlData]];
	[self.parser setDelegate:self];
	[self setMode:mode];
	[self setTagStack:[NSMutableArray new]];
	[self setAttrStack:[NSMutableArray new]];
	[self setDataStack:[NSMutableArray new]];
	[self setBuildStack:[NSMutableArray new]];
	
	// Verify the file using the DTD.
	NSURL * const mathmlDTDurl = [NSBundle.mainBundle URLForResource:@"mathml3"
													   withExtension:@"dtd"];
	NSXMLDTD *mathml3DTD = [[NSXMLDTD alloc] initWithContentsOfURL:mathmlDTDurl
														   options:NSXMLNodeOptionsNone
															 error:err];
	
	// FIXME: Need better error handling.
	if(*err != nil)
	{
		return nil;
	}
	
	/*
	 I don't expect these XML doc instances to be that large since they only store single
	 expressions usually. However, in the event that the memory footprint is too large since
	 we only care about the NSXMLDocument instance for verification, then just deallocate it.
	 */
	NSXMLNodeOptions opts = (NSXMLNodeCompactEmptyElement |
							 NSXMLNodeLoadExternalEntitiesNever);
	NSXMLDocument *mathml3Doc = [[NSXMLDocument alloc] initWithData:xmlData
															options:opts
															  error:err];
	// FIXME: Need better error handling.
	if(*err != nil)
	{
		return nil;
	}
	
	[mathml3Doc setDTD:mathml3DTD];
	// FIXME: Need better error handling.
	if([mathml3Doc validateAndReturnError:err] == NO)
	{
		return nil;
	}
	
	if([self.parser parse] == NO)
	{
		// FIXME: Need better error handling.
		*err = self.parser.parserError;
		
		return nil;
	}
	
	// FIXME: We want to return a MMLMathNode that we build as we parse.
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
	
	[fixedAttrs addEntriesFromDictionary:@{
		MMLIdentifierAttributeName: [attributeDict objectForKey:MMLIdentifierAttributeName],
		MMLXReferenceAttributeName: [attributeDict objectForKey:MMLXReferenceAttributeName],
		MMLClassAttributeName: [attributeDict objectForKey:MMLClassAttributeName],
		MMLStyleAttributeName: [attributeDict objectForKey:MMLStyleAttributeName],
		MMLHReferenceAttributeName: (hrefAttr ? [NSURL URLWithString:hrefAttr
													   relativeToURL:_relativeLocation] : nil),
		MMLNamespaceValueString: namespaceURI
	}];
	
	if([elementName isEqualToString:MMLMathElementName])
	{
		NSString *displayAttr = [attributeDict objectForKey:MMLDisplayAttributeName];
		NSString *lengthAttr = [attributeDict objectForKey:MMLLengthAttributeName];
		NSString *overflowAttr = [attributeDict objectForKey:MMLOverflowAttributeName];
		NSString *altImgAttr = [attributeDict objectForKey:MMLAltImageAttributeName];
		NSString *altImgWidthAttr = [attributeDict objectForKey:MMLAltImageWidthAttributeName];
		NSString *altImgHeightAttr = [attributeDict objectForKey:MMLAltImageHeightAttributeName];
		NSString *altImgAlignAttr = [attributeDict objectForKey:MMLVertAlignAttributeName];
		NSString *altTextAttr = [attributeDict objectForKey:MMLAltTextAttributeName];
		NSString *cdGroupAttr = [attributeDict objectForKey:MMLcdGroupAttributeName];
		
		[fixedAttrs addEntriesFromDictionary:@{
			MMLDisplayAttributeName: (displayAttr ? displayAttr : MMLInlineValueString),
			MMLLengthAttributeName: [MMLHelper.summon.numFormatter numberFromString:lengthAttr],
			MMLOverflowAttributeName: [MMLHelper.summon convertOverflowStringToValue:overflowAttr],
			MMLAltImageAttributeName: (altImgAttr ? [NSURL URLWithString:altImgAttr
														   relativeToURL:_relativeLocation] : nil),
			MMLAltImageWidthAttributeName: [MMLHelper.summon.numFormatter numberFromString:altImgWidthAttr],
			MMLAltImageHeightAttributeName: [MMLHelper.summon.numFormatter numberFromString:altImgHeightAttr],
			MMLVertAlignAttributeName: [MMLHelper.summon convertAltImageAlignValueToObject:altImgAlignAttr],
			MMLAltTextAttributeName: altTextAttr,
			MMLcdGroupAttributeName: cdGroupAttr
		}];
	}
	else if([elementName isEqualToString:MMLSemanticsElementName])
	{
		NSString *nameAttr = [attributeDict objectForKey:MMLNameAttributeName];
		NSString *cdAttr = [attributeDict objectForKey:MMLcdGroupAttributeName];
		NSString *encodingAttr = [attributeDict objectForKey:MMLEncodingAttributeName];
		NSString *defURLAttr = [attributeDict objectForKey:MMLDefURLAttributeName];
		
		[fixedAttrs addEntriesFromDictionary:@{
			MMLNameAttributeName: nameAttr,
			MMLcdGroupAttributeName: cdAttr,
			MMLEncodingAttributeName: @([MMLHelper.summon convertEncodingStringToStringEncoding:encodingAttr]),
			MMLDefURLAttributeName: (defURLAttr ? [NSURL URLWithString:defURLAttr] : nil)
		}];
	}
	else if([elementName isEqualToString:MMLAnnotationElementName] ||
			[elementName isEqualToString:MMLAnnotationXMLElementName])
	{
		NSString *nameAttr = [attributeDict objectForKey:MMLNameAttributeName];
		NSString *cdAttr = [attributeDict objectForKey:MMLcdGroupAttributeName];
		NSString *encodingAttr = [attributeDict objectForKey:MMLEncodingAttributeName];
		NSString *defURLAttr = [attributeDict objectForKey:MMLDefURLAttributeName];
		NSString *srcAttr = [attributeDict objectForKey:MMLSourceAttributeName];
		
		[fixedAttrs addEntriesFromDictionary:@{
			MMLNameAttributeName: nameAttr,
			MMLcdGroupAttributeName: cdAttr,
			MMLEncodingAttributeName: @([MMLHelper.summon convertEncodingStringToStringEncoding:encodingAttr]),
			MMLDefURLAttributeName: (defURLAttr ? [NSURL URLWithString:defURLAttr] : nil),
			MMLSourceAttributeName: (srcAttr ? [NSURL URLWithString:srcAttr
														 relativeToURL:_relativeLocation] : nil)
		}];
	}
	else if([elementName isEqualToString:@""])
	{
		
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
