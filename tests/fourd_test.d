import usv;

// 4D test: Array of arrays of arrays of arrays (files of groups)
void test4d() {
	// Example: 4D data representing multiple files, each containing multiple tables
	string[][][][] multipleFiles = [
	[  // First file (e.g., 2023 data)
	[  // First group in file (e.g., sales data)
	["Date", "Product", "Amount"],
	["2023-01-01", "Widget", "100"],
	["2023-01-02", "Gadget", "250"]
	],
	[  // Second group in file (e.g., inventory data)
	["Item", "Stock", "Location"],
	["Widget", "50", "Warehouse A"],
	["Gadget", "30", "Warehouse B"]
	]
	],
	[  // Second file (e.g., 2024 data)
	[  // First group in file (e.g., sales data)
	["Date", "Product", "Amount"],
	["2024-01-01", "Widget", "120"],
	["2024-01-02", "Gadget", "280"]
	],
	[  // Second group in file (e.g., inventory data)
	["Item", "Stock", "Location"],
	["Widget", "60", "Warehouse A"],
	["Gadget", "40", "Warehouse B"]
	]
	]
	];
	
	// This should be 4D: units in records in groups in files
}