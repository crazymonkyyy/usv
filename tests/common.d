/**
	* Common test utilities and structures for USV tests
	* Contains shared test utility structures that are used across multiple test files
	*/

// A generic container for testing purposes
struct Container(T) {
	T[] data;
	
	// Basic container operations
	void add(T item) {
	data ~= item;
	}
	
	ref T opIndex(size_t i) {
	return data[i];
	}
	
	@property size_t length() {
	return data.length;
	}
	
	@property bool empty() {
	return data.length == 0;
	}
	
	void clear() {
	data.length = 0;
	}
}

// A wrapper for testing nested structures
struct Wrapper(T) {
	T value;
	
	this(T val) {
	value = val;
	}
}

// A range-like structure for testing
struct ContainerRange(T) {
	T[] data;
	
	@property bool empty() {
	return data.length == 0;
	}
	
	@property ref T front() {
	return data[0];
	}
	
	void popFront() {
	data = data[1 .. $];
	}
	
	@property size_t length() {
	return data.length;
	}
}

// A user item for testing
struct UserItem {
	string name;
	int value;
}

// A simple appendable container for testing
struct SimpleAppendable(T) {
	T[] data;
	
	// Support append operations
	SimpleAppendable opBinary(string op)(ref const T value)
	if (op == "~") 
	{
	data ~= value;
	return this;
	}
	
	ref T opIndex(size_t i) {
	return data[i];
	}
	
	@property size_t length() {
	return data.length;
	}
}

// A range-like structure for testing
struct SimpleRange(T) {
	private T[] data;
	private size_t pos;
	
	// Basic range interface
	@property bool empty() { return pos >= data.length; }
	@property ref T front() { return data[pos]; }
	void popFront() { pos++; }
}

// A node structure for linked list testing
struct Node(T) {
	T data;
	Node!T* next;
}

// A linked list structure for testing
struct LinkedList(T) {
	Node!T* head;
	
	void append(T value) {
	auto newNode = new Node!T;
	newNode.data = value;
	newNode.next = null;
	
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
	
	T opIndex(size_t index) {
	auto current = head;
	for (size_t i = 0; i < index && current !is null; i++) {
	current = current.next;
	}
	if (current is null) {
	import std.exception : enforce;
	enforce(0, "Index out of bounds");
	}
	return current.data;
	}
	
	@property size_t length() {
	size_t count = 0;
	auto current = head;
	while (current !is null) {
	count++;
	current = current.next;
	}
	return count;
	}
}

// A structure for testing linked list of rings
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
}

// A person structure for testing
struct Person {
	string name;
	int age;
}

// A ring array structure for testing (similar to one in datastructures.d but simplified for tests)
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
	
	@property size_t length() const {
	return count;
	}
}