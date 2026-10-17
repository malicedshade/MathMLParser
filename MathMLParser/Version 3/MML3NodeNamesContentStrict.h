//
//  MML3NodeNamesContentStrict.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/16/23.
//

#import "MML3NodeNamesCommon.h"

// This header is a list of node names that apply to the Strict subset of Content MathMLv3.
#pragma mark - Element Names
NSString * const MMLcNumberberElementName = @"cn";
NSString * const MMLcSymbolElementName = @"csymbol";
NSString * const MMLcIdentifiertifierElementName = @"ci";
NSString * const MMLcStringElementName = @"cs";
NSString * const MMLcApplyElementName = @"apply";
NSString * const MMLcBindElementName = @"bind";
NSString * const MMLcBoundVariableElementName = @"bvar";
NSString * const MMLcShareElementName = @"share";
NSString * const MMLcErrorElementName = @"cerror";
NSString * const MMLcBytesElementName = @"cbytes";

#pragma mark - Attribute Names
NSString * const MMLcTypeAttributeName = @"type";

#pragma mark - Fixed String Values

NSString * const MMLIntegerValueString = @"integer";
NSString * const MMLValueString = @"rational";
NSString * const MMLRealValueString = @"real";
NSString * const MMLDoubleValueString = @"double";
NSString * const MMLHexDoubleValueString = @"hexdouble";
NSString * const MMLComplexValueString = @"complex";
NSString * const MMLComplexPolarValueString = @"complex-polar";
NSString * const MMLComplexCartesianValueString = @"complex-cartesian";
NSString * const MMLConstantValueString = @"constant";
NSString * const MMLFunctionValueString = @"function";
NSString * const MMLVectorValueString = @"vector";
NSString * const MMLListValueString = @"list";
NSString * const MMLSetValueString = @"set";
NSString * const MMLMatrixValueString = @"matrix";
