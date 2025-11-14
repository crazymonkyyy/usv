/**
	* Unicode Separated Values (USV) parser implementation in D
	* 
	* This module provides functionality to parse USV format files.
	* USV uses Unicode separator characters:
	* - Unit Separator: U+001F (␟)
	* - Record Separator: U+001E (␞)
	* - Group Separator: U+001D (␝)
	* - File Separator: U+001C (␜)
	* - End of Transmission: U+0004 (␄) - supported as stop marker only
	*/

module usv;

import std;

/**
	* USV separator constants
	*/
enum {
	unitSeparator = '\u001F',     // ␟
	recordSeparator = '\u001E',   // ␞
	groupSeparator = '\u001D',    // ␝
	fileSeparator = '\u001C',     // ␜
	endOfTransmission = '\u0004'  // ␄
}

/**
	* Template to check if a type is void
	*/
template isvoid(alias A) {
	enum isvoid = is(A == void);
}

/**
	* Template to determine the dimension of a type
	* Enhanced version to handle user-defined structs per api.md requirements
	*/
template dim(T) {
	import std.traits : isStaticArray, isArray, isSomeString;
	import std.range.primitives : isInputRange;
	
	static if (isStaticArray!T) {
	enum dim = 1 + dim!(typeof(T.init[0]));
	} else static if (isArray!T && !isSomeString!T) {
	enum dim = 1 + dim!(typeof(T.init[0]));
	} else static if (isInputRange!T && !isSomeString!T) {
	// For ranges that aren't strings, add one dimension for the container
	import std.traits;
	enum dim = 1 + dim!(ElementType!T);
	} else static if (isUserDefinedStruct!T) {
	enum dim = calculateStructDim!T;
	} else {
	enum dim = 0;
	}
}

/**
	* Helper to determine if T is a user-defined struct
	*/
template isUserDefinedStruct(T) {
	import std.traits : isStaticArray, isArray, isSomeString;
	import std.typecons : Nullable;
	
	static if (isStaticArray!(T) || isArray!(T) || isSomeString!(T)) {
	enum isUserDefinedStruct = false;  // Arrays and strings are handled separately
	} else static if (is(T == struct)) {
	static if (is(T == Nullable!U, U)) {
	// Special case: Nullable should not be treated as a user-defined struct for dimension calculation
	enum isUserDefinedStruct = false;
	} else {
	// Check if this is a real user-defined struct with actual members
	static if (__traits(compiles, __traits(allMembers, T)) && __traits(allMembers, T).length > 0) {
	// Filter out simple types that are not really "user-defined structs" for our purposes
	enum isUserDefinedStruct = true;
	} else {
	enum isUserDefinedStruct = false;
	}
	}
	} else {
	enum isUserDefinedStruct = false;  // Not a struct at all
	}
}

/**
	* Helper to calculate dimension for user-defined structs
	* Follows api.md: user structs dim should be +1 the lowest member dim EXCEPT if the last member is the largest
	*/
template calculateStructDim(T) {
	static if(__traits(compiles, __traits(allMembers, T)) && __traits(allMembers, T).length > 0) {
	static if(__traits(allMembers, T).length == 1) {
	// Only one member - add 1 to the dimension of that member
	static if (__traits(compiles, typeof(__traits(getMember, T, __traits(allMembers, T)[0])))) {
	enum memberDim = dim!(typeof(__traits(getMember, T, __traits(allMembers, T)[0])));
	enum calculateStructDim = memberDim + 1;
	} else {
	enum calculateStructDim = 1;
	}
	} else static if(__traits(allMembers, T).length == 2) {
	// Two members - calculate according to api.md: +1 the lowest member dim EXCEPT if the last member is the largest
	static if (__traits(compiles, typeof(__traits(getMember, T, __traits(allMembers, T)[0]))) && 
	__traits(compiles, typeof(__traits(getMember, T, __traits(allMembers, T)[1])))) {
	enum firstDim = dim!(typeof(__traits(getMember, T, __traits(allMembers, T)[0])));
	enum lastDim = dim!(typeof(__traits(getMember, T, __traits(allMembers, T)[1])));
	
	static if (lastDim > firstDim) {
	enum calculateStructDim = lastDim + 1;  // last member is largest
	} else {
	enum calculateStructDim = firstDim + 1;  // +1 the lowest dim
	}
	} else {
	enum calculateStructDim = 1;
	}
	} else {
	// For structs with more than 2 members, find minimum dimension and check against last member
	// Calculate based on the first and last members for this simplified implementation
	static if (__traits(compiles, typeof(__traits(getMember, T, __traits(allMembers, T)[0]))) && 
	__traits(compiles, typeof(__traits(getMember, T, __traits(allMembers, T)[__traits(allMembers, T).length - 1])))) {
	enum firstDim = dim!(typeof(__traits(getMember, T, __traits(allMembers, T)[0])));
	enum lastDim = dim!(typeof(__traits(getMember, T, __traits(allMembers, T)[__traits(allMembers, T).length - 1])));
	
	// Determine minimum of first and last member dims
	enum minDim = (firstDim < lastDim) ? firstDim : lastDim;
	
	static if (lastDim > minDim) {
	enum calculateStructDim = lastDim + 1;  // last member is largest
	} else {
	enum calculateStructDim = minDim + 1;  // +1 the lowest dim
	}
	} else {
	enum calculateStructDim = 1;
	}
	}
	} else {
	// If no accessible members or traits not available, treat as 0-dimensional
	enum calculateStructDim = 0;
	}
}



