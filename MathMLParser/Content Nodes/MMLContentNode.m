//
//  MMLContentNode.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/22/24.
//

#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"
#import "MMLSemantics.h"
#import <dispatch/dispatch.h>
#import "MMLcApply.h"
#import "MMLcApprox.h"
#import "MMLcBinaryArith.h"
#import "MMLcBinaryLinearAlgebra.h"
#import "MMLcBinaryLogical.h"
#import "MMLcBinarySet.h"
#import "MMLcBind.h"
#import "MMLcBindVar.h"
#import "MMLcBytes.h"
#import "MMLcCard.h"
#import "MMLcCompose.h"
#import "MMLcCondition.h"
#import "MMLcConstantArith.h"
#import "MMLcConstantSet.h"
#import "MMLcDeclare.h"
#import "MMLcDegree.h"
#import "MMLcDifferential.h"
#import "MMLcDomApp.h"
#import "MMLcError.h"
#import "MMLcFactorOf.h"
#import "MMLcIdentifier.h"
#import "MMLcIntegral.h"
#import "MMLcInterval.h"
#import "MMLcLambda.h"
#import "MMLcLimit.h"
#import "MMLcList.h"
#import "MMLcLogBase.h"
#import "MMLcLowLimit.h"
#import "MMLcMomentAbout.h"
#import "MMLcNaryArith.h"
#import "MMLcNaryConstructor.h"
#import "MMLcNaryLogical.h"
#import "MMLcNaryMinMax.h"
#import "MMLcNaryRelation.h"
#import "MMLcNarySet.h"
#import "MMLcNarySetRelation.h"
#import "MMLcNaryStats.h"
#import "MMLcNot.h"
#import "MMLcNotEquals.h"
#import "MMLcNumber.h"
#import "MMLcOtherwise.h"
#import "MMLcPartialDifferential.h"
#import "MMLcPiece.h"
#import "MMLcPiecewise.h"
#import "MMLcProduct.h"
#import "MMLcQuantifier.h"
#import "MMLcSelector.h"
#import "MMLcSet.h"
#import "MMLcShare.h"
#import "MMLcString.h"
#import "MMLcSum.h"
#import "MMLcSymbol.h"
#import "MMLcTendsTo.h"
#import "MMLcUnaryArith.h"
#import "MMLcUnaryElementary.h"
#import "MMLcUnaryFunctional.h"
#import "MMLcUnaryLinearAlgebra.h"
#import "MMLcUnaryVec.h"
#import "MMLcUpLimit.h"

@interface MMLcLegacyFunction : MMLContentNode
@end

@implementation MMLcLegacyFunction

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentExpressionCountViolation(self.contents, 1);
}

@end

@interface MMLcLegacyRelation : MMLContentNode
@end

@implementation MMLcLegacyRelation

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return MMLContentChildrenAreExpressions(self.contents) ? nil : @"Expected Content expressions.";
}

@end

