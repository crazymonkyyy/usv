import usv;
import common;

// Test the linked list of ring arrays
void main() {
	// Create a linked list containing multiple ring arrays
	LinkedListOfRings!string list;
	
	// Add first ring array
	auto ring1 = RingArray!string(3);
	ring1.push("name");
	ring1.push("age");
	ring1.push("city");
	list.append(ring1);
	
	// Add second ring array
	auto ring2 = RingArray!string(3);
	ring2.push("john");
	ring2.push("30");
	ring2.push("NYC");
	list.append(ring2);
	
	// This creates a complex user data structure that would need special handling
	// in the dimension detection logic according to api.md
}