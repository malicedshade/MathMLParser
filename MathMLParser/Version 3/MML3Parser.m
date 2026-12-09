//
//  MML3Parser.m
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import "MML3Parser.h"
#import "MMLNode+Internal.h"
#import "MMLPresentationNode+Internal.h"
#import "MMLContentNode+Internal.h"
#import "MML3Validator.h"
#import "MML3XML.h"
#import "MMLpToken.h"
#import "MMLSemantics.h"

static NSError *MML3ParseError(NSInteger code, NSString *description, NSError *underlyingError)
{
	NSMutableDictionary *details = [NSMutableDictionary dictionaryWithObject:description
																	 forKey:NSLocalizedDescriptionKey];
	details[NSUnderlyingErrorKey] = underlyingError;
	return [NSError errorWithDomain:MMLParseErrorDomain code:code userInfo:details];
}

static NSError *MML3StructuralError(NSString *name, NSInteger line, NSString *rule)
{
	return [NSError errorWithDomain:MMLParseErrorDomain
							   code:MMLParseErrorVerificationFailed
						   userInfo:@{
		NSLocalizedDescriptionKey: [NSString stringWithFormat:@"Invalid <%@> at line %ld. %@", name, (long)line, rule],
		MMLParseErrorElementNameKey: name,
		MMLParseErrorRuleKey: rule
	}];
}

@interface MML3ParseFrame : NSObject

@property (readonly) Class nodeClass;
/// This just keeps track of what element name we're at.
// NOTE: The name now lives alongside the attributes and contents of the open element.
@property (copy, readonly) NSString *name;
@property (copy, readonly) NSString *qualifiedName;
@property (copy, readonly) NSDictionary<NSString *, NSString *> *namespaceBindings;
@property (copy, readonly) NSDictionary<NSString *, id> *attributes;
@property (strong, readonly) NSMutableArray *contents;
@property (readonly) BOOL acceptsText;

- (instancetype)initWithNodeClass:(Class)nodeClass
							 name:(NSString *)name
					qualifiedName:(NSString *)qualifiedName
				namespaceBindings:(NSDictionary<NSString *, NSString *> *)namespaceBindings
					   attributes:(NSDictionary<NSString *, id> *)attributes;
- (void)appendText:(NSString *)text;

@end

@implementation MML3ParseFrame

- (instancetype)initWithNodeClass:(Class)nodeClass
							 name:(NSString *)name
					qualifiedName:(NSString *)qualifiedName
				namespaceBindings:(NSDictionary<NSString *, NSString *> *)namespaceBindings
					   attributes:(NSDictionary<NSString *, id> *)attributes
{
	self = [super init];
	if (self)
	{
		_nodeClass = nodeClass;
		_name = [name copy];
		_qualifiedName = [qualifiedName copy];
		_namespaceBindings = [namespaceBindings copy];
		_attributes = [attributes copy];
		_contents = [NSMutableArray new];
		_acceptsText = ([nodeClass isSubclassOfClass:MMLpToken.class] && ![name isEqualToString:MMLSpaceElementName]) ||
			MMLContentAllowsText(name) || nodeClass == MMLAnnotation.class || nodeClass == MMLForeignXMLNode.class;
	}
	return self;
}

- (void)appendText:(NSString *)text
{
	if (!text.length)
		return;

	NSMutableString *lastText = self.contents.lastObject;
	if ([lastText isKindOfClass:NSMutableString.class])
		[lastText appendString:text];
	else
		[self.contents addObject:[text mutableCopy]];
}

@end

@interface MML3ParseSession : NSObject <NSXMLParserDelegate>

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
// NOTE: A single stack of frames replaces the synchronized stacks described above.
@property (strong, readonly) NSMutableArray<MML3ParseFrame *> *frames;
@property (strong, readonly) NSMutableDictionary<NSString *, NSString *> *pendingNamespaceBindings;
@property (strong, readonly) NSCharacterSet *xmlWhitespace;
@property (copy, readonly) NSURL *baseURL;
@property (strong) MMLMathNode *root;
@property (strong) NSError *error;

- (instancetype)initWithBaseURL:(NSURL *)baseURL;

@end

@implementation MML3ParseSession

- (instancetype)initWithBaseURL:(NSURL *)baseURL
{
	self = [super init];
	if (self)
	{
		_baseURL = [baseURL copy];
		_frames = [NSMutableArray new];
		_pendingNamespaceBindings = [NSMutableDictionary new];
		_xmlWhitespace = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"];
	}
	return self;
}

