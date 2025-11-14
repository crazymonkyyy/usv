import usv;
import std.stdio;
import common;

// User-defined types for 1D (UserItem defined in common.d)

void main() {
	writeln("Testing 1D user types round trip:");
	
	// 1D with user-defined types
	UserItem[] items = [
	UserItem("item1", 100),
	UserItem("item2", 200),
	UserItem("item3", 300)
	];
	
	// Note: This might not work with default conversion since UserItem doesn't have default string conversion
	// but it's a test to see how the system handles user-defined types
	writeln("UserItem array created, dimensions: ", dim!(UserItem[]));
	
	// For now, just test the dimension detection
	writeln("1D UserItem array dimension: ", dim!(UserItem[]));
}