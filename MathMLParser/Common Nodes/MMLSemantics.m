//
//  MMLSemantics.m
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLSemantics.h"
#import "MMLNode+Internal.h"
#import "MML3NodeNamesCommon.h"

@interface MMLSemantics()

@property (readwrite) NSString *name;
@property (readwrite) NSString *cd;
@property (readwrite) NSStringEncoding encoding;
@property (readwrite) NSURL *definitionURL;
@property (readwrite) NSArray *annotations;

@end

@implementation MMLSemantics

+ (instancetype)createWithExpressions:(NSArray<MMLNode *> *)exprs
						andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [[MMLSemantics alloc] initWithExpressions:exprs
										   andAttributes:attrDict];
}

- (instancetype)initWithExpressions:(NSArray<MMLNode *> *)exprs
					  andAttributes:(NSDictionary<NSString *, id> *)attrDict
{
	return [super initWithElementName:MMLSemanticsElementName contents:exprs attributes:attrDict];
}

@end
