project structure for usv, human copy, ai dont touch

---

syntaxtests/ should contain test files
tests/ for test
aithoughts/ for ai spam
etc/ extra compilable files

usv.d - single file lib for usv
runtests.sh - runs tests

---
dont use make a src folder, single file lib
dont use dub
---

tabs not spaces

---

dont use const, nogc or any other dont work keywords

---
NEVER dupicate code
all code should be runnable with `#!` unixism from the project root folder `./syntaxtest/foo.d` for `foo.d` syntax test
---
all ai code should have a fuzzy test to verfy it
fuzzy tests MUST run a random seed on each runi problems araise, THEN expand the test to optionally take a seed and report the seed on failure