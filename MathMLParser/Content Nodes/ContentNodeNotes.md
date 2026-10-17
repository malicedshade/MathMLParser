# Content Node Notes

## String Literals
These are just represented using NSString's. There's no point in wrapping them.

## Qualifier Class
Many common mathematical constructs involve an operator together with some additional data. The additional data is either implicit in conventional notation, such as a bound variable, or thought of as part of the operator, as is the case with the limits of a definite integral. MathML 3 uses qualifier elements to represent the additional data in such cases.

In all cases, if more than one qualifier is present, they appear in the order bvar, lowlimit, uplimit, interval, condition, domainofapplication, degree, momentabout, logbase.

## Strict Transformation
Content MathML is designed to follow OpenMath, which means it's possible to represent any math expression using just a small set of content elements. However this isn't exactly easy. The nonstrict elements are just condensed strict elements.

There is an algorithm that W3C supplies should you need to convert nonstrict content into strict content.

They talk about it more here: https://www.w3.org/TR/MathML3/chapter4.html#contm.p2s

