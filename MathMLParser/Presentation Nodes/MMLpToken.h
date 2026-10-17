//
//  MMLpToken.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "MMLPresentationNode.h"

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
	MMLpLinebreakBad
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
@interface MMLpToken : MMLPresentationNode

@property MMLpMathVariant variant;
@property MMLpMathSize size;
@property MMLpMathDirection direction;
@property (strong, nullable) NSArray<__kindof MMLNode *> *content;

@end
