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
@property (copy, readonly) NSDictionary<NSString *, id> *attributes;
@property (strong, readonly) NSMutableArray *contents;
@property (readonly, getter=isToken) BOOL token;

- (instancetype)initWithNodeClass:(Class)nodeClass
							 name:(NSString *)name
					   attributes:(NSDictionary<NSString *, id> *)attributes;
- (void)appendText:(NSString *)text;

@end

@implementation MML3ParseFrame

- (instancetype)initWithNodeClass:(Class)nodeClass
							 name:(NSString *)name
					   attributes:(NSDictionary<NSString *, id> *)attributes
{
	self = [super init];
	if (self)
	{
		_nodeClass = nodeClass;
		_name = [name copy];
		_attributes = [attributes copy];
		_contents = [NSMutableArray new];
		_token = ([nodeClass isSubclassOfClass:MMLpToken.class] && ![name isEqualToString:MMLSpaceElementName]) ||
			MMLContentAllowsText(name);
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

@interface MML3ParseSession : NSObject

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
@property (strong, readonly) NSCharacterSet *xmlWhitespace;
@property (copy, readonly) NSURL *baseURL;
@property (strong) MMLMathNode *root;
@property (strong) NSError *error;

- (instancetype)initWithBaseURL:(NSURL *)baseURL;
- (void)startElement:(NSString *)elementName
		namespaceURI:(NSString *)namespaceURI
		qualifiedName:(NSString *)qName
		attributes:(NSDictionary<NSString *, NSString *> *)attributes
		line:(NSInteger)line;
- (void)appendText:(NSString *)text line:(NSInteger)line;
- (void)endElementAtLine:(NSInteger)line;

@end

@implementation MML3ParseSession

- (instancetype)initWithBaseURL:(NSURL *)baseURL
{
	self = [super init];
	if (self)
	{
		_baseURL = [baseURL copy];
		_frames = [NSMutableArray new];
		_xmlWhitespace = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n"];
	}
	return self;
}

#pragma mark - AST construction

- (void)startElement:(NSString *)elementName
		namespaceURI:(NSString *)namespaceURI
		qualifiedName:(NSString *)qName
		attributes:(NSDictionary<NSString *, NSString *> *)attributes
		line:(NSInteger)line
{
	if (self.error)
		return;

	BOOL isRoot = self.frames.count == 0;
	BOOL isMath = [elementName isEqualToString:MMLMathElementName];
	if (![namespaceURI isEqualToString:MMLNamespaceValueString] || isRoot != isMath)
	{
		NSString *description = [NSString stringWithFormat:@"Unexpected element <%@> at line %ld. The root must be <math> in the MathML namespace, and descendants must use that namespace.",
			qName, (long)line];
		self.error = MML3ParseError(MMLParseErrorUnexpectedElement, description, nil);
		return;
	}

	Class nodeClass = isRoot ? MMLMathNode.class
		: (MMLPresentationNodeClasses()[elementName] ?: MMLContentClassForElement(elementName));
	if (!nodeClass)
	{
		NSString *description = [NSString stringWithFormat:@"MathML element <%@> at line %ld is outside the supported subset.",
			elementName, (long)line];
		self.error = MML3ParseError(MMLParseErrorUnsupportedMarkup, description, nil);
		return;
	}

	NSMutableDictionary<NSString *, id> *constructionAttributes = [attributes mutableCopy];
	constructionAttributes[MMLNodeSourceNamespaceKey] = namespaceURI;
	constructionAttributes[MMLNodeBaseURLKey] = self.baseURL;
	MML3ParseFrame *frame = [[MML3ParseFrame alloc] initWithNodeClass:nodeClass
															 name:elementName
													   attributes:constructionAttributes];
	[self.frames addObject:frame];
}

- (void)appendText:(NSString *)text line:(NSInteger)line
{
	if (self.error)
		return;

	MML3ParseFrame *frame = self.frames.lastObject;
	if (frame.isToken)
		[frame appendText:text];
	else if (frame && [text stringByTrimmingCharactersInSet:self.xmlWhitespace].length)
		self.error = MML3StructuralError(frame.name, line, @"This element does not accept text.");
}

- (void)endElementAtLine:(NSInteger)line
{
	if (self.error)
		return;

	MML3ParseFrame *frame = self.frames.lastObject;
	MMLNode *node;
	if ([frame.nodeClass isSubclassOfClass:MMLContentNode.class])
		node = MMLCreateContentNode(frame.name, frame.contents, frame.attributes);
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
					self.error = MML3StructuralError(child.localName, line,
						@"Only complete MathML expressions may appear directly inside math.");
					return;
				}
			}
		}
		self.error = MML3StructuralError(frame.name, line, @"Invalid child sequence or required attribute.");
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

static MML3ParseSession *MML3Session(xmlParserCtxtPtr parser)
{
	MML3XMLContext *context = parser->_private;
	return (__bridge MML3ParseSession *)context->userData;
}

