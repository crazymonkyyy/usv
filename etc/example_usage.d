import usv;
import std.stdio;

void main() {
	writeln("USV Library Example Usage:");
	
	// Example: 2D data (records of units)
	string[][] table = [
	["Name", "Age", "City"],
	["John", "30", "New York"],
	["Jane", "25", "Los Angeles"]
	];
	
	// Write to USV file
	writeusv(table, "example.usv");
	writeln("Data written to example.usv");
	
	// Read back from USV file
	auto readTable = readusv!(string[][])("example.usv");
	writeln("Data read back: ", readTable);
	
	// Test round trip
	bool success = roundtriptest(table);
	writeln("Round trip test: ", success ? "PASSED" : "FAILED");
}