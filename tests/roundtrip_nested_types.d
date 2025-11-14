import usv;

import common;

// More complex nested structures (Wrapper is defined in common.d)
struct TripleNested(T) {
	Container!(Wrapper!(Container!T)) data;
}

void main() {
	import std.stdio;
	
	writeln("Testing roundtrip for nested user types:");
	
	// Create nested container with simple values
	auto simpleContainer = Container!(Wrapper!int)([
	Wrapper!int(10),
	Wrapper!int(20),
	Wrapper!int(30)
	]);
	
	// Test roundtrip of nested type
	bool simpleSuccess = roundtriptest(simpleContainer);
	writeln("Container!(Wrapper!int) roundtrip: ", simpleSuccess);
	
	// Create more complex nested structure with proper initialization
	Container!int inner1 = Container!int([1, 2, 3]);
	Container!int inner2 = Container!int([4, 5, 6]);
	auto complexContainer = Container!(Container!int)([inner1, inner2]);
	
	bool complexSuccess = roundtriptest(complexContainer);
	writeln("Container!(Container!int) roundtrip: ", complexSuccess);
	
	// Test with string types
	auto stringContainer = Container!(Wrapper!string)([
	Wrapper!string("hello"),
	Wrapper!string("world")
	]);
	
	bool stringSuccess = roundtriptest(stringContainer);
	writeln("Container!(Wrapper!string) roundtrip: ", stringSuccess);
	
	// Create the triple nested structure with proper initialization
	Container!int innerA = Container!int([100, 200]);
	Container!int innerB = Container!int([300, 400]);
	auto tripleNested = TripleNested!int(
	Container!(Wrapper!(Container!(int)))([
	Wrapper!(Container!int)(innerA),
	Wrapper!(Container!int)(innerB)
	])
	);
	
	bool tripleSuccess = roundtriptest(tripleNested);
	writeln("TripleNested!int roundtrip: ", tripleSuccess);
	
	writeln("Dim values for nested types:");
	writeln("dim!(Container!(Wrapper!int)): ", dim!(Container!(Wrapper!int)));
	writeln("dim!(Container!(Container!int)): ", dim!(Container!(Container!int)));
	writeln("dim!(TripleNested!int): ", dim!(TripleNested!int));
}