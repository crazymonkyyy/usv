/**
	* Comprehensive test for the dim template functionality
	* Testing all requirements from dim/spec.md
	*/
import usv;
import api_examples;
import std.stdio;
import std.range.primitives;

void main() {
	writeln("Comprehensive dim template test:");
	
	// Basic array tests
	writeln("Basic array dimensions:");
	writeln("  int[]: ", dim!(int[]));          // Should be 1
	writeln("  int[][]: ", dim!(int[][]));      // Should be 2
	writeln("  int[10][10]: ", dim!(int[10][10])); // Should be 2
	writeln("  string[]: ", dim!(string[]));    // Should be 1
	
	// String tests
	writeln("\nString dimensions:");
	writeln("  string: ", dim!(string));       // Should be 0 (fundamental type)
	writeln("  char[]: ", dim!(char[]));       // Should be 1
	writeln("  char: ", dim!(char));           // Should be 0
	
	// User-defined struct tests
	writeln("\nUser-defined struct dimensions:");
	writeln("  myarray: ", dim!(myarray));     // Should be 2 (int[] has dim 1, struct adds 1)
	writeln("  colorscheme: ", dim!(colorscheme)); // Should be 2 (int[16] has dim 1, struct adds 1)
	
	// Test with custom range-like structures
	writeln("\nCustom range-like dimensions (using common test structures):");
	import common;
	
	writeln("  Container!int: ", dim!(Container!int));           // Should be 1 (treating as 1D container)
	writeln("  Container!(int[]): ", dim!(Container!(int[])));   // Should be 2 
	writeln("  Wrapper!int: ", dim!(Wrapper!int));               // Should be 0 (simple wrapper)
	writeln("  Wrapper!(int[]): ", dim!(Wrapper!(int[])));       // Should be 1 
	writeln("  SimpleRange!int: ", dim!(SimpleRange!int));       // Should be 0 (range without elements specified)
	writeln("  SimpleRange!(int[]): ", dim!(SimpleRange!(int[]))); // Should be 1
	
	// Test basic types
	writeln("\nBasic type dimensions:");
	writeln("  int: ", dim!(int));             // Should be 0
	writeln("  double: ", dim!(double));       // Should be 0
	writeln("  bool: ", dim!(bool));           // Should be 0
	
	writeln("\nComprehensive dim test completed!");
	
	// Verify the specific requirements from spec.md
	writeln("\nVerifying spec requirements:");
	writeln("  int[] → dim = 1: ", dim!(int[]) == 1);
	writeln("  int[][] → dim = 2: ", dim!(int[][]) == 2);
	writeln("  myarray{int[] data} → dim = 2: ", dim!(myarray) == 2);
	writeln("  colorscheme{string name, int[16] colors} → dim = 2: ", dim!(colorscheme) == 2);
}