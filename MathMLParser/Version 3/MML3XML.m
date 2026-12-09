#import "MML3XML.h"
#include <stdint.h>
#include <string.h>
#import <dispatch/dispatch.h>

typedef struct {
	const uint8_t *bytes;
	NSUInteger length;
	NSUInteger offset;
	NSUInteger width;
	BOOL littleEndian;
	NSStringEncoding encoding;
} MML3XMLProlog;

static MML3XMLProlog MML3ReadProlog(NSData *data)
{
	MML3XMLProlog xml = {data.bytes, data.length, 0, 1, NO, NSUTF8StringEncoding};
	const uint8_t *bytes = xml.bytes;
	if (xml.length >= 4)
	{
		uint32_t first = ((uint32_t)bytes[0] << 24) | ((uint32_t)bytes[1] << 16) |
			((uint32_t)bytes[2] << 8) | bytes[3];
		if (first == 0x0000FEFF || first == 0xFFFE0000 || first == 0x0000003C || first == 0x3C000000)
		{
			xml.width = 4;
			xml.offset = first == 0x0000FEFF || first == 0xFFFE0000 ? 4 : 0;
			xml.littleEndian = first == 0xFFFE0000 || first == 0x3C000000;
			xml.encoding = xml.littleEndian ? NSUTF32LittleEndianStringEncoding : NSUTF32BigEndianStringEncoding;
			return xml;
		}
	}
	if (xml.length >= 2 && ((bytes[0] == 0xFF && bytes[1] == 0xFE) ||
		(bytes[0] == 0xFE && bytes[1] == 0xFF) || (bytes[0] == 0 && bytes[1] == '<') ||
		(bytes[0] == '<' && bytes[1] == 0)))
	{
		xml.width = 2;
		xml.offset = bytes[0] == 0xFF || bytes[0] == 0xFE ? 2 : 0;
		xml.littleEndian = bytes[0] == 0xFF || bytes[0] == '<';
		xml.encoding = xml.littleEndian ? NSUTF16LittleEndianStringEncoding : NSUTF16BigEndianStringEncoding;
	}
	else if (xml.length >= 3 && bytes[0] == 0xEF && bytes[1] == 0xBB && bytes[2] == 0xBF)
		xml.offset = 3;
	return xml;
}

static uint32_t MML3XMLUnit(const MML3XMLProlog *xml, NSUInteger offset)
{
	if (offset >= xml->length || xml->length - offset < xml->width)
		return UINT32_MAX;
	uint32_t unit = 0;
	for (NSUInteger i = 0; i < xml->width; i++)
	{
		NSUInteger index = xml->littleEndian ? xml->width - i - 1 : i;
		unit = (unit << 8) | xml->bytes[offset + index];
	}
	return unit;
}

static BOOL MML3XMLMatches(const MML3XMLProlog *xml, const char *literal)
{
	NSUInteger offset = xml->offset;
	for (; *literal; literal++, offset += xml->width)
		if (MML3XMLUnit(xml, offset) != (uint8_t)*literal)
			return NO;
	return YES;
}

static BOOL MML3XMLSpace(uint32_t unit)
{
	return unit == ' ' || unit == '\t' || unit == '\r' || unit == '\n';
}

static BOOL MML3XMLEnding(MML3XMLProlog *xml, const char *ending)
{
	while (xml->length - xml->offset >= xml->width)
	{
		if (MML3XMLMatches(xml, ending))
		{
			xml->offset += strlen(ending) * xml->width;
			return YES;
		}
		xml->offset += xml->width;
	}
	return NO;
}

static NSString *MML3XMLSlice(MML3XMLProlog xml, NSUInteger start)
{
	return [[NSString alloc] initWithBytes:xml.bytes + start length:xml.offset - start encoding:xml.encoding];
}

static BOOL MML3XMLDeclaration(MML3XMLProlog xml, NSUInteger start, BOOL *standalone)
{
	static NSRegularExpression *declaration;
	static NSRegularExpression *legacyEncoding;
	static dispatch_once_t once;
	dispatch_once(&once, ^{
		declaration = [NSRegularExpression regularExpressionWithPattern:
			@"\\A<\\?xml[ \\t\\r\\n]+version[ \\t\\r\\n]*=[ \\t\\r\\n]*(['\"])(1\\.[0-9]+)\\1"
			"(?:[ \\t\\r\\n]+encoding[ \\t\\r\\n]*=[ \\t\\r\\n]*(['\"])([A-Za-z][A-Za-z0-9._-]*)\\3)?"
			"(?:[ \\t\\r\\n]+standalone[ \\t\\r\\n]*=[ \\t\\r\\n]*(['\"])(yes|no)\\5)?[ \\t\\r\\n]*\\?>\\z"
			options:0 error:NULL];
		legacyEncoding = [NSRegularExpression regularExpressionWithPattern:
			@"\\A(?:utf-8|us-ascii|ascii|iso-8859-(?:[1-9]|1[0-6])|windows-125[0-8])\\z"
			options:0 error:NULL];
	});
	NSString *text = MML3XMLSlice(xml, start);
	NSTextCheckingResult *match = text ? [declaration firstMatchInString:text options:0 range:NSMakeRange(0, text.length)] : nil;
	if (!match)
		return NO;
	NSRange standaloneRange = [match rangeAtIndex:6];
	*standalone = standaloneRange.location != NSNotFound &&
		[[text substringWithRange:standaloneRange] isEqualToString:@"yes"];
	NSRange encodingRange = [match rangeAtIndex:4];
	if (encodingRange.location == NSNotFound)
		return YES;
	NSString *encoding = [text substringWithRange:encodingRange].lowercaseString;
	if (xml.width == 1)
		return [legacyEncoding firstMatchInString:encoding options:0 range:NSMakeRange(0, encoding.length)] != nil;
	NSString *family = xml.width == 2 ? @"utf-16" : @"utf-32";
	return [encoding isEqualToString:family] ||
		[encoding isEqualToString:[family stringByAppendingString:xml.littleEndian ? @"le" : @"be"]];
}