static NSDictionary<NSString *, NSArray<NSString *> *> *MMLContentElementFamilies(void)
{
	static NSDictionary<NSString *, NSArray<NSString *> *> *families;
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		families = @{
			NSStringFromClass(MMLcApply.class): @[@"apply"],
			NSStringFromClass(MMLcApprox.class): @[@"approx"],
			NSStringFromClass(MMLcBinaryArith.class): @[@"quotient", @"divide", @"minus", @"power", @"rem", @"root"],
			NSStringFromClass(MMLcBinaryLinearAlgebra.class): @[@"vectorproduct", @"scalarproduct", @"outerproduct"],
			NSStringFromClass(MMLcBinaryLogical.class): @[@"implies", @"equivalent"],
			NSStringFromClass(MMLcBinarySet.class): @[@"in", @"notin", @"notsubset", @"notprsubset", @"setdiff"],
			NSStringFromClass(MMLcBind.class): @[@"bind"],
			NSStringFromClass(MMLcBindVar.class): @[@"bvar"],
			NSStringFromClass(MMLcBytes.class): @[@"cbytes"],
			NSStringFromClass(MMLcCard.class): @[@"card"],
			NSStringFromClass(MMLcCompose.class): @[@"compose"],
			NSStringFromClass(MMLcCondition.class): @[@"condition"],
			NSStringFromClass(MMLcConstantArith.class): @[@"exponentiale", @"imaginaryi", @"notanumber", @"true", @"false", @"pi",
				@"eulergamma", @"infinity"],
			NSStringFromClass(MMLcConstantSet.class): @[@"integers", @"reals", @"rationals", MMLNaturalNumbersElementName, @"complexes", @"primes",
				@"emptyset"],
			NSStringFromClass(MMLcDeclare.class): @[@"declare"],
			NSStringFromClass(MMLcDegree.class): @[@"degree"],
			NSStringFromClass(MMLcDifferential.class): @[@"diff"],
			NSStringFromClass(MMLcDomApp.class): @[@"domainofapplication"],
			NSStringFromClass(MMLcError.class): @[@"cerror"],
			NSStringFromClass(MMLcFactorOf.class): @[@"factorof"],
			NSStringFromClass(MMLcIdentifier.class): @[@"ci"],
			NSStringFromClass(MMLcIntegral.class): @[@"int"],
			NSStringFromClass(MMLcInterval.class): @[@"interval"],
			NSStringFromClass(MMLcLambda.class): @[@"lambda"],
			NSStringFromClass(MMLcLegacyFunction.class): @[@"fn"],
			NSStringFromClass(MMLcLegacyRelation.class): @[@"reln"],
			NSStringFromClass(MMLcLimit.class): @[@"limit"],
			NSStringFromClass(MMLcList.class): @[@"list"],
			NSStringFromClass(MMLcLogBase.class): @[@"logbase"],
			NSStringFromClass(MMLcLowLimit.class): @[@"lowlimit"],
			NSStringFromClass(MMLcMomentAbout.class): @[@"momentabout"],
			NSStringFromClass(MMLcNaryArith.class): @[@"plus", @"times", @"gcd", @"lcm"],
			NSStringFromClass(MMLcNaryConstructor.class): @[@"vector", @"matrix", @"matrixrow"],
			NSStringFromClass(MMLcNaryLogical.class): @[@"and", @"or", @"xor"],
			NSStringFromClass(MMLcNaryMinMax.class): @[@"min", @"max"],
			NSStringFromClass(MMLcNaryRelation.class): @[@"eq", @"gt", @"lt", @"geq", @"leq"],
			NSStringFromClass(MMLcNarySet.class): @[@"union", @"intersect", @"cartesianproduct"],
			NSStringFromClass(MMLcNarySetRelation.class): @[@"subset", @"prsubset"],
			NSStringFromClass(MMLcNaryStats.class): @[@"mean", @"sdev", @"variance", @"median", @"mode"],
			NSStringFromClass(MMLcNot.class): @[@"not"],
			NSStringFromClass(MMLcNotEquals.class): @[@"neq"],
			NSStringFromClass(MMLcNumber.class): @[@"cn"],
			NSStringFromClass(MMLcOtherwise.class): @[@"otherwise"],
			NSStringFromClass(MMLcPartialDifferential.class): @[@"partialdiff"],
			NSStringFromClass(MMLcPiece.class): @[@"piece"],
			NSStringFromClass(MMLcPiecewise.class): @[@"piecewise"],
			NSStringFromClass(MMLcProduct.class): @[@"product"],
			NSStringFromClass(MMLcQuantifier.class): @[@"forall", @"exists"],
			NSStringFromClass(MMLcSelector.class): @[@"selector"],
			NSStringFromClass(MMLcSet.class): @[@"set"],
			NSStringFromClass(MMLcShare.class): @[@"share"],
			NSStringFromClass(MMLcString.class): @[@"cs"],
			NSStringFromClass(MMLcSum.class): @[@"sum"],
			NSStringFromClass(MMLcSymbol.class): @[@"csymbol"],
			NSStringFromClass(MMLcTendsTo.class): @[@"tendsto"],
			NSStringFromClass(MMLcUnaryArith.class): @[@"factorial", @"abs", @"conjugate", @"arg", @"real", @"imaginary", @"floor",
				@"ceiling", @"exp"],
			NSStringFromClass(MMLcUnaryElementary.class): @[@"sin", @"cos", @"tan", @"sec", @"csc", @"cot", @"sinh", @"cosh", @"tanh", @"sech",
				@"csch", @"coth", @"arcsin", @"arccos", @"arctan", @"arcsec", @"arccsc", @"arccot",
				@"arcsinh", @"arccosh", @"arctanh", @"arcsech", @"arccsch", @"arccoth"],
			NSStringFromClass(MMLcUnaryFunctional.class): @[@"inverse", @"ident", @"domain", @"codomain", @"image", @"ln", @"log", @"moment"],
			NSStringFromClass(MMLcUnaryLinearAlgebra.class): @[@"determinant", @"transpose"],
			NSStringFromClass(MMLcUnaryVec.class): @[@"divergence", @"grad", @"curl", @"laplacian"],
			NSStringFromClass(MMLcUpLimit.class): @[@"uplimit"],
		};
	});
	return families;
}

