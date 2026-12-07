//
//  MML3NodeNamesContent.h
//  MathMLParser
//
//  Created by some pathetic loser on 6/14/23.
//

#import "MML3NodeNamesContentStrict.h"

// This header is a list of node names that apply to Content MathMLv3.
#pragma mark - Element Names
// General
FOUNDATION_EXPORT NSString * const MMLSeparatorElementName;
FOUNDATION_EXPORT NSString * const MMLDomainOfAppElementName;
FOUNDATION_EXPORT NSString * const MMLConditionElementName;
FOUNDATION_EXPORT NSString * const MMLLimitElementName;
FOUNDATION_EXPORT NSString * const MMLUpperLimitElementName;
FOUNDATION_EXPORT NSString * const MMLLowerLimitElementName;
FOUNDATION_EXPORT NSString * const MMLDegreeElementName;
FOUNDATION_EXPORT NSString * const MMLMomentAboutElementName;
FOUNDATION_EXPORT NSString * const MMLLogBaseElementName;
FOUNDATION_EXPORT NSString * const MMLPiecewiseElementName;
FOUNDATION_EXPORT NSString * const MMLPieceElementName;
FOUNDATION_EXPORT NSString * const MMLOtherwiseElementName;
FOUNDATION_EXPORT NSString * const MMLRelationElementName;
FOUNDATION_EXPORT NSString * const MMLFunctionElementName;
FOUNDATION_EXPORT NSString * const MMLDeclareElementName;
FOUNDATION_EXPORT NSString * const MMLIntervalElementName;
FOUNDATION_EXPORT NSString * const MMLLambdaElementName;
FOUNDATION_EXPORT NSString * const MMLComposeElementName;
FOUNDATION_EXPORT NSString * const MMLIntegerElementName;
FOUNDATION_EXPORT NSString * const MMLCardElementName;
FOUNDATION_EXPORT NSString * const MMLSumElementName;
FOUNDATION_EXPORT NSString * const MMLProductElementName;

// Unary Functions
FOUNDATION_EXPORT NSString * const MMLInverseElementName;
FOUNDATION_EXPORT NSString * const MMLIdentifierElementName;
FOUNDATION_EXPORT NSString * const MMLDomainElementName;
FOUNDATION_EXPORT NSString * const MMLCodomainElementName;
FOUNDATION_EXPORT NSString * const MMLImageElementName;
FOUNDATION_EXPORT NSString * const MMLNaturalLogElementName;
FOUNDATION_EXPORT NSString * const MMLLogElementName;
FOUNDATION_EXPORT NSString * const MMLMomentElementName;

// Binary Arithmatic
FOUNDATION_EXPORT NSString * const MMLQuotientElementName;
FOUNDATION_EXPORT NSString * const MMLDivideElementName;
FOUNDATION_EXPORT NSString * const MMLMinusElementName;
FOUNDATION_EXPORT NSString * const MMLPowerElementName;
FOUNDATION_EXPORT NSString * const MMLRemElementName;
FOUNDATION_EXPORT NSString * const MMLRootElementName;

// Unary Arithmatic
FOUNDATION_EXPORT NSString * const MMLFactorialElementName;
FOUNDATION_EXPORT NSString * const MMLAbsoluteValueElementName;
FOUNDATION_EXPORT NSString * const MMLConjugateElementName;
FOUNDATION_EXPORT NSString * const MMLArgumentElementName;
FOUNDATION_EXPORT NSString * const MMLRealElementName;
FOUNDATION_EXPORT NSString * const MMLImaginaryElementName;
FOUNDATION_EXPORT NSString * const MMLFloorElementName;
FOUNDATION_EXPORT NSString * const MMLCeilingElementName;
FOUNDATION_EXPORT NSString * const MMLExponentElementName;

// Binary minmax
FOUNDATION_EXPORT NSString * const MMLMaximumElementName;
FOUNDATION_EXPORT NSString * const MMLMinimumElementName;

// N-ary Arithmatic
FOUNDATION_EXPORT NSString * const MMLPlusElementName;
FOUNDATION_EXPORT NSString * const MMLTimesElementName;
FOUNDATION_EXPORT NSString * const MMLGCDElementName;
FOUNDATION_EXPORT NSString * const MMLLCMElementName;

// Logic
FOUNDATION_EXPORT NSString * const MMLAndElementName;
FOUNDATION_EXPORT NSString * const MMLOrElementName;
FOUNDATION_EXPORT NSString * const MMLNotOrElementName;
FOUNDATION_EXPORT NSString * const MMLNotElementName;
FOUNDATION_EXPORT NSString * const MMLImpliesElementName;
FOUNDATION_EXPORT NSString * const MMLEquivalentElementName;
FOUNDATION_EXPORT NSString * const MMLForAllElementName;
FOUNDATION_EXPORT NSString * const MMLExistsElementName;

// Relational
FOUNDATION_EXPORT NSString * const MMLEqualsElementName;
FOUNDATION_EXPORT NSString * const MMLGreaterThanElementName;
FOUNDATION_EXPORT NSString * const MMLLessThanElementName;
FOUNDATION_EXPORT NSString * const MMLGreatOrEqElementName;
FOUNDATION_EXPORT NSString * const MMLLessOrEqElementName;
FOUNDATION_EXPORT NSString * const MMLNotEqualElementName;
FOUNDATION_EXPORT NSString * const MMLApproximatelyElementName;
FOUNDATION_EXPORT NSString * const MMLFactorOfElementName;
FOUNDATION_EXPORT NSString * const MMLTendsToElementName;

