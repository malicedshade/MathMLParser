# MathMLParser
I wrote this library becuase I couldn't find any that were written in 'pure' (it uses Foundation and should be comptabible with derivatives) Obj-c and had an acceptable license for my usecase. I also wanted practice writing a library.

This library exposes `MML2Parser`, `MML3Parser`, and `MML4Parser`. These are the main objects you'll be interacting with. The goal of this library is to take MathML and create a tree structure of it using classes instead of xml nodes. You must extend the xml nodes to return forms that you're after, or to meet your needs.

 The nodes are written in a functional style.

## Why not use NSXMLDocument?
That is meant for representing an xml document itself and editing the xml document by handling nodes. There is no specified handling per node or verification beyond simple DTD checking. Basically, I'd have to write another specialized 'parser' to go through and do what I want. That's also useless if you're trying to do interaction beyond the xml data (for example lets say you want some graphical representation rather than purely textual; NSXMLDocument can't do that). For that you need NSXMLParser.

I mean I'm not saying you couldn't but it doesn't seem like the right approach.

## How to use
Using the library is easy:

	1. Create a new instance of the parser for the version you need using `createWithOptions:atLocation:`.
	2. Read your MathML data into an instance of `NSData`.
	3. Call `parse:mode:error:`.
	4. If all goes well, the return value will be your tree stored in a `MMLMathNode` object. Otherwise you'll get nil as a return value, and an error if you supply a reference to an `NSError`. Before parsing, your MathML data will be verified to make sure it's well formed.
	5. Additional work is required beyond the tree. For my usecase, I needed text printed in a certain way but that's unique to me. I just left out any futher interaction becuase if you're using this you're going to have your way of handling things anyway. The way I'd probably do it is going through the node classes and adding functions that generate the stuff you need which allows you to call your method from the root node and have it cascade.

### MathML 3 XML and named characters

`MML3Parser` uses Foundation’s `NSXMLParser` to build its Objective-C tree from XML events. `MML3Validator` checks the resulting tree in Full or Strict mode. The named character data is built into the library and can be used offline without copying resources into the host app.

Standalone MathML 3 XML can use literal Unicode, numeric references, and the five predefined XML entities without a DOCTYPE. To use MathML named entities such as `&InvisibleTimes;`, declare the W3C MathML 3 DTD. Use `SYSTEM` with `http://www.w3.org/Math/DTD/mathml3/mathml3.dtd` or its HTTPS equivalent. You can also use `PUBLIC` with the exact public identifier `-//W3C//DTD MathML 3.0//EN` and one of those system identifiers. The declaration name must match the qualified `math` root name.

The parser recognizes those identifiers in both Full and Strict modes and resolves only the embedded character definitions. Other DOCTYPEs, internal subsets, and undeclared names produce XML errors. The parser never follows input-supplied DTD identifiers to files or network locations. [W3C character definitions and license](Tests/Resources/MathML3/SOURCES.md)

The prolog check recognizes UTF-8, UTF-16, UTF-32, ASCII, ISO-8859, and Windows-1250 through Windows-1258 declarations. The XML bytes retain their original encoding when passed to Foundation.

### Inspect and validate the MathML 3 tree

Link the `MathMLParser` static library and use its public Objective-C headers. Pass a standalone XML document with a `math` root in the MathML namespace to `parse:mode:error:`. Both default and prefixed namespaces are supported.

| Mode | Accepted markup |
| --- | --- |
| `MMLParsingModeDefault` | Presentation, Full Content, and permitted combinations of the two. |
| `MMLParsingModeStrict` | Strict Content throughout the document, including MathML alternatives inside `annotation-xml`. Text annotations and foreign XML payloads are supported in both modes. |

Every node exposes `localName`, `namespaceURI`, `explicitAttributes`, and ordered `contents`. The contents array holds strings and child nodes in source order. Use named accessors such as `MMLpFrac.num`, `MMLcApply.arguments`, and `MMLSemantics.primaryExpression` when you know the node type. A semantics node exposes its alternates through `annotations`. Read `MMLAnnotation.text` for a plain-text alternate or `MMLAnnotationXML.model` for XML. Foreign XML nodes expose their qualified names and namespace bindings. Format labels such as `MathML-Content` are strings. Annotation `src` and Content `share` references are kept as URLs and do not load remote content.

```objective-c
#import "MML3Parser.h"
#import "MML3Validator.h"
#import "MMLSemantics.h"

// Inspect a mixed tree returned by the parser.
MML3Parser *parser = [MML3Parser createWithOptions:0 atLocation:nil];
NSError *error = nil;
MMLMathNode *tree = [parser parse:xmlData mode:MMLParsingModeDefault error:&error];
MMLNode *expression = tree.expressions.firstObject;
if ([expression isKindOfClass:MMLSemantics.class]) {
    MMLSemantics *semantics = (MMLSemantics *)expression;
    NSLog(@"Primary element: %@, annotations: %lu",
          semantics.primaryExpression.localName, (unsigned long)semantics.annotations.count);
}

// Validate a root built or reconstructed by the caller in the required profile.
BOOL valid = [MML3Validator validateMathNode:callerConstructedTree
                                      mode:MMLParsingModeStrict error:&error];
```

`parse:mode:error:` returns `nil` on failure. Check `MMLParseErrorDomain` and the error code to distinguish malformed XML or rejected declarations, unexpected element placement or namespaces, unsupported tags, and MathML rule failures. MathML rule failures include `MMLParseErrorElementNameKey` and `MMLParseErrorRuleKey`. Use `MML3Validator` to check the profile, IDs, and same-document `share` targets on a caller-constructed tree.

The runtime covers the element inventory and the implemented AST rules. Relax NG is used for offline conformance tests. The [coverage checklist](MATHML3_AST_COVERAGE.md) records the known differences, including limits on attribute datatype checks and typed accessors for unit-bearing dimensions.

Run `python3 Tests/check-mathml3-grammar.py` with `xmllint` installed to check the shared element and rule fixtures offline. The macOS `MathMLParser` XCTest scheme exercises the same fixtures through the public static-library API. See the [implementation plan](MATHML3_AST_PLAN.md#test-workflow) for the test command.

The same command checks the Mozilla Torture Test and selected W3C corpus fixtures against both schemas. `Milestone8Tests` checks the resulting ASTs through the public parser. The [corpus inventory](Tests/Resources/MathML3/Corpora/INVENTORY.md) records case numbers, profiles, source versions, and adaptations.

## Why only versions 2 and 3?
No one uses version 1 at this point and its not even an XML specification anyway. Version 2 is practically in the grave but I imagine some books are old enough that they were never updated. Version 3 is what's currently recommended so that obvious. Version 4 is still in working draft, though that's looking to be the superior version when it releases.

If certain things seem "out of order" in the folders it's probably because this was written with MMLv3 in mind; v2 and v4 came later.
