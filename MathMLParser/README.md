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

## Why only versions 2 and 3?
No one uses version 1 at this point and its not even an XML specification anyway. Version 2 is practically in the grave but I imagine some books are old enough that they were never updated. Version 3 is what's currently recommended so that obvious. Version 4 is still in working draft, though that's looking to be the superior version when it releases.

If certain things seem "out of order" in the folders it's probably because this was written with MMLv3 in mind; v2 and v4 came later.

## Licensing
Stuff that ***is not*** written by me is subject to the original licensing.

Stuff that ***is*** written by me is subject to the 3-clause BSD License:
Copyright 2024 Alice Roldán

Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:

	1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.
	2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.
	3. Neither the name of the copyright holder nor the names of its contributors may be used to endorse or promote products derived from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