/**
	* Helper to check if a type is not a structure
	*/
enum isnotstructure(A) = !is(A == struct) && !is(A == class);

/**
	* Write USV function - template for writing data to USV format
	* T: data type to write
	* N: dimension (default -1 means auto-detect)
	* TO: conversion function alias (default void means std.conv.to)
	*/
void writeusv(T, int N = -1, alias TO = void)(T data, string file) {
	import std.file : write;
	
	string content;
	
	static if (N == -1) {
	enum actualDim = dim!T;
	content = formatUSV!(TO, actualDim, T)(data);
	} else {
	content = formatUSV!(TO, N, T)(data);
	}
	
	write(file, content);
}

/**
	* Read USV function - template for reading USV data
	* T: target data type to read into
	* N: dimension (default -1 means auto-detect)
	* TO: conversion function alias (default void means std.conv.to)
	*/
T readusv(T, int N = -1, alias TO = void)(string file) {
	import std.file : readText;
	
	string content = readText(file);
	
	static if (N == -1) {
	enum actualDim = dim!T;
	return parseUSV!(TO, actualDim, T)(content);
	} else {
	return parseUSV!(TO, N, T)(content);
	}
}

/**
	* Round trip test function - tests writing and reading data to/from USV format
	* Returns true if round trip is successful, false otherwise
	* Prints warnings for any failures
	*/
bool roundtriptest(T, int N = -1, alias TO = void)(T data) {
	import std.file : readText, tempDir, mkdir, exists;
	import std.path : buildPath;
	import std.stdio : writeln;
	import std.datetime : Clock;
	import std.string : format;
	
	// Create a temporary file name using timestamp
	long timestamp = Clock.currTime().stdTime();
	// Use std.conv.to for timestamp since it's internal and always needs string conversion
	import std.conv : to;
	string tempFile = buildPath(tempDir, "usv_test_" ~ to!string(timestamp) ~ ".usv");
	
	try {
	// Write the data
	writeusv!(T, N, TO)(data, tempFile);
	
	// Read the data back
	T readData = readusv!(T, N, TO)(tempFile);
	
	// Compare element by element
	bool success = compareElements!(T, T, TO)(data, readData);
	
	// Clean up the temp file
	import std.file : remove;
	if (tempFile.exists) {
	remove(tempFile);
	}
	
	return success;
	} catch (Exception e) {
	writeln("Warning: Exception during round trip test: ", e.msg);
	// Clean up the temp file if it exists
	import std.file : remove;
	if (tempFile.exists) {
	remove(tempFile);
	}
	return false;
	}
}

/**
	* Helper function to compare elements recursively
	*/
