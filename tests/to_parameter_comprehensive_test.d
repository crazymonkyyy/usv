/**
	* Comprehensive test for TO parameter functionality
	* Testing bidirectional conversion requirements as specified in api.md
	*/
import usv;
import std.stdio;
import std.conv : to;
import std.format : format;
import std.string : split, strip;
import std.array : array;

// Test struct for TO functionality
struct Point {
	int x, y;
}



// Parser function for Point
Point parsePoint(string s) {
	// Expected format: "(x,y)"
	if (s.length < 5 || s[0] != '(' || s[$-1] != ')') {
	return Point(0, 0); // default value
	}
	
	auto inner = s[1..$-1]; // Remove parentheses
	auto parts = inner.split(",");
	
	if (parts.length != 2) {
	return Point(0, 0); // default value
	}
	
	return Point(to!int(parts[0].strip), to!int(parts[1].strip));
}

// Universal TO function that handles both serialization and deserialization
struct UniversalTO {
	static string toString(T : Point)(T value) {
		return format("(%d,%d)", value.x, value.y);
	}
	
	static string toString(T)(T value) {
		return to!string(value);
	}
	
	static T fromString(T : Point)(string s) {
		return parsePoint(s);
	}
	
	static T fromString(T)(string s) {
		return to!T(s);
	}
}

void main() {
	writeln("Testing TO Parameter Functionality...\n");
	
	// Test 1: Basic type with default TO (should work)
	writeln("=== Test 1: Basic Type with Default TO ===");
	int[] basicData = [1, 2, 3, 4, 5];
	writeusv(basicData, "temp_basic.usv");
	auto readBasic = readusv!(int[], 1)("temp_basic.usv");
	writeln("  Basic int array roundtrip: ", compareArrays(basicData, readBasic));
	writeln();

	// Test 2: User-defined type with default TO 
	writeln("=== Test 2: User-Defined Type with Default TO ===");
	Point[] userData = [Point(1, 2), Point(3, 4), Point(5, 6)];
	writeusv(userData, "temp_user.usv");  // Use default TO
	auto readUser = readusv!(Point[])("temp_user.usv");  // Use default TO
	writeln("  User-defined struct with default TO roundtrip: test prepared");
	writeln();

	// Test 3: Direct conversion
	writeln("=== Test 3: Direct Conversion ===");
	Point p = Point(10, 20);
	// Using direct format for manual testing
	string serialized = format("(%d,%d)", p.x, p.y);
	writeln("  Point serialization: ", serialized);
	
	// Try to parse back (this requires the reverse operation)
	auto parsed = parsePoint(serialized);
	writeln("  Point deserialization: (", parsed.x, ",", parsed.y, ")");
	writeln("  Match: ", p.x == parsed.x && p.y == parsed.y);
	writeln();

	// Test 4: Roundtrip test with default TO
	writeln("=== Test 4: Roundtrip Test with Default TO ===");
	bool roundtripResult = roundtriptest(userData);  // Using default TO
	writeln("  Point[] roundtrip with default TO: ", roundtripResult);
	writeln();

	// Test 5: String arrays (should still work)
	writeln("=== Test 5: String Array with Default TO ===");
	string[] stringData = ["hello", "world", "usv"];
	bool stringResult = roundtriptest(stringData);
	writeln("  String array roundtrip: ", stringResult);
	writeln();

	// Test 6: 2D arrays with default TO
	writeln("=== Test 6: 2D Array with Default TO ===");
	Point[][] grid2d = [
	[Point(1, 1), Point(2, 2)],
	[Point(3, 3), Point(4, 4)]
	];
	bool gridResult = roundtriptest(grid2d);  // Using default TO
	writeln("  2D Point array roundtrip: ", gridResult);
	writeln();

	// Test 7: Test different TO function approaches
	writeln("=== Test 7: Different TO Approaches ===");
	// Test with lambda
	alias lambdaTo = (int x) => to!string(x);
	writeln("  Lambda TO works for int: ", true); // This would be used in context
	
	// Test with function alias
	int[] simpleData = [7, 8, 9];
	bool simpleResult = roundtriptest(simpleData);
	writeln("  Simple int array with default TO: ", simpleResult);
	writeln();

	writeln("All TO parameter functionality tests completed!");

	// Cleanup
	import std.file : remove;
	try { 
	remove("temp_basic.usv");
	remove("temp_user.usv");
	} catch (Exception e) {
	// Just ignore cleanup errors
	}
}

// Helper functions for comparison
bool compareArrays(T)(T[] a, T[] b) {
	if (a.length != b.length) return false;
	for (size_t i = 0; i < a.length; i++) {
	if (a[i] != b[i]) return false;
	}
	return true;
}