import usv;
import std.stdio;
import common;

// User-defined types for 2D (Person defined in common.d)

void main() {
	writeln("Testing 2D user types round trip:");
	
	// 2D with user-defined types
	Person[][] peopleGroups = [
	[
	Person("Alice", 30),
	Person("Bob", 25)
	],
	[
	Person("Charlie", 35),
	Person("Diana", 28)
	]
	];
	
	// Test dimension detection for user types
	writeln("2D Person array dimension: ", dim!(Person[][]));
	
	// Note: This might not work with default conversion since Person doesn't have default string conversion
	// but it's a test to see how the system handles user-defined types
}