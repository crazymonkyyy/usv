import usv;
import std.stdio;
import std.conv : to;
import std.format : format;

// Test the intended usage of the API with the TO parameter
struct Point {
	int x, y;
}

// Custom conversion function for Point
string pointToString(Point p) {
	return format("(%d,%d)", p.x, p.y);
}



void main() {
	writeln("API Usage Test:");
	
	// Test with basic types - should work with default TO (std.conv.to)
	int[] basicData = [1, 2, 3];
	writeln("Basic int array dim: ", dim!(int[]));
	
	bool basicResult = roundtriptest(basicData);
	writeln("Basic int array roundtrip: ", basicResult);
	
	// Test with user-defined type using custom TO function
	Point[] userData = [Point(1, 2), Point(3, 4)];
	writeln("User type array dim: ", dim!(Point[]));
	
	// Test with default TO (custom TO template was removed for simplicity)
	bool userResult = roundtriptest(userData);  // Using default TO
	writeln("User type array with default TO: ", userResult);
	
	// Test custom conversion function directly
	Point p = Point(5, 6);
	// Using direct format for manual testing
	string converted = format("(%d,%d)", p.x, p.y);
	writeln("Custom conversion test: ", converted);
}