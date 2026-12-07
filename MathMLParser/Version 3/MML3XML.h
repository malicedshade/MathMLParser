#ifndef MML3XML_h
#define MML3XML_h

#include <libxml/parser.h>

typedef struct {
	void *userData;
	const char *doctypeError;
} MML3XMLContext;

xmlParserCtxtPtr MML3CreateXMLParser(MML3XMLContext *context);
void MML3FreeXMLParser(xmlParserCtxtPtr parser);

#endif
