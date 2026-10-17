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
NSString * const MMLSeparatorElementName = @"sep";
NSString * const MMLDomainOfAppElementName = @"domainofapplication";
NSString * const MMLConditionElementName = @"condition";
NSString * const MMLLimitElementName = @"limit";
NSString * const MMLUpperLimitElementName = @"uplimit";
NSString * const MMLLowerLimitElementName = @"lowlimit";
NSString * const MMLDegreeElementName = @"degree";
NSString * const MMLMomentAboutElementName = @"momentabout";
NSString * const MMLLogBaseElementName = @"logbase";
NSString * const MMLPiecewiseElementName = @"piecewise";
NSString * const MMLPieceElementName = @"piece";
NSString * const MMLOtherwiseElementName = @"otherwise";
NSString * const MMLRelationElementName = @"reln";
NSString * const MMLFunctionElementName = @"fn";
NSString * const MMLDeclareElementName = @"declare";
NSString * const MMLIntervalElementName = @"interval";
NSString * const MMLLambdaElementName = @"lambda";
NSString * const MMLComposeElementName = @"compose";
NSString * const MMLIntegerElementName = @"int";
NSString * const MMLCardElementName = @"card";
NSString * const MMLSumElementName = @"sum";
NSString * const MMLProductElementName = @"product";

// Unary Functions
NSString * const MMLInverseElementName = @"inverse";
NSString * const MMLIdentifierElementName = @"ident";
NSString * const MMLDomainElementName = @"domain";
NSString * const MMLCodomainElementName = @"codomain";
NSString * const MMLImageElementName = @"image";
NSString * const MMLNaturalLogElementName = @"ln";
NSString * const MMLLogElementName = @"log";
NSString * const MMLMomentElementName = @"moment";

// Binary Arithmatic
NSString * const MMLQuotientElementName = @"quotient";
NSString * const MMLDivideElementName = @"divide";
NSString * const MMLMinusElementName = @"minus";
NSString * const MMLPowerElementName = @"power";
NSString * const MMLRemElementName = @"rem";
NSString * const MMLRootElementName = @"root";

// Unary Arithmatic
NSString * const MMLFactorialElementName = @"factorial";
NSString * const MMLAbsoluteValueElementName = @"abs";
NSString * const MMLConjugateElementName = @"conjugate";
NSString * const MMLArgumentElementName = @"arg";
NSString * const MMLRealElementName = MMLRealValueString;
NSString * const MMLImaginaryElementName = @"imaginary";
NSString * const MMLFloorElementName = @"floor";
NSString * const MMLCeilingElementName = @"ceiling";
NSString * const MMLExponentElementName = @"exp";

// Binary minmax
NSString * const MMLMaximumElementName = @"max";
NSString * const MMLMinimumElementName = @"min";

// N-ary Arithmatic
NSString * const MMLPlusElementName = @"plus";
NSString * const MMLTimesElementName = @"times";
NSString * const MMLGCDElementName = @"gcd";
NSString * const MMLLCMElementName = @"lcm";

// Logic
NSString * const MMLAndElementName = @"and";
NSString * const MMLOrElementName = @"or";
NSString * const MMLNotOrElementName = @"xor";
NSString * const MMLNotElementName = @"not";
NSString * const MMLImpliesElementName = @"implies";
NSString * const MMLEquivalentElementName = @"equivalent";
NSString * const MMLForAllElementName = @"forall";
NSString * const MMLExistsElementName = @"exists";

// Relational
NSString * const MMLEqualsElementName = @"eq";
NSString * const MMLGreaterThanElementName = @"gt";
NSString * const MMLLessThanElementName = @"lt";
NSString * const MMLGreatOrEqElementName = @"geq";
NSString * const MMLLessOrEqElementName = @"leq";
NSString * const MMLNotEqualElementName = @"neq";
NSString * const MMLApproximatelyElementName = @"approx";
NSString * const MMLFactorOfElementName = @"factorof";
NSString * const MMLTendsToElementName = @"tendsto";

// Other Operators
NSString * const MMLDifferentialElementName = @"diff";
NSString * const MMLPartDifferentialElementName = @"partialdiff";

// Unary Vector
NSString * const MMLDivergenceElementName = @"divergence";
NSString * const MMLGradientElementName = @"grad";
NSString * const MMLCurlElementName = @"curl";
NSString * const MMLLaplacianElementName = @"laplacian";

