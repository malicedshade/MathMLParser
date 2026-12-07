//
//  MMLpSLine.m
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLpSLine.h"
#import "MMLPresentationNode+Internal.h"

@implementation NSValue (MMLLineThickness)

+ (instancetype)valueWithMMLpLineThickness:(MMLpLineThickness)thickness
{
	return [self value:&thickness withObjCType:@encode(MMLpLineThickness)];
}

- (MMLpLineThickness)MMLpLineThickness
{
	MMLpLineThickness thickness;
	[self getValue:&thickness size:sizeof(thickness)];
	return thickness;
}

@end

@implementation MMLpSLine

- (NSNumber *)leftOverhang
{
	return [self numberForAttribute:MMLLeftOverhangAttributeName];
}

- (NSNumber *)rightOverhang
{
	return [self numberForAttribute:MMLRightOverhangAttributeName];
}

- (NSInteger)position
{
	return [self numberForAttribute:MMLPositionAttributeName].integerValue;
}

- (NSUInteger)length
{
	return [self numberForAttribute:MMLLengthAttributeName].unsignedIntegerValue;
}

- (id)lineThickness
{
	return MMLPresentationLineThickness(self.explicitAttributes[MMLMSLineThicknessAttributeName]);
}

@end
