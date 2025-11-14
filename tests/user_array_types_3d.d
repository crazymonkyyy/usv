import usv;
import common;

// User-defined array types for 3D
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

struct LinkedListOfRings(T) {
	LinkedList!(RingArray!T) rings;
	
	void addRing(RingArray!T ring) {
	rings.append(ring);
	}
}

// 3D with user array types: Groups of records of custom containers
void testUserArray3d() {
	// Create ring arrays first
	auto r1g1 = RingArray!string(3);
	r1g1.push("type");
	r1g1.push("count");
	
	auto r2g1 = RingArray!string(3);
	r2g1.push("fruit");
	r2g1.push("5");
	
	auto r1g2 = RingArray!string(2);
	r1g2.push("name");
	r1g2.push("size");
	
	auto r2g2 = RingArray!string(2);
	r2g2.push("box1");
	r2g2.push("large");
	
	// Array of arrays of arrays using custom containers
	RingArray!string[][] ringGroups = [
	[r1g1, r2g1],  // First group
	[r1g2, r2g2]   // Second group
	];
	
	// Linked list of rings
	auto ringList = LinkedListOfRings!string();
	auto ring1 = RingArray!string(2);
	ring1.push("id");
	ring1.push("name");
	ringList.addRing(ring1);
	
	LinkedListOfRings!string[] ringListGroups = [
	ringList
	];
}