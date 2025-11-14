api for usv, human copy, ai dont touch

`void writeusv(T,int N=-1,alias TO=void)(T data,string file)`
`T readusv(T, int N=-1,alias TO=void)(string file)`

`bool roundtriptest(T,int N=-1,alias TO=void)(T data)`
---

`template isvoid(alias A)`
`template dim(T)`
`enum isnotstructure(A)`

---

dim, as usv is optionally upto 4d its important to discover the D-ness of user data types:

`int[]` 1d
`int[][]` 2d
`int[10][10]` 2d

`string[]` 1d (strings are a fundmental data type)

user structs dim should be +1 the lowest member dim EXCEPT if the last memeber is the largest

```d
struct myarray{
  int[] data;
}
```

as a wrapper can be "flattened" by 1 layer

```d
struct colorscheme{
  string name;
  color[16] colors;
}
```

name is meta data, but theres a fixed number of "cells" needed to parse it

Dim MUST handle user types

`Dim!T` `+1` MUST equal `Dim!(somedatastructure!T)`
`Dim!T` MUST equal `Dim!(nullable!T)` or any other metadata append datastructure 

---

`N=-1` optionally allow dim to be overloaded in case inference of user data types fails

detect -1 to infer dim of `T`

---

`alias TO=void`

conversion to and from strings should be done by defualt with `std.conv.to`, however its a piece of shit, so allow overloading it

---

round trip test should test a file io round trip, testing both, element by element, printing failures as warnings, and if the error exists in TO

verbosely print failures

---

isnotstructure i.e. not element but swapped white vs blacklist

roughly the api for a datastructure for our cause should be to be read with the range api, and can be appended to with ~=

if more details are nessery raise them to my attension