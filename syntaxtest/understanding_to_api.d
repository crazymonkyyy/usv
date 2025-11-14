import usv;
import std.stdio;

// Simple test to understand how TO should work
void main() {
	writeln("Understanding TO API:");
	
	// Basic test with integers
	int[] intData = [1, 2, 3];
	bool intResult = roundtriptest(intData);
	writeln("Integer array roundtrip: ", intResult);
	
	// Basic test with strings
	string[] stringData = ["hello", "world"];
	bool stringResult = roundtriptest(stringData);
	writeln("String array roundtrip: ", stringResult);
	
	writeln("The TO parameter is meant to allow custom conversion functions");
	writeln("For example, if std.conv.to doesn't work well for certain types");
	writeln("You can provide your own conversion function as the TO template parameter");
}