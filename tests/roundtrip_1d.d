import usv;
import std.stdio;

void main() {
	writeln("Testing 1D round trip:");
	
	// 1D: Array of strings
	string[] data = ["apple", "banana", "cherry"];
	bool success = roundtriptest(data);
	writeln("1D string array round trip: ", success);
	
	// 1D: Array of integers
	int[] intData = [1, 2, 3, 4, 5];
	bool intSuccess = roundtriptest(intData);
	writeln("1D int array round trip: ", intSuccess);
}