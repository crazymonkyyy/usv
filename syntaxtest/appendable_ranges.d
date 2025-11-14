import usv;
import std.range : isForwardRange;
import std.traits : isSomeString;

// Test to understand the requirement that types need to be "appendable" with ~=
// In the USV library, we use ~= to append elements to collections during parsing

struct AppendableType {
	int[] data;
	
	// Overload the ~= operator to make this appendable
	AppendableType opOpAssign(string op)(ref const typeof(this) rhs) if (op == "~") {
	data ~= rhs.data;
	return this;
	}
	
	// Alternative: overload for appending single elements
	AppendableType opOpAssign(string op, T)(T element) if (op == "~") {
	static if (is(T == int)) {
	data ~= element;
	} else {
	import std.conv : to;
	data ~= to!int(element);
	}
	return this;
	}
}

struct NotAppendableType {
	int value;
	// No opOpAssign defined, so not appendable
}

void main() {
	import std.stdio;
	
	writeln("Testing appendable ranges concepts:");
	
	// Check if basic arrays are forward ranges
	writeln("isForwardRange!(int[]): ", isForwardRange!(int[]));
	writeln("isForwardRange!(string): ", isForwardRange!(string));
	writeln("isForwardRange!(int[5]): ", isForwardRange!(int[5])); // Static array
	
	// Test if we can append to various types
	int[] arr = [1, 2, 3];
	arr ~= 4;  // This works
	writeln("int[] after append: ", arr);
	
	// Test our custom appendable type
	AppendableType at1 = AppendableType([1, 2]);
	AppendableType at2 = AppendableType([3, 4]);
	
	// This should work if we properly overloaded ~= 
	// (Note: The above implementation may have issues)
	
	// Test with a simple approach
	struct SimpleAppendable {
	int[] data;
	
	ref SimpleAppendable opOpAssign(string op, T)(T x) if (op == "~") {
	data ~= x;
	return this;
	}
	}
	
	SimpleAppendable sa = SimpleAppendable([1, 2]);
	sa ~= 3;
	writeln("SimpleAppendable after append: ", sa.data);
	
	// This demonstrates that types used with USV need to support the ~= operation
	// which is used in the parsing functions to build up collections
}