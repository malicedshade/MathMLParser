//
//  MMLcShare.m
//  MathMLParser
//
//  Created by Alice Roldán on 1/13/24.
//

#import "MMLcShare.h"
#import "MMLContentNode+Internal.h"
#import "MMLNode+Internal.h"

@implementation MMLcShare

- (NSURL *)src
{
	// NOTE: The schema names src. The prose and older documents also use href.
	return [self resolvedURLForAttribute:MMLSourceAttributeName] ?: self.href;
}

- (instancetype)createWithSource:(NSURL *)src andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	return [[self.class alloc] initWithSource:src andAttributes:attrDict];
}

- (instancetype)initWithSource:(NSURL *)src andAttributes:(NSDictionary<NSString *,id> *)attrDict
{
	NSMutableDictionary *attributes = [attrDict mutableCopy] ?: [NSMutableDictionary new];
	if (src)
		attributes[MMLSourceAttributeName] = src;
	return [self initWithExpressions:@[] andAttributes:attributes];
}

- (NSArray<NSString *> *)strictContentAttributeNames
{
	return @[MMLSourceAttributeName];
}

- (NSString *)localStructureRuleViolationForMode:(MMLParsingMode)mode
{
	NSURL *reference = self.src;
	if (!reference.relativeString.length)
		return @"share requires a reference URI in src or href.";
	if (self.explicitAttributes[MMLSourceAttributeName] && self.href &&
		![reference.absoluteString isEqual:self.href.absoluteString])
		return @"share src and href must identify the same resource when both are present.";
	return [super localStructureRuleViolationForMode:mode];
}

@end
