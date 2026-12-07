//
//  MMLcBindVar.m
//  MathMLParser
//
//  Created by some pathetic loser on 1/13/24.
//

#import "MMLcBindVar.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesContentStrict.h"
#import "MMLcIdentifier.h"

@interface MMLcBindVar()

@property (readwrite) id identifier;
@property (readwrite) MMLcDegree *degree;

@end

@implementation MMLcBindVar

+ (nullable instancetype)createWithIdentifier:(nullable id)iden
									   degree:(nullable MMLcDegree *)degree
								andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	return [[MMLcBindVar alloc] initWithIdentifier:iden degree:degree andAttributes:attrDict];
}

- (nullable instancetype)initWithIdentifier:(nullable id)iden
									 degree:(nullable MMLcDegree *)degree
							  andAttributes:(nonnull NSDictionary<NSString *,id> *)attrDict
{
	if ((iden && ![iden isKindOfClass:MMLcIdentifier.class] &&
		 ![iden isKindOfClass:MMLSemantics.class]) ||
		(degree && ![degree isKindOfClass:MMLcDegree.class]))
		return nil;

	NSMutableArray *contents = [NSMutableArray new];
	if (iden)
		[contents addObject:iden];
	if (degree)
		[contents addObject:degree];
	self = [super initWithElementName:MMLcBoundVariableElementName contents:contents attributes:attrDict];
	
	if(self)
	{
		[self setIdentifier:iden];
		[self setDegree:degree];
	}
	
	return self;
}

- (instancetype)nodeWithReplacementContents:(NSArray *)contents
{
	return [[[self class] alloc] initWithIdentifier:self.identifier ? contents.firstObject : nil
											degree:self.degree ? contents.lastObject : nil
									 andAttributes:[self constructionAttributes]];
}

@end
