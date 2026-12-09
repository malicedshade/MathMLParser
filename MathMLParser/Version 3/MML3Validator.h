#import "MMLMathNode.h"
#import "MMLUniversal.h"

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSString * const MMLParseErrorElementNameKey;
FOUNDATION_EXPORT NSString * const MMLParseErrorRuleKey;

@interface MML3Validator : NSObject

/// Validate an existing tree against the same rules used by the parser.
/// Checks the requested profile, explicit attributes covered by the runtime rules, and the
/// whole-tree ID and local share constraints. XML well-formedness is checked during parsing.
+ (BOOL)validateMathNode:(MMLMathNode *)root
				   mode:(MMLParsingMode)mode
				  error:(NSError * _Nullable * _Nullable)error;

@end

NS_ASSUME_NONNULL_END
