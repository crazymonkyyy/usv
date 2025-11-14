import usv;
import common;

// User-defined array types for 4D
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

struct RingLinkedList(T) {
	LinkedList!(RingArray!T) rings;
	
	void addRing(RingArray!T ring) {
	rings.append(ring);
	}
	
	RingArray!T[] getRingsAsArray() {
	// Convert linked list of rings to array representation
	RingArray!T[] result;
	auto current = rings.head;
	while (current !is null) {
	result ~= current.data;
	current = current.next;
	}
	return result;
	}
}

// 4D with user array types: Files of groups of records of custom containers
void testUserArray4d() {
	// Create ring arrays first for the first file
	auto r1f1g1 = RingArray!string(2);
	r1f1g1.push("id");
	r1f1g1.push("desc");
	
	auto r2f1g1 = RingArray!string(2);
	r2f1g1.push("001");
	r2f1g1.push("first");
	
	// Create ring arrays for the second file
	auto r1f2g1 = RingArray!string(3);
	r1f2g1.push("code");
	r1f2g1.push("info");
	r1f2g1.push("status");
	
	auto r2f2g1 = RingArray!string(3);
	r2f2g1.push("A");
	r2f2g1.push("alpha");
	r2f2g1.push("active");
	
	// Array of arrays of arrays of arrays using custom containers
	RingArray!string[][][] ringFiles = [
	[[r1f1g1, r2f1g1]],  // First file
	[[r1f2g1, r2f2g1]]   // Second file
	];
	
	// Complex nested structure: Create RingLinkedList first
	auto ringLL = RingLinkedList!string();
	auto ringForLL = RingArray!string(2);
	ringForLL.push("title");
	ringForLL.push("content");
	ringLL.addRing(ringForLL);
	
	// Complex nested structure: Array of RingLinkedList containers
	RingLinkedList!string[][][] complexFiles = [[[ringLL]]];
}