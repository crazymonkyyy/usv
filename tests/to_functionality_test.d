/**
	* Test for proper TO functionality that handles both serialization and deserialization
	*/
import usv;
import std.stdio;
import std.conv : to;
import std.format : format;
import std.string : split;
import std.algorithm : strip;

// Test struct for TO functionality
struct Point {
	int x, y;
}

// Proper TO function that handles both directions
string toTO(T, U)(U value) if (is(T == string)) {
	// Converting to string (serialization)
	static if (is(U == Point)) {
	return format("(%d,%d)", value.x, value.y);
	} else {
	return to!string(value);
	}
}

// For deserializing from string to specific type
auto toTO(T : Point, U)(U value) if (is(U == string)) {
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

// For any other deserialization
T toTO(T, U)(U value) if (!is(T == string) && is(U == string)) {
	return to!T(value);
}

void main() {
	writeln("Testing Proper TO Functionality...\n");
	
	// Test basic serialization
	Point p = Point(10, 20);
	string serialized = toTO!string(p);
	writeln("Serialized Point: ", serialized);
	
	// Test basic deserialization
	Point deserialized = toTO!(Point)(serialized);
	writeln("Deserialized Point: (", deserialized.x, ",", deserialized.y, ")");
	writeln("Roundtrip successful: ", p.x == deserialized.x && p.y == deserialized.y);
	writeln();
	
	// Test with arrays of Points
	Point[] points = [Point(1, 2), Point(3, 4), Point(5, 6)];
	writeusv!(Point[], -1, toTO)(points, "temp_tofunc.usv");
	auto readPoints = readusv!(Point[], -1, toTO)("temp_tofunc.usv");
	
	writeln("Point array roundtrip: ", points.length == readPoints.length);
	for (size_t i = 0; i < points.length && i < readPoints.length; i++) {
	writeln("  Original: (", points[i].x, ",", points[i].y, 
	") Read: (", readPoints[i].x, ",", readPoints[i].y, ")",
	" Match: ", points[i].x == readPoints[i].x && points[i].y == readPoints[i].y);
	}
	
	// Cleanup
	import std.file : remove;
	try { 
	remove("temp_tofunc.usv");
	} catch (Exception e) {
	// Just ignore cleanup errors
	}
	
	writeln("\nTO functionality test completed!");
}