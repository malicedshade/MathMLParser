//
//  MMLUniversal.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/26/24.
//

#ifndef MMLUniversal_h
#define MMLUniversal_h

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSUInteger, MMLParsingMode) {
	MMLParsingModeDefault,
	MMLParsingModeStrict
};

FOUNDATION_EXPORT NSErrorDomain const MMLParseErrorDomain;
FOUNDATION_EXPORT NSInteger const MMLParseErrorUnexpectedElement;
FOUNDATION_EXPORT NSInteger const MMLParseErrorVerificationFailed;
FOUNDATION_EXPORT NSInteger const MMLParseErrorMalformedXML;
FOUNDATION_EXPORT NSInteger const MMLParseErrorUnsupportedMarkup;
FOUNDATION_EXPORT NSInteger const MMLParseErrorValidationUnavailable;

#endif /* MMLUniversal_h */
