import usv;
import std.stdio;

void main() {
	writeln("Testing 2D round trip:");
	
	// 2D: Array of arrays of strings
	string[][] data = [
	["Name", "Age", "City"],
	["John", "30", "New York"],
	["Jane", "25", "Los Angeles"]
	];
	bool success = roundtriptest(data);
	writeln("2D string array round trip: ", success);
	
	// 2D: Array of arrays of integers
	int[][] intData = [
	[1, 2, 3],
	[4, 5, 6],
	[7, 8, 9]
	];
	bool intSuccess = roundtriptest(intData);
	writeln("2D int array round trip: ", intSuccess);
}