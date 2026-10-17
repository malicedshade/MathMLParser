//
//  NSValue+MML3Presentation.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/2/24.
//

#import "NSValue+MML3Presentation.h"

@implementation NSValue (MML3Presentation)

- (MMLpLinestyle)MMLpLinestyle
{
	MMLpLinestyle style;
	
	[self getValue:&style];
	
	return style;
}

- (MMLpVerticalAlign)MMLpVerticalAlignment
{
	MMLpVerticalAlign vAlign;
	
	[self getValue:&vAlign];
	
	return vAlign;
}

- (MMLpColumnAlign)MMLpColumnAlignment
{
	MMLpColumnAlign cAlign;
	
	[self getValue:&cAlign];
	
	return cAlign;
}

- (MMLpNotationStyle)MMLpNotationStyle
{
	MMLpNotationStyle style;
	
	[self getValue:&style];
	
	return style;
}

- (MMLpMathDirection)MMLpMathDirection
{
	MMLpMathDirection dir;
	
	[self getValue:&dir];
	
	return dir;
}

- (MMLpMathVariant)MMLpMathVariant
{
	MMLpMathVariant var;
	
	[self getValue:&var];
	
	return var;
}

- (MMLpMathSize)MMLpMathSize
{
	MMLpMathSize size;
	
	[self getValue:&size];
	
	return size;
}

- (MMLpGroupAlignment)MMLpGroupAlignment
{
	MMLpGroupAlignment gAlign;
	
	[self getValue:&gAlign];
	
	return gAlign;
}

+ (instancetype)valueWithMMLpLinestyle:(MMLpLinestyle)dir
{
	return [NSValue value:&dir withObjCType:@encode(MMLpLinestyle)];
}

+ (instancetype)valueWithMMLpVerticalAlignment:(MMLpVerticalAlign)vAli
{
	return [NSValue value:&vAli withObjCType:@encode(MMLpVerticalAlign)];
}

+ (instancetype)valueWithMMLpColumnAlignment:(MMLpColumnAlign)cAli
{
	return [NSValue value:&cAli withObjCType:@encode(MMLpColumnAlign)];
}

+ (instancetype)valueWithMMLpNotationStyle:(MMLpNotationStyle)style
{
	return [NSValue value:&style withObjCType:@encode(MMLpNotationStyle)];
}

+ (instancetype)valueWithMMLpMathDirection:(MMLpMathDirection)dir
{
	return [NSValue value:&dir withObjCType:@encode(MMLpMathDirection)];
}

+ (instancetype)valueWithMMLpMathSize:(MMLpMathSize)size
{
	return [NSValue value:&size withObjCType:@encode(MMLpMathSize)];
}

+ (instancetype)valueWithMMLpMathVariant:(MMLpMathVariant)variant
{
	return [NSValue value:&variant withObjCType:@encode(MMLpMathVariant)];
}

+ (instancetype)valueWithMMLpGroupAlignment:(MMLpGroupAlignment)gAli
{
	return [NSValue value:&gAli withObjCType:@encode(MMLpGroupAlignment)];
}

@end