#pragma mark - NSXMLParserDelegate

- (void)parser:(NSXMLParser *)parser didStartMappingPrefix:(NSString *)prefix toURI:(NSString *)namespaceURI
{
	if (!self.error)
		self.pendingNamespaceBindings[prefix ?: @""] = namespaceURI ?: @"";
}

- (void) parser:(NSXMLParser *)parser
didStartElement:(NSString *)elementName
   namespaceURI:(NSString *)namespaceURI
  qualifiedName:(NSString *)qName
	 attributes:(NSDictionary<NSString *, NSString *> *)attributes
{
	if (self.error)
		return;

	MML3ParseFrame *parent = self.frames.lastObject;
	BOOL isRoot = parent == nil;
	BOOL inMathML = [namespaceURI isEqualToString:MMLNamespaceValueString];
	BOOL isMath = [elementName isEqualToString:MMLMathElementName];
	BOOL inForeignPayload = parent.nodeClass == MMLForeignXMLNode.class;
	BOOL allowsForeign = inForeignPayload || parent.nodeClass == MMLAnnotationXML.class;

	// @CLEANUP: This looks weird to me, refactor.
	if ((isRoot && !(inMathML && isMath)) || (inMathML && !isRoot && isMath) ||
		(inMathML && inForeignPayload) || (!inMathML && !allowsForeign))
	{
		NSString *description = [NSString stringWithFormat:@"Unexpected element <%@> at line %ld. The root must be <math> in the MathML namespace. Foreign XML may occur in annotation-xml.",
			qName ?: elementName, (long)parser.lineNumber];
		self.error = MML3ParseError(MMLParseErrorUnexpectedElement, description, nil);
		return;
	}

	Class nodeClass = Nil;
	if (isRoot)
		nodeClass = MMLMathNode.class;
	else if (!inMathML)
		nodeClass = MMLForeignXMLNode.class;
	else if ([elementName isEqualToString:MMLSemanticsElementName])
		nodeClass = MMLSemantics.class;
	else if ([elementName isEqualToString:MMLAnnotationElementName])
		nodeClass = MMLAnnotation.class;
	else if ([elementName isEqualToString:MMLAnnotationXMLElementName])
		nodeClass = MMLAnnotationXML.class;
	else
		nodeClass = MMLPresentationNodeClasses()[elementName] ?: MMLContentClassForElement(elementName);
	if (!nodeClass)
	{
		NSString *description = [NSString stringWithFormat:@"MathML element <%@> at line %ld is outside the supported subset.",
			elementName, (long)parser.lineNumber];
		self.error = MML3ParseError(MMLParseErrorUnsupportedMarkup, description, nil);
		return;
	}
	if ([nodeClass isSubclassOfClass:MMLAnnotationNode.class] && parent.nodeClass != MMLSemantics.class)
	{
		self.error = MML3StructuralError(elementName, parser.lineNumber, @"Annotations must be children of semantics.");
		return;
	}

	NSMutableDictionary<NSString *, id> *constructionAttributes = [attributes mutableCopy] ?: [NSMutableDictionary new];
	constructionAttributes[MMLNodeSourceNamespaceKey] = namespaceURI ?: @"";
	constructionAttributes[MMLNodeBaseURLKey] = self.baseURL;
	NSDictionary<NSString *, NSString *> *bindings = parent.namespaceBindings ?:
		@{@"xml": @"http://www.w3.org/XML/1998/namespace"};
	if (self.pendingNamespaceBindings.count)
	{
		NSMutableDictionary *scopedBindings = [bindings mutableCopy];
		[scopedBindings addEntriesFromDictionary:self.pendingNamespaceBindings];
		[self.pendingNamespaceBindings removeAllObjects];
		bindings = scopedBindings;
	}
	MML3ParseFrame *frame = [[MML3ParseFrame alloc] initWithNodeClass:nodeClass
															 name:elementName
													 qualifiedName:qName ?: elementName
													 namespaceBindings:bindings
													   attributes:constructionAttributes];
	[self.frames addObject:frame];
}