// Other Operators
FOUNDATION_EXPORT NSString * const MMLDifferentialElementName;
FOUNDATION_EXPORT NSString * const MMLPartDifferentialElementName;

// Unary Vector
FOUNDATION_EXPORT NSString * const MMLDivergenceElementName;
FOUNDATION_EXPORT NSString * const MMLGradientElementName;
FOUNDATION_EXPORT NSString * const MMLCurlElementName;
FOUNDATION_EXPORT NSString * const MMLLaplacianElementName;

// Sets
FOUNDATION_EXPORT NSString * const MMLSetElementName;
FOUNDATION_EXPORT NSString * const MMLListElementName;
FOUNDATION_EXPORT NSString * const MMLUnionElementName;
FOUNDATION_EXPORT NSString * const MMLIntersectElementName;
FOUNDATION_EXPORT NSString * const MMLCartProductElementName;
FOUNDATION_EXPORT NSString * const MMLInElementName;
FOUNDATION_EXPORT NSString * const MMLNotInElementName;
FOUNDATION_EXPORT NSString * const MMLNotSubsetElementName;
FOUNDATION_EXPORT NSString * const MMLNotProperSubsetElementName;
FOUNDATION_EXPORT NSString * const MMLSetDifferenceElementName;
FOUNDATION_EXPORT NSString * const MMLSubsetElementName;
FOUNDATION_EXPORT NSString * const MMLProperSubsetElementName;

// Trig
FOUNDATION_EXPORT NSString * const MMLSineElementName;
FOUNDATION_EXPORT NSString * const MMLCosineElementName;
FOUNDATION_EXPORT NSString * const MMLTangentElementName;
FOUNDATION_EXPORT NSString * const MMLSecantElementName;
FOUNDATION_EXPORT NSString * const MMLCosecantElementName;
FOUNDATION_EXPORT NSString * const MMLCotangentElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbSinElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbCosElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbTanElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbSecElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbCscElementName;
FOUNDATION_EXPORT NSString * const MMLHyprbCotElementName;
FOUNDATION_EXPORT NSString * const MMLArcSineElementName;
FOUNDATION_EXPORT NSString * const MMLArcCosineElementName;
FOUNDATION_EXPORT NSString * const MMLArcTangentElementName;
FOUNDATION_EXPORT NSString * const MMLArcSecantElementName;
FOUNDATION_EXPORT NSString * const MMLArcCosecantElementName;
FOUNDATION_EXPORT NSString * const MMLArcCotangentElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbSinElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbCosElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbTanElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbSecElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbCscElementName;
FOUNDATION_EXPORT NSString * const MMLArcHyprbCotElementName;

// Stats
FOUNDATION_EXPORT NSString * const MMLMeanElementName;
FOUNDATION_EXPORT NSString * const MMLStdDeviationElementName;
FOUNDATION_EXPORT NSString * const MMLVarianceElementName;
FOUNDATION_EXPORT NSString * const MMLMedianElementName;
FOUNDATION_EXPORT NSString * const MMLModeElementName;

// Constructor
FOUNDATION_EXPORT NSString * const MMLVectorElementName;
FOUNDATION_EXPORT NSString * const MMLMatrixElementName;
FOUNDATION_EXPORT NSString * const MMLMatrixRowElementName;

// Linear Algebra
FOUNDATION_EXPORT NSString * const MMLDeterminantElementName;
FOUNDATION_EXPORT NSString * const MMLTransposeElementName;
FOUNDATION_EXPORT NSString * const MMLSelectorElementName;
FOUNDATION_EXPORT NSString * const MMLVecProductElementName;
FOUNDATION_EXPORT NSString * const MMLScaleProductElementName;
FOUNDATION_EXPORT NSString * const MMLOutProductElementName;

// Constants Sets
FOUNDATION_EXPORT NSString * const MMLIntegerNumSetElementName;
FOUNDATION_EXPORT NSString * const MMLRealNumSetElementName;
FOUNDATION_EXPORT NSString * const MMLNaturalNumbersElementName;
FOUNDATION_EXPORT NSString * const MMLRationalNumSetElementName;
FOUNDATION_EXPORT NSString * const MMLComplexNumSetElementName;
FOUNDATION_EXPORT NSString * const MMLPrimeNumSetElementName;
FOUNDATION_EXPORT NSString * const MMLEmptySetElementName;

// Constants Arithmatic
FOUNDATION_EXPORT NSString * const MMLNaturalExponentElementName;
FOUNDATION_EXPORT NSString * const MMLImginaryUnitElementName;
FOUNDATION_EXPORT NSString * const MMLNaNElementName;
FOUNDATION_EXPORT NSString * const MMLTrueElementName;
FOUNDATION_EXPORT NSString * const MMLFalseElementName;
FOUNDATION_EXPORT NSString * const MMLPiElementName;
FOUNDATION_EXPORT NSString * const MMLEulersConstElementName;
FOUNDATION_EXPORT NSString * const MMLInfinityElementName;

#pragma mark - Attribute Names
FOUNDATION_EXPORT NSString * const MMLBaseAttributeName;
FOUNDATION_EXPORT NSString * const MMLOrderAttributeName;
FOUNDATION_EXPORT NSString * const MMLClosureAttributeName;
FOUNDATION_EXPORT NSString * const MMLScopeAttributeName;
FOUNDATION_EXPORT NSString * const MMLNargsAttributeName;
FOUNDATION_EXPORT NSString * const MMLOccursAttributeName;

#pragma mark - Fixed String Values
FOUNDATION_EXPORT NSString * const MMLNumericValueString;
FOUNDATION_EXPORT NSString * const MMLLexicographicValueString;
