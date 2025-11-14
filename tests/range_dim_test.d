/**
	* Test for range support in dim template as specified in dim/spec.md
	*/
import usv;
import std.stdio;
import std.range.primitives;

// Define a custom range that follows the range interface
struct CustomRange(T) {
	T[] data;
	size_t pos;
	
	this(T[] d) {
	data = d;
	pos = 0;
	}
	
	@property bool empty() const {
	return pos >= data.length;
	}
	
	@property ref T front() {
	return data[pos];
	}
	
	void popFront() {
	pos++;
	}
}

void main() {
	writeln("Testing range support in dim template:");
	
	// Test with basic types
	writeln("  int: ", dim!int);                           // Should be 0
	writeln("  int[]: ", dim!(int[]));                     // Should be 1
	
	// Test our custom range with basic element
	writeln("  CustomRange!int: ", dim!(CustomRange!int));  // Should be 1 if it detects as range
	writeln("  CustomRange!(int[]): ", dim!(CustomRange!(int[]))); // Should be 2
	
	// Verify range detection
	writeln("  isInputRange!(CustomRange!int): ", isInputRange!(CustomRange!int));
	writeln("  isInputRange!(int[]): ", isInputRange!(int[]));
	
	writeln("Range dimension test completed!");
}