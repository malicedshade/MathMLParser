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
| `maction` | Presentation | — | — | — | — |
| `maligngroup` | Presentation | — | — | — | — |
| `malignmark` | Presentation | — | — | — | — |
| `math` | Shared | `MMLMathNode` | XML strings retained | Expression sequence and document root | `Milestone2Tests` and `Milestone3Tests` |
| `matrix` | Full Content | — | — | — | — |
| `matrixrow` | Full Content | — | — | — | — |
| `max` | Full Content | — | — | — | — |
| `mean` | Full Content | — | — | — | — |
| `median` | Full Content | — | — | — | — |
| `menclose` | Presentation | — | — | — | — |
| `merror` | Presentation | — | — | — | — |
| `mfenced` | Presentation | — | — | — | — |
| `mfrac` | Presentation | `MMLpFrac` | XML strings retained | Two expression slots | `Milestone2Tests` and `Milestone3Tests` |
| `mglyph` | Presentation | — | — | — | — |
| `mi` | Presentation | `MMLpIdentifier` | XML strings retained | Text; glyph and alignment children pending | `Milestone3Tests` |
| `min` | Full Content | — | — | — | — |
| `minus` | Full Content | — | — | — | — |
| `mlabeledtr` | Presentation | — | — | — | — |
| `mlongdiv` | Presentation | — | — | — | — |
| `mmultiscripts` | Presentation | — | — | — | — |
| `mn` | Presentation | `MMLpNumber` | XML strings retained | Text; glyph and alignment children pending | `Milestone3Tests` |
| `mo` | Presentation | `MMLpOperator` | XML strings retained | Text; glyph and alignment children pending | `Milestone3Tests` |
| `mode` | Full Content | — | — | — | — |
| `moment` | Full Content | — | — | — | — |
| `momentabout` | Full Content | — | — | — | — |
| `mover` | Presentation | — | — | — | — |
| `mpadded` | Presentation | — | — | — | — |
| `mphantom` | Presentation | — | — | — | — |
| `mprescripts` | Presentation | — | — | — | — |
| `mroot` | Presentation | — | — | — | — |
| `mrow` | Presentation | `MMLpRow` | XML strings retained | Expression sequence | `Milestone2Tests` and `Milestone3Tests` |
| `ms` | Presentation | — | — | — | — |
| `mscarries` | Presentation | — | — | — | — |
| `mscarry` | Presentation | — | — | — | — |
| `msgroup` | Presentation | — | — | — | — |
| `msline` | Presentation | — | — | — | — |
| `mspace` | Presentation | — | — | — | — |
| `msqrt` | Presentation | — | — | — | — |
| `msrow` | Presentation | — | — | — | — |
| `mstack` | Presentation | — | — | — | — |
| `mstyle` | Presentation | — | — | — | — |
| `msub` | Presentation | — | — | — | — |
| `msubsup` | Presentation | — | — | — | — |
| `msup` | Presentation | `MMLpSup` | XML strings retained | Two expression slots | `Milestone3Tests` |
| `mtable` | Presentation | — | — | — | — |
| `mtd` | Presentation | — | — | — | — |
| `mtext` | Presentation | — | — | — | — |
| `mtr` | Presentation | — | — | — | — |
| `munder` | Presentation | — | — | — | — |
| `munderover` | Presentation | — | — | — | — |
| `naturalnumbers` | Full Content | — | — | — | — |
| `neq` | Full Content | — | — | — | — |
| `none` | Presentation | — | — | — | — |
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
