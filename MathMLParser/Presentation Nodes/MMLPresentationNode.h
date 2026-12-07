//
//  MMLPresentationNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLNode.h"
#import "MMLNodeCommonMethods.h"
#import <AppKit/AppKit.h>
#import "NSValue+MML3Presentation.h"

/// This is a root node to differentiate between presentation and content elements.
@interface MMLPresentationNode : MMLNode <MMLNodeCommonMethods>

@property (strong, readonly, nullable) NSColor *mathColor;
@property (strong, readonly, nullable) NSColor *mathBackgroundColor;

/// NOTE: Lengths with units are retained in explicitAttributes. Legacy NSNumber
/// accessors expose scalar values when the source can be represented without units.

/// The local attribute, or the closest enclosing math or mstyle value.
/// Pass ancestors in root-to-parent order.
- (nullable id)presentationAttribute:(nonnull NSString *)name
						withAncestors:(nonnull NSArray<MMLNode *> *)ancestors;

@end