NSArray<NSString *> *MMLContentElementNamesForClass(Class nodeClass)
{
	return MMLContentElementFamilies()[NSStringFromClass(nodeClass)] ?: @[];
}

Class MMLContentClassForElement(NSString *name)
{
	static NSDictionary<NSString *, Class> *classes;
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		NSMutableDictionary<NSString *, Class> *entries = [NSMutableDictionary new];
		NSDictionary<NSString *, NSArray<NSString *> *> *families = MMLContentElementFamilies();
		for (NSString *className in families)
		{
			Class nodeClass = NSClassFromString(className);
			for (NSString *elementName in families[className])
				entries[elementName] = nodeClass;
		}
		entries[MMLSeparatorElementName] = MMLContentNode.class;
		classes = [entries copy];
	});
	return classes[name];
}

MMLContentNode *MMLCreateContentNode(NSString *name, NSArray *contents, NSDictionary<NSString *, id> *attributes)
{
	return [[MMLContentClassForElement(name) alloc] initWithElementName:name
															 contents:contents
														   attributes:attributes];
}

BOOL MMLContentAllowsText(NSString *name)
{
	return [@[@"ci", @"cn", @"csymbol", @"cs", @"cbytes"] containsObject:name];
}

BOOL MMLIsContentExpression(id item)
{
	if ([item isKindOfClass:MMLSemantics.class])
		return MMLIsContentExpression([item contents].firstObject);
	if (![item isKindOfClass:MMLContentNode.class])
		return NO;

	MMLNode *node = item;
	return [node.namespaceURI isEqualToString:MMLNamespaceValueString] &&
		![@[@"bvar", @"sep", @"lowlimit", @"uplimit", @"condition",
			@"degree", @"domainofapplication", @"momentabout", @"logbase",
			@"piece", @"otherwise"] containsObject:node.localName] &&
		MMLContentClassForElement(node.localName) != Nil;
}

BOOL MMLIsContentQualifier(id item, BOOL domainOnly)
{
	if (![item isKindOfClass:MMLContentNode.class])
		return NO;
	NSString *name = [item localName];
	if ([@[@"domainofapplication", @"condition", @"lowlimit", @"uplimit", @"interval"] containsObject:name])
		return YES;
	return !domainOnly && [@[@"degree", @"momentabout", @"logbase"] containsObject:name];
}

@implementation MMLContentNode

+ (MMLContentNode *)contentElementWithName:(NSString *)name
								 contents:(NSArray *)contents
							   attributes:(NSDictionary<NSString *, id> *)attributes
{
	MMLContentNode *node = MMLCreateContentNode(name, contents, attributes);
	return node && ![node validationRuleViolationForMode:MMLParsingModeDefault] ? node : nil;
}

- (instancetype)initWithExpressions:(NSArray *)expressions
					  andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	NSArray<NSString *> *names = MMLContentElementNamesForClass(self.class);
	if (names.count != 1 || !expressions)
		return nil;

	self = [super initWithElementName:names.firstObject contents:expressions attributes:attributes];
	return self && ![self validationRuleViolationForMode:MMLParsingModeDefault] ? self : nil;
}

