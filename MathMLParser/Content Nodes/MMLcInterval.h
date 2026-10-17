//
//  MMLcInterval.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/27/24.
//

#import "MMLContentNode.h"

typedef NS_ENUM(NSUInteger, MMLIntervalType) {
	MMLIntervalTypeOpen,
	MMLIntervalTypeClosed,
	MMLIntervalTypeOpenClosed,
	MMLIntervalTypeClosedOpen
};

@interface MMLcInterval : MMLContentNode

@property (readonly) MMLIntervalType closure;
@property (strong, nullable, readonly) __kindof MMLContentNode *lower;
@property (strong, nullable, readonly) __kindof MMLContentNode *upper;

@end
