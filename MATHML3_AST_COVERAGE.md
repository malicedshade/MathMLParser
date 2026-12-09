# MathML 3 AST coverage checklist

Use the [normative MathML 3 Relax NG grammar](https://www.w3.org/TR/MathML3/appendixa.html) to determine allowed attributes and children. The element inventory was seeded from the repository’s bundled DTD. The milestone 7 audit reconciles all 193 named elements with the pinned Relax NG modules and the Objective-C node registries.

A named class here means that its constructor populates the shared tree. **Snapshot** means the node retains explicitly supplied constructor attributes. XML extraction and complete attribute validation have their own checks. A dash marks work still to track. The listed XCTest fixtures are authored and await a macOS test run.

## Milestone 5a grammar comparison

`Milestone5aTests` checks the AST results for the same inputs that `Tests/check-mathml3-grammar.py` checks against the pinned Full and Strict Content Relax NG schemas. The schema accepts fractional text in an integer `cn`, digits outside a declared base, and a rational `cn` without `sep`. The AST applies the Content number rules and rejects all three. Milestone 7 reconciles the previously permissive `mathvariant` case by checking its vocabulary in `MML3Validator`.

The shared rule fixtures cover missing and cyclic same-document `share` targets. These pass local schema checks, and `MML3Validator` checks the links across the AST. Both the schema and the validator reject duplicate IDs. `Milestone5Tests` separately checks reference behavior after reconstruction.

The XML input policy rejects caller-supplied DTD declarations other than the supported W3C MathML 3 declaration without an internal subset. Test fixtures for this policy are separate from the grammar comparisons.

## Milestone 6 mixed and parallel markup

The parser follows MathML 3 Chapter 5 for Presentation expressions embedded in Content through `semantics`, including a Presentation-primary wrapper in a Content token. It also permits complete Content expressions as the payload of a Full `csymbol`, with only XML whitespace around those children. The pinned Full schema rejects these cases. The shared fixtures record the differences. Strict checks every directly annotated MathML branch, while foreign payloads follow the common grammar and contain foreign elements and text. [MathML 3 Chapter 5](https://www.w3.org/TR/MathML3/chapter5.html)

## Milestone 7 runtime coverage and remaining gaps

- Runtime checks now cover XML NCName IDs, annotation key names, root display and overflow values, Presentation `mathvariant`, and operator `form`. Strict checks the attribute vocabulary on `math`, `semantics`, and annotation nodes as well as Content nodes. Whitespace around the audited token values is ignored by the rules while the original attributes remain available in the AST.
- Full mode retains explicit attributes beyond the runtime rule set for compatibility. For example, the runtime retains an extra attribute on a Full annotation where the schema rejects it. A prefixed attribute is retained by qualified name. Runtime checks do not yet verify every attribute's namespace eligibility, placement, or datatype.
- Unit-bearing dimensions, color syntax, and list-valued layout attributes are not comprehensively validated. Read `explicitAttributes` for dimensions with units. The existing numeric accessors only provide numeric views.
- The runtime checks same-document `share` targets and cycles. It retains `xref` and annotation `src` for callers, and it performs no content dictionary lookup or remote reference resolution.
- Profiling a grammar witness checks its result in each mode. It does not prove that every legal attribute and child arrangement is accepted. Running the XCTest suite against Apple Foundation is pending.

## Element inventory

Each row has a contextual witness in [ElementFixtures.json](Tests/Resources/MathML3/ElementFixtures.json). `Milestone7Tests` checks its element name, namespace, and AST class through the public parser in both modes. The offline command checks the same inputs against the Full and Strict schemas. These witnesses establish tag coverage. The rule fixtures exercise additional positive and negative cases, and the earlier milestones still cover specialized accessors and child arrangements.

| Element | Profile | Constructed representation | Explicit attributes | Child rules | Fixture |
| --- | --- | --- | --- | --- | --- |
| `abs` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `and` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `annotation` | Shared | `MMLAnnotation` | XML strings retained, with annotation format and resolved URL views | Text or an empty external reference | `Milestone7Tests` |
| `annotation-xml` | Shared | `MMLAnnotationXML` | XML strings retained, with annotation format and resolved URL views | Ordered MathML alternatives and foreign XML elements | `Milestone7Tests` |
| `apply` | Full + Strict Content | `MMLcApply` | XML strings retained | Operator, bound variables, qualifiers, and arguments | `Milestone7Tests` |
| `approx` | Full Content | `MMLcApprox` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccos` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccosh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccot` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccoth` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccsc` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arccsch` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arcsec` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arcsech` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arcsin` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arcsinh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arctan` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arctanh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `arg` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `bind` | Full + Strict Content | `MMLcBind` | XML strings retained | Binder and arguments; Strict requires one body | `Milestone7Tests` |
| `bvar` | Full + Strict Content | `MMLcBindVar` | XML strings retained | Identifier and optional Full-only degree | `Milestone7Tests` |
| `card` | Full Content | `MMLcCard` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cartesianproduct` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cbytes` | Full + Strict Content | `MMLcBytes` | XML strings retained | Base64 text and decoded bytes | `Milestone7Tests` |
| `ceiling` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cerror` | Full + Strict Content | `MMLcError` | XML strings retained | Symbol and expression context | `Milestone7Tests` |
| `ci` | Full + Strict Content | `MMLcIdentifier` | XML strings retained | Text and permitted Full token children | `Milestone7Tests` |
| `cn` | Full + Strict Content | `MMLcNumber` | XML strings retained | Ordered numeric text, sep, and permitted Full token children | `Milestone7Tests` |
| `codomain` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `complexes` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `compose` | Full Content | `MMLcCompose` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `condition` | Full Content | `MMLcCondition` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `conjugate` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cos` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cosh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cot` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `coth` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `cs` | Full + Strict Content | `MMLcString` | XML strings retained | Literal text | `Milestone7Tests` |
| `csc` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `csch` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `csymbol` | Full + Strict Content | `MMLcSymbol` | XML strings retained | Symbol text and dictionary. Full allows text with Presentation markup or a Content payload. | `Milestone7Tests` |
| `curl` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `declare` | Full Content | `MMLcDeclare` | XML strings retained | Legacy nonempty sequence of expressions | `Milestone7Tests` |
| `degree` | Full Content | `MMLcDegree` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `determinant` | Full Content | `MMLcUnaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `diff` | Full Content | `MMLcDifferential` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `divergence` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `divide` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `domain` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `domainofapplication` | Full Content | `MMLcDomApp` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `emptyset` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `eq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `equivalent` | Full Content | `MMLcBinaryLogical` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `eulergamma` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `exists` | Full Content | `MMLcQuantifier` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `exp` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `exponentiale` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `factorial` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `factorof` | Full Content | `MMLcFactorOf` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `false` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `floor` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `fn` | Full Content | `MMLcLegacyFunction` | XML strings retained | Legacy single expression | `Milestone7Tests` |
| `forall` | Full Content | `MMLcQuantifier` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `gcd` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `geq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `grad` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `gt` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `ident` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `image` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `imaginary` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `imaginaryi` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `implies` | Full Content | `MMLcBinaryLogical` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `in` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `infinity` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `int` | Full Content | `MMLcIntegral` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `integers` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `intersect` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `interval` | Full Content | `MMLcInterval` | XML strings retained | Lower and upper expressions | `Milestone7Tests` |
| `inverse` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `lambda` | Full Content | `MMLcLambda` | XML strings retained | Bound variables, domain qualifiers, and body | `Milestone7Tests` |
| `laplacian` | Full Content | `MMLcUnaryVec` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `lcm` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `leq` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `limit` | Full Content | `MMLcLimit` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `list` | Full Content | `MMLcList` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone7Tests` |
| `ln` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `log` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `logbase` | Full Content | `MMLcLogBase` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `lowlimit` | Full Content | `MMLcLowLimit` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `lt` | Full Content | `MMLcNaryRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `maction` | Presentation | `MMLpAction` | XML strings retained | Expression sequence with a valid selection | `Milestone7Tests` |
| `maligngroup` | Presentation | `MMLpAlignGroup` | XML strings retained | Empty | `Milestone7Tests` |
| `malignmark` | Presentation | `MMLpAlignMark` | XML strings retained | Empty | `Milestone7Tests` |
| `math` | Shared | `MMLMathNode` | XML strings retained | Expression sequence and document root | `Milestone7Tests` |
| `matrix` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone7Tests` |
| `matrixrow` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone7Tests` |
| `max` | Full Content | `MMLcNaryMinMax` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `mean` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `median` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `menclose` | Presentation | `MMLpEnclose` | XML strings retained | Implied row | `Milestone7Tests` |
| `merror` | Presentation | `MMLpError` | XML strings retained | Implied row | `Milestone7Tests` |
| `mfenced` | Presentation | `MMLpFenced` | XML strings retained | Expression sequence with independent delimiters | `Milestone7Tests` |
| `mfrac` | Presentation | `MMLpFrac` | XML strings retained | Two expression slots | `Milestone7Tests` |
| `mglyph` | Presentation | `MMLpGlyph` | XML strings retained | Empty | `Milestone7Tests` |
| `mi` | Presentation | `MMLpIdentifier` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone7Tests` |
| `min` | Full Content | `MMLcNaryMinMax` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `minus` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `mlabeledtr` | Presentation | `MMLpLabeledTableRow` | XML strings retained | Label cell and data cells | `Milestone7Tests` |
| `mlongdiv` | Presentation | `MMLpLongDiv` | XML strings retained | Divisor, result, and stack | `Milestone7Tests` |
| `mmultiscripts` | Presentation | `MMLpMultiscripts` | XML strings retained | Base, paired scripts, optional prescripts marker | `Milestone7Tests` |
| `mn` | Presentation | `MMLpNumber` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone7Tests` |
| `mo` | Presentation | `MMLpOperator` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone7Tests` |
| `mode` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `moment` | Full Content | `MMLcUnaryFunctional` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `momentabout` | Full Content | `MMLcMomentAbout` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `mover` | Presentation | `MMLpOver` | XML strings retained | Base and overscript | `Milestone7Tests` |
| `mpadded` | Presentation | `MMLpPadded` | XML strings retained | Implied row | `Milestone7Tests` |
| `mphantom` | Presentation | `MMLpPhantom` | XML strings retained | Implied row | `Milestone7Tests` |
| `mprescripts` | Presentation | `MMLpPrescripts` | XML strings retained | Empty marker | `Milestone7Tests` |
| `mroot` | Presentation | `MMLpRoot` | XML strings retained | Radicand and index | `Milestone7Tests` |
| `mrow` | Presentation | `MMLpRow` | XML strings retained | Expression sequence | `Milestone7Tests` |
| `ms` | Presentation | `MMLpString` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone7Tests` |
| `mscarries` | Presentation | `MMLpStackCarries` | XML strings retained | Carry cells, expressions, and placeholders | `Milestone7Tests` |
| `mscarry` | Presentation | `MMLpStackCarry` | XML strings retained | Expressions and placeholders | `Milestone7Tests` |
| `msgroup` | Presentation | `MMLpStackGroup` | XML strings retained | Stack rows and expressions | `Milestone7Tests` |
| `msline` | Presentation | `MMLpSLine` | XML strings retained | Empty | `Milestone7Tests` |
| `mspace` | Presentation | `MMLpSpace` | XML strings retained | Empty | `Milestone7Tests` |
| `msqrt` | Presentation | `MMLpSqrt` | XML strings retained | Implied row | `Milestone7Tests` |
| `msrow` | Presentation | `MMLpStackRow` | XML strings retained | Expressions and placeholders | `Milestone7Tests` |
| `mstack` | Presentation | `MMLpStack` | XML strings retained | Stack rows and expressions; no trailing carries | `Milestone7Tests` |
| `mstyle` | Presentation | `MMLpStyle` | XML strings retained | Implied row | `Milestone7Tests` |
| `msub` | Presentation | `MMLpSub` | XML strings retained | Base and subscript | `Milestone7Tests` |
| `msubsup` | Presentation | `MMLpSubSup` | XML strings retained | Base and two scripts | `Milestone7Tests` |
| `msup` | Presentation | `MMLpSup` | XML strings retained | Base and superscript | `Milestone7Tests` |
| `mtable` | Presentation | `MMLpTable` | XML strings retained | Table rows | `Milestone7Tests` |
| `mtd` | Presentation | `MMLpTableData` | XML strings retained | Implied row | `Milestone7Tests` |
| `mtext` | Presentation | `MMLpText` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone7Tests` |
| `mtr` | Presentation | `MMLpTableRow` | XML strings retained | Table cells | `Milestone7Tests` |
| `munder` | Presentation | `MMLpUnder` | XML strings retained | Base and underscript | `Milestone7Tests` |
| `munderover` | Presentation | `MMLpUnderOver` | XML strings retained | Base and two limit scripts | `Milestone7Tests` |
| `naturalnumbers` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `neq` | Full Content | `MMLcNotEquals` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `none` | Presentation | `MMLpNone` | XML strings retained | Empty marker | `Milestone7Tests` |
| `not` | Full Content | `MMLcNot` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `notanumber` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `notin` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `notprsubset` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `notsubset` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `or` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `otherwise` | Full Content | `MMLcOtherwise` | XML strings retained | Single result expression | `Milestone7Tests` |
| `outerproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `partialdiff` | Full Content | `MMLcPartialDifferential` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `pi` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `piece` | Full Content | `MMLcPiece` | XML strings retained | Result and condition | `Milestone7Tests` |
| `piecewise` | Full Content | `MMLcPiecewise` | XML strings retained | Pieces and optional otherwise | `Milestone7Tests` |
| `plus` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `power` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `primes` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `product` | Full Content | `MMLcProduct` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `prsubset` | Full Content | `MMLcNarySetRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `quotient` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `rationals` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `real` | Full Content | `MMLcUnaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `reals` | Full Content | `MMLcConstantSet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `reln` | Full Content | `MMLcLegacyRelation` | XML strings retained | Legacy sequence of expressions | `Milestone7Tests` |
| `rem` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `root` | Full Content | `MMLcBinaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `scalarproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `sdev` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `sec` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `sech` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `selector` | Full Content | `MMLcSelector` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `semantics` | Shared | `MMLSemantics` | XML strings retained, with annotation format and key views | One primary MathML expression followed by ordered annotations | `Milestone7Tests` |
| `sep` | Full Content | `MMLContentNode` | XML strings retained | Empty numeric separator | `Milestone7Tests` |
| `set` | Full Content | `MMLcSet` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone7Tests` |
| `setdiff` | Full Content | `MMLcBinarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `share` | Full + Strict Content | `MMLcShare` | XML strings retained | Empty URI reference; local target and cycle checked | `Milestone7Tests` |
| `sin` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `sinh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `subset` | Full Content | `MMLcNarySetRelation` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `sum` | Full Content | `MMLcSum` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `tan` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `tanh` | Full Content | `MMLcUnaryElementary` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `tendsto` | Full Content | `MMLcTendsTo` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `times` | Full Content | `MMLcNaryArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `transpose` | Full Content | `MMLcUnaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `true` | Full Content | `MMLcConstantArith` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `union` | Full Content | `MMLcNarySet` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `uplimit` | Full Content | `MMLcUpLimit` | XML strings retained | Single qualifier expression | `Milestone7Tests` |
| `variance` | Full Content | `MMLcNaryStats` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `vector` | Full Content | `MMLcNaryConstructor` | XML strings retained | Bound variables, domain qualifiers, and expressions | `Milestone7Tests` |
| `vectorproduct` | Full Content | `MMLcBinaryLinearAlgebra` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
| `xor` | Full Content | `MMLcNaryLogical` | XML strings retained | Empty operator or constant | `Milestone7Tests` |
