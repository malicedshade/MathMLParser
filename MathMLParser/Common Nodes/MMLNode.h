//
//  MMLNode.h
//  MathMLParser
//
//  Created by some pathetic loser on 12/17/23.
//

#import <Foundation/Foundation.h>

/**
 This is an abstract class from which all MathML nodes derive. When possible, you should specify more direct (super)classes of the individual nodes (like `MMLPresentationNode` and `MMLContentNode`).
 
 Unless a node is unique to a version, all nodes will be placed within Presentation, Common, and Content folders. All nodes will support the "most common representation" as in if theres a conflict between the types of a strict version and full version of a node, the full version will be given precedence. This also applies across standard versions as well; if for example an attribute exists in one version but not in the others the node will still support it. It is up to the individual parsers to supply/ignore these datapoints.
 
 Nodes, as far as possible, act as dumb containers for data that can provide it in various forms when asked. They don't track anything but state, and that state is any possible data they may be assigned in any appropriate context. For example, if an attribute exists in MMLv2 but not in MMLv3+, a property for it exists in the class so they are compatible. If you are parsing MMLv3 its value is simply nil, and should never be touched by the parser. Likewise if parsing MMLv2, MMLv3 only properties will be ignored and never touched by the parser.
 */
@interface MMLNode : NSObject

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@property (strong, nullable) NSString *ID;
@property (strong, nullable) NSString *xref;
@property (strong, nullable) NSString *xmlClass;
@property (strong, nullable) NSString *style;
@property (strong, nullable) NSURL    *href;
@property (strong, nullable) NSString *namespaceURI;

@end
