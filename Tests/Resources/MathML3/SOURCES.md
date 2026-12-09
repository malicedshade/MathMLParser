# MathML 3 test schemas and character definitions

The five `mathml3*.rng` files are from the W3C MathML 3 Recommendation schema archive. The archive files are dated April 8, 2014. On December 7, 2026, the files were copied with LF line endings and trailing whitespace removed. `strict-content.rng` is the local Strict Content entry point specified in MathML 3 Appendix A.2.6. The Xcode test bundle includes these schemas for offline comparison. [W3C schema archive](https://www.w3.org/Math/RelaxNG/mathml3-relaxng.zip) · [MathML 3 Appendix A](https://www.w3.org/TR/2014/REC-MathML3-20140410/appendixa.html)

Archive SHA-256 `1ea59a8d772702f88a6e7d3adf4f15128bb1ae184d4e93cd6846f3675ddc28a4`.

`MathMLParser/Version 3/MML3NamedEntities.inc` embeds the W3C `htmlmathml-f.ent` definitions referenced by the MathML 3 DTD. On December 8, 2026, the data was formatted as ASCII declarations for a library-supplied internal subset. The declarations preserve the XML replacement text and attribute whitespace behavior. Foundation supplies the five predefined XML entities. [W3C entity definitions](https://www.w3.org/2003/entities/2007/htmlmathml-f.ent)

Entity source SHA-256 `2386f81bddc8bc0afc2c76c4a181e255d10af100d952fddcba04c02e3d8e532b`.

The upstream materials are distributed under the [W3C Software Notice and License](W3C-LICENSE.txt).

`ElementFixtures.json` holds a contextual example for every named MathML element, with its expected AST class. `GrammarFixtures.plist` covers positive and negative rules. Both files record Full and Strict schema expectations and any different parser expectations. The XCTest target and `Tests/check-mathml3-grammar.py` read these same fixtures.

The [stage 8 corpus inventory](Corpora/INVENTORY.md) records the separate Mozilla and W3C sources, adaptations, profile expectations, and notices for the fixtures under `Corpora`.
