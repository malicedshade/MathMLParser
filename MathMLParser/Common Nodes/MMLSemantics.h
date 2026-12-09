//
//  MMLSemantics.h
//  MathMLParser
//
//  Created by Alice Roldán on 4/23/24.
//

#import "MMLAnnotation.h"
#import "MMLAnnotationXML.h"

/**
 The main job of the semantics element is to associate different forms of the same markup as the same intended expression. The markup within doesn't even need to be MathML, though this isn't really a problem since the markups are annotated to tell you the language used; this leads to the purpose of the annotation (`annotation` and `annotation-xml`) elements.
 
 The semantics element is very strange becuase its considered part of both Presentation and Content MathML. It's marked differently in the RelaxNG for each type though.
 
 Presentation:
 @code
 semantics = element semantics {semantics.attributes, MathExpression, (annotation|annotation-xml)*}
 @endcode
 Strict Content:
 @code
 ContExp = semantics-contexp | cn | ci | csymbol | apply | bind | share | cerror | cbytes | cs
 semantics-ci = element semantics {semantics.attributes, (ci|semantics-ci), (annotation|annotation-xml)*}
 semantics-contexp = element semantics {semantics.attributes, ContExp, (annotation|annotation-xml)*}
 @endcode
 
 The following example is pretty good at showing how the elements are supposed to be used. Note that the `content` doesn't lie within an `annotation` element and is the first child (the annotations are later children; always at the end).
 @code
 <semantics>
	 <mrow>
		 <mrow>
			 <mi>sin</mi>
			 <mo>&#x2061;<!--FUNCTION APPLICATION--></mo>
			 <mfenced><mi>x</mi></mfenced>
		 </mrow>
		 <mo>+</mo>
		 <mn>5</mn>
	 </mrow>
	 <annotation-xml cd="mathmlkeys" name="contentequiv" encoding="MathML-Content">
		 <apply>
			 <plus/>
			 <apply><sin/><ci>x</ci></apply>
			 <cn>5</cn>
		 </apply>
	 </annotation-xml>
	 <annotation encoding="application/x-tex">
	 \sin x + 5
	 </annotation>
 </semantics>
 @endcode
 */
@interface MMLSemantics : MMLNode <MMLNodeCommonMethods>

@property (strong, nullable, readonly) NSString *name;
@property (strong, nullable, readonly) NSString *cd;
/// An annotation format label such as MathML-Content or application/x-tex.
@property (copy, nullable, readonly) NSString *encoding;
@property (strong, nullable, readonly) NSURL *definitionURL;
/**
 Depending on the context this node is in, this will be any of the following types:
 @code
 MMLSemantics
 MMLcNumber
 cIdentifier
 cSymbol
 cApply
 cBind
 cShare
 cError
 cBytes
 cString
 Any expression element.
 @endcode
 
 Becuase it's possible to have more than one expression in a node, this field is an array.
 */
@property (strong, nullable, readonly) NSArray<__kindof MMLNode *> *content;
// NOTE: The grammar requires exactly one primary expression. The content array is a compatibility view.
@property (strong, nonnull, readonly) MMLNode *primaryExpression;
/// This array contains either `MMLAnnotation` or `MMLAnnotationXML`.
@property (strong, nonnull, readonly) NSArray<__kindof MMLAnnotationNode *> *annotations;

@end

