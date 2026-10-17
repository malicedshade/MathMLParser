//
//  MMLcUnaryElementary.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/28/24.
//

#import "MMLContentNode.h"

/**
 Instead of having a bunch of classes for these, simply use a type to decide what empty element is represented.
 */
typedef NS_ENUM(NSUInteger, MMLUnaryElementaryType) {
	MMLUnaryElementarySIN,
	MMLUnaryElementaryCOS,
	MMLUnaryElementaryTAN,
	MMLUnaryElementarySEC,
	MMLUnaryElementaryCSC,
	MMLUnaryElementaryCOT,
	MMLUnaryElementarySINH,
	MMLUnaryElementaryCOSH,
	MMLUnaryElementaryTANH,
	MMLUnaryElementarySECH,
	MMLUnaryElementaryCSCH,
	MMLUnaryElementaryCOTH,
	MMLUnaryElementaryARCSIN,
	MMLUnaryElementaryARCCOS,
	MMLUnaryElementaryARCTAN,
	MMLUnaryElementaryARCSEC,
	MMLUnaryElementaryARCCSC,
	MMLUnaryElementaryARCCOT,
	MMLUnaryElementaryARCSINH,
	MMLUnaryElementaryARCCOSH,
	MMLUnaryElementaryARCTANH,
	MMLUnaryElementaryARCSECH,
	MMLUnaryElementaryARCCSCH,
	MMLUnaryElementaryARCCOTH
};

@interface MMLcUnaryElementary : MMLContentNode

@property (readonly) MMLUnaryElementaryType type;

- (nullable instancetype)initWithType:(MMLUnaryElementaryType)type;
+ (nullable instancetype)createWithType:(MMLUnaryElementaryType)type;

@end
