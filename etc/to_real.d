import usv;
import std.stdio;

void main() {
	writeln("TO Implementation: Real Usage Example");
	
	// Show how TO would be used in practice with different data types
	// This demonstrates what a 'real' TO implementation might do
	
	string[][] tableData = [
	["Name", "Age"],
	["Alice", "30"],
	["Bob", "25"]
	];
	
	// Use default TO (which is the 'real' implementation for basic types)
	bool tableSuccess = roundtriptest(tableData);
	writeln("2D string table with default TO: ", tableSuccess);
	
	int[] intData = [100, 200, 300];
	bool intSuccess = roundtriptest(intData);
	writeln("Int array with default TO: ", intSuccess);
	
	writeln("This demonstrates realistic usage of the TO parameter with real data.");
	writeln("A custom TO would be needed for user-defined types that don't work with std.conv.to.");
}