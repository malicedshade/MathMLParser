//
//  MMLHelper.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/29/24.
//

#import <Foundation/Foundation.h>
#import "NSValue+MML3Common.h"
#import "NSValue+MML3Presentation.h"
#import "MMLMathNode.h"

NS_ASSUME_NONNULL_BEGIN

/**
 Singleton with helper functions that the parser shouldn't handle.
 */
@interface MMLHelper : NSObject
@property (strong, readonly) NSNumberFormatter *numFormatter;

/// Calls forth the Helper.
+ (instancetype)summon;

// MathNode
- (NSValue *)convertOverflowStringToValue:(NSString *)str;
- (id)convertAltImageAlignValueToObject:(NSString *)alignStr;
- (NSStringEncoding)convertEncodingStringToStringEncoding:(NSString *)encoding;

// General
- (BOOL)stringIsEmpty:(NSString *)str;

@end

NS_ASSUME_NONNULL_END
