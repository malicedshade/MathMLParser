//
//  MMLMathNode.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/22/24.
//

#import "MMLMathNode.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesPresentation.h"
#import "NSValue+MML3Common.h"
#import "MMLHelper.h"

@interface MMLMathNode()

@property (readwrite) MML3DisplayValue display;
@property (readwrite) NSUInteger length;
@property (readwrite) MML3OverflowValue overflow;
@property (readwrite) NSURL *altImg;
@property (readwrite) NSUInteger altImgWidth;
@property (readwrite) NSUInteger altImgHeight;
@property (readwrite) id altImgVAlign;
@property (readwrite) NSString *altText;
@property (readwrite) NSURL *cdGroup;


@end

@implementation MMLMathNode

- (NSArray<MMLNode *> *)expressions
{
	return self.contents;
}

- (instancetype)initWithExpressions:(nonnull NSArray<MMLNode *> *)exprs
					  andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	if (!MMLContentsAreMathExpressions(exprs))
		return nil;

	self = [super initWithElementName:MMLMathElementName contents:exprs attributes:attrDict];
	
	if(self)
	{
		id displayAttr = self.explicitAttributes[MMLDisplayAttributeName];
		id maxWidth = self.explicitAttributes[MMLMaxWidthAttributeName] ?: self.explicitAttributes[MMLLengthAttributeName];
		NSNumber *lengthAttr = MMLNumberFromAttributeValue(maxWidth);
		id overflowAttr = self.explicitAttributes[MMLOverflowAttributeName];
		NSURL *altImgAttr = [self resolvedURLForAttribute:MMLAltImageAttributeName];
		NSNumber *altImgWidthAttr = MMLNumberFromAttributeValue(self.explicitAttributes[MMLAltImageWidthAttributeName]);
		NSNumber *altImgHeightAttr = MMLNumberFromAttributeValue(self.explicitAttributes[MMLAltImageHeightAttributeName]);
		id altImgAlignAttr = self.explicitAttributes[MMLAltImageVertAlignAttributeName] ?: self.explicitAttributes[MMLVertAlignAttributeName];
		NSString *altTextAttr = [self.explicitAttributes objectForKey:MMLAltTextAttributeName];
		NSURL *cdGroupAttr = [self resolvedURLForAttribute:MMLcdGroupAttributeName];
		
		if ([displayAttr isKindOfClass:NSString.class])
			displayAttr = MMLTrimXMLWhitespace(displayAttr);
		[self setDisplay:[displayAttr isEqual:MMLBlockValueString] ? MML3BlockDisplay : MML3InlineDisplay];
		if ([overflowAttr isKindOfClass:NSString.class])
			overflowAttr = [MMLHelper.summon convertOverflowStringToValue:MMLTrimXMLWhitespace(overflowAttr)];

		[self setLength:(lengthAttr != nil ? lengthAttr.unsignedIntegerValue :
											 NSNotFound)];
		[self setOverflow:([overflowAttr isKindOfClass:NSValue.class] ? [overflowAttr MML3OverflowValue] :
												 MMLpLinebreakOverflow)];
		[self setAltImg:altImgAttr];
		[self setAltImgWidth:(altImgWidthAttr != nil ? altImgWidthAttr.unsignedIntegerValue :
													   NSNotFound)];
		[self setAltImgHeight:(altImgHeightAttr != nil ? altImgHeightAttr.unsignedIntegerValue :
													   NSNotFound)];
		
		BOOL classCheck = [altImgAlignAttr isKindOfClass:NSNumber.class] ||
						  [altImgAlignAttr isKindOfClass:NSString.class];
		
		if(altImgAlignAttr != nil && classCheck)
		{
			[self setAltImgVAlign:MMLNumberFromAttributeValue(altImgAlignAttr) ?: altImgAlignAttr];
		}
		else {[self setAltImgVAlign:@(0)];}
		
		[self setAltText:altTextAttr];
		[self setCdGroup:cdGroupAttr];
	}
	
	return self;
}

+ (instancetype)createWithExpressions:(nonnull NSArray<MMLNode *> *)exprs
						andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	MMLMathNode *newNode = [[MMLMathNode alloc] initWithExpressions:exprs
													  andAttributes:attrDict];
	
	return newNode;
}


@end
