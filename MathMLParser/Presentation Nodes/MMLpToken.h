//
//  MMLpToken.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLPresentationNode.h"
#import "MMLNodeCommonMethods.h"

typedef NS_ENUM(NSUInteger, MMLpOperatorForm) {
	MMLpOperatorFormPrefix,
	MMLpOperatorFormInfix,
	MMLpOperatorFormPostfix,
};

typedef NS_ENUM(NSUInteger, MMLpLinebreak) {
	MMLpLinebreakAuto,
	MMLpLinebreakNewline,
	MMLpLinebreakNo,
	MMLpLinebreakGood,
	MMLpLinebreakBad,
	MMLpLinebreakIndentingNewline
};

typedef NS_ENUM(NSUInteger, MMLpLinebreakStyle) {
	MMLpLinebreakStyleBefore,
	MMLpLinebreakStyleAfter,
	MMLpLinebreakStyleDuplicate,
	MMLpLinebreakStyleInfixLinebreakStyle
};

typedef NS_ENUM(NSUInteger, MMLpIndentAlignment) {
	MMLpIndentAlignLeft,
	MMLpIndentAlignCenter,
	MMLpIndentAlignRight,
	MMLpIndentAlignAuto,
	MMLpIndentAlignID
};

/// Abstract class for certain MML Presentation nodes.
@interface MMLpToken : MMLPresentationNode <MMLNodeCommonMethods>

@property (readonly) MMLpMathVariant variant;
@property (readonly) MMLpMathSize size;
@property (readonly) MMLpMathDirection direction;
@property (strong, nonnull, readonly) NSArray *content;
@property (copy, nonnull, readonly) NSString *text;

/// Resolve an explicit or inherited mathvariant before applying the token default.
- (MMLpMathVariant)variantWithAncestors:(nonnull NSArray<MMLNode *> *)ancestors;

@end
