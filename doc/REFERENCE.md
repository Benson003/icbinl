<!-- 
Copyright (c) 2026 Onyedika Nwankwo Benson
All rights reserved.

This source code is licensed under the BSD 3-Clause License found in the
LICENSE file in the root directory of this source tree.
-->
# ICBINL Language Reference

## Keywords 


| Category | Keywords |
| --- | --- |
| *Declerations* |`const`,`var`,`pub`,`enum`,`union`,`struct`,`func`,`opaque`|
| *Control Flow* | `if`,`else`,`switch`,`for`,`while`,`defer`,`continue`,`break`,`unreachable`|
|*Metaprogramming*| `comptime`|
| *C ABI & Interop* | `extern`,`export`|
| *Memory & Layout* | `align`,`packed` |
| *Directives & Testing*|`linksection`,`addrspace`,`inline`,`noinline`,`test`,`volatile`,`allowzero`,`anytype`,`noalias`,`threadlocal`|



| Category | Operators | Description |
| --- | --- | --- |
| *Arithmetic* | `+`,`-`,`*`,`/` ,`%`| Standard Binary Arithmetic and unary negation |
| *Bitwise* | `&`,`^`, `~`, `\|`, `<<`,`>>` | Bitwise AND,XOR,NOT,OR,Left Shift  and Right Shift|
| *Logical* | `&&`,`\|\|`,`!` | Logical AND ,OR and  logical NOT|
|*Comparison*| `==`,`!=`,`<`,`<=`,`>`,`<=` | Equality and relational comparisons |
|*Assignment & Binding*| `=`,`-=`,`+=`,`*=`,`/=`,`&=`,`\|=`, `^=`, `<<=`,`>>=` | Assignment and compound updates|
| *Pointers & Slices*  | `*`,`[]u8`,`[*]T`, `rawptr` | Pointers,slices,Many Item Pointers and Raw Pointers |
| *Ranges & Varadics* | `..`,`...` | Ranges `0..2`,`0...3`and Varadics `...u8` |
| *Delimiters & Comments*| `//`, `.`,`.`,`{ }`,`( )`,`[ ]`,`\\` | Comments `//`, Multi Line Strings `\\`|




