//
//  NSValue+MML3Common.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import <Foundation/Foundation.h>
#import "MMLMathNode.h"

NS_ASSUME_NONNULL_BEGIN

@interface NSValue (MML3Common)

+ (instancetype)valueWithMML3DisplayValue:(MML3DisplayValue)display;
- (MML3DisplayValue)MML3DisplayValue;
+ (instancetype)valueWithMML3OverflowValue:(MML3OverflowValue)overflow;
- (MML3OverflowValue)MML3OverflowValue;

@end

NS_ASSUME_NONNULL_END
