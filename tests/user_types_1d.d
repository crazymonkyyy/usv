import usv;
import common;

// User-defined types for 1D (UserItem defined in common.d)

// 1D with user types: Array of user-defined structs
void testUser1d() {
	// Example: 1D data with user-defined types
	UserItem[] items = [
	UserItem("item1", 100),
	UserItem("item2", 200),
	UserItem("item3", 300)
	];
	
	// This should be 1D: array of user-defined structs
	// Each struct is treated as a unit in USV format
}