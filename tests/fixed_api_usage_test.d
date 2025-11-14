/**
	* Fixed version of api_usage_test.d with proper TO function that handles both directions
	*/
import usv;
import std.stdio;
import std.conv : to;
import std.format : format;
import std.string : split;

// Test struct for TO functionality  
struct Point {
	int x, y;
}

// Proper bidirectional TO function that works both ways
template converter(T) {
	static if (is(T == Point)) {
	string converter(string input) {
	// This is the deserialization path: string to Point
	// Expected format: "(x,y)"
	if (input.length < 5 || input[0] != '(' || input[$-1] != ')') {
	return Point(0, 0); // default value
	}
	
	auto inner = input[1..$-1]; // Remove parentheses
	auto parts = inner.split(",");
	
	if (parts.length != 2) {
	return Point(0, 0); // default value
	}
	
	return Point(to!int(parts[0].idup), to!int(parts[1].idup));
	}
	
	string converter(Point input) {
	// This is the serialization path: Point to string
	return format("(%d,%d)", input.x, input.y);
	}
	} else {
	// For other types, use std.conv.to in both directions where possible
	string converter(string input) {
	return to!T(input);
	}
	
	string converter(T input) {
	return to!string(input);
	}
	}
}

// A function that can handle both directions based on template specialization
string bidirectionalConverter(T)(T value) {
	// This is for serialization: T to string
	static if (is(T == Point)) {
	return format("(%d,%d)", value.x, value.y);
	} else {
	return to!string(value);
	}
}

// This is a function that can be used for deserialization: string to specific type
Point pointFromString(string s) {
	// Expected format: "(x,y)"
	if (s.length < 5 || s[0] != '(' || s[$-1] != ')') {
	return Point(0, 0); // default value
	}
	
	auto inner = s[1..$-1]; // Remove parentheses
	auto parts = inner.split(",");
	
	if (parts.length != 2) {
	return Point(0, 0); // default value
	}
	
	return Point(to!int(parts[0].idup), to!int(parts[1].idup));
}

// Proper implementation of a TO function that works both ways
auto properTO(T, U)(U value) {
	static if (is(T == string)) {
	// Serialization: convert U to string
	static if (is(U == Point)) {
	return format("(%d,%d)", value.x, value.y);
	} else {
	return to!string(value);
	}
	} else static if (is(U == string)) {
	// Deserialization: convert string to T
	static if (is(T == Point)) {
	return pointFromString(value);
	} else {
	return to!T(value);
	}
	} else {
	// Fallback for other conversions
	return to!T(value);
	}
}

void main() {
	writeln("Fixed API Usage Test:");
	
	// Test with basic types - should work with default TO (std.conv.to)
	int[] basicData = [1, 2, 3];
	writeln("Basic int array dim: ", dim!(int[]));
	
	bool basicResult = roundtriptest(basicData);
	writeln("Basic int array roundtrip: ", basicResult);
	
	// Test with user-defined type using custom bidirectional TO function
	Point[] userData = [Point(1, 2), Point(3, 4)];
	writeln("User type array dim: ", dim!(Point[]));
	
	// This should now work with proper bidirectional conversion function
	bool userResult = roundtriptest!(Point[], -1, properTO)(userData);
	writeln("User type array with proper bidirectional TO: ", userResult);
	
	// Test custom conversion function directly
	Point p = Point(5, 6);
	string converted = properTO!string(p);  // Serialization
	writeln("Custom conversion test (serialize): ", converted);
	
	Point parsed = properTO!(Point)(converted);  // Deserialization
	writeln("Custom conversion test (deserialize): (", parsed.x, ",", parsed.y, ")");
	writeln("Conversion roundtrip success: ", p.x == parsed.x && p.y == parsed.y);
}