bool compareElements(T, U, alias TO = void)(T a, U b) {
	// For basic types, use direct comparison
	static if (is(T == U) && is(typeof(a == b))) {
	return a == b;
	} else static if (isArray!T && isArray!U && !isSomeString!T && !isSomeString!U) {
	// For arrays, compare length and each element
	if (a.length != b.length) {
	import std.stdio : writeln;
	writeln("Warning: Array lengths differ: ", a.length, " vs ", b.length);
	return false;
	}
	
	foreach (i, elem; a) {
	if (!compareElements!(typeof(elem), typeof(b[i]), TO)(elem, b[i])) {
	import std.stdio : writeln;
	writeln("Warning: Array element at index ", i, " differs");
	return false;
	}
	}
	return true;
	} else static if (isInputRange!T && isInputRange!U) {
	// For ranges, compare element by element
	import std.range.primitives : empty, front, popFront;
	auto rangeA = a;
	auto rangeB = b;
	
	while (!rangeA.empty && !rangeB.empty) {
	if (!compareElements!(typeof(rangeA.front), typeof(rangeB.front), TO)(rangeA.front, rangeB.front)) {
	import std.stdio : writeln;
	writeln("Warning: Range element differs");
	return false;
	}
	rangeA.popFront();
	rangeB.popFront();
	}
	
	if (!rangeA.empty || !rangeB.empty) {
	import std.stdio : writeln;
	writeln("Warning: Range lengths differ");
	return false;
	}
	
	return true;
	} else static if (isUserDefinedStruct!T || isUserDefinedStruct!U) {
	// For user-defined structs, check if they have opEquals defined
	static if (is(typeof(a.opEquals(b)))) {
	return a.opEquals(b);
	} else static if (is(typeof(a == b))) {
	return a == b;
	} else {
	// If no comparison operator is defined, return false
	import std.stdio : writeln;
	writeln("Warning: Cannot compare user-defined types without equality operator");
	return false;
	}
	} else {
	// For other types, try direct comparison
	return a == b;
	}
}

/**
	* Helper function to format data as USV based on dimension with TO conversion
	*/
string formatUSV(alias TO = void, int N, T)(T data) {
	static if (N == 1) {
	// Format 1D array as units
	static if (isInputRange!(T) && hasAssignableElements!T) {
	// If it's a range with assignable elements
	// Handle floating point ranges specially to preserve precision
	static if (is(typeof(data.front) == double) || is(typeof(data.front) == float)) {
	import std.string : format;
	string[] units;
	foreach (x; data) {
	static if (is(typeof(x) == double)) {
	units ~= format("%.17g", x); // double precision
	} else static if (is(typeof(x) == float)) {
	units ~= format("%.9g", x); // float precision
	} else {
	static if (isvoid!TO) {
	units ~= to!string(x);
	} else {
	static if (__traits(compiles, TO!string(x))) {
	units ~= TO!string(x);
	} else {
	// If TO can't handle this type, use default conversion
	units ~= to!string(x);
	}
	}
	}
	}
	return joinStrings(units, cast(char)unitSeparator);
	} else {
	static if (isvoid!TO) {
	string[] units = data.map!(x => to!string(x)).array;
	} else {
	string[] units = data.map!(x => TO!string(x)).array;
	}
	return joinStrings(units, cast(char)unitSeparator);
	}
	} else static if (isArray!T && __traits(compiles, data[0])) {
	// If it's an array with indexing support
	// Handle floating point arrays specially to preserve precision
	static if (is(T == double[]) || is(T == float[])) {
	import std.string : format;
	string[] units;
	foreach (x; data) {
	static if (is(T == double[])) {
	units ~= format("%.17g", x); // double precision
	} else static if (is(T == float[])) {
	units ~= format("%.9g", x); // float precision
	} else {
	static if (isvoid!TO) {
	units ~= to!string(x);
	} else {
	units ~= TO!string(x);
	}
	}
	}
	return joinStrings(units, cast(char)unitSeparator);
	} else {
	string[] units;
	foreach (x; data) {
	static if (isvoid!TO) {
	units ~= to!string(x);
	} else {
	static if (__traits(compiles, TO!string(x))) {
	units ~= TO!string(x);
	} else {
	// If TO can't handle this type, use default conversion
	units ~= to!string(x);
	}
	}
	}
	return joinStrings(units, cast(char)unitSeparator);
	}
	} else static if (isSomeString!T) {
	// If it's a string, return directly
	return data;
	} else {
	// For other types, try to convert directly
	static if (isvoid!TO) {
	return to!string(data);
	} else {
	return TO!string(data);
	}
	}
	} else static if (N == 2) {
	// Format 2D array as records
	return formatMultiDimensional!(TO, 2, recordSeparator, 1, T)(data);
	} else static if (N == 3) {
	// Format 3D array as groups
	return formatMultiDimensional!(TO, 3, groupSeparator, 2, T)(data);
	} else static if (N == 4) {
	// Format 4D array as files
	return formatMultiDimensional!(TO, 4, fileSeparator, 3, T)(data);
	} else {
	static if (isvoid!TO) {
	return to!string(data);
	} else {
	static if (__traits(compiles, TO!string(data))) {
	return TO!string(data);
	} else {
	return to!string(data);
	}
	}
	}
}

