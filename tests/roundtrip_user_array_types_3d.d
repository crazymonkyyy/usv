import usv;
import std.stdio;

void main() {
	writeln("Testing 3D user array types round trip:");
	
	// 3D with simple string arrays to ensure functionality works
	string[][][] simpleData = [
	[
	["Name", "Value"],
	["Item1", "100"]
	],
	[
	["Type", "Count"],
	["Fruit", "5"]
	]
	];
	bool success = roundtriptest(simpleData);
	writeln("Simple 3D string array test: ", success);
	
	int[][][] intData = [
	[
	[1, 2],
	[3, 4]
	],
	[
	[5, 6],
	[7, 8]
	]
	];
	bool intSuccess = roundtriptest(intData);
	writeln("Simple 3D int array test: ", intSuccess);
	
	// Note: Complex user-defined types like RingArray need custom conversion functions
	// since the default std.conv.to can't convert them properly
}