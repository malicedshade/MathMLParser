#include "MML3XML.h"
#include <libxml/entities.h>
#include <string.h>

static const struct {
	const char *name;
	const char *replacement;
} MathMLEntities[] = {
#include "MML3NamedEntities.inc"
};

static void MML3Doctype(void *data, const xmlChar *name, const xmlChar *publicID, const xmlChar *systemID)
{
	xmlParserCtxtPtr parser = data;
	MML3XMLContext *context = parser->_private;
	const char *colon = strrchr((const char *)name, ':');
	const xmlChar *localName = colon ? (const xmlChar *)(colon + 1) : name;
	const int supportedSystemID = xmlStrEqual(systemID, BAD_CAST "http://www.w3.org/Math/DTD/mathml3/mathml3.dtd") ||
		xmlStrEqual(systemID, BAD_CAST "https://www.w3.org/Math/DTD/mathml3/mathml3.dtd");

	// The SAX2 internalSubset callback runs at the opening '[' or the closing '>'.
	// Stop before libxml2 can process any caller-supplied DTD declarations.
	if (*parser->input->cur != '>' || !xmlStrEqual(localName, BAD_CAST "math") || !supportedSystemID ||
		(publicID && !xmlStrEqual(publicID, BAD_CAST "-//W3C//DTD MathML 3.0//EN")))
	{
		context->doctypeError = "Only the W3C MathML 3 DOCTYPE without an internal subset is supported.";
		xmlStopParser(parser);
		return;
	}

	if (!parser->myDoc || !xmlCreateIntSubset(parser->myDoc, name, NULL, NULL) ||
		!xmlNewDtd(parser->myDoc, name, NULL, NULL))
	{
		context->doctypeError = "Could not initialize the bundled MathML 3 entity definitions.";
		xmlStopParser(parser);
		return;
	}
	for (size_t i = 0; i < sizeof(MathMLEntities) / sizeof(MathMLEntities[0]); i++)
	{
		if (!xmlAddDtdEntity(parser->myDoc, BAD_CAST MathMLEntities[i].name,
			XML_INTERNAL_GENERAL_ENTITY, NULL, NULL, BAD_CAST MathMLEntities[i].replacement))
		{
			context->doctypeError = "Could not initialize the bundled MathML 3 entity definitions.";
			xmlStopParser(parser);
			return;
		}
	}

	// All permitted declarations are available. Missing names are well-formedness errors.
	parser->hasExternalSubset = 0;
}

xmlParserCtxtPtr MML3CreateXMLParser(MML3XMLContext *context)
{
	xmlParserCtxtPtr parser = xmlCreatePushParserCtxt(NULL, NULL, NULL, 0, NULL);
	if (!parser)
		return NULL;

	parser->_private = context;
	// Entity substitution is limited to predefined XML names and the embedded character data.
	xmlCtxtUseOptions(parser, XML_PARSE_NONET | XML_PARSE_NOENT | XML_PARSE_NOERROR | XML_PARSE_NOWARNING);
	parser->sax->internalSubset = MML3Doctype;
	parser->sax->externalSubset = NULL;
	parser->sax->resolveEntity = NULL;
	return parser;
}

void MML3FreeXMLParser(xmlParserCtxtPtr parser)
{
	xmlFreeDoc(parser->myDoc);
	parser->myDoc = NULL;
	xmlFreeParserCtxt(parser);
}