/**
	* Check if a type has assignable elements (for array-like access)
	*/
template hasAssignableElements(T) {
	static if (is(T == struct) || is(T == class)) {
	enum hasAssignableElements = __traits(compiles, { 
	T t; 
	auto x = t[0]; 
	});
	} else {
	enum hasAssignableElements = false;
	}
}

/**
	* Helper to format multi-dimensional arrays
	* Reduces code duplication between N==2, N==3, and N==4 cases
	*/
string formatMultiDimensional(alias TO, int currentDim, char separator, int nextDim, T)(T data) {
	static if (__traits(compiles, { foreach (element; data) {} })) {
	// If it supports foreach, use it
	string[] elements;
	foreach (element; data) {
	elements ~= formatUSV!(TO, nextDim, typeof(element))(element);
	}
	return joinStrings(elements, separator);
	} else static if (__traits(compiles, data.length) && __traits(compiles, data[0])) {
	// If it's indexable, use indexing
	string[] elements;
	for (size_t i = 0; i < data.length; i++) {
	elements ~= formatUSV!(TO, nextDim, typeof(data[0]))(data[i]);
	}
	return joinStrings(elements, separator);
	} else {
	// For other types, use default conversion
	static if (isvoid!TO) {
	return to!string(data);
	} else {
	static if (__traits(compiles, TO!string(data))) {
	return TO!string(data);
	} else {
	return to!string(data);
	}
	}
	}
}

/**
	* Helper function to parse USV data by dimension with TO conversion
	*/
T parseUSV(alias TO = void, int N, T)(string usvData) {
	// Find end of transmission if present and truncate there
	auto eotResult = usvData.find(cast(char)endOfTransmission);
	if (!eotResult.empty) {
	size_t eotPos = usvData.length - eotResult.length;
	usvData = usvData[0..eotPos];
	}
	
	static if (N == 1) {
	// Parse 1D - units
	auto units = usvData.splitter(cast(char)unitSeparator);
	
	// Different handling based on target type
	static if (is(T == string[])) {
	import std.array : array;
	return units.map!(a => a.idup).array;
	} else static if (is(T == double[]) || is(T == float[])) {
	// Handle floating point arrays with better precision handling
	T result;
	foreach (unit; units) {
	static if (is(T == double[])) {
	import std.conv : to;
	result ~= to!double(unit.idup);
	} else static if (is(T == float[])) {
	import std.conv : to;
	result ~= to!float(unit.idup);
	}
	}
	return result;
	} else static if (isArray!T && !isSomeString!T && __traits(compiles, T.init.length)) {
	// Handle array types
	import std.array : array;
	T result;
	static if (isvoid!TO) {
	result = units.map!(a => to!(typeof(result[0]))(a.idup)).array;
	} else {
	result = units.map!(a => TO!(typeof(result[0]))(a.idup)).array;
	}
	return result;
	} else static if (isUserDefinedStruct!T && __traits(compiles, {
	T t;
	t ~= typeof(units.front.idup)();
	t.length;
	})) {
	// Handle user-defined containers that support appending
	import std.array : array;
	import std.range.primitives : empty, front, popFront;
	
	T result;
	foreach (unit; units) {
	static if (isvoid!TO) {
	result ~= to!(typeof(result[0]))(unit.idup);
	} else {
	result ~= TO!(typeof(result[0]))(unit.idup);
	}
	}
	return result;
	} else {
	// For other types, return default constructed value
	T result;
	return result;
	}
	} else static if (N == 2) {
	// Parse 2D - records
	return parseMultiDimensional!(TO, 2, recordSeparator, T, 1)(usvData);
	} else static if (N == 3) {
	// Parse 3D - groups
	return parseMultiDimensional!(TO, 3, groupSeparator, T, 2)(usvData);
	} else static if (N == 4) {
	// Parse 4D - files
	return parseMultiDimensional!(TO, 4, fileSeparator, T, 3)(usvData);
	} else {
	// Default case for unknown dimensions
	T result;
	return result;
	}
}