+ (instancetype)createWithExpressions:(NSArray *)expressions
						andAttributes:(NSDictionary<NSString *, id> *)attributes
{
	return [[self alloc] initWithExpressions:expressions andAttributes:attributes];
}

- (NSString *)validationRuleViolationForMode:(MMLParsingMode)mode
{
	if (mode == MMLParsingModeStrict)
	{
		NSArray<NSString *> *elementAttributes = [self strictContentAttributeNames];
		if (!elementAttributes)
			return @"This element is outside the Strict Content grammar.";
		if (self.explicitAttributes[MMLBaseAttributeName] || self.explicitAttributes[MMLEncodingAttributeName] ||
			self.explicitAttributes[MMLDefURLAttributeName])
			return @"Strict Content does not allow base, encoding, or definitionURL here.";
		if (self.explicitAttributes[MMLcTypeAttributeName] && ![elementAttributes containsObject:MMLcTypeAttributeName])
			return @"Strict Content allows type only on ci and cn.";

		NSArray<NSString *> *commonAttributes = @[
			MMLIdentifierAttributeName, MMLXReferenceAttributeName, MMLClassAttributeName,
			MMLStyleAttributeName, MMLHReferenceAttributeName, @"other"
		];
		for (NSString *attribute in self.explicitAttributes)
		{
			if (![commonAttributes containsObject:attribute] && ![elementAttributes containsObject:attribute] &&
				![attribute containsString:@":"])
				return [NSString stringWithFormat:@"The %@ attribute is outside this Strict Content production.", attribute];
		}
	}
	else if (mode != MMLParsingModeDefault)
		return @"Unknown MathML validation profile.";

	return [self localStructureRuleViolationForMode:mode];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return nil;
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	return self.contents.count == 0 ? nil : @"This Content element must be empty.";
}

- (instancetype)nodeWithReplacementContents:(NSArray *)contents
{
	return (id)[MMLContentNode contentElementWithName:self.localName
											contents:contents
										  attributes:[self constructionAttributes]];
}

- (NSArray<MMLNode *> *)expressionTail
{
	NSUInteger start = self.contents.count && [@[@"apply", @"bind"] containsObject:self.localName] ? 1 : 0;
	return [self.contents subarrayWithRange:NSMakeRange(start, self.contents.count - start)];
}

- (NSArray<MMLNode *> *)boundVariableChildren
{
	NSMutableArray<MMLNode *> *children = [NSMutableArray new];
	for (MMLNode *child in [self expressionTail])
	{
		if (![child.localName isEqualToString:@"bvar"])
			break;
		[children addObject:child];
	}
	return [children copy];
}

- (NSArray<MMLNode *> *)qualifierChildren
{
	NSArray *tail = [self expressionTail];
	NSMutableArray<MMLNode *> *children = [NSMutableArray new];
	NSUInteger start = self.boundVariableChildren.count;
	NSUInteger end = tail.count;
	if (end && ([self.localName isEqual:@"lambda"] ||
		([self.localName isEqual:@"bind"] && MMLIsContentExpression(tail.lastObject))))
		end--;
	for (NSUInteger index = start; index < end; index++)
	{
		MMLNode *child = tail[index];
		if (!MMLIsContentQualifier(child, NO))
			break;
		// NOTE: A leading sequence of intervals alone is an ordinary argument list.
		if ([child.localName isEqual:@"interval"] && !index)
		{
			NSUInteger next = index + 1;
			while (next < end && [((MMLNode *)tail[next]).localName isEqual:@"interval"])
				next++;
			if (next == end || !MMLIsContentQualifier(tail[next], NO))
				break;
		}
		[children addObject:child];
	}
	return [children copy];
}

- (NSArray<MMLNode *> *)argumentChildren
{
	NSArray *tail = [self expressionTail];
	NSUInteger start = self.boundVariableChildren.count + self.qualifierChildren.count;
	return [tail subarrayWithRange:NSMakeRange(start, tail.count - start)];
}


@end
