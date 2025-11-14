import usv;  // usv.d is in the src directory
import std.stdio;

// Example literals for each dimension level
void main() {
	writeln("USV Example Literals Test");
	
	// 1D Example - Units only
	string[] units1d = ["apple", "banana", "cherry"];
	writeln("1D: ", units1d);
	
	// 2D Example - Records (arrays of units)
	string[][] records2d = [
	["name", "value"],
	["item1", "100"],
	["item2", "200"]
	];
	writeln("2D: ", records2d);
	
	// 3D Example - Groups (arrays of records)
	string[][][] groups3d = [
	[  // First group
	["type", "count"],
	["fruit", "5"],
	["veg", "3"]
	],
	[  // Second group
	["name", "size"],
	["box1", "large"],
	["box2", "small"]
	]
	];
	writeln("3D: ", groups3d);
	
	// 4D Example - Files (arrays of groups)
	string[][][][] files4d = [
	[  // First file
	[  // First group in file
	["id", "desc"],
	["001", "first"]
	]
	],
	[  // Second file
	[  // First group in second file
	["code", "info"],
	["A", "alpha"],
	["B", "beta"]
	]
	]
	];
	writeln("4D: ", files4d);
}