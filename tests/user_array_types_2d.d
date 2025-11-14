import usv;
import common;

// User-defined array types for 2D
struct RingArray(T) {
	T[] data;
	size_t head;
	size_t count;
	
	this(size_t capacity) {
	data = new T[capacity];
	head = 0;
	count = 0;
	}
	
	void push(T item) {
	if (count < data.length) {
	data[(head + count) % data.length] = item;
	count++;
	} else {
	data[head] = item;
	head = (head + 1) % data.length;
	}
	}
	
	T opIndex(size_t i) {
	return data[(head + i) % data.length];
	}
}

// Node and LinkedList defined in common.d

// 2D with user array types: Array of arrays of custom containers
void testUserArray2d() {
	// Array of ring arrays
	auto ring1 = RingArray!string(3);
	ring1.push("name");
	ring1.push("value");
	ring1.push("type");
	
	auto ring2 = RingArray!string(3);
	ring2.push("item1");
	ring2.push("100");
	ring2.push("A");
	
	RingArray!string[] ringRecords = [ring1, ring2];
	
	// Array of linked lists
	auto ll1 = LinkedList!string();
	ll1.append("header1");
	ll1.append("header2");
	
	auto ll2 = LinkedList!string();
	ll2.append("data1");
	ll2.append("data2");
	
	LinkedList!string[] listRecords = [ll1, ll2];
	
	// Complex nested: ring arrays of ring arrays
	RingArray!(RingArray!int) nestedRings;
}