// Sets
NSString * const MMLSetElementName = MMLSetValueString;
NSString * const MMLListElementName = MMLListValueString;
NSString * const MMLUnionElementName = @"union";
NSString * const MMLIntersectElementName = @"intersect";
NSString * const MMLCartProductElementName = @"cartesianproduct";
NSString * const MMLInElementName = @"in";
NSString * const MMLNotInElementName = @"notin";
NSString * const MMLNotSubsetElementName = @"notsubset";
NSString * const MMLNotProperSubsetElementName = @"notprsubset";
NSString * const MMLSetDifferenceElementName = @"setdiff";
NSString * const MMLSubsetElementName = @"subset";
NSString * const MMLProperSubsetElementName = @"prsubset";

// Trig
NSString * const MMLSineElementName = @"sin";
NSString * const MMLCosineElementName = @"cos";
NSString * const MMLTangentElementName = @"tan";
NSString * const MMLSecantElementName = @"sec";
NSString * const MMLCosecantElementName = @"csc";
NSString * const MMLCotangentElementName = @"cot";
NSString * const MMLHyprbSinElementName = @"sinh";
NSString * const MMLHyprbCosElementName = @"cosh";
NSString * const MMLHyprbTanElementName = @"tanh";
NSString * const MMLHyprbSecElementName = @"sech";
NSString * const MMLHyprbCscElementName = @"csch";
NSString * const MMLHyprbCotElementName = @"coth";
NSString * const MMLArcSineElementName = @"arcsin";
NSString * const MMLArcCosineElementName = @"arccos";
NSString * const MMLArcTangentElementName = @"arctan";
NSString * const MMLArcSecantElementName = @"arcsec";
NSString * const MMLArcCosecantElementName = @"arccsc";
NSString * const MMLArcCotangentElementName = @"arccot";
NSString * const MMLArcHyprbSinElementName = @"arcsinh";
NSString * const MMLArcHyprbCosElementName = @"arccosh";
NSString * const MMLArcHyprbTanElementName = @"arctanh";
NSString * const MMLArcHyprbSecElementName = @"arcsech";
NSString * const MMLArcHyprbCscElementName = @"arccsch";
NSString * const MMLArcHyprbCotElementName = @"arccoth";

// Stats
NSString * const MMLMeanElementName = @"mean";
NSString * const MMLStdDeviationElementName = @"sdev";
NSString * const MMLVarianceElementName = @"variance";
NSString * const MMLMedianElementName = @"median";
NSString * const MMLModeElementName = @"mode";

// Constructor
NSString * const MMLVectorElementName = MMLVectorValueString;
NSString * const MMLMatrixElementName = MMLMatrixValueString;
NSString * const MMLMatrixRowElementName = @"matrixrow";

// Linear Algebra
NSString * const MMLDeterminantElementName = @"determinant";
NSString * const MMLTransposeElementName = @"transpose";
NSString * const MMLSelectorElementName = @"selector";
NSString * const MMLVecProductElementName = @"vectorproduct";
NSString * const MMLScaleProductElementName = @"scalarproduct";
NSString * const MMLOutProductElementName = @"outerproduct";

// Constants Sets
NSString * const MMLIntegerNumSetElementName = @"integers";
NSString * const MMLRealNumSetElementName = @"reals";
NSString * const MMLRationalNumSetElementName = @"rationals";
NSString * const MMLComplexNumSetElementName = @"complexes";
NSString * const MMLPrimeNumSetElementName = @"primes";
NSString * const MMLEmptySetElementName = @"emptyset";

// Constants Arithmatic
NSString * const MMLNaturalExponentElementName = @"exponentiale";
NSString * const MMLImginaryUnitElementName = @"imaginaryi";
NSString * const MMLNaNElementName = @"notanumber";
NSString * const MMLTrueElementName = @"true";
NSString * const MMLFalseElementName = @"false";
NSString * const MMLPiElementName = @"pi";
NSString * const MMLEulersConstElementName = @"eulergamma";
NSString * const MMLInfinityElementName = @"infinity";

#pragma mark - Attribute Names
NSString * const MMLBaseAttributeName = @"base";
NSString * const MMLOrderAttributeName = @"order";
NSString * const MMLClosureAttributeName = @"closure";
NSString * const MMLScopeAttributeName = @"scope";
NSString * const MMLNargsAttributeName = @"nargs";
NSString * const MMLOccursAttributeName = @"occurrence";

#pragma mark - Fixed String Values
NSString * const MMLNumericValueString = @"numeric";
NSString * const MMLLexicographicValueString = @"lexicographic";
