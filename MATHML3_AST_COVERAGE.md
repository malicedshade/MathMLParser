# MathML 3 AST coverage checklist

Use the [normative MathML 3 Relax NG grammar](https://www.w3.org/TR/MathML3/appendixa.html) to determine allowed attributes and children. This initial element inventory was seeded from the repository’s bundled DTD. Reconcile the inventory and completed entries with the normative grammar as each group is implemented.

A named class here means that its constructor populates the shared tree. **Snapshot** means the node retains explicitly supplied constructor attributes. XML extraction and complete attribute validation have their own checks. A dash marks work still to track. The listed XCTest fixtures are authored and await a macOS test run.

| Element | Profile | Constructed representation | Explicit attributes | Child rules | Fixture |
| --- | --- | --- | --- | --- | --- |
| `abs` | Full Content | — | — | — | — |
| `and` | Full Content | — | — | — | — |
| `annotation` | Shared | — | — | — | — |
| `annotation-xml` | Shared | — | — | — | — |
| `apply` | Full + Strict Content | `MMLcApply` | Snapshot | First expression required; remaining roles pending | `Milestone2Tests` |
| `approx` | Full Content | — | — | — | — |
| `arccos` | Full Content | — | — | — | — |
| `arccosh` | Full Content | — | — | — | — |
| `arccot` | Full Content | — | — | — | — |
| `arccoth` | Full Content | — | — | — | — |
| `arccsc` | Full Content | — | — | — | — |
| `arccsch` | Full Content | — | — | — | — |
| `arcsec` | Full Content | — | — | — | — |
| `arcsech` | Full Content | — | — | — | — |
| `arcsin` | Full Content | — | — | — | — |
| `arcsinh` | Full Content | — | — | — | — |
| `arctan` | Full Content | — | — | — | — |
| `arctanh` | Full Content | — | — | — | — |
| `arg` | Full Content | — | — | — | — |
| `bind` | Full + Strict Content | `MMLcBind` | Snapshot | Ordered contents; binding roles pending | — |
| `bvar` | Full + Strict Content | `MMLcBindVar` | Snapshot | Identifier and optional degree; profile validation pending | `Milestone2Tests` |
| `card` | Full Content | — | — | — | — |
| `cartesianproduct` | Full Content | — | — | — | — |
| `cbytes` | Full + Strict Content | `MMLcBytes (legacy)` | — | XML Base64 representation pending | — |
| `ceiling` | Full Content | — | — | — | — |
| `cerror` | Full + Strict Content | `MMLcError` | Snapshot | Symbol and context; profile validation pending | — |
| `ci` | Full + Strict Content | `MMLcIdentifier` | Snapshot | Ordered contents; profile validation pending | `Milestone2Tests` |
| `cn` | Full + Strict Content | `MMLcNumber` | Snapshot | Ordered contents; numeric and separator rules pending | — |
| `codomain` | Full Content | — | — | — | — |
| `complexes` | Full Content | — | — | — | — |
| `compose` | Full Content | — | — | — | — |
| `condition` | Full Content | — | — | — | — |
| `conjugate` | Full Content | — | — | — | — |
| `cos` | Full Content | — | — | — | — |
| `cosh` | Full Content | — | — | — | — |
| `cot` | Full Content | — | — | — | — |
| `coth` | Full Content | — | — | — | — |
| `cs` | Full + Strict Content | `MMLcString` | Snapshot | String content | — |
| `csc` | Full Content | — | — | — | — |
| `csch` | Full Content | — | — | — | — |
| `csymbol` | Full + Strict Content | `MMLcSymbol` | Snapshot | Ordered contents; profile validation pending | — |
| `curl` | Full Content | — | — | — | — |
| `declare` | Full Content | — | — | — | — |
| `degree` | Full Content | — | — | — | — |
| `determinant` | Full Content | — | — | — | — |
| `diff` | Full Content | — | — | — | — |
| `divergence` | Full Content | — | — | — | — |
| `divide` | Full Content | — | — | — | — |
| `domain` | Full Content | — | — | — | — |
| `domainofapplication` | Full Content | — | — | — | — |
| `emptyset` | Full Content | — | — | — | — |
| `eq` | Full Content | — | — | — | — |
| `equivalent` | Full Content | — | — | — | — |
| `eulergamma` | Full Content | — | — | — | — |
| `exists` | Full Content | — | — | — | — |
| `exp` | Full Content | — | — | — | — |
| `exponentiale` | Full Content | — | — | — | — |
| `factorial` | Full Content | — | — | — | — |
| `factorof` | Full Content | — | — | — | — |
| `false` | Full Content | — | — | — | — |
| `floor` | Full Content | — | — | — | — |
| `fn` | Full Content | — | — | — | — |
| `forall` | Full Content | — | — | — | — |
| `gcd` | Full Content | `MMLcNaryArith` | Snapshot | Empty operator | `Milestone2Tests` |
| `geq` | Full Content | — | — | — | — |
| `grad` | Full Content | — | — | — | — |
| `gt` | Full Content | — | — | — | — |
| `ident` | Full Content | — | — | — | — |
| `image` | Full Content | — | — | — | — |
| `imaginary` | Full Content | — | — | — | — |
| `imaginaryi` | Full Content | — | — | — | — |
| `implies` | Full Content | — | — | — | — |
| `in` | Full Content | — | — | — | — |
| `infinity` | Full Content | — | — | — | — |
| `int` | Full Content | — | — | — | — |
| `integers` | Full Content | — | — | — | — |
| `intersect` | Full Content | — | — | — | — |
| `interval` | Full Content | — | — | — | — |
| `inverse` | Full Content | — | — | — | — |
| `lambda` | Full Content | — | — | — | — |
| `laplacian` | Full Content | — | — | — | — |
| `lcm` | Full Content | `MMLcNaryArith` | Snapshot | Empty operator | `Milestone2Tests` |
| `leq` | Full Content | — | — | — | — |
| `limit` | Full Content | — | — | — | — |
| `list` | Full Content | — | — | — | — |
| `ln` | Full Content | — | — | — | — |
| `log` | Full Content | — | — | — | — |
| `logbase` | Full Content | — | — | — | — |
| `lowlimit` | Full Content | — | — | — | — |
| `lt` | Full Content | — | — | — | — |
| `maction` | Presentation | `MMLpAction` | XML strings retained | Expression sequence with a valid selection | `Milestone4Tests` |
| `maligngroup` | Presentation | `MMLpAlignGroup` | XML strings retained | Empty | `Milestone4Tests` |
| `malignmark` | Presentation | `MMLpAlignMark` | XML strings retained | Empty | `Milestone4Tests` |
| `math` | Shared | `MMLMathNode` | XML strings retained | Expression sequence and document root | `Milestone2Tests` and `Milestone3Tests` |
| `matrix` | Full Content | — | — | — | — |
| `matrixrow` | Full Content | — | — | — | — |
| `max` | Full Content | — | — | — | — |
| `mean` | Full Content | — | — | — | — |
| `median` | Full Content | — | — | — | — |
| `menclose` | Presentation | `MMLpEnclose` | XML strings retained | Implied row | `Milestone4Tests` |
| `merror` | Presentation | `MMLpError` | XML strings retained | Implied row | `Milestone4Tests` |
| `mfenced` | Presentation | `MMLpFenced` | XML strings retained | Expression sequence with independent delimiters | `Milestone4Tests` |
| `mfrac` | Presentation | `MMLpFrac` | XML strings retained | Two expression slots | `Milestone4Tests` |
| `mglyph` | Presentation | `MMLpGlyph` | XML strings retained | Empty | `Milestone4Tests` |
| `mi` | Presentation | `MMLpIdentifier` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `min` | Full Content | — | — | — | — |
| `minus` | Full Content | — | — | — | — |
| `mlabeledtr` | Presentation | `MMLpLabeledTableRow` | XML strings retained | Label cell and data cells | `Milestone4Tests` |
| `mlongdiv` | Presentation | `MMLpLongDiv` | XML strings retained | Divisor, result, and stack | `Milestone4Tests` |
| `mmultiscripts` | Presentation | `MMLpMultiscripts` | XML strings retained | Base, paired scripts, optional prescripts marker | `Milestone4Tests` |
| `mn` | Presentation | `MMLpNumber` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mo` | Presentation | `MMLpOperator` | XML strings retained | Ordered text, glyphs, and alignment markers | `Milestone4Tests` |
| `mode` | Full Content | — | — | — | — |
| `moment` | Full Content | — | — | — | — |
| `momentabout` | Full Content | — | — | — | — |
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
| `naturalnumbers` | Full Content | — | — | — | — |
| `neq` | Full Content | — | — | — | — |
| `none` | Presentation | `MMLpNone` | XML strings retained | Empty marker | `Milestone4Tests` |
| `not` | Full Content | — | — | — | — |
| `notanumber` | Full Content | — | — | — | — |
| `notin` | Full Content | — | — | — | — |
| `notprsubset` | Full Content | — | — | — | — |
| `notsubset` | Full Content | — | — | — | — |
| `or` | Full Content | — | — | — | — |
| `otherwise` | Full Content | — | — | — | — |
| `outerproduct` | Full Content | — | — | — | — |
| `partialdiff` | Full Content | — | — | — | — |
| `pi` | Full Content | — | — | — | — |
| `piece` | Full Content | — | — | — | — |
| `piecewise` | Full Content | — | — | — | — |
| `plus` | Full Content | `MMLcNaryArith` | Snapshot | Empty operator | `Milestone2Tests` |
| `power` | Full Content | — | — | — | — |
| `primes` | Full Content | — | — | — | — |
| `product` | Full Content | — | — | — | — |
| `prsubset` | Full Content | — | — | — | — |
| `quotient` | Full Content | — | — | — | — |
| `rationals` | Full Content | — | — | — | — |
| `real` | Full Content | — | — | — | — |
| `reals` | Full Content | — | — | — | — |
| `reln` | Full Content | — | — | — | — |
| `rem` | Full Content | — | — | — | — |
| `root` | Full Content | — | — | — | — |
| `scalarproduct` | Full Content | — | — | — | — |
| `sdev` | Full Content | — | — | — | — |
| `sec` | Full Content | — | — | — | — |
| `sech` | Full Content | — | — | — | — |
| `selector` | Full Content | — | — | — | — |
| `semantics` | Shared | `MMLSemantics` | Snapshot | Ordered contents; primary/annotation roles pending | — |
| `sep` | Full Content | — | — | — | — |
| `set` | Full Content | — | — | — | — |
| `setdiff` | Full Content | — | — | — | — |
| `share` | Full + Strict Content | `MMLcShare` | Snapshot | Reference resolution pending | — |
| `sin` | Full Content | — | — | — | — |
| `sinh` | Full Content | — | — | — | — |
| `subset` | Full Content | — | — | — | — |
| `sum` | Full Content | — | — | — | — |
| `tan` | Full Content | — | — | — | — |
| `tanh` | Full Content | — | — | — | — |
| `tendsto` | Full Content | — | — | — | — |
| `times` | Full Content | `MMLcNaryArith` | Snapshot | Empty operator | `Milestone2Tests` |
| `transpose` | Full Content | — | — | — | — |
| `true` | Full Content | — | — | — | — |
| `union` | Full Content | — | — | — | — |
| `uplimit` | Full Content | — | — | — | — |
| `variance` | Full Content | — | — | — | — |
| `vector` | Full Content | — | — | — | — |
| `vectorproduct` | Full Content | — | — | — | — |
| `xor` | Full Content | — | — | — | — |
