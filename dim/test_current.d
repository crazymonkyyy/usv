// Test current dim implementation
import usv;
import std.stdio;

// Basic types for verification
static assert(dim!(int) == 0);
static assert(dim!(string) == 0);  // strings are fundamental as per api.md

// Array types
static assert(dim!(int[]) == 1);
static assert(dim!(int[][]) == 2);
static assert(dim!(int[10]) == 1);
static assert(dim!(int[10][5]) == 2);

import common;

// User-defined structs from api.md (defined in common.d)

import common;

// Test range-like types (SimpleRange defined in common.d)

import common;

// Appending container (defined in common.d)

import common;

void main() {
	writeln("Current dim implementation results:");
	
	// Basic types
	writeln("int: ", dim!(int));
	writeln("string: ", dim!(string));
	
	// Array types
	writeln("int[]: ", dim!(int[]));
	writeln("int[][]: ", dim!(int[][]));
	writeln("int[10]: ", dim!(int[10]));
	writeln("int[10][5]: ", dim!(int[10][5]));
	
	// User structs from api.md
	writeln("myarray (struct with int[] data): ", dim!(myarray));
	writeln("colorscheme (struct with string name and int[16] colors): ", dim!(colorscheme));
	
	// Test our custom structures
	writeln("SimpleRange!int: ", dim!(SimpleRange!int));
	writeln("SimpleAppendable!int: ", dim!(SimpleAppendable!int));
	writeln("ContainerRange!int: ", dim!(ContainerRange!int));
}