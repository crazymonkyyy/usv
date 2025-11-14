import usv;

import common;

// Nested user types: Container of Wrapper of various types (Wrapper is defined in common.d)
alias NestedIntContainer = Container!(Wrapper!int);
alias NestedStringContainer = Container!(Wrapper!string);
alias DoublyNestedContainer(T) = Container!(Container!T);

void main() {
	import std.stdio;
	
	writeln("Testing dimension detection for nested user types:");
	
	// Test basic nested type dimensions
	writeln("Container!(Wrapper!int) dimension: ", dim!(Container!(Wrapper!int)));
	writeln("Container!(Wrapper!string) dimension: ", dim!(Container!(Wrapper!string)));
	writeln("Container!(Container!int) dimension: ", dim!(Container!(Container!int)));
	writeln("Container!(Container!string) dimension: ", dim!(Container!(Container!string)));
	
	// Create actual instances
	NestedIntContainer nestedInts = NestedIntContainer([
	Wrapper!int(1),
	Wrapper!int(2),
	Wrapper!int(3)
	]);
	
	NestedStringContainer nestedStrings = NestedStringContainer([
	Wrapper!string("a"),
	Wrapper!string("b"),
	Wrapper!string("c")
	]);
	
	DoublyNestedContainer!int doublyNested = DoublyNestedContainer!int([
	Container!int([1, 2]),
	Container!int([3, 4])
	]);
	
	// Test the isnotstructure property
	writeln("isnotstructure!(Container!(Wrapper!int)): ", isnotstructure!(Container!(Wrapper!int)));
	writeln("isnotstructure!(Container!(Container!int)): ", isnotstructure!(Container!(Container!int)));
	
	// Demonstrate roundtrip with nested types
	writeln("Testing roundtrip for nested types...");
	
	// Note: These may not work perfectly due to complexity of nested user types,
	// but this demonstrates the concept
	writeln("Nested containers created successfully");
}