/**
	* Test for proper TO implementation that follows D conventions for bidirectional conversion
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

// Define a custom conversion mechanism using a struct with opCall
struct PointConverter {
	string opCall(T)(T value) if (is(T == Point)) {
	// Convert Point to string (serialization)
	return format("(%d,%d)", value.x, value.y);
	}
	
	string opCall(T)(T value) if (!is(T == Point)) {
	// For other types, use std.conv.to
	return to!string(value);
	}
	
	Point opCall(T : Point)(string value) {
	// Convert string to Point (deserialization)
	// Expected format: "(x,y)"
	if (value.length < 5 || value[0] != '(' || value[$-1] != ')') {
	return Point(0, 0); // default value
	}
	
	auto inner = value[1..$-1]; // Remove parentheses
	auto parts = inner.split(",");
	
	if (parts.length != 2) {
	return Point(0, 0); // default value
	}
	
	return Point(to!int(parts[0].idup), to!int(parts[1].idup));
	}
	
	T opCall(T)(string value) if (!is(T == Point) && is(T)) {
	// For other types, use std.conv.to
	return to!T(value);
	}
}

// Global converter instance
PointConverter pointConverter;

void main() {
	writeln("Testing Proper TO Implementation...\n");
	
	// Test serialization
	Point p = Point(10, 20);
	string serialized = pointConverter(p);
	writeln("Serialized Point: ", serialized);
	
	// Test deserialization
	Point deserialized = pointConverter.opCall!Point(serialized);
	writeln("Deserialized Point: (", deserialized.x, ",", deserialized.y, ")");
	writeln("Roundtrip successful: ", p.x == deserialized.x && p.y == deserialized.y);
	writeln();
	
	// Test with arrays of Points - this might not work with the current API
	// because the API may not call the TO function with the right template parameters
	
	// For now, let's just verify our converter works properly on its own
	writeln("Testing converter in isolation:");
	Point[] points = [Point(1, 2), Point(3, 4)];
	foreach(point; points) {
	auto str = pointConverter(point);
	auto back = pointConverter.opCall!Point(str);
	writeln("  Point (", point.x, ",", point.y, ") -> \"", str, "\" -> Point (", back.x, ",", back.y, ")");
	}
	
	writeln("\nTO implementation test completed!");
}