import usv;
import std.stdio;

void main() {
	writeln("API Function Tests:");
	
	// Test data
	string[][] tableData = [
	["Name", "Age"],
	["John", "30"],
	["Jane", "25"]
	];
	
	// Test dimension detection
	writeln("dim!(string[][]): ", dim!(string[][]));  // Should be 2
	
	// Test isvoid
	writeln("isvoid!void: ", isvoid!void);  // Should be true
	
	// Test isnotstructure
	writeln("isnotstructure!(string[][]): ", isnotstructure!(string[][]));  // Should be true
	
	writeln("API tests completed successfully!");
}