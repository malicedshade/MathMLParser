# MathML 3 AST implementation plan

## Resume here

- **Current milestone** — 8. Build AST regression tests from the Mozilla and W3C suites.
- **Next action** — Run the `MathMLParser` scheme’s XCTest suite on macOS. Record native results for milestones 5a through 8, including the per-case corpus results.
- **Last verified** — The offline Full and Strict checks cover all 193 named elements, 65 local rule fixtures, 33 Mozilla fixtures covering 30 numbered formulas, and 52 reviewed W3C fixtures. A GNUstep XML probe reproduced the stored tree projections, and Clang and project wiring checks passed. Running the XCTest suite against Apple Foundation is pending.

Check off a task when its acceptance check passes. Before pausing, update this section with the next concrete action, the last check and result, and any blocker. Record the relevant commit or fixture beside the milestone when it is available.

## Preserve existing source comments

Treat existing source comments as documentation. Preserve their wording and keep them intact when changing the surrounding code. If a required change conflicts with an existing comment, add a separate comment beginning with `NOTE: ` beside it and explain the change there. Keep the original comment verbatim.

## Definition of done

`MML3Parser` builds an Objective-C AST rooted at `MMLMathNode` for standalone MathML 3 XML. The tree represents Presentation MathML, Full Content MathML, Strict Content MathML, and the combinations permitted by MathML 3. It preserves the element names and namespaces, explicit attributes, ordered children, significant text, references, and alternate branches. Named child roles such as numerator, denominator, and exponent are available alongside generic traversal.

Fidelity is measured after XML parsing. Equivalent entity spellings, namespace prefix choices, and attribute order can vary. The work covers building, traversing, and validating the AST. Document editing, text transliteration, visual layout, extraction from host HTML, evaluation of the mathematics, and conversion from Full to Strict Content are separate work.

Use Foundation and Cocoa APIs in the runtime library. Prefer `NSXMLParser` to build the AST directly from XML events. Keep `NSXMLDocument` DTD validation as a last resort for a specific compatibility need that the existing validation path cannot cover. A separate XML document tree would duplicate the AST's storage during parsing, so ordinary parsing and validation should use a single tree.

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
- [ ] Remove the mandatory DTD preflight from the basic parse path. Use XML well-formedness and the subset's structural checks here. Add offline grammar comparisons and named-entity handling in milestone 5a.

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
- [ ] Use the existing `mode:` parameter on `parse:mode:error:` to select the validation profile. `MMLParsingModeDefault` selects Full MathML 3, including Presentation, Content, and permitted mixed markup. `MMLParsingModeStrict` checks all MathML in the document against the Strict Content profile, including MathML alternatives added in milestone 6.
- [ ] Give Content nodes a common `validationRuleViolationForMode:` method. Keep shared profile and attribute rules on `MMLContentNode`. Each concrete node checks its own contents, including where its child elements can appear. Constructors and subtree replacement reuse the implemented local Full rules.
- [ ] Have `MML3Validator` walk the tree and call each Content node's validation method. Run it before returning the AST and make it reusable after subtree edits. Report the offending element and rule on failure.
- [ ] Preserve `id`, `xref`, and `share` references. Let `MML3Validator` check duplicate IDs, resolve same-document share targets, and detect cycles while retaining reference nodes in the AST.
- [ ] Run the same fixtures through `parse:mode:error:` in both modes and assert the expected result for each profile. Include a typed integer that passes both, a rational `cn` with `sep` that passes Full and fails Strict, and a child placement that fails both.

**Acceptance check** — Parse applications, bindings, qualifiers, constructor forms, a rational `cn`, a `cbytes` payload longer than eight bytes, and a local `share`. Verify the expected result for each fixture in both modes, including the offending element and rule for a Strict profile violation. Verify that a direct node check reports the same local rule as the tree walk, and that revalidating an edited tree catches a missing share target.

The `Milestone5Tests` cases exercise the Content inventory, run profile fixtures in both modes, and check local validation separately from reference validation. External references remain URIs in the AST. Parsing semantics and annotations belongs to milestone 6. Complete attribute grammar validation belongs to milestone 7.

## 5a. Establish offline grammar checks and named-entity handling

