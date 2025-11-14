/**
	* Test for operator overloading support in dim template
	*/
import usv;
import std.stdio;

// Define a container that supports the append operator ( ~= )
struct AppendableContainer(T) {
	T[] data;
	
	// Support append operations
	AppendableContainer opOpAssign(string op, U)(U value)
	if (op == "~") 
	{
	data ~= value;
	return this;
	}
	
	// Operator that takes element of the same type
	AppendableContainer opBinary(string op, U)(U value)
	if (op == "~") 
	{
	data ~= value;
	return this;
	}
}

void main() {
	writeln("Testing operator overloading support in dim template:");
	
	// Test basic types
	writeln("  int: ", dim!int);                                    // Should be 0
	writeln("  int[]: ", dim!(int[]));                              // Should be 1
	
	// Test appendable container with basic element
	writeln("  AppendableContainer!int: ", dim!(AppendableContainer!int));  // Should be 1+ if it detects append behavior
	writeln("  AppendableContainer!(int[]): ", dim!(AppendableContainer!(int[]))); // Should be 2+ if it detects append behavior
	
	writeln("Operator overloading dimension test completed!");
}