import usv;
import std.stdio;

void main() {
	writeln("Testing 4D round trip:");
	
	// 4D: Array of arrays of arrays of arrays of strings
	string[][][][] data = [
	[  // First file
	[  // First group
	["ID", "Description"],
	["001", "First Item"]
	]
	],
	[  // Second file
	[  // First group
	["Code", "Info"],
	["A", "Alpha"]
	]
	]
	];
	bool success = roundtriptest(data);
	writeln("4D string array round trip: ", success);
	
	// 4D: Array of arrays of arrays of arrays of integers
	int[][][][] intData = [
	[
	[
	[1, 2],
	[3, 4]
	]
	],
	[
	[
	[5, 6],
	[7, 8]
	]
	]
	];
	bool intSuccess = roundtriptest(intData);
	writeln("4D int array round trip: ", intSuccess);
}