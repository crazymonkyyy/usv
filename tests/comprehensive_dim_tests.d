/**
	* Comprehensive dimension tests for every data type through multiple dimensions
	* Testing requirements from dim/spec.md
	*/
import usv;
import api_examples;
import std.stdio;
import std.range.primitives;
import std.typecons;
import std.variant;

// Define various user data structures to test
struct BasicContainer(T) {
	T[] data;
}

struct ThreeLevelContainer(T) {
	T[][][] data;  // 3D container
}

struct RangeLike(T) {
	private T[] buffer;
	private size_t pos;
	
	@property bool empty() { return pos >= buffer.length; }
	@property ref T front() { return buffer[pos]; }
	void popFront() { pos++; }
}

struct Appendable(T) {
	T[] data;
	
	Appendable opOpAssign(string op, U)(U value) if (op == "~") {
	data ~= value;
	return this;
	}
}

struct ComplexUserStruct {
	string name;
	int[10] values;
	double[][] nestedData;
}

struct ThreeDUserStruct {
	int[][][] grid3D;
	string[5] labels;
}

// Nullable container for testing
alias NullableInt = Nullable!int;
alias NullableDouble = Nullable!double;

void main() {
	writeln("Running comprehensive dimension tests...\n");
	
	// Test 1: Basic scalar types
	writeln("=== Basic Scalar Types ===");
	writeln("  bool: ", dim!bool);
	writeln("  byte: ", dim!byte);
	writeln("  ubyte: ", dim!ubyte);
	writeln("  short: ", dim!short);
	writeln("  ushort: ", dim!ushort);
	writeln("  int: ", dim!int);
	writeln("  uint: ", dim!uint);
	writeln("  long: ", dim!long);
	writeln("  ulong: ", dim!ulong);
	writeln("  float: ", dim!float);
	writeln("  double: ", dim!double);
	writeln("  real: ", dim!real);
	writeln("  char: ", dim!char);
	writeln("  wchar: ", dim!wchar);
	writeln("  dchar: ", dim!dchar);
	writeln("  string: ", dim!string);
	writeln("  wstring: ", dim!wstring);
	writeln("  dstring: ", dim!dstring);
	writeln();

	// Test 2: Nullable types
	writeln("=== Nullable Types ===");
	writeln("  Nullable!int: ", dim!(Nullable!int));
	writeln("  Nullable!double: ", dim!(Nullable!double));
	writeln("  Nullable!(int[]): ", dim!(Nullable!(int[])));
	writeln("  Nullable!(string[]): ", dim!(Nullable!(string[])));
	writeln();

	// Test 3: 1D arrays
	writeln("=== 1D Arrays ===");
	writeln("  bool[]: ", dim!(bool[]));
	writeln("  int[]: ", dim!(int[]));
	writeln("  double[]: ", dim!(double[]));
	writeln("  string[]: ", dim!(string[]));
	writeln("  char[]: ", dim!(char[]));
	writeln();

	// Test 4: 2D arrays
	writeln("=== 2D Arrays ===");
	writeln("  bool[][]: ", dim!(bool[][]));
	writeln("  int[][]: ", dim!(int[][]));
	writeln("  double[][]: ", dim!(double[][]));
	writeln("  string[][]: ", dim!(string[][]));
	writeln();

	// Test 5: 3D arrays
	writeln("=== 3D Arrays ===");
	writeln("  bool[][][]: ", dim!(bool[][][]));
	writeln("  int[][][]: ", dim!(int[][][]));
	writeln("  double[][][]: ", dim!(double[][][]));
	writeln("  string[][][]: ", dim!(string[][][]));
	writeln();

	// Test 6: 4D arrays
	writeln("=== 4D Arrays ===");
	writeln("  bool[][][][]: ", dim!(bool[][][][]));
	writeln("  int[][][][]: ", dim!(int[][][][]));
	writeln("  double[][][][]: ", dim!(double[][][][]));
	writeln("  string[][][][]: ", dim!(string[][][][]));
	writeln();

	// Test 7: Static arrays
	writeln("=== Static Arrays ===");
	writeln("  int[5]: ", dim!(int[5]));
	writeln("  int[5][3]: ", dim!(int[5][3]));
	writeln("  int[5][3][2]: ", dim!(int[5][3][2]));
	writeln("  string[10]: ", dim!(string[10]));
	writeln();

	// Test 8: User-defined structs
	writeln("=== User-Defined Structs ===");
	writeln("  myarray: ", dim!(myarray));
	writeln("  colorscheme: ", dim!(colorscheme));
	writeln("  BasicContainer!int: ", dim!(BasicContainer!int));
	writeln("  BasicContainer!(int[]): ", dim!(BasicContainer!(int[])));
	writeln("  ThreeLevelContainer!int: ", dim!(ThreeLevelContainer!int));
	writeln("  ComplexUserStruct: ", dim!(ComplexUserStruct));
	writeln("  ThreeDUserStruct: ", dim!(ThreeDUserStruct));
	writeln();

	// Test 9: Range types
	writeln("=== Range Types ===");
	writeln("  RangeLike!int: ", dim!(RangeLike!int));
	writeln("  RangeLike!(int[]): ", dim!(RangeLike!(int[])));
	writeln("  RangeLike!(string[]): ", dim!(RangeLike!(string[])));
	writeln();

	// Test 10: Appendable types
	writeln("=== Appendable Types ===");
	writeln("  Appendable!int: ", dim!(Appendable!int));
	writeln("  Appendable!(int[]): ", dim!(Appendable!(int[])));
	writeln("  Appendable!(string[]): ", dim!(Appendable!(string[])));
	writeln();

	// Test 11: Complex nested structures
	writeln("=== Complex Nested Structures ===");
	writeln("  BasicContainer!(BasicContainer!int): ", dim!(BasicContainer!(BasicContainer!int)));
	writeln("  BasicContainer!(int[][]): ", dim!(BasicContainer!(int[][])));
	writeln("  int[][][][][] (5D): ", dim!(int[][][][][]));
	writeln("  string[][][][][][] (6D): ", dim!(string[][][][][][]));
	writeln();



	// Test 13: Associative arrays (though not typically used in USV)
	writeln("=== Associative Array Types ===");
	writeln("  int[string]: ", dim!(int[string]));
	writeln("  string[int]: ", dim!(string[int]));
	writeln("  int[string][]: ", dim!(int[string][]));
	writeln();

	// Test 14: Function types (should be 0)
	writeln("=== Function Types ===");
	writeln("  int function(): ", dim!(int function()));
	writeln("  void delegate(string): ", dim!(void delegate(string)));
	writeln();

	// Test 15: Pointer types
	writeln("=== Pointer Types ===");
	writeln("  int*: ", dim!(int*));
	writeln("  string*: ", dim!(string*));
	writeln();

	// Test 16: Class types (if any)
	writeln("=== Class Types ===");
	writeln("  Object: ", dim!(Object));
	writeln();

	writeln("All comprehensive dimension tests completed!");
}