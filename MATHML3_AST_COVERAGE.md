# MathML 3 AST coverage checklist

Use the [normative MathML 3 Relax NG grammar](https://www.w3.org/TR/MathML3/appendixa.html) to determine allowed attributes and children. This initial element inventory was seeded from the repository’s bundled DTD. Reconcile the inventory and completed entries with the normative grammar as each group is implemented.

A named class here means that its constructor populates the shared tree. **Snapshot** means the node retains explicitly supplied constructor attributes. XML extraction and complete attribute validation have their own checks. A dash marks work still to track. The listed XCTest fixtures are authored and await a macOS test run.

## Milestone 5a grammar comparison

`Milestone5aTests` checks the AST results for the same inputs that `Tests/check-mathml3-grammar.py` checks against the pinned Full and Strict Content Relax NG schemas. Three differences appeared in the existing milestone 5 fixtures. The schema accepts fractional text in an integer `cn`, digits outside a declared base, and a rational `cn` without `sep`. The AST applies the Content number rules and rejects all three. The comparison also records that the AST currently accepts a Presentation `mathvariant` value outside the schema’s enumeration. The attribute audit in milestone 7 will address that case.

Keep whole-tree reference checks in `Milestone5Tests`. A missing same-document `share` target, a `share` back to an ancestor, and two `share` nodes pointing at each other each pass the local schema checks. `MML3Validator` checks the links across the AST. Both the schema and the validator reject duplicate IDs in the existing fixture.

The XML input policy rejects caller-supplied DTD declarations other than the supported W3C MathML 3 declaration without an internal subset. Test fixtures for this policy are separate from the grammar comparisons.

## Milestone 6 mixed and parallel markup

The parser follows MathML 3 Chapter 5 for Presentation expressions embedded in Content through `semantics`, including a Presentation-primary wrapper in a Content token. It also permits complete Content expressions as the payload of a Full `csymbol`, with only XML whitespace around those children. The pinned Full schema rejects these cases. The shared fixtures record the differences. Strict checks every directly annotated MathML branch, while foreign payloads follow the common grammar and contain foreign elements and text. [MathML 3 Chapter 5](https://www.w3.org/TR/MathML3/chapter5.html)

## Element inventory

| Element | Profile | Constructed representation | Explicit attributes | Child rules | Fixture |
| --- | --- | --- | --- | --- | --- |
| `abs` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `and` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `annotation` | Shared | `MMLAnnotation` | XML strings retained, with annotation format and resolved URL views | Text or an empty external reference | `Milestone6Tests` |
| `annotation-xml` | Shared | `MMLAnnotationXML` | XML strings retained, with annotation format and resolved URL views | Ordered MathML alternatives and foreign XML elements | `Milestone6Tests` |
| `apply` | Full + Strict Content | `MMLcApply` | XML strings retained | Operator, bound variables, qualifiers, and arguments | `Milestone5Tests` |
| `approx` | Full Content | `MMLcApprox` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccos` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccosh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccot` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccoth` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccsc` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arccsch` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arcsec` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arcsech` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arcsin` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arcsinh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arctan` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arctanh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `arg` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `bind` | Full + Strict Content | `MMLcBind` | XML strings retained | Binder and arguments; Strict requires one body | `Milestone5Tests` |
| `bvar` | Full + Strict Content | `MMLcBindVar` | XML strings retained | Identifier and optional Full-only degree | `Milestone5Tests` |
| `card` | Full Content | `MMLcCard` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cartesianproduct` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cbytes` | Full + Strict Content | `MMLcBytes` | XML strings retained | Base64 text and decoded bytes | `Milestone5Tests` |
| `ceiling` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cerror` | Full + Strict Content | `MMLcError` | XML strings retained | Symbol and expression context | `Milestone5Tests` |
| `ci` | Full + Strict Content | `MMLcIdentifier` | XML strings retained | Text and permitted Full token children | `Milestone5Tests` |
| `cn` | Full + Strict Content | `MMLcNumber` | XML strings retained | Ordered numeric text, sep, and permitted Full token children | `Milestone5Tests` |
| `codomain` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `complexes` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `compose` | Full Content | `MMLcCompose` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `condition` | Full Content | `MMLcCondition` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `conjugate` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cos` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cosh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cot` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `coth` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `cs` | Full + Strict Content | `MMLcString` | XML strings retained | Literal text | `Milestone5Tests` |
| `csc` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `csch` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `csymbol` | Full + Strict Content | `MMLcSymbol` | XML strings retained | Symbol text and dictionary. Full allows text with Presentation markup or a Content payload. | `Milestone5Tests`, `Milestone6Tests` |
| `curl` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `declare` | Full Content | `MMLcDeclare` | XML strings retained | Legacy nonempty sequence of expressions | `Milestone5Tests` |
| `degree` | Full Content | `MMLcDegree` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `determinant` | Full Content | `MMLcUnaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `diff` | Full Content | `MMLcDifferential` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `divergence` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `divide` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `domain` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `domainofapplication` | Full Content | `MMLcDomApp` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `emptyset` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `eq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `equivalent` | Full Content | `MMLcBinaryLogical` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `eulergamma` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `exists` | Full Content | `MMLcQuantifier` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `exp` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `exponentiale` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `factorial` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `factorof` | Full Content | `MMLcFactorOf` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `false` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `floor` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `fn` | Full Content | `MMLcLegacyFunction` | XML strings retained | Legacy single expression | `Milestone5Tests` |
| `forall` | Full Content | `MMLcQuantifier` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `gcd` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `geq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `grad` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `gt` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `ident` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `image` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `imaginary` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `imaginaryi` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `implies` | Full Content | `MMLcBinaryLogical` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `in` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `infinity` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `int` | Full Content | `MMLcIntegral` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `integers` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `intersect` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `interval` | Full Content | `MMLcInterval` | XML strings retained | Lower and upper expressions | `Milestone5Tests` |
| `inverse` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `lambda` | Full Content | `MMLcLambda` | XML strings retained | Bound variables, domain qualifiers, and body | `Milestone5Tests` |
| `laplacian` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `lcm` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `leq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `limit` | Full Content | `MMLcLimit` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `list` | Full Content | `MMLcList` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone5Tests` |
| `ln` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `log` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `logbase` | Full Content | `MMLcLogBase` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `lowlimit` | Full Content | `MMLcLowLimit` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `lt` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `maction` | Presentation | `MMLpAction` | XML strings retained | Expression sequence with a valid selection | `Milestone4Tests` |
| `maligngroup` | Presentation | `MMLpAlignGroup` | XML strings retained | Empty | `Milestone4Tests` |
| `malignmark` | Presentation | `MMLpAlignMark` | XML strings retained | Empty | `Milestone4Tests` |
| `math` | Shared | `MMLMathNode` | XML strings retained | Expression sequence and document root | `Milestone2Tests` and `Milestone3Tests` |
| `matrix` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone5Tests` |
| `matrixrow` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone5Tests` |
| `max` | Full Content | `MMLcNaryMinMax` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `mean` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `median` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `menclose` | Presentation | `MMLpEnclose` | XML strings retained | Implied row | `Milestone4Tests` |
| `merror` | Presentation | `MMLpError` | XML strings retained | Implied row | `Milestone4Tests` |
| `mfenced` | Presentation | `MMLpFenced` | XML strings retained | Expression sequence with independent delimiters | `Milestone4Tests` |
| `mfrac` | Presentation | `MMLpFrac` | XML strings retained | Two expression slots | `Milestone4Tests` |
| `mglyph` | Presentation | `MMLpGlyph` | XML strings retained | Empty | `Milestone4Tests` |
| `mi` | Presentation | `MMLpIdentifier` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `min` | Full Content | `MMLcNaryMinMax` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `minus` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `mlabeledtr` | Presentation | `MMLpLabeledTableRow` | XML strings retained | Label cell and data cells | `Milestone4Tests` |
| `mlongdiv` | Presentation | `MMLpLongDiv` | XML strings retained | Divisor, result, and stack | `Milestone4Tests` |
| `mmultiscripts` | Presentation | `MMLpMultiscripts` | XML strings retained | Base, paired scripts, optional prescripts marker | `Milestone4Tests` |
| `mn` | Presentation | `MMLpNumber` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mo` | Presentation | `MMLpOperator` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mode` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `moment` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `momentabout` | Full Content | `MMLcMomentAbout` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `mover` | Presentation | `MMLpOver` | XML strings retained | Base and overscript | `Milestone4Tests` |
| `mpadded` | Presentation | `MMLpPadded` | XML strings retained | Implied row | `Milestone4Tests` |
| `mphantom` | Presentation | `MMLpPhantom` | XML strings retained | Implied row | `Milestone4Tests` |
| `mprescripts` | Presentation | `MMLpPrescripts` | XML strings retained | Empty marker | `Milestone4Tests` |
| `mroot` | Presentation | `MMLpRoot` | XML strings retained | Radicand and index | `Milestone4Tests` |
| `mrow` | Presentation | `MMLpRow` | XML strings retained | Expression sequence | `Milestone4Tests` |
| `ms` | Presentation | `MMLpString` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mscarries` | Presentation | `MMLpStackCarries` | XML strings retained | Carry cells, expressions, and placeholders | `Milestone4Tests` |
| `mscarry` | Presentation | `MMLpStackCarry` | XML strings retained | Expressions and placeholders | `Milestone4Tests` |
| `msgroup` | Presentation | `MMLpStackGroup` | XML strings retained | Stack rows and expressions | `Milestone4Tests` |
| `msline` | Presentation | `MMLpSLine` | XML strings retained | Empty | `Milestone4Tests` |
| `mspace` | Presentation | `MMLpSpace` | XML strings retained | Empty | `Milestone4Tests` |
| `msqrt` | Presentation | `MMLpSqrt` | XML strings retained | Implied row | `Milestone4Tests` |
| `msrow` | Presentation | `MMLpStackRow` | XML strings retained | Expressions and placeholders | `Milestone4Tests` |
| `mstack` | Presentation | `MMLpStack` | XML strings retained | Stack rows and expressions; no trailing carries | `Milestone4Tests` |
| `mstyle` | Presentation | `MMLpStyle` | XML strings retained | Implied row | `Milestone4Tests` |
| `msub` | Presentation | `MMLpSub` | XML strings retained | Base and subscript | `Milestone4Tests` |
| `msubsup` | Presentation | `MMLpSubSup` | XML strings retained | Base and two scripts | `Milestone4Tests` |
| `msup` | Presentation | `MMLpSup` | XML strings retained | Base and superscript | `Milestone4Tests` |
| `mtable` | Presentation | `MMLpTable` | XML strings retained | Table rows | `Milestone4Tests` |
| `mtd` | Presentation | `MMLpTableData` | XML strings retained | Implied row | `Milestone4Tests` |
| `mtext` | Presentation | `MMLpText` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mtr` | Presentation | `MMLpTableRow` | XML strings retained | Table cells | `Milestone4Tests` |
| `munder` | Presentation | `MMLpUnder` | XML strings retained | Base and underscript | `Milestone4Tests` |
| `munderover` | Presentation | `MMLpUnderOver` | XML strings retained | Base and two limit scripts | `Milestone4Tests` |
| `naturalnumbers` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `neq` | Full Content | `MMLcNotEquals` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `none` | Presentation | `MMLpNone` | XML strings retained | Empty marker | `Milestone4Tests` |
| `not` | Full Content | `MMLcNot` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `notanumber` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `notin` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `notprsubset` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `notsubset` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `or` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `otherwise` | Full Content | `MMLcOtherwise` | XML strings retained | Single result expression | `Milestone5Tests` |
| `outerproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `partialdiff` | Full Content | `MMLcPartialDifferential` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `pi` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `piece` | Full Content | `MMLcPiece` | XML strings retained | Result and condition | `Milestone5Tests` |
| `piecewise` | Full Content | `MMLcPiecewise` | XML strings retained | Pieces and optional otherwise | `Milestone5Tests` |
| `plus` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `power` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `primes` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `product` | Full Content | `MMLcProduct` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `prsubset` | Full Content | `MMLcNarySetRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `quotient` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `rationals` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `real` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `reals` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `reln` | Full Content | `MMLcLegacyRelation` | XML strings retained | Legacy sequence of expressions | `Milestone5Tests` |
| `rem` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `root` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `scalarproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `sdev` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `sec` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `sech` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `selector` | Full Content | `MMLcSelector` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `semantics` | Shared | `MMLSemantics` | XML strings retained, with annotation format and key views | One primary MathML expression followed by ordered annotations | `Milestone6Tests` |
| `sep` | Full Content | `MMLContentNode` | XML strings retained | Empty numeric separator | `Milestone5Tests` |
| `set` | Full Content | `MMLcSet` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone5Tests` |
| `setdiff` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `share` | Full + Strict Content | `MMLcShare` | XML strings retained | Empty URI reference; local target and cycle checked | `Milestone5Tests` |
| `sin` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `sinh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `subset` | Full Content | `MMLcNarySetRelation` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `sum` | Full Content | `MMLcSum` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `tan` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `tanh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `tendsto` | Full Content | `MMLcTendsTo` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `times` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `transpose` | Full Content | `MMLcUnaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `true` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `union` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `uplimit` | Full Content | `MMLcUpLimit` | XML strings retained | Single qualifier expression | `Milestone5Tests` |
| `variance` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `vector` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone5Tests` |
| `vectorproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
| `xor` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone5Tests` |
