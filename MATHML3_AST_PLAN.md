# MathML 3 AST implementation plan

## Resume here

- **Current milestone** — 5. Complete Full and Strict Content MathML.
- **Next action** — On macOS, run the `MathMLParser` scheme’s XCTest suite. Record the results before starting milestone 6.
- **Last verified** — Milestones 1 through 5 have source changes in place. Content nodes expose local validation through one method, and the tree validator calls it while walking the AST. Linux Clang syntax and Xcode project wiring checks passed. The registries and fixtures cover 40 Presentation tags and 149 Content tags. Running XCTest on macOS is pending.
- **Open decisions** — Which valid MathML documents to use as fixtures and how to package schema and entity resources for offline use.

Check off a task when its acceptance check passes. Before pausing, update this section with the next concrete action, the last check and result, and any blocker. Record the relevant commit or fixture beside the milestone when it is available.

## Preserve existing source comments

Treat existing source comments as documentation. Preserve their wording and keep them intact when changing the surrounding code. If a required change conflicts with an existing comment, add a separate comment beginning with `NOTE: ` beside it and explain the change there. Keep the original comment verbatim.

## Definition of done

`MML3Parser` returns an editable Objective-C tree rooted at `MMLMathNode` for standalone MathML 3 XML. The tree represents Presentation MathML, Full Content MathML, Strict Content MathML, and the combinations permitted by MathML 3. It preserves the element names and namespaces, explicit attributes, ordered children, significant text, references, and alternate branches. Named child roles such as numerator, denominator, and exponent are available alongside generic traversal.

Fidelity is measured after XML parsing. Equivalent entity spellings, namespace prefix choices, and attribute order can vary. The work ends at the AST and its validation and editing APIs. Text transliteration, visual layout, extraction from host HTML, evaluation of the mathematics, and conversion from Full to Strict Content are separate work.

## Test workflow

Use Objective-C XCTest cases in the `MathMLParserTests` target for runtime checks and regressions at every milestone. Keep fixture coverage for the public parser API, including both validation modes when they are available. Run the suite from the repository root on macOS with:

```bash
xcodebuild test -project MathMLParser.xcodeproj -scheme MathMLParser -destination 'platform=macOS'
```

## 1. Establish the build and parser baseline

- [ ] Build the existing Xcode static library and link the XCTest target against the library using its public headers. Record the commands and results. Resolve build or link issues exposed by that check, including how shared constants are declared and defined.
- [ ] Keep `MMLNode` abstract and mark its public `init` and `new` unavailable. Declare a designated initializer in a library-only header to initialize shared node state. Have concrete subclasses call it from their designated initializers. Start with `MMLMathNode`, the concrete class for the `<math>` root, whose current `[super init]` reaches the unconditional exception in `MMLNode`.
- [ ] Make the parser's optional `NSError **` safe to omit and avoid inserting absent attributes into dictionary literals. Establish error categories for malformed XML, invalid MathML, and markup outside the implemented subset during development.

**Acceptance check** — XCTest links against the library and constructs an `MMLMathNode` through its public initializer. Direct calls to `MMLNode`'s `init` and `new` produce a compile-time diagnostic. The parser reports an input error with or without an error pointer.

The compile-time check below is expected to report both `init` and `new` as unavailable. The runtime behavior is covered by `Milestone1Tests`.

```bash
xcrun --sdk macosx clang -fobjc-arc -fsyntax-only -I "MathMLParser/Common Nodes" -x objective-c - <<'EOF'
#import "MMLNode.h"
void CheckUnavailableInitializers(void)
{
    (void)[[MMLNode alloc] init];
    (void)[MMLNode new];
}
EOF
```

## 2. Define the shared tree and construction model

- [ ] Keep `MMLPresentationNode`, `MMLContentNode`, and the shared classes. Give each node its qualified element identity, explicit attributes, and a common ordered contents API that distinguishes text from elements. Preserve absent attributes so their defaults can be determined in context.
- [ ] Use one common construction path for shared state. Use named properties for structural roles and focused validation where it adds value. Reuse enum-backed classes for families of empty Content elements and retain the exact source tag.
- [ ] Use immutable nodes with subtree replacement through validated constructors. Make named accessors and generic traversal read from the same stored contents.
- [ ] Give expression slots a common node type wherever the grammar permits Presentation, Content, or shared expressions. Keep placement constraints in the parent constructor or grammar validator.
- [x] Start the [coverage checklist](MATHML3_AST_COVERAGE.md) using the normative MathML 3 Relax NG grammar as the reference. Track each element's name, constructed representation, attribute preservation, child rules, applicable profile, and fixture. Fill it in as each group is implemented.

