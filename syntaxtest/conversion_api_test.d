import usv;
import std.stdio;
import std.conv : to;

// Define a custom conversion function for user types
string customToString(SimpleElement e) {
	import std.format : format;
	return format("%s:%d", e.name, e.value);
}

struct SimpleElement {
	string name;
	int value;
}

void main() {
	writeln("Testing API with custom TO function:");
	
	SimpleElement[] elements = [
	SimpleElement("item1", 10),
	SimpleElement("item2", 20)
	];
	
	writeln("Testing dimension: ", dim!(SimpleElement[]));
	writeln("isvoid!void: ", isvoid!void);
	writeln("isnotstructure!(SimpleElement[]): ", isnotstructure!(SimpleElement[]));
	
	// Test what happens when we try to use a custom TO function
	// This would be the intended usage of the TO parameter in the API
}