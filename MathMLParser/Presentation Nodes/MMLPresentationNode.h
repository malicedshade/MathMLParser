//
//  MMLPresentationNode.h
//  MathMLParser
//
//  Created by Alice Roldán on 5/3/24.
//

#import "MMLNode.h"
#import <AppKit/AppKit.h>
#import "NSValue+MML3Presentation.h"

/// This is a root node to differentiate between presentation and content elements.
@interface MMLPresentationNode : MMLNode

@property (strong, nullable) NSColor *mathColor;
@property (strong, nullable) NSColor *mathBackgroundColor;

@end
