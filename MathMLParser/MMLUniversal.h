//
//  MMLUniversal.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/26/24.
//

#ifndef MMLUniversal_h
#define MMLUniversal_h

typedef NS_ENUM(NSUInteger, MMLParsingMode) {
	MMLParsingModeDefault,
	MMLParsingModeStrict
};

const NSErrorDomain MMLParseErrorDomain = @"MMLParsingErrorDomain";
const NSInteger MMLParseErrorUnexpectedElement = 0;
const NSInteger MMLParseErrorVerificationFailed = 1;

#endif /* MMLUniversal_h */