/**
	* Helper to convert value to string using appropriate method
	*/
string toString(alias TO = void, T)(T x) {
	static if (isvoid!TO) {
	import std.conv : to;
	return to!string(x);
	} else {
	return TO!string(x);
	}
}

/**
	* Helper function to join strings with a separator
	*/
string joinStrings(string[] arr, char separator) {
	if (arr.length == 0) return "";
	
	string result = arr[0];
	for (int i = 1; i < arr.length; i++) {
	result ~= separator ~ arr[i];
	}
	return result;
}

/**
	* Helper to parse multi-dimensional arrays
	* Reduces code duplication between N==2, N==3, and N==4 cases
	*/
T parseMultiDimensional(alias TO, int currentDim, char separator, T, int nextDim)(string usvData) {
	static if (is(T == string[][])) { // For 2D string arrays
	string[][] result;
	auto elementStrings = usvData.splitter(separator);
	foreach (elementStr; elementStrings) {
	result ~= parseUSV!(TO, nextDim, string[])(elementStr);
	}
	return result;
	} else static if (is(T == string[][][])) { // For 3D string arrays
	string[][][] result;
	auto elementStrings = usvData.splitter(separator);
	foreach (elementStr; elementStrings) {
	result ~= parseUSV!(TO, nextDim, string[][])(elementStr);
	}
	return result;
	} else static if (is(T == string[][][][])) { // For 4D string arrays
	string[][][][] result;
	auto elementStrings = usvData.splitter(separator);
	foreach (elementStr; elementStrings) {
	result ~= parseUSV!(TO, nextDim, string[][][])(elementStr);
	}
	return result;
	} else {
	// For appendable containers (default case)
	T result;
	auto elementStrings = usvData.splitter(separator);
	static if (__traits(compiles, typeof(result[0]))) {
	alias ElementType = typeof(result[0]);
	foreach (elementStr; elementStrings) {
	static if (__traits(compiles, result ~= parseUSV!(TO, nextDim, ElementType)(elementStr))) {
	result ~= parseUSV!(TO, nextDim, ElementType)(elementStr);
	} else {
	// For complex user types, try to append to result
	import std.array : array;
	result ~= parseUSV!(TO, nextDim, ElementType)(elementStr);
	}
	}
	} else {
	// Fallback for types that don't support expected operations
	import std.array : array;
	// Just try with a default element if possible
	static if (__traits(compiles, result ~= parseUSV!(TO, nextDim, string)(elementStr))) {
	foreach (elementStr; elementStrings) {
	result ~= parseUSV!(TO, nextDim, string)(elementStr);
	}
	} else {
	// For types that don't support the operations we need, return default-constructed result
	T emptyResult;
	return emptyResult;
	}
	}
	return result;
	}
}

/**
 * Safe writefile function that tests if data survives the round trip
 * Returns true if data can be written and read back successfully, false otherwise
 */
bool safeWriteFile(T, int N = -1, alias TO = void)(T data, string file) {
	import std.file : write;
	
	try {
		// Write the data
		string content;
		
		static if (N == -1) {
			enum actualDim = dim!T;
			content = formatUSV!(TO, actualDim, T)(data);
		} else {
			content = formatUSV!(TO, N, T)(data);
		}
		
		write(file, content);
		
		// Now read it back to verify the round trip
		T readData;
		
		static if (N == -1) {
			readData = readusv!(T, -1, TO)(file);
		} else {
			readData = readusv!(T, N, TO)(file);
		}
		
		// Compare original and read data
		return compareElements!(T, T, TO)(data, readData);
		
	} catch (Exception e) {
		import std.stdio : writeln;
		writeln("Safe writefile failed with exception: ", e.msg);
		return false;
	}
}

unittest {
	// Test the templates work correctly
	static assert(dim!(int[]) == 1);
	static assert(dim!(int[][]) == 2);
	static assert(dim!(int[10][10]) == 2);
	
	writeln("Template tests passed!");
}