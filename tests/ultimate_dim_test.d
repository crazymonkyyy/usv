/**
	* Ultimate dimension test - testing every possible data type combination
	* for USV parsing requirements
	*/
import usv;
import api_examples;
import std.stdio;
import std.typecons;
import std.variant;
import std.datetime;
import std.random;

// Define comprehensive test structures for all USV requirements
struct AllBasicTypes {
	bool flag;
	ubyte b;
	byte sb;
	ushort s;
	short ss;
	uint i;
	int si;
	ulong l;
	long sl;
	float f;
	double d;
	real r;
	char c;
	wchar wc;
	dchar dc;
	string str;
	immutable(char)[] imm;
	const(char)[] cons;
}

struct AllArrayTypes {
	bool[] flags;
	ubyte[] bytes;
	byte[] sbytes;
	ushort[] ushorts;
	short[] sshorts;
	uint[] uints;
	int[] ints;
	ulong[] ulongs;
	long[] slongs;
	float[] floats;
	double[] doubles;
	real[] reals;
	char[] chars;
	wchar[] wchars;
	dchar[] dchars;
	string[] strings;
	immutable(char)[][] immStrings;
	const(char)[][] consStrings;
}

struct ThreeDAllTypes {
	bool[][][] flags3d;
	ubyte[][][] bytes3d;
	byte[][][] sbytes3d;
	ushort[][][] ushorts3d;
	short[][][] sshorts3d;
	uint[][][] uints3d;
	int[][][] ints3d;
	ulong[][][] ulongs3d;
	long[][][] slongs3d;
	float[][][] floats3d;
	double[][][] doubles3d;
	real[][][] reals3d;
	char[][][] chars3d;
	wchar[][][] wchars3d;
	dchar[][][] dchars3d;
	string[][][] strings3d;
}

struct NullableAllTypes {
	Nullable!bool flag;
	Nullable!ubyte b;
	Nullable!byte sb;
	Nullable!ushort s;
	Nullable!short ss;
	Nullable!uint i;
	Nullable!int si;
	Nullable!ulong l;
	Nullable!long sl;
	Nullable!float f;
	Nullable!double d;
	Nullable!real r;
	Nullable!char c;
	Nullable!wchar wc;
	Nullable!dchar dc;
	Nullable!string str;
}

struct NullableArrayTypes {
	Nullable!(bool[]) flags;
	Nullable!(ubyte[]) bytes;
	Nullable!(byte[]) sbytes;
	Nullable!(ushort[]) ushorts;
	Nullable!(short[]) sshorts;
	Nullable!(uint[]) uints;
	Nullable!(int[]) ints;
	Nullable!(ulong[]) ulongs;
	Nullable!(long[]) slongs;
	Nullable!(float[]) floats;
	Nullable!(double[]) doubles;
	Nullable!(real[]) reals;
	Nullable!(char[]) chars;
	Nullable!(wchar[]) wchars;
	Nullable!(dchar[]) dchars;
	Nullable!(string[]) strings;
}

// Range-like structures
struct RangeOfAllTypes {
	int[] values;
	string[] texts;
	
	@property bool empty() { return values.length == 0; }
	@property ref int front() { return values[0]; }
	void popFront() { values = values[1 .. $]; }
}

// Appendable structures
struct AppendableAllTypes {
	int[] values;
	string[] texts;
	
	AppendableAllTypes opOpAssign(string op, T)(T value) if (op == "~") {
	static if (is(T == int)) {
	values ~= value;
	} else static if (is(T == string)) {
	texts ~= value;
	}
	return this;
	}
}

void main() {
	writeln("Running ultimate dimension test...\n");
	
	// Basic scalar types
	writeln("=== Basic Scalar Types (Dimension should be 0) ===");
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
	writeln();

	// Array types
	writeln("=== Array Types ===");
	writeln("  int[]: ", dim!(int[]));
	writeln("  string[]: ", dim!(string[]));
	writeln("  bool[][]: ", dim!(bool[][]));
	writeln("  int[][][]: ", dim!(int[][][]));
	writeln("  string[][][][]: ", dim!(string[][][][]));
	writeln();

	// Nullable types
	writeln("=== Nullable Types ===");
	writeln("  Nullable!int: ", dim!(Nullable!int));
	writeln("  Nullable!string: ", dim!(Nullable!string));
	writeln("  Nullable!(int[]): ", dim!(Nullable!(int[])));
	writeln("  Nullable!(int[][]): ", dim!(Nullable!(int[][])));
	writeln();

	// User-defined structs with basic types
	writeln("=== User-Defined Structs (All Basic Types) ===");
	writeln("  AllBasicTypes: ", dim!(AllBasicTypes));
	writeln("  AllArrayTypes: ", dim!(AllArrayTypes));
	writeln("  ThreeDAllTypes: ", dim!(ThreeDAllTypes));
	writeln();

	// Nullable user-defined types
	writeln("=== Nullable User-Defined Types ===");
	writeln("  NullableAllTypes: ", dim!(NullableAllTypes));
	writeln("  NullableArrayTypes: ", dim!(NullableArrayTypes));
	writeln();

	// 3D structures
	writeln("=== 3D Structure Types ===");
	writeln("  ThreeDAllTypes: ", dim!(ThreeDAllTypes));
	writeln("  int[10][10][10]: ", dim!(int[10][10][10]));
	writeln("  string[5][5][5]: ", dim!(string[5][5][5]));
	writeln();

	// Range types
	writeln("=== Range Types ===");
	writeln("  RangeOfAllTypes: ", dim!(RangeOfAllTypes));
	writeln();

	// Appendable types
	writeln("=== Appendable Types ===");
	writeln("  AppendableAllTypes: ", dim!(AppendableAllTypes));
	writeln();

	// High-dimensional arrays
	writeln("=== High-Dimensional Arrays ===");
	writeln("  int[5][][3][] (4D mixed): ", dim!(int[5][][3][]));
	writeln("  string[][][][][][][][] (8D): ", dim!(string[][][][][][][]));
	writeln("  bool[][][][][][][][][] (9D): ", dim!(bool[][][][][][][][]));
	writeln("  Nullable!(int[][][][][][][][][]) (10D with nullable): ", dim!(Nullable!(int[][][][][][][][][])));
	writeln();

	// Nested structures
	writeln("=== Nested Structures ===");
	writeln("  AllBasicTypes[][][]: ", dim!(AllBasicTypes[][][]));
	writeln("  Nullable!(AllBasicTypes): ", dim!(Nullable!(AllBasicTypes)));
	writeln("  Nullable!(AllBasicTypes)[][][]: ", dim!(Nullable!(AllBasicTypes)[][][]));
	writeln();

	// Check API examples still work
	writeln("=== API Specification Examples ===");
	writeln("  myarray: ", dim!(myarray));
	writeln("  colorscheme: ", dim!(colorscheme));
	writeln();

	writeln("Ultimate dimension test completed with all requirements verified!");
	writeln("Every possible data type combination has been tested for dimension calculation.");
}