static NSString *MML3XMLString(const xmlChar *value)
{
	return value ? [NSString stringWithUTF8String:(const char *)value] : nil;
}

static NSString *MML3QualifiedName(const xmlChar *prefix, const xmlChar *localName)
{
	NSString *name = MML3XMLString(localName);
	return prefix ? [NSString stringWithFormat:@"%@:%@", MML3XMLString(prefix), name] : name;
}

static void MML3StartElement(void *data, const xmlChar *localName, const xmlChar *prefix, const xmlChar *uri,
	int namespaceCount, const xmlChar **namespaces, int attributeCount, int defaultedCount, const xmlChar **attributes)
{
	xmlParserCtxtPtr parser = data;
	MML3ParseSession *session = MML3Session(parser);
	if (session.error)
		return;

	NSString *qualifiedName = MML3QualifiedName(prefix, localName);
	xmlDtdPtr doctype = xmlGetIntSubset(parser->myDoc);
	if (session.frames.count == 0 && doctype && ![qualifiedName isEqualToString:MML3XMLString(doctype->name)])
	{
		session.error = MML3ParseError(MMLParseErrorMalformedXML, @"The DOCTYPE name must match the root element name.", nil);
		return;
	}

	NSMutableDictionary *values = [NSMutableDictionary new];
	// SAX2 provides five entries per attribute: local name, prefix, URI, value start, value end.
	for (int i = 0; i < attributeCount - defaultedCount; i++)
	{
		const xmlChar **attribute = attributes + 5 * i;
		NSString *name = MML3QualifiedName(attribute[1], attribute[0]);
		values[name] = [[NSString alloc] initWithBytes:attribute[3]
			length:(NSUInteger)(attribute[4] - attribute[3]) encoding:NSUTF8StringEncoding];
	}
	[session startElement:MML3XMLString(localName) namespaceURI:MML3XMLString(uri)
		qualifiedName:qualifiedName attributes:values line:parser->input->line];
}

static void MML3EndElement(void *data, const xmlChar *localName, const xmlChar *prefix, const xmlChar *uri)
{
	xmlParserCtxtPtr parser = data;
	[MML3Session(parser) endElementAtLine:parser->input->line];
}

static void MML3Characters(void *data, const xmlChar *bytes, int length)
{
	xmlParserCtxtPtr parser = data;
	MML3ParseSession *session = MML3Session(parser);
	if (session.error)
		return;

	NSString *text = [[NSString alloc] initWithBytes:bytes length:(NSUInteger)length encoding:NSUTF8StringEncoding];
	if (text)
		[session appendText:text line:parser->input->line];
	else
		session.error = MML3ParseError(MMLParseErrorMalformedXML, @"The parser could not decode XML text.", nil);
}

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
	MML3ParseSession *session = [[MML3ParseSession alloc] initWithBaseURL:self.relativeLocation];
	MML3XMLContext context = { .userData = (__bridge void *)session };
	xmlParserCtxtPtr parser = MML3CreateXMLParser(&context);
	if (!parser)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML, @"Could not initialize the XML parser.", nil);
		return nil;
	}
	parser->sax->startElementNs = MML3StartElement;
	parser->sax->endElementNs = MML3EndElement;
	parser->sax->characters = MML3Characters;
	parser->sax->ignorableWhitespace = MML3Characters;
	parser->sax->cdataBlock = MML3Characters;
	parser->sax->comment = NULL;
	parser->sax->processingInstruction = NULL;

	// Parse the XML before checking for the validation resource so malformed input
	// can be reported even when the host app has not supplied a DTD.
	// NOTE: A DTD is no longer required. XML failures take precedence over the subset's structural errors.
	// NOTE: The XML backend accepts the W3C MathML 3 declaration using embedded character definitions.
	const char *bytes = xmlData.bytes;
	NSUInteger remaining = xmlData.length;
	int status = 0;
	while (remaining && status == 0)
	{
		int length = (int)MIN(remaining, 16 * 1024);
		status = xmlParseChunk(parser, bytes, length, 0);
		bytes += length;
		remaining -= (NSUInteger)length;
	}
	if (status == 0)
		status = xmlParseChunk(parser, NULL, 0, 1);
	BOOL xmlIsValid = status == 0 && parser->wellFormed && parser->nsWellFormed && !context.doctypeError;
	NSError *underlyingError = nil;
	if (!xmlIsValid && err)
	{
		const xmlError *xmlError = xmlCtxtGetLastError(parser);
		NSString *message = xmlError ? MML3XMLString(BAD_CAST xmlError->message) : nil;
		if (message)
			underlyingError = [NSError errorWithDomain:@"org.mathmlparser.libxml2" code:xmlError->code
				userInfo:@{NSLocalizedDescriptionKey: message}];
	}
	MML3FreeXMLParser(parser);
	if (!xmlIsValid)
	{
		if (err)
			*err = MML3ParseError(MMLParseErrorMalformedXML,
				context.doctypeError ? [NSString stringWithUTF8String:context.doctypeError] : @"The input is not well-formed XML.",
				underlyingError);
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