**Acceptance check** — A manually constructed fraction exposes the same two child objects through its named accessors and generic traversal. Replacing the numerator preserves the denominator and leaves the original tree available.

Run `Milestone2Tests` in the shared XCTest suite.

## 3. Return a real tree for a small Presentation subset

- [ ] Replace the synchronized parser stacks with one frame per open element. Collect ordered text and children, coalesce adjacent character callbacks, construct each node on close, and attach it to its parent. Return the root only after a successful parse.
- [ ] Dispatch by namespace URI and local name. Handle both default and prefixed MathML namespaces. Preserve significant token text, Unicode and invisible operators, and CDATA text. Apply whitespace rules according to element context.
- [ ] Connect constructors for `math`, `mrow`, `mi`, `mn`, `mo`, `mfrac`, and `msup`. Validate child counts and check that the document root is `math`.
- [ ] Remove the mandatory DTD preflight from the basic parse path. Use XML well-formedness and the subset's structural checks here, then complete the validation and entity policy in milestone 7.

**Acceptance check** — Parse the stacked fraction for `(x² + 1)/3`. Verify both fraction slots, the superscript slot, and traversal order. Replace the exponent and traverse the resulting tree. Check malformed XML, a fraction with a missing denominator, and a successful parse after a failure on the same parser instance.

The `Milestone3Tests` XCTest cases also cover default and prefixed namespaces, Unicode and invisible operators, CDATA, whitespace, raw attribute preservation, and error categories. Strict Content validation remains scheduled for milestone 5.

## 4. Complete Presentation MathML

- [ ] Populate the remaining Presentation nodes, whose implementation bodies were empty at the source audit. Work through tokens and glyphs, grouping and layout elements, scripts and limits, tables and alignment, elementary math, and actions.
- [ ] Exercise structures where child roles or order matter: implied rows, fenced expressions and their separators, multiscript pairs with `mprescripts` and `none`, labeled table rows, and long division and carry rows.
- [ ] Fix the XML tag constants for `mscarries` and `msline`, currently spelled `mcarries` and `mline`.
- [ ] Preserve explicit attributes and handle defaults or inherited values where a caller needs them to interpret notation. Include cases such as `mathvariant`, fence separators, and operator form. Keep source attributes available even when there is no specialized accessor.

**Acceptance check** — Parse a fixture for every Presentation element and assert the relevant child roles, explicit attributes, or token data. Check invalid child counts, script pairing, and misplaced structural markers.

The `Milestone4Tests` cases cover all 40 Presentation tags, contextual mathvariant and operator form, and invalid shapes. Unit-bearing lengths remain available as explicit XML strings. The AST exposes notation and structural defaults for transcription. Operator-dictionary layout defaults and complete attribute grammar validation are outside the checks in this milestone.

## 5. Complete Full and Strict Content MathML

- [ ] Finish the Content core: `apply`, `bind`, `bvar`, `ci`, `cn`, `csymbol`, `cs`, `cbytes`, `cerror`, and `share`. Expose distinct roles for the operator, arguments, bound variables, qualifiers, and body where applicable.
- [ ] Replace the first-item-only storage in `MMLcNumber`, `MMLcIdentifier`, and `MMLcSymbol` with ordered contents. Represent `sep` at its source position so rational, scientific, and complex forms retain every component. Store `cbytes` as Base64 text with a byte-data view or as byte data with the original text retained.
- [ ] Wire the remaining operators, constants, constructors, binders, and qualifiers to their existing classes or shared representations. Add the missing `naturalnumbers` mapping and audit the tag inventory against the normative grammar.
- [ ] Use the existing `mode:` parameter on `parse:mode:error:` to select the validation profile. `MMLParsingModeDefault` selects Full MathML 3, including Presentation, Content, and permitted mixed markup. `MMLParsingModeStrict` selects the Strict Content profile.
- [ ] Give Content nodes a common `validationRuleViolationForMode:` method. Keep shared profile and attribute rules on `MMLContentNode`. Each concrete node checks its own contents, including where its child elements can appear. Constructors and subtree replacement reuse these local rules.
- [ ] Have `MML3Validator` walk the tree and call each Content node's validation method. Run it before returning the AST and make it reusable after subtree edits. Report the offending element and rule on failure.
- [ ] Preserve `id`, `xref`, and `share` references. Let `MML3Validator` check duplicate IDs, resolve same-document share targets, and detect cycles while retaining reference nodes in the AST.
- [ ] Run the same fixtures through `parse:mode:error:` in both modes and assert the expected result for each profile. Include a typed integer that passes both, a rational `cn` with `sep` that passes Full and fails Strict, and a child placement that fails both.

