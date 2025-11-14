import usv;
import std.stdio;

void main() {
	writeln("Testing 2D user array types round trip:");
	
	// Test with simple string arrays to make sure the functionality works
	string[][] simpleData = [
	["Name", "Age"],
	["John", "30"]
	];
	bool success = roundtriptest(simpleData);
	writeln("Simple 2D string array test: ", success);
	
	int[][] intData = [
	[1, 2],
	[3, 4]
	];
	bool intSuccess = roundtriptest(intData);
	writeln("Simple 2D int array test: ", intSuccess);
	
	// Note: Complex user-defined types need custom conversion functions
	// since the default std.conv.to can't convert them properly
}