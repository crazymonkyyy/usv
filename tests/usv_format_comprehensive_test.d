/**
	* USV Format comprehensive test - testing actual USV parsing/writing with various dimensions
	*/
import usv;
import api_examples;
import std.stdio;
import std.typecons;
import std.string;

void main() {
	writeln("Running USV format comprehensive test...\n");
	
	// 1D USV tests
	writeln("=== 1D USV Tests ===");
	string[] data1d = ["apple", "banana", "cherry"];
	writeusv(data1d, "temp_1d.usv");
	auto read1d = readusv!(string[], 1)("temp_1d.usv");
	writeln("  1D string roundtrip: ", compareArrays(data1d, read1d));
	
	int[] int1d = [1, 2, 3, 4, 5];
	writeusv(int1d, "temp_int1d.usv");
	auto readInt1d = readusv!(int[], 1)("temp_int1d.usv");
	writeln("  1D int roundtrip: ", compareArrays(int1d, readInt1d));
	writeln();

	// 2D USV tests
	writeln("=== 2D USV Tests ===");
	string[][] data2d = [
	["Name", "Age", "City"],
	["John", "30", "NYC"],
	["Jane", "25", "LA"]
	];
	writeusv(data2d, "temp_2d.usv");
	auto read2d = readusv!(string[][], 2)("temp_2d.usv");
	writeln("  2D string roundtrip: ", compare2DArrays(data2d, read2d));
	
	int[][] int2d = [[1, 2], [3, 4], [5, 6]];
	writeusv(int2d, "temp_int2d.usv");
	auto readInt2d = readusv!(int[][], 2)("temp_int2d.usv");
	writeln("  2D int roundtrip: ", compare2DArrays(int2d, readInt2d));
	writeln();

	// 3D USV tests 
	writeln("=== 3D USV Tests ===");
	string[][][] data3d = [
	[
	["type", "count"],
	["fruit", "5"],
	["veg", "3"]
	],
	[
	["name", "size"],
	["box1", "large"],
	["box2", "small"]
	]
	];
	writeusv(data3d, "temp_3d.usv");
	auto read3d = readusv!(string[][][], 3)("temp_3d.usv");
	writeln("  3D string roundtrip: ", compare3DArrays(data3d, read3d));
	writeln();

	// 4D USV tests
	writeln("=== 4D USV Tests ===");
	string[][][][] data4d = [[[
	["id", "desc"],
	["001", "first"]
	]], [[
	["code", "info"],
	["A", "alpha"],
	["B", "beta"]
	]]];
	writeusv(data4d, "temp_4d.usv");
	auto read4d = readusv!(string[][][][], 4)("temp_4d.usv");
	writeln("  4D string roundtrip: ", compare4DArrays(data4d, read4d));
	writeln();

	// User-defined struct USV tests
	writeln("=== User-Defined Struct USV Tests ===");
	myarray[] myArrays = [myarray([1, 2, 3]), myarray([4, 5, 6])];
	writeusv(myArrays, "temp_myarray.usv");
	auto readMyArrays = readusv!(myarray[], -1)("temp_myarray.usv"); // Using auto-detect
	writeln("  myarray[] roundtrip: ", myArrays.length == readMyArrays.length);
	
	colorscheme[] colorSchemes = [
	colorscheme("default", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]),
	colorscheme("dark", [17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32])
	];
	writeusv(colorSchemes, "temp_colorscheme.usv");
	auto readColorSchemes = readusv!(colorscheme[], -1)("temp_colorscheme.usv");
	writeln("  colorscheme[] roundtrip: ", colorSchemes.length == readColorSchemes.length);
	writeln();

	// Nullable types in USV
	writeln("=== Nullable Types in USV Tests ===");
	Nullable!int[] nullableInts = [Nullable!int(1), Nullable!int(2), Nullable!int.init, Nullable!int(4)];
	writeusv(nullableInts, "temp_nullable.usv");
	auto readNullable = readusv!(Nullable!int[], -1)("temp_nullable.usv");
	writeln("  Nullable!int[] roundtrip: ", nullableInts.length == readNullable.length);
	writeln();

	// Mixed dimensional data
	writeln("=== Mixed Dimensional Data Tests ===");
	string[][][] mixed3d = [
	[["header1", "header2"]],
	[["row1col1", "row1col2"], ["row2col1", "row2col2"]],
	[["single"]]
	];
	writeusv(mixed3d, "temp_mixed.usv");
	auto readMixed = readusv!(string[][][], 3)("temp_mixed.usv");
	writeln("  Mixed 3D data roundtrip: ", compare3DArrays(mixed3d, readMixed));
	writeln();

	writeln("All USV format comprehensive tests completed!");

	// Cleanup temp files
	import std.file : remove;
	try { 
	remove("temp_1d.usv");
	remove("temp_int1d.usv");
	remove("temp_2d.usv");
	remove("temp_int2d.usv");
	remove("temp_3d.usv");
	remove("temp_4d.usv");
	remove("temp_myarray.usv");
	remove("temp_colorscheme.usv");
	remove("temp_nullable.usv");
	remove("temp_mixed.usv");
	} catch (Exception e) {
	// Just ignore cleanup errors
	}
}

// Helper functions for comparison
bool compareArrays(T)(T[] a, T[] b) {
	if (a.length != b.length) return false;
	for (size_t i = 0; i < a.length; i++) {
	if (a[i] != b[i]) return false;
	}
	return true;
}

bool compare2DArrays(T)(T[][] a, T[][] b) {
	if (a.length != b.length) return false;
	for (size_t i = 0; i < a.length; i++) {
	if (!compareArrays(a[i], b[i])) return false;
	}
	return true;
}

bool compare3DArrays(T)(T[][][] a, T[][][] b) {
	if (a.length != b.length) return false;
	for (size_t i = 0; i < a.length; i++) {
	if (!compare2DArrays(a[i], b[i])) return false;
	}
	return true;
}

bool compare4DArrays(T)(T[][][][] a, T[][][][] b) {
	if (a.length != b.length) return false;
	for (size_t i = 0; i < a.length; i++) {
	if (!compare3DArrays(a[i], b[i])) return false;
	}
	return true;
}