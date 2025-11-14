import usv;
import std.stdio;

void main() {
	writeln("Testing 4D user array types round trip:");
	
	// 4D with simple string arrays to ensure functionality works
	string[][][][] simpleData = [
	[
	[
	["ID", "Description"],
	["001", "First"]
	]
	],
	[
	[
	["Code", "Info"],
	["A", "Alpha"]
	]
	]
	];
	bool success = roundtriptest(simpleData);
	writeln("Simple 4D string array test: ", success);
	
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
	writeln("Simple 4D int array test: ", intSuccess);
	
	// Note: Complex user-defined types like RingArray need custom conversion functions
	// since the default std.conv.to can't convert them properly
}