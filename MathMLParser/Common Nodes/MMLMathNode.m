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
		NSString *displayAttr = [self.explicitAttributes objectForKey:MMLDisplayAttributeName];
		NSNumber *lengthAttr = [self.explicitAttributes objectForKey:MMLLengthAttributeName];
		NSValue *overflowAttr = [self.explicitAttributes objectForKey:MMLOverflowAttributeName];
		NSURL *altImgAttr = [self.explicitAttributes objectForKey:MMLAltImageAttributeName];
		NSNumber *altImgWidthAttr = [self.explicitAttributes objectForKey:MMLAltImageWidthAttributeName];
		NSNumber *altImgHeightAttr = [self.explicitAttributes objectForKey:MMLAltImageHeightAttributeName];
		id altImgAlignAttr = [self.explicitAttributes objectForKey:MMLVertAlignAttributeName];
		NSString *altTextAttr = [self.explicitAttributes objectForKey:MMLAltTextAttributeName];
		NSURL *cdGroupAttr = [self.explicitAttributes objectForKey:MMLcdGroupAttributeName];
		
		if(displayAttr != nil)
		{
			if([displayAttr isEqualToString:MMLBlockValueString])
				{[self setDisplay:MML3BlockDisplay];}
				else {[self setDisplay:MML3InlineDisplay];}
		}
		
		[self setLength:(lengthAttr != nil ? lengthAttr.unsignedIntegerValue :
											 NSNotFound)];
		[self setOverflow:(overflowAttr != nil ? overflowAttr.MML3OverflowValue :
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
			[self setAltImgVAlign:altImgAttr];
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