- [ ] Restore `NSXMLParser` as the XML frontend and remove the direct runtime libxml2 link. Use Foundation to check XML well-formedness and deliver namespace-aware element and text events. Construct nodes from those events with their local rules, then run `MML3Validator` on the completed AST with the caller's `mode:` for Full or Strict Content rules and whole-tree checks. `NSXMLParser` does not validate against a DTD or schema.
- [ ] Use the pinned [W3C Relax NG modules for MathML 3](https://www.w3.org/TR/MathML3/appendixa.html) as an independent, offline check in the test workflow. Run the Full and Strict schemas with a test-only tool and compare their results with the public parser's XCTest fixtures. Track disagreements in the coverage checklist and exercise whole-tree reference rules separately.
- [ ] Accept standalone XML without a DOCTYPE, including literal Unicode, numeric character references, and predefined XML entities. For a DOCTYPE that declares the supported W3C MathML 3 identifiers, resolve MathML named character references from pinned [W3C entity definitions](https://www.w3.org/TR/MathML3/chapter7.html) packaged with the library. Treat undeclared names as XML errors.
- [ ] Disable network and filesystem resolution of input-supplied external identifiers in both modes. Recognize only the explicitly supported MathML 3 declaration forms and map them to the bundled entity data. Reject other DOCTYPE forms, including caller-supplied internal subsets. Document the supported declarations and verify the behavior with the XML backend and resources a library consumer receives.
- [ ] Verify on macOS that `NSXMLParser` expands entity data from a trusted internal subset with external resolution disabled. Inspect the XML prolog in its source encoding, skipping comments and processing instructions, and substitute the pinned character declarations for an approved DOCTYPE. Preserve the ordinary no-DOCTYPE path and test that caller-supplied subsets are rejected. Use the bundled MathML 3 DTD for optional compatibility checks only if needed.

**Acceptance check** — Compare representative valid and invalid Full and Strict fixtures with the local schemas. Verify that literal U+2062, `&#x2062;`, and `&InvisibleTimes;` with a supported MathML 3 declaration produce the same token text. Verify that the named reference without its declaration fails and that unrecognized external declarations and internal subsets are rejected without opening files or making network requests. Check that entity-like text in comments and CDATA keeps its normal XML meaning.

`Milestone5aTests` exercises the public parser. The fixtures retain the results from the offline Relax NG comparison, and the [README](README.md#inspect-and-validate-the-mathml-3-tree) shows how to check an individual document with `xmllint`. See the [coverage notes](MATHML3_AST_COVERAGE.md#milestone-5a-grammar-comparison) for the documented schema differences. Native XCTest acceptance is pending.

## 6. Complete mixed and parallel markup

- [ ] Accept a self-contained Content expression in an allowed Presentation slot and enforce the restrictions on qualifiers and Presentation token children. Support Presentation inside Full Content through the permitted `ci`, `cn`, `csymbol`, and `semantics` cases.
- [ ] Finish `MMLSemantics`, `MMLAnnotation`, and `MMLAnnotationXML`. Expose the primary expression separately from ordered annotations. Keep annotation text, alternate MathML branches, foreign XML with its namespaces, and annotation metadata. Store `encoding` as a format label string and preserve `src` references.
- [ ] Apply Strict Content validation to the primary expression and to every MathML branch in `annotation-xml`. Reject Presentation markup and Full-only Content in those branches. Allow text annotations and foreign XML payloads where the common grammar permits them. Use Full mode to preserve a Strict primary expression paired with a Presentation or Full-only MathML alternate.

**Acceptance check** — Parse a Presentation row containing a Content application and a Content token with interleaved Presentation markup. Reject a standalone `bvar` in a Presentation row. Run the same `semantics` fixtures in both modes. Include a Presentation primary, a Strict primary with a Presentation alternate, a Strict primary with a Full-only Content alternate, and a Strict primary with Strict MathML, text, and foreign XML annotations. Verify that each branch remains accessible in Full and that Strict identifies the offending branch on rejection.

`Milestone6Tests` covers these cases, inherited and redeclared foreign namespaces, text and URL metadata, and annotation references. The [coverage checklist](MATHML3_AST_COVERAGE.md#milestone-6-mixed-and-parallel-markup) records the Chapter 5 cases that differ from the pinned schemas. Native XCTest acceptance is pending.

## 7. Verify full input coverage and update the public contract

- [ ] Reconcile the completed coverage checklist with the normative grammar. Review additional prose constraints where the grammar leaves them open.
- [ ] Run the offline Relax NG comparisons from milestone 5a across the coverage fixtures. Resolve parser and schema disagreements or record the reason, including deliberate input restrictions and checks that require the whole tree. Verify named-entity handling in a consumer build.
- [ ] Run the coverage fixtures through `parse:mode:error:`. Verify that generic traversal preserves structure and significant text and that named accessors agree with it. Exercise namespace handling, valid and invalid profile cases, and subtree replacement across both node families.
- [ ] Update the README and headers to describe the supported input and entity declarations, Full and Strict behavior for annotations, traversal, validation of caller-constructed trees, and errors. Document the verified scope and any remaining conformance gaps.

**Acceptance check** — The coverage checklist has a passing end-to-end check for each supported grammar case, with negative checks for the placement and profile rules. A fresh caller can build, parse, inspect, and validate mixed MathML 3 trees using the documented Objective-C API.

`Milestone7Tests` runs the element inventory in both modes and uses the existing XCTest consumer target to check the public static-library API, embedded entities, mixed traversal, direct child replacement, and validation of a caller-constructed root. The [coverage checklist](MATHML3_AST_COVERAGE.md#milestone-7-runtime-coverage-and-remaining-gaps) lists the remaining differences. Native acceptance is pending.

## 8. Build AST regression tests from the Mozilla and W3C suites

- [x] Pin the source version and inventory every numbered formula in [Mozilla’s MathML Torture Test](https://www-archive.mozilla.org/projects/mathml/) using the [available test page](https://fred-wang.github.io/MathFonts/mozilla_mathml_test/). Track each case by its upstream number so omissions and failures are visible.
- [x] Extract each archived formula as a standalone MathML XML fixture. Preserve the formula’s structure and record namespace, entity, and legacy markup adaptations. Include project-authored MathML for the two equations added in the later mirror.
- [ ] Run each fixture offline through `MML3Parser` in the `MathMLParserTests` XCTest target. Check expected node kinds, child order, significant text, and explicit attributes. Add case-specific assertions for structures such as nested fraction slots, prescripts, radical nesting, and table rows and cells.
- [x] Pin the [W3C MathML 3 test suite](https://www.w3.org/Math/testsuite/build/main/) and inventory applicable cases for Full and Strict Content, mixed markup, and annotations. Preserve upstream IDs, source links, and license notices. Record the import scope and fixture adaptations.
- [ ] Run applicable W3C fixtures offline in the same XCTest target. Assert AST structure and set explicit Full and Strict expectations for the same inputs using the milestone 5a grammar checks. Keep project fixtures for rules the upstream suites leave uncovered, including missing or cyclic `share` targets.
- [ ] Record passes and outstanding cases in the fixture inventory for both corpora.

**Acceptance check** — The inventory accounts for every numbered Mozilla formula and the reviewed W3C cases. The selected fixtures run through the public parser API in XCTest with AST and profile assertions as applicable. Every excluded case has a recorded reason.

The [corpus inventory](Tests/Resources/MathML3/Corpora/INVENTORY.md) records upstream IDs, adaptations, and Full and Strict expectations. `Milestone8Tests` checks each case through the public parser and separately exercises named child roles for Mozilla prescripts, continued fractions, nested radicals, and a determinant table. Offline Relax NG verification is complete. Native XCTest acceptance is pending.

## Optional follow-up for AST editing

If callers need to replace deeply nested nodes, consider an `NSIndexPath` helper over ordered `contents` that reuses direct child replacement and shares untouched subtrees. If that use case includes editing parallel branches, define how callers update their annotations and when they revalidate the resulting root.

The existing direct child replacement uses local Full rules. Callers who need to check a reconstructed tree can pass its `MMLMathNode` root and the desired mode to `MML3Validator` for profile and whole-tree reference checks.

## References

- [MathML 3 normative grammar and XML parsing](https://www.w3.org/TR/MathML3/appendixa.html)
- [Presentation MathML](https://www.w3.org/TR/MathML3/chapter3.html)
- [Content MathML](https://www.w3.org/TR/MathML3/chapter4.html)
- [Mixing and annotating MathML](https://www.w3.org/TR/MathML3/chapter5.html)
