import usv;
import std.stdio;
import std.conv : to;

// Test struct to understand how std.conv.to should work on elements
struct SimpleElement {
	string name;
	int value;
	
	// Define a toString method for proper conversion
	string toString() const {
	import std.format : format;
	return format("%s:%d", name, value);
	}
}

void main() {
	writeln("Testing element conversion with std.conv.to:");
	
	// Create test data
	SimpleElement[] elements = [
	SimpleElement("first", 100),
	SimpleElement("second", 200)
	];
	
	writeln("Original elements:");
	foreach(e; elements) {
	writeln("  ", e.name, ":", e.value);
	}
	
	// Test dimension detection
	writeln("Dimension of SimpleElement[]: ", dim!(SimpleElement[]));
	
	// Manually convert elements to strings - this is what should happen internally
	string[] stringElements;
	foreach(e; elements) {
	stringElements ~= e.toString();  // Use toString method
	}
	
	writeln("Converted to strings manually:");
	foreach(s; stringElements) {
	writeln("  ", s);
	}
	
	// The issue is that std.conv.to can't convert a SimpleElement directly to string
	// It needs to use the element's own toString method or have specialized conversion
}