static NSString *MML3XMLDoctypeName(NSString *declaration)
{
	static NSRegularExpression *doctype;
	static dispatch_once_t once;
	dispatch_once(&once, ^{
		// The prefix is copied into the trusted subset, so it must be an XML NCName.
		NSString *nameStart = @"A-Z_a-z\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02FF\\u0370-\\u037D\\u037F-\\u1FFF"
			"\\u200C-\\u200D\\u2070-\\u218F\\u2C00-\\u2FEF\\u3001-\\uD7FF\\uF900-\\uFDCF\\uFDF0-\\uFFFD\\x{10000}-\\x{EFFFF}";
		NSString *space = @"[ \\t\\r\\n]";
		NSString *pattern = [NSString stringWithFormat:
			@"\\A<!DOCTYPE%1$@+((?:[%2$@][%2$@.0-9\\u00B7\\u0300-\\u036F\\u203F-\\u2040-]*:)?math)%1$@+"
			"(?:SYSTEM|PUBLIC%1$@+(['\"])-//W3C//DTD MathML 3\\.0//EN\\2)%1$@+"
			"(['\"])https?://www\\.w3\\.org/Math/DTD/mathml3/mathml3\\.dtd\\3%1$@*>\\z", space, nameStart];
		doctype = [NSRegularExpression regularExpressionWithPattern:pattern options:0 error:NULL];
	});
	NSTextCheckingResult *match = declaration ? [doctype firstMatchInString:declaration options:0
		range:NSMakeRange(0, declaration.length)] : nil;
	return match ? [declaration substringWithRange:[match rangeAtIndex:1]] : nil;
}

static NSString * const MML3XMLCharacterDeclarations =
	@""
#include "MML3NamedEntities.inc"
	;

NSData *MML3PrepareXML(NSData *data, NSString **reason)
{
	MML3XMLProlog xml = MML3ReadProlog(data);
	NSUInteger startOfXML = xml.offset;
	NSRange doctype = NSMakeRange(NSNotFound, 0);
	NSString *doctypeName = nil;
	BOOL standalone = NO;
	while (xml.offset < xml.length)
	{
		NSUInteger start = xml.offset;
		if (MML3XMLSpace(MML3XMLUnit(&xml, start)))
			xml.offset += xml.width;
		else if (MML3XMLMatches(&xml, "<?"))
		{
			BOOL declaration = MML3XMLMatches(&xml, "<?xml") &&
				MML3XMLSpace(MML3XMLUnit(&xml, start + 5 * xml.width));
			xml.offset += 2 * xml.width;
			if (!MML3XMLEnding(&xml, "?>"))
				break;
			if (declaration && (start != startOfXML || !MML3XMLDeclaration(xml, start, &standalone)))
			{
				*reason = @"The XML declaration or encoding is unsupported.";
				return nil;
			}
		}
		else if (MML3XMLMatches(&xml, "<!--"))
		{
			xml.offset += 4 * xml.width;
			if (!MML3XMLEnding(&xml, "--") || !MML3XMLMatches(&xml, ">"))
				break;
			xml.offset += xml.width;
		}
		else if (MML3XMLMatches(&xml, "<!DOCTYPE"))
		{
			if (doctype.location != NSNotFound || !MML3XMLEnding(&xml, ">") ||
				!(doctypeName = MML3XMLDoctypeName(MML3XMLSlice(xml, start))))
			{
				*reason = @"Only the W3C MathML 3 DOCTYPE without an internal subset is supported.";
				return nil;
			}
			doctype = NSMakeRange(start, xml.offset - start);
		}
		else if (MML3XMLMatches(&xml, "<") && !MML3XMLMatches(&xml, "<!") && !MML3XMLMatches(&xml, "</"))
		{
			if (doctype.location == NSNotFound)
				return data;

			xml.offset += xml.width;
			NSUInteger startOfName = xml.offset;
			while (xml.offset < xml.length)
			{
				uint32_t unit = MML3XMLUnit(&xml, xml.offset);
				if (unit == UINT32_MAX || unit == '/' || unit == '>' || MML3XMLSpace(unit))
					break;
				xml.offset += xml.width;
			}
			if (![doctypeName isEqualToString:MML3XMLSlice(xml, startOfName)])
			{
				*reason = @"The DOCTYPE name must match the root element name.";
				return nil;
			}

			// A standalone document cannot use a character declared in an external subset.
			NSString *replacement = standalone ? @"" :
				[NSString stringWithFormat:@"<!DOCTYPE %@ [\n%@]>", doctypeName, MML3XMLCharacterDeclarations];
			NSMutableData *prepared = [data mutableCopy];
			NSData *bytes = [replacement dataUsingEncoding:xml.encoding];
			[prepared replaceBytesInRange:doctype withBytes:bytes.bytes length:bytes.length];
			return prepared;
		}
		else
			break;
	}
	*reason = @"The XML prolog is malformed or has no document element.";
	return nil;
}
