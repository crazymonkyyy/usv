import usv;

// 3D test: Array of arrays of arrays (groups of records)
void test3d() {
	// Example: 3D data representing multiple tables (groups of records)
	string[][][] multipleTables = [
	[  // First group (e.g., employees table)
	["ID", "Name", "Position"],              // Header record
	["001", "Alice", "Engineer"],            // Data record
	["002", "Bob", "Designer"]               // Data record
	],
	[  // Second group (e.g., departments table)
	["DeptID", "Name", "Budget"],            // Header record
	["D01", "Engineering", "1000000"],       // Data record
	["D02", "Design", "800000"]              // Data record
	]
	];
	
	// This should be 3D: units in records in groups
}