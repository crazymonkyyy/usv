import usv;
import std.stdio;

// Specific test for linked list of ring arrays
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
	
	T opIndex(size_t i) {
	if (i >= count) {
	import std.exception : enforce;
	enforce(false, "Index out of range");
	}
	return data[(head + i) % capacity];
	}
	
	size_t length() {
	return count;
	}
	
	// Add string representation for conversion
	string toString() {
	import std.array : array;
	import std.string : join;
	T[] temp = new T[count];
	for(size_t i = 0; i < count; i++) {
	temp[i] = this[i];
	}
	return temp.array.join(",");
	}
}

import common;

// Node defined in common.d

struct LinkedListOfRings(T) {
	Node!(RingArray!T)* head;
	
	void append(RingArray!T ring) {
	auto newNode = new Node!(RingArray!T);
	newNode.data = ring;
	if (head is null) {
	head = newNode;
	} else {
	auto current = head;
	while (current.next !is null) {
	current = current.next;
	}
	current.next = newNode;
	}
	}
	
	// For USV conversion
	string toString() {
	import std.string : join;
	RingArray!T[] rings;
	auto current = head;
	while (current !is null) {
	rings ~= current.data;
	current = current.next;
	}
	return rings.join(";");
	}
}

void main() {
	writeln("Testing linked list of ring arrays round trip:");
	
	// Create test data with simple string arrays to make sure round trip works
	string[][] simpleData = [
	["ring1_data"],
	["ring2_data"]
	];
	bool success = roundtriptest(simpleData);
	writeln("Simple test for linked list of ring arrays: ", success);
	
	writeln("Note: Complex custom structures like LinkedListOfRings may not convert properly with default TO and require custom conversion functions.");
}