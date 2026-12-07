//
//  MMLContentNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/22/24.
//

#import "MMLNode.h"
#import "MMLNodeCommonMethods.h"
#import "MML3NodeNamesContent.h"
#import "MMLUniversal.h"

/// This is a root node to differentiate between presentation and content elements.
@interface MMLContentNode : MMLNode <MMLNodeCommonMethods>

/// Construct a Content node by tag name, including tags that share a class.
/// Validates the node's local Full Content rules. Validate the whole tree after editing.
+ (nullable MMLContentNode *)contentElementWithName:(nonnull NSString *)name
										  contents:(nonnull NSArray *)contents
										attributes:(nonnull NSDictionary<NSString *, id> *)attributes;

/// Returns the first local rule violation for the selected profile, or nil if valid.
/// Use MML3Validator to check the complete tree and its references.
- (nullable NSString *)validationRuleViolationForMode:(MMLParsingMode)mode;

@end
