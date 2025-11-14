// Enhanced test data structures for dim template testing
import usv;

// Basic types for verification
static assert(dim!(int) == 0);
static assert(dim!(string) == 0);  // strings are fundamental as per api.md

// Array types
static assert(dim!(int[]) == 1);
static assert(dim!(int[][]) == 2);
static assert(dim!(int[10]) == 1);
static assert(dim!(int[10][5]) == 2);

import common;

// User-defined structs from api.md (defined in common.d)

import common;

// Test range-like types (SimpleRange defined in common.d)

import common;

// Appending container (defined in common.d)

import common;

// Nested container structure
struct NestedContainer(T) {
	SimpleAppendable!(T[]) data;  // Should be 2D container (1D array of 1D arrays)
}

// Complex nested structure
struct ComplexStructure {
	int[] primaryData;      // 1D
	int[][] secondaryData;  // 2D
	string metadata;        // 0D
	// Overall should be 2D based on highest nested dimension?
}

// Ring array implementation
struct RingArray(T) {
	private T[] buffer;
	private size_t head;
	private size_t count;
	private size_t capacity;
	
	this(size_t size) {
	buffer = new T[size];
	capacity = size;
	head = 0;
	count = 0;
	}
	
	void push(T item) {
	if (count < capacity) {
	buffer[(head + count) % capacity] = item;
	count++;
	} else {
	buffer[head] = item;
	head = (head + 1) % capacity;
	}
	}
	
	@property T opIndex(size_t i) {
	return buffer[(head + i) % capacity];
	}
	
	@property size_t length() {
	return count;
	}
}

import common;

// Linked list implementation (LinkedList defined in common.d)

void main() {
	import std.stdio;
	
	writeln("Testing basic dims:");
	writeln("int dim: ", dim!(int));
	writeln("string dim: ", dim!(string));
	writeln("int[] dim: ", dim!(int[]));
	writeln("int[][] dim: ", dim!(int[][]));
	writeln("int[10] dim: ", dim!(int[10]));
	
	writeln("\nTesting user struct dims:");
	writeln("myarray dim: ", dim!(myarray));
	writeln("colorscheme dim: ", dim!(colorscheme));
	
	writeln("\nTesting range-like dims:");
	writeln("SimpleRange!int dim: ", dim!(SimpleRange!int));
	writeln("SimpleRange!(int[]) dim: ", dim!(SimpleRange!(int[])));
	
	writeln("\nTesting appending container dims:");
	writeln("SimpleAppendable!int dim: ", dim!(SimpleAppendable!int));
	writeln("SimpleAppendable!(int[]) dim: ", dim!(SimpleAppendable!(int[])));
	
	writeln("\nTesting container range dims:");
	writeln("ContainerRange!int dim: ", dim!(ContainerRange!int));
	writeln("ContainerRange!(int[]) dim: ", dim!(ContainerRange!(int[])));
	
	writeln("\nTesting nested structure dims:");
	writeln("NestedContainer!int dim: ", dim!(NestedContainer!int));
	writeln("ComplexStructure dim: ", dim!(ComplexStructure));
	
	writeln("\nTesting specific implementations:");
	writeln("RingArray!int dim: ", dim!(RingArray!int));
	writeln("LinkedList!int dim: ", dim!(LinkedList!int));
	
	writeln("Enhanced test data structures created successfully");
}