//
//  MMLMathNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/22/24.
//

#import "MMLNode.h"
#import "MML3NodeNamesCommon.h"
#import "MMLNodeCommonMethods.h"

typedef NS_ENUM(NSUInteger, MML3DisplayValue)
{
	MML3BlockDisplay,
	MML3InlineDisplay
};

typedef NS_ENUM(NSUInteger, MML3OverflowValue)
{
	MMLpLinebreakOverflow,
	MML3ScrollOverflow,
	MML3ElideOverflow,
	MML3TruncateOverflow,
	MML3ScaleOverflow
};

NS_ASSUME_NONNULL_BEGIN

/**
 This is the root node of all MathML trees.
 
 Matches the RelaxNG statement:
 @code
 math = element math {math.attributes,MathExpression*}
 @endcode
 */
@interface MMLMathNode : MMLNode <MMLNodeCommonMethods>

// Attributes
@property (readonly) MML3DisplayValue display;
/// Numeric maxwidth, or NSNotFound. Use explicitAttributes for dimensions with units.
@property (readonly) NSUInteger length;
@property (readonly) MML3OverflowValue overflow;
@property (strong, nullable, readonly) NSURL *altImg;
@property (readonly) NSUInteger altImgWidth;
@property (readonly) NSUInteger altImgHeight;
/// Is either `NSString` or `NSNumber` storing an `NSUInteger`.
@property (readonly, nonnull) id altImgVAlign;
@property (strong, nullable, readonly) NSString *altText;
@property (strong, nullable, readonly) NSURL *cdGroup;

// Values
@property (strong, readonly, nonnull) NSArray<MMLNode *> *expressions;

@end

NS_ASSUME_NONNULL_END
