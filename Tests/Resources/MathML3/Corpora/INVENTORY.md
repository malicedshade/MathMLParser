# Stage 8 corpus inventory

Each profile column is ordered **Full / Strict**. The offline check verified the schema outcomes below. The parser column gives the XCTest expectation, including intended failures. Native macOS XCTest results are pending for both corpora.

The fixture files preserve each case's XML and an expected AST with element names, namespaces, child order, significant text, and explicit attributes. The AST omits indentation in element-only MathML and applies MathML token whitespace normalization to Presentation tokens. The suite verifies ASTs. Browser rendering and screenshots are outside its scope.

## Mozilla MathML Torture Test

The [Mozilla archive source](https://www-archive.mozilla.org/projects/mathml/demo/texvsmml.xhtml) contains formulas 1–28. Formula 28 contains two MathML expressions. The [pinned MathFonts mirror](https://github.com/fred-wang/MathFonts/blob/2d61e1765410d7465810fbbcb09d1f317d877069/mozilla_mathml_test/index.html) adds formulas 29 and 30. The fixtures include all 30 numbered formulas, both versions of 28, and negative fixtures for the original markup of 19 and 22.

For formulas 1–28, the import extracted each MathML root, expanded the namespace abbreviation and named character references, and normalized line endings. Two legacy examples required wrappers for literal text or operators. The originals remain in the suite as rejection cases. The two additional mirror equations have project-authored MathML encodings. The named-role tests check prescripts, continued-fraction denominators, nested radicals, and determinant table cells.

The Mozilla fixture file carries the original University of Queensland copyright and contributor notice. The archived examples are covered by the [Mozilla Public License 1.1](MPL-1.1.txt). The fixture metadata records hashes for the archive and mirror.

| Case | Schema expectation | Parser expectation | Adaptation or assessment |
| --- | --- | --- | --- |
| 01 | accept / reject | accept / reject | Original MathML markup |
| 02 | accept / reject | accept / reject | Original MathML markup |
| 03 | accept / reject | accept / reject | Original MathML markup |
| 04 | accept / reject | accept / reject | Original MathML markup |
| 05 | accept / reject | accept / reject | Original MathML markup |
| 06 | accept / reject | accept / reject | Original MathML markup |
| 07 | accept / reject | accept / reject | Original MathML markup |
| 08 | accept / reject | accept / reject | Original MathML markup |
| 09 | accept / reject | accept / reject | Original MathML markup |
| 10 | accept / reject | accept / reject | Original MathML markup |
| 11 | accept / reject | accept / reject | Original MathML markup |
| 12 | accept / reject | accept / reject | Original MathML markup |
| 13 | accept / reject | accept / reject | Original MathML markup |
| 14 | accept / reject | accept / reject | Original MathML markup |
| 15 | accept / reject | accept / reject | Original MathML markup |
| 16 | accept / reject | accept / reject | Original MathML markup |
| 17 | accept / reject | accept / reject | Original MathML markup |
| 18 | accept / reject | accept / reject | Original MathML markup |
| 19 | accept / reject | accept / reject | Wrapped the literal label in mtext inside mrow. |
| 19-original | reject / reject | reject / reject | Historical negative case. Character data appears directly in an element-only container. |
| 20 | accept / reject | accept / reject | Original MathML markup |
| 21 | accept / reject | accept / reject | Original MathML markup |
| 22 | accept / reject | accept / reject | Wrapped two literal parenthesis operators in mo inside mphantom. |
| 22-original | reject / reject | reject / reject | Historical negative case. Character data appears directly in an element-only container. |
| 23 | accept / reject | accept / reject | Original MathML markup |
| 24 | accept / reject | accept / reject | Original MathML markup |
| 25 | accept / reject | accept / reject | Original MathML markup |
| 26 | accept / reject | accept / reject | Original MathML markup |
| 27 | accept / reject | accept / reject | Original MathML markup |
| 28a | accept / reject | accept / reject | Original MathML markup |
| 28b | accept / reject | accept / reject | Original MathML markup |
| 29 | accept / reject | accept / reject | Project-authored markup for the mirror's additional equation. |
| 30 | accept / reject | accept / reject | Project-authored markup for the mirror's additional equation. |

## W3C MathML 3 full test suite

The [March 18, 2014 generated index](https://www.w3.org/Math/testsuite/build/main/toc-full.xhtml) contains 1,675 pages. This milestone reviews all 52 pages in the selected groups below. The fixture IDs retain their directory qualification so the Content and Strict Content variants of the same test stay identifiable. The manifest records the index hash, each source page hash, and the source author when available.

| Selected group | Pages |
| --- | ---: |
| Content and Strict Content `BasicContentElements/apply`, `lambda`, `piecewise`, and `share` | 20 |
| Content and Strict Content `TokenElements`, `Error`, and `SemanticMappingElements` | 28 |
| Presentation `CSS/semantics` | 4 |

The other 1,623 pages are outside this reviewed subset. Most Presentation, character, and torture pages focus on rendering or repeat structures exercised by the Mozilla corpus. General, error-handling, topic, and other Content groups were left for later expansion. The selected CSS cases contribute annotated MathML structures. Their layout assertions and browser harness remain outside the XCTest comparison.

Each fixture contains the MathML root from the linked generated XHTML page. The Strict Content directory is a source label. Several of its generated cases still contain untyped numbers or Presentation alternatives, so the expectations follow the pinned grammar and application profile. The Full `cn2` case also contains fractional text in a node declared as an integer. The runtime rejects that value, and the fixture records the difference from the Full schema.

Copyright © 2008–2010 W3C® (MIT, ERCIM, Keio). This software or document includes material copied from or derived from [MathML 3 full testsuite](https://www.w3.org/Math/testsuite/build/main/). See the [W3C Document License](W3C-DOCUMENT-LICENSE.txt).

| Case | Schema expectation | Parser expectation | Adaptation or assessment |
| --- | --- | --- | --- |
| [Presentation/CSS/semantics/semantics-01](https://www.w3.org/Math/testsuite/build/main/Presentation/CSS/semantics/semantics-01-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Presentation/CSS/semantics/semantics-02](https://www.w3.org/Math/testsuite/build/main/Presentation/CSS/semantics/semantics-02-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Presentation/CSS/semantics/semantics-03](https://www.w3.org/Math/testsuite/build/main/Presentation/CSS/semantics/semantics-03-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Presentation/CSS/semantics/semantics-04](https://www.w3.org/Math/testsuite/build/main/Presentation/CSS/semantics/semantics-04-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/apply/rec-apply1](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/apply/rec-apply1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/apply/rec-apply2](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/apply/rec-apply2-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/apply/rec-apply3](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/apply/rec-apply3-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/apply/rec-apply4](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/apply/rec-apply4-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/lambda/rec-lambda1](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/lambda/rec-lambda1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/lambda/rec-lambda2](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/lambda/rec-lambda2-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/lambda/rec-lambda3](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/lambda/rec-lambda3-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/piecewise/rec-piecewise1](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/piecewise/rec-piecewise1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/piecewise/rec-piecewise2](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/piecewise/rec-piecewise2-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/BasicContentElements/share/rec3-share-1](https://www.w3.org/Math/testsuite/build/main/Content/BasicContentElements/share/rec3-share-1-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [Content/Error/rec-cerror1](https://www.w3.org/Math/testsuite/build/main/Content/Error/rec-cerror1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/SemanticMappingElements/annotation/rec-annotation1](https://www.w3.org/Math/testsuite/build/main/Content/SemanticMappingElements/annotation/rec-annotation1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/SemanticMappingElements/semantics/rec-semantics1](https://www.w3.org/Math/testsuite/build/main/Content/SemanticMappingElements/semantics/rec-semantics1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/cbytes/cbytes1](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/cbytes/cbytes1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/ci/ci4](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/ci/ci4-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/ci/rec-ci1](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/ci/rec-ci1-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [Content/TokenElements/ci/rec-ci2](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/ci/rec-ci2-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [Content/TokenElements/ci/rec-ci3](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/ci/rec-ci3-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/cn/cn2](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/cn/cn2-full.xhtml) | accept / reject | reject / reject | The Full schema accepts this case. The AST rejects the fractional text in its integer cn. |
| [Content/TokenElements/cn/rec-cn1](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/cn/rec-cn1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/cs/rec-cs1](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/cs/rec-cs1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/csymbol/rec-csymbol1](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/csymbol/rec-csymbol1-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/csymbol/rec-csymbol2](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/csymbol/rec-csymbol2-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [Content/TokenElements/csymbol/rec-csymbol3](https://www.w3.org/Math/testsuite/build/main/Content/TokenElements/csymbol/rec-csymbol3-full.xhtml) | accept / reject | accept / reject | MathML extracted from the test page |
| [StrictContent/BasicContentElements/apply/rec-apply1](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/apply/rec-apply1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/apply/rec-apply2](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/apply/rec-apply2-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/apply/rec-apply3](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/apply/rec-apply3-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/BasicContentElements/apply/rec-apply4](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/apply/rec-apply4-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/BasicContentElements/lambda/rec-lambda1](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/lambda/rec-lambda1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/lambda/rec-lambda2](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/lambda/rec-lambda2-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/BasicContentElements/lambda/rec-lambda3](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/lambda/rec-lambda3-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/piecewise/rec-piecewise1](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/piecewise/rec-piecewise1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/piecewise/rec-piecewise2](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/piecewise/rec-piecewise2-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/BasicContentElements/share/rec3-share-1](https://www.w3.org/Math/testsuite/build/main/StrictContent/BasicContentElements/share/rec3-share-1-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/Error/rec-cerror1](https://www.w3.org/Math/testsuite/build/main/StrictContent/Error/rec-cerror1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/SemanticMappingElements/annotation/rec-annotation1](https://www.w3.org/Math/testsuite/build/main/StrictContent/SemanticMappingElements/annotation/rec-annotation1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/SemanticMappingElements/semantics/rec-semantics1](https://www.w3.org/Math/testsuite/build/main/StrictContent/SemanticMappingElements/semantics/rec-semantics1-full.xhtml) | accept / reject | accept / reject | Presentation alternate and untyped cn. |
| [StrictContent/TokenElements/cbytes/cbytes1](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/cbytes/cbytes1-full.xhtml) | accept / reject | accept / reject | Presentation alternate. |
| [StrictContent/TokenElements/ci/ci4](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/ci/ci4-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/TokenElements/ci/rec-ci1](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/ci/rec-ci1-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/TokenElements/ci/rec-ci2](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/ci/rec-ci2-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/TokenElements/ci/rec-ci3](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/ci/rec-ci3-full.xhtml) | accept / reject | accept / reject | Presentation alternate. |
| [StrictContent/TokenElements/cn/cn2](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/cn/cn2-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/TokenElements/cn/rec-cn1](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/cn/rec-cn1-full.xhtml) | accept / reject | accept / reject | Untyped cn. |
| [StrictContent/TokenElements/cs/rec-cs1](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/cs/rec-cs1-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/TokenElements/csymbol/rec-csymbol1](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/csymbol/rec-csymbol1-full.xhtml) | accept / reject | accept / reject | Missing cd and Presentation alternate. |
| [StrictContent/TokenElements/csymbol/rec-csymbol2](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/csymbol/rec-csymbol2-full.xhtml) | accept / accept | accept / accept | MathML extracted from the test page |
| [StrictContent/TokenElements/csymbol/rec-csymbol3](https://www.w3.org/Math/testsuite/build/main/StrictContent/TokenElements/csymbol/rec-csymbol3-full.xhtml) | accept / reject | accept / reject | Missing cd and Full-only definitionURL and encoding. |
