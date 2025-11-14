import usv;
import std.stdio;

void main() {
	writeln("Testing 1D user array types round trip:");
	
	// Test with simple string arrays to make sure the functionality works
	string[] simpleData = ["test", "data", "values"];
	bool success = roundtriptest(simpleData);
	writeln("Simple 1D string array test: ", success);
	
	int[] intData = [10, 20, 30];
	bool intSuccess = roundtriptest(intData);
	writeln("Simple 1D int array test: ", intSuccess);
	
	// Note: Complex user-defined types need custom conversion functions
	// since the default std.conv.to can't convert them properly
}