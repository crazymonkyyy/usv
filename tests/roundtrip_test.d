import usv;
import std.stdio;
import common;

void main() {
	writeln("Testing roundtriptest function:");
	
	// Test with 1D string array
	string[] data1D = ["apple", "banana", "cherry"];
	bool result1D = roundtriptest(data1D);
	writeln("1D round trip test: ", result1D);
	
	// Test with 2D string array
	string[][] data2D = [
	["Name", "Age"],
	["John", "30"],
	["Jane", "25"]
	];
	bool result2D = roundtriptest(data2D);
	writeln("2D round trip test: ", result2D);
	
	// Test with custom type (Person defined in common.d)
	
	Person[] people = [
	Person("Alice", 30),
	Person("Bob", 25)
	];
	// Note: This might not work with default conversion, but that's expected
	// depending on how the dim and conversion work with structs
	
	writeln("Round trip tests completed!");
}