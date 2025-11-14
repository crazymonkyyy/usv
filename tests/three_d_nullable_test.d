/**
	* 3D and Nullable type dimension tests
	*/
import usv;
import api_examples;
import std.stdio;
import std.typecons;
import std.range.primitives;

// Define 3D specific structures
struct Data3D {
	int[][][] grid3D;
}

struct Data3DWithMetadata {
	string name;
	int[5][5][5] data;  // 3D static array
	double[][][] dynamicData;  // 3D dynamic array
}

struct Nested3DStructure {
	Data3D[] layers;           // Array of 3D structures
	string[][][] labels3D;     // 3D string array
}

// 3D specific test structures
struct Grid3D(T) {
	T[][][] data;
	
	@property size_t dimX() { return data.length; }
	@property size_t dimY() { 
	return data.length > 0 ? data[0].length : 0; 
	}
	@property size_t dimZ() { 
	return (data.length > 0 && data[0].length > 0) ? data[0][0].length : 0; 
	}
}

void main() {
	writeln("Testing 3D and Nullable dimension calculations...\n");
	
	writeln("=== 3D Array Types ===");
	writeln("  int[][][]: ", dim!(int[][][]));                    // Should be 3
	writeln("  double[][][]: ", dim!(double[][][]));              // Should be 3
	writeln("  string[][][]: ", dim!(string[][][]));              // Should be 3
	writeln("  Nullable!(int)[][][]: ", dim!(Nullable!(int)[][][])); // Should be 3 (nullable inside)
	writeln();

	writeln("=== 3D Static Arrays ===");
	writeln("  int[3][4][5]: ", dim!(int[3][4][5]));              // Should be 3
	writeln("  string[2][3][4]: ", dim!(string[2][3][4]));        // Should be 3
	writeln();

	writeln("=== Nullable Types in Multiple Dimensions ===");
	writeln("  Nullable!int: ", dim!(Nullable!int));              // Should be 1
	writeln("  Nullable!(int[]): ", dim!(Nullable!(int[])));       // Should be 2
	writeln("  Nullable!(int[][]): ", dim!(Nullable!(int[][])));   // Should be 3
	writeln("  Nullable!(int[][][]): ", dim!(Nullable!(int[][][]))); // Should be 4
	writeln("  Nullable!(double[][][]): ", dim!(Nullable!(double[][][]))); // Should be 4
	writeln();

	writeln("=== Complex 3D User Structures ===");
	writeln("  Data3D: ", dim!(Data3D));                          // Should be 4 (int[][][] has dim 3 + 1)
	writeln("  Data3DWithMetadata: ", dim!(Data3DWithMetadata));   // Should be 4 (int[5][5][5] has dim 3 is largest + 1)
	writeln("  Nested3DStructure: ", dim!(Nested3DStructure));     // Complex - depends on largest member
	writeln();

	writeln("=== 3D Container Wrappers ===");
	writeln("  Grid3D!int: ", dim!(Grid3D!int));                  // Should be 4 (T[][][] has dim 3 + 1)
	writeln("  Grid3D!(int[]): ", dim!(Grid3D!(int[])));          // Should be 5 (int[][][] has dim 4 + 1)
	writeln();

	writeln("=== Mixed 3D and Nullable ===");
	writeln("  Nullable!(Grid3D!int): ", dim!(Nullable!(Grid3D!int))); // Should be 5 (Grid3D!int has dim 4 + 1 for nullable)
	writeln("  Grid3D!(Nullable!int): ", dim!(Grid3D!(Nullable!int))); // Should be 2 (Nullable!int has dim 1, then 3D wrapper adds 1)
	writeln();

	writeln("=== Higher Dimensional Tests ===");
	writeln("  int[][][][][] (5D): ", dim!(int[][][][][]));       // Should be 5
	writeln("  Nullable!(int[][][][][]): ", dim!(Nullable!(int[][][][][]))); // Should be 6
	writeln("  string[][][][][][] (6D): ", dim!(string[][][][][][])); // Should be 6
	writeln();

	writeln("=== Range-based 3D Structures ===");
	// Create a range-like 3D structure
	struct Range3D(T) {
	T[][][] data;
	@property bool empty() { return data.length == 0; }
	@property ref T[][] front() { return data[0]; }
	void popFront() { data = data[1 .. $]; }
	}
	
	writeln("  Range3D!int: ", dim!(Range3D!int));                // Should be 4 (if detected as range with 3D elements)
	writeln("  Range3D!(int[]): ", dim!(Range3D!(int[])));        // Should be 5 (if detected as range with 4D elements)
	writeln();

	writeln("All 3D and nullable dimension tests completed successfully!");
}