**Acceptance check** — Parse applications, bindings, qualifiers, constructor forms, a rational `cn`, a `cbytes` payload longer than eight bytes, and a local `share`. Verify the expected result for each fixture in both modes, including the offending element and rule for a Strict profile violation. Verify that a direct node check reports the same local rule as the tree walk, and that revalidating an edited tree catches a missing share target.

The `Milestone5Tests` cases exercise the Content inventory, run profile fixtures in both modes, and check local validation separately from reference validation. External references remain URIs in the AST. Parsing semantics and annotations belongs to milestone 6. Complete attribute grammar validation belongs to milestone 7.

## 6. Complete mixed and parallel markup

- [ ] Accept a self-contained Content expression in an allowed Presentation slot and enforce the restrictions on qualifiers and Presentation token children. Support Presentation inside Full Content through the permitted `ci`, `cn`, `csymbol`, and `semantics` cases.
- [ ] Finish `MMLSemantics`, `MMLAnnotation`, and `MMLAnnotationXML`. Expose the primary expression separately from ordered annotations. Keep annotation text, alternate MathML branches, foreign XML with its namespaces, and annotation metadata. Store `encoding` as a format label string and preserve `src` references.
- [ ] Define the editing behavior for parallel branches. Preserve alternatives when editing unrelated parts of the tree, and give callers an explicit way to update or remove an annotation when changing its primary expression.

**Acceptance check** — Parse a Presentation row containing a Content application, a Content token with interleaved Presentation markup, and `semantics` fixtures with either family as the primary expression. Verify separate access to alternate MathML, plain text, and foreign XML annotations. Reject a standalone `bvar` in a Presentation row.

## 7. Verify full input coverage and update the public contract

- [ ] Reconcile the completed coverage checklist with the normative grammar. Review additional prose constraints where the grammar leaves them open.
- [ ] Choose how to check input against that grammar and where to enforce additional structural rules. Define document and named-entity handling, including ordinary XML without a DOCTYPE and offline resolution for supported named entities. Test with the actual resources shipped to a library consumer.
- [ ] Run the coverage fixtures through `parse:mode:error:`. Verify that generic traversal preserves structure and significant text and that named accessors agree with it. Exercise namespace handling, valid and invalid profile cases, and subtree replacement across both node families.
- [ ] Update the README and headers to describe the supported input, Full and Strict behavior, traversal and editing, and errors. Document the verified scope and any remaining conformance gaps.

**Acceptance check** — The coverage checklist has a passing end-to-end check for each supported grammar case, with negative checks for the placement and profile rules. A fresh caller can build, parse, inspect, and edit a mixed MathML 3 expression using the documented Objective-C API.

## 8. Adapt Mozilla’s MathML Torture Test into AST regression tests

- [ ] Pin the source version and inventory every numbered formula in [Mozilla’s MathML Torture Test](https://www-archive.mozilla.org/projects/mathml/) using the [available test page](https://fred-wang.github.io/MathFonts/mozilla_mathml_test/). Track each case by its upstream number so omissions and failures are visible.
- [ ] Extract each formula as a standalone MathML XML fixture. Preserve the formula's structure and record any changes needed to carry it out of the demo page, such as adding the MathML namespace or resolving named entities.
- [ ] Run each fixture offline through `MML3Parser` in the `MathMLParserTests` XCTest target. Check expected node kinds, child order, significant text, and explicit attributes. Add case-specific assertions for structures such as nested fraction slots, prescripts, radical nesting, and table rows and cells.
- [ ] Record passes and outstanding cases in the fixture inventory. Keep the Full and Strict Content and mixed-markup checks from milestone 7 as part of the same regression run.

**Acceptance check** — Every numbered formula is accounted for and every applicable MathML 3 case passes its AST assertions through the public parser API. Any excluded case has a recorded reason.

## References

- [MathML 3 normative grammar and XML parsing](https://www.w3.org/TR/MathML3/appendixa.html)
- [Presentation MathML](https://www.w3.org/TR/MathML3/chapter3.html)
- [Content MathML](https://www.w3.org/TR/MathML3/chapter4.html)
- [Mixing and annotating MathML](https://www.w3.org/TR/MathML3/chapter5.html)
