import usv;

// User-defined array types for 1D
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

// 1D with user array types: Array of custom containers
void testUserArray1d() {
	// Example: 1D with ring array
	RingArray!string ring = RingArray!string(5);
	ring.push("first");
	ring.push("second");
	ring.push("third");
	
	// Array of ring arrays
	RingArray!string[] ringArray = [ring, RingArray!string(3)];
	
	// A simple wrapper struct that can be "flattened" by 1 layer as mentioned in api.md
	struct MyArray(T) {
	T[] data;
	}
	
	MyArray!int myWrappedArray = MyArray!int([1, 2, 3, 4, 5]);
}