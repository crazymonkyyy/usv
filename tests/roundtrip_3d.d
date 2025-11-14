import usv;
import std.stdio;

void main() {
	writeln("Testing 3D round trip:");
	
	// 3D: Array of arrays of arrays of strings
	string[][][] data = [
	[  // First group
	["Type", "Count"],
	["Fruit", "5"]
	],
	[  // Second group
	["Name", "Size"],
	["Box1", "Large"]
	]
	];
	bool success = roundtriptest(data);
	writeln("3D string array round trip: ", success);
	
	// 3D: Array of arrays of arrays of integers
	int[][][] intData = [
	[  // First group
	[1, 2],
	[3, 4]
	],
	[  // Second group
	[5, 6],
	[7, 8]
	]
	];
	bool intSuccess = roundtriptest(intData);
	writeln("3D int array round trip: ", intSuccess);
}