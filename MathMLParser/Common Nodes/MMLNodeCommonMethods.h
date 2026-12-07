//
//  MMLNodeCommonMethods.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/29/24.
//

#import <Foundation/Foundation.h>

@class MMLNode;

@protocol MMLNodeCommonMethods <NSObject>
@required
/**
 @param exprs An NSArray that contains the content in the form of MMLNodes.
 
 @warning Some nodes require that you provide the content in a specific order.
 
 @param attrDict An NSDictionary that has cleaned up values from the parser. You can't use the attrDict from NSXMLParser as it doesn't contain ready to use data (its keys and data are strings), you must create a new cleaned up dictionary containing the objects that the attributes should return specified in the MML3NodeName*.h files.
 
 @warning The nodes do not provide default values if you fail to provide them in the attribute dictionary. This is due to the fact that most attributes that are not explicitly given defaults are supposed to be implied/inherited from the surrounding environment which the nodes do not have the ability to read. There is also the fact that depending on the standard version, certain attributes and data values are not accessible; putting the onus upon the parser.
 */
// NOTE: Mixed-content elements can also accept NSString entries in source order.
// NOTE: The initial Presentation constructors also accept explicit XML attribute strings.
- (nullable instancetype)initWithExpressions:(nonnull NSArray *)exprs
							   andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;
// Easier call to `initWithExpressions:andAttributes:`.
+ (nullable instancetype)createWithExpressions:(nonnull NSArray *)exprs
								 andAttributes:(nonnull NSDictionary<NSString *, id> *)attrDict;

@end
