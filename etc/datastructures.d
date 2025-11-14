import usv;

// Basic test data structures as mentioned in api.md
// dim, as usv is optionally upto 4d its important to discover the D-ness of user data types:

// Basic arrays for dimension testing
int[] oneD = [1, 2, 3];                    // 1d
int[][] twoD = [[1, 2], [3, 4]];          // 2d
int[][][] threeD = [[[1, 2]], [[3, 4]]];  // 3d
int[][][][] fourD = [[[[1, 2]]], [[[3, 4]]]]; // 4d

// Static arrays
int[10][10] staticTwoD;                    // 2d (as mentioned: int[10][10] 2d)

// String arrays (strings are a fundmental data type)
string[] string1D = ["apple", "banana"];   // 1d (strings are a fundmental data type)

// User struct examples from api.md
struct myarray {
	int[] data;  // as a wrapper can be "flattened" by 1 layer
}

struct colorscheme {
	string name;     // name is meta data
	int[16] colors;  // but there's a fixed number of "cells" needed to parse it
}

// Example instances
myarray myArrayInstance = myarray([1, 2, 3, 4, 5]);
colorscheme colorSchemeInstance = colorscheme("default", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]);

// Ring array structure (simplified for USV compatibility)
struct RingArray(T) {
	T[] data;
	size_t head;
	size_t count;
	size_t capacity;
	
	this(size_t cap) {
	data = new T[cap];
	head = 0;
	count = 0;
	capacity = cap;
	}
	
	void push(T item) {
	if (count < capacity) {
	data[(head + count) % capacity] = item;
	count++;
	} else {
	data[head] = item;
	head = (head + 1) % capacity;
	}
	}
	
	T opIndex(size_t i) const {
	if (i >= count) {
	import std.exception : enforce;
	enforce(false, "Index out of range");
	}
	return data[(head + i) % capacity];
	}
	
	size_t length() const {
	return count;
	}
	
	// For USV compatibility - make it work with standard conversions
	string toString() const {
	import std.array : array;
	import std.string : join;
	import std.conv : to;
	string[] temp = new string[count];
	for(size_t i = 0; i < count; i++) {
	temp[i] = to!string(this[i]);
	}
	return temp.join(",");
	}
}

// Example: user structs dim should be +1 the lowest member dim EXCEPT if the last memeber is the largest
// For myarray: int[] data has dim 1, so struct should have dim 2 (but can be flattened by 1 layer)
// For colorscheme: string name has dim 1, int[16] has dim 1, so struct should be dim 2

void main() {
	import std.stdio;
	
	writeln("Data Structures for USV Testing:");
	writeln("1D int array dimension: ", dim!(int[]));
	writeln("2D int array dimension: ", dim!(int[][]));
	writeln("3D int array dimension: ", dim!(int[][][]));
	writeln("4D int array dimension: ", dim!(int[][][][]));
	writeln("Static 2D int array dimension: ", dim!(int[10][10]));
	writeln("String 1D array dimension: ", dim!(string[]));
	
	// As per api.md, user structs dim should be understood differently
	writeln("MyArray struct isnotstructure: ", isnotstructure!(myarray));
	writeln("ColorScheme struct isnotstructure: ", isnotstructure!(colorscheme));
	
	writeln("isvoid!void: ", isvoid!void);
	writeln("isnotstructure!(int[])): ", isnotstructure!(int[]));
	writeln("isnotstructure!(string[][])): ", isnotstructure!(string[][]));
	
	// Test RingArray dimension
	writeln("RingArray!int dimension: ", dim!(RingArray!int));
	
	// Example of the struct flattening concept from api.md
	// myarray{int[] data} can be "flattened" by 1 layer since the wrapper just contains an array
	// This affects how dimension should be interpreted for user types
}