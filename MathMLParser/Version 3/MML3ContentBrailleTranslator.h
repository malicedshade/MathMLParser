//
//  MML3ContentBrailleTranslator.h
//  Coupvray
//
//  Created by some pathetic loser on 6/27/23.
//  Copyright © 2023 Atrasis. All rights reserved.
//

#import "MML3NodeNamesContent.h"

NS_ASSUME_NONNULL_BEGIN

@interface MML3ContentBrailleTranslator : NSObject

/**
 Translates a MathML Content node to the Braille symbol equivalent in the stated code.
 
 @param node The NSXMLNode to attempt to translate.
 @param code The code to translate into: UEB or Nemeth.
 @param form The form in which to return the Braille: ASCII or Unicode.
 
 @returns A string of Braille in the given form or \c nil if the translation has a problem.
 */
//- (NSString * _Nullable)translateNode:(typeof(NSXMLNode *))node toBraille:(CVRYBrailleCode)code inForm:(CVRYTextForm)form;

@end

NS_ASSUME_NONNULL_END
