import usv;
import common;

// User-defined types for 2D (Person defined in common.d)

struct Product {
	string id;
	string name;
	double price;
}

// 2D with user types: Array of arrays of user-defined structs
void testUser2d() {
	// Example: 2D data with user-defined types
	Person[][] personGroups = [
	[  // First record
	Person("Alice", 30),
	Person("Bob", 25)
	],
	[  // Second record  
	Person("Charlie", 35),
	Person("Diana", 28)
	]
	];
	
	// Another example with different user type
	Product[][] productGroups = [
	[  // First record
	Product("P001", "Widget", 19.99),
	Product("P002", "Gadget", 29.99)
	],
	[  // Second record
	Product("P003", "Tool", 39.99),
	Product("P004", "Device", 49.99)
	]
	];
	
	// This should be 2D: records of user-defined structs
}