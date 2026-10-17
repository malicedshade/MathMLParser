#  MathML Notes
As of writing (8/15/2022) W3C is working on a new standard for MathML. Apparently becuase MathML is technically comprised of 2 subsets, the Content and Presentation
subsets there were a few problems. Almost no browsers implemented the Content subset while the Presentation subset was implemented by browsers inconsistently.
It appears that in MathML4 draft the Presentation subset is being replaced by the "Core" subset which includes stricter rules and more browser friendly details and rules.
However the preferred subset for documents and data transmission remains Content MathML.

Since those are drafts, we will instead focus on the current recommendation which is MathML3.

Where ever possible, Coupvray should default to Content MathML when it comes to handling (mostly exports). Importing will be more of a challenge since MathML allows
both subsets to be used at the same time. However the Content subset is always the preferred.

# Supporting Older Versions
The library will be setup through some abstraction: there will be a main parser simply called MathMLParser, which has methods that specify the version of MathML someone wants to parse.
Each of those methods create the actual parser objects which each handle the versions. For instance, for MathML3, it creates an instance of MMLVersion3Parser.

# Combining Presentation and Content Markup
## Presentation Markup in Content Markup
1. within `cn` and `ci` elements
	Contiguous blocks of MathML characters in ci or cn elements are treated as if wrapped in mi or mn elements, as appropriate, and the resulting collection of presentation elements is rendered as if wrapped in an implicit mrow element.
2. within `csymbol` elements
	When the csymbol element contains character data and presentation markup, the same rendering rules that apply to the token elements ci and cn should be used.
3. within `semantics` elements
	One of the main purposes of the semantics element is to provide a mechanism for incorporating arbitrary MathML expressions into content markup in a semantically meaningful way. In particular, any valid presentation expression can be embedded in a content expression by placing it as the first child of a semantics element. The meaning of this wrapped expression should be indicated by one or more annotation elements also contained in the semantics element.
	
## Content Markup in Presentation Markup
The spec says that content markup can be in presentation markup as long as the resulting expression has unambiguous rendering.

In general, this constraint means that each embedded content expression must be well-formed, as a content expression, and must be able to stand alone outside the context of any containing content markup element. As a result, the following content elements may not appear as an immediate child of a presentation element: `annotation`, `annotation-xml`, `bvar`, `condition`, `degree`, `logbase`, `lowlimit`, `uplimit`.

In addition, within presentation markup, content markup may not appear within presentation token elements.

## Parallel Markup
Parallel Markup is just when you combine 2+ markup trees for the same math expression. 
It's purpose is to provide multiple languages for hard/software that needs them since they only support a subset of the trees.

This is the point of the `semantic` element. You encode the first tree normally in either presentation or content markup, and then to add the additional tree, embed the tree inside a `annotation-xml` element.

The following is an example for (a+b)(c+d):
```
<semantics>
  <mrow>
    <mrow><mo>(</mo><mi>a</mi> <mo>+</mo> <mi>b</mi><mo>)</mo></mrow>
    <mo>&#x2062;<!--INVISIBLE TIMES--></mo>
    <mrow><mo>(</mo><mi>c</mi> <mo>+</mo> <mi>d</mi><mo>)</mo></mrow>
  </mrow>
  <annotation-xml encoding="MathML-Content">
    <apply><and/>
      <apply><xor/><ci>a</ci> <ci>b</ci></apply>
      <apply><xor/><ci>c</ci> <ci>d</ci></apply>
    </apply>
  </annotation-xml>
</semantics>
```
This example uses presentation markup as the first child element (as the main tree) and then uses content markup as the second tree. You could just as easily switch their positions and it would still be legal.

For large trees you can cross-reference branches of `semantics` elements using the `id` and `xref` attributes.
I don't really want to support this at this time it's not really needed for our purpose.

# Parsing Link
https://www.w3.org/TR/MathML3/appendixa.html