- (void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string
{
	if (self.error)
		return;

	MML3ParseFrame *frame = self.frames.lastObject;
	if (frame.acceptsText)
		[frame appendText:string];
	else if (frame && [string stringByTrimmingCharactersInSet:self.xmlWhitespace].length)
		self.error = MML3StructuralError(frame.name, parser.lineNumber, @"This element does not accept text.");
}

- (void)parser:(NSXMLParser *)parser foundIgnorableWhitespace:(NSString *)whitespaceString
{
	[self parser:parser foundCharacters:whitespaceString];
}

- (void)parser:(NSXMLParser *)parser foundCDATA:(NSData *)CDATABlock
{
	if (self.error)
		return;

	NSString *text = [[NSString alloc] initWithData:CDATABlock encoding:NSUTF8StringEncoding];
	if (text)
		[self parser:parser foundCharacters:text];
	else
		self.error = MML3ParseError(MMLParseErrorMalformedXML, @"The parser could not decode a CDATA section.", nil);
}

- (void) parser:(NSXMLParser *)parser
  didEndElement:(NSString *)elementName
   namespaceURI:(NSString *)namespaceURI
  qualifiedName:(NSString *)qName
{
	if (self.error)
		return;

	MML3ParseFrame *frame = self.frames.lastObject;
	MMLNode *node;
	if ([frame.nodeClass isSubclassOfClass:MMLContentNode.class])
		node = MMLCreateContentNode(frame.name, frame.contents, frame.attributes);
	else if (frame.nodeClass == MMLForeignXMLNode.class)
		node = [[MMLForeignXMLNode alloc] initWithLocalName:frame.name qualifiedName:frame.qualifiedName
			namespaceURI:frame.attributes[MMLNodeSourceNamespaceKey] namespaceBindings:frame.namespaceBindings
			contents:frame.contents attributes:frame.attributes];
	else
	{
		id<MMLNodeCommonMethods> allocatedNode = [frame.nodeClass alloc];
		node = [allocatedNode initWithExpressions:frame.contents andAttributes:frame.attributes];
	}
	if (!node)
	{
		if ([frame.name isEqual:MMLMathElementName])
		{
			for (MMLNode *child in frame.contents)
			{
				if (!MMLIsMathExpression(child))
				{
					self.error = MML3StructuralError(child.localName, parser.lineNumber,
						@"Only complete MathML expressions may appear directly inside math.");
					return;
				}
			}
		}
		self.error = MML3StructuralError(frame.name, parser.lineNumber, @"Invalid child sequence or required attribute.");
		return;
	}

	[self.frames removeLastObject];
	MML3ParseFrame *parent = self.frames.lastObject;
	if (parent)
		[parent.contents addObject:node];
	else
		self.root = (MMLMathNode *)node;
}

@end

@interface MML3Parser ()

@property (readwrite) MML3ParsingOptions options;
@property (readwrite) NSURL *relativeLocation;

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

#pragma mark - Parsing

- (nullable MMLMathNode *)parse:(NSData *)xmlData
						   mode:(MMLParsingMode)mode
						  error:(NSError * _Nullable * _Nullable)err
{
	if (mode != MMLParsingModeDefault && mode != MMLParsingModeStrict)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorValidationUnavailable, @"Unknown MathML validation profile.", nil);
		return nil;
	}

	// Setup for a new parse.
	NSString *sourceError = nil;
	NSData *parserData = MML3PrepareXML(xmlData, &sourceError);
	if (!parserData)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML, sourceError, nil);
		return nil;
	}

	MML3ParseSession *session = [[MML3ParseSession alloc] initWithBaseURL:self.relativeLocation];
	NSXMLParser *parser = [[NSXMLParser alloc] initWithData:parserData];
	parser.delegate = session;
	parser.shouldProcessNamespaces = YES;
	parser.shouldReportNamespacePrefixes = YES;
	parser.shouldResolveExternalEntities = NO;
	parser.externalEntityResolvingPolicy = NSXMLParserResolveExternalEntitiesNever;

	// Parse the XML before checking for the validation resource so malformed input
	// can be reported even when the host app has not supplied a DTD.
	// NOTE: A DTD is no longer required. XML failures take precedence over the subset's structural errors.
	// NOTE: The XML backend accepts the W3C MathML 3 declaration using embedded character definitions.
	if (![parser parse] || parser.parserError)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML, @"The input is not well-formed XML.", parser.parserError);
		return nil;
	}

	if (session.error || !session.root)
	{
		if (err)
			*err = session.error ?: MML3ParseError(MMLParseErrorUnexpectedElement, @"The document has no MathML root.", nil);
		return nil;
	}

	if (![MML3Validator validateMathNode:session.root mode:mode error:err])
		return nil;

	// Building and returning a populated AST is a later milestone.
	// NOTE: The initial Presentation subset now returns its populated AST.
	// NOTE: The constructor registry now covers the Presentation grammar.
	return session.root;
}

@end
