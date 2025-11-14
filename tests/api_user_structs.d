import usv;
import api_examples;

// User struct examples from api.md (defined in api_examples.d)

void main() {
	import std.stdio;
	
	writeln("Testing user struct dimensions as per api.md:");
	
	// According to api.md:
	// myarray{int[] data}: int[] has dim 1, so struct should have dim 2 (but can be flattened by 1 layer)
	// colorscheme{string name, int[16] colors}: both have dim 1, so struct should be dim 2
	
	writeln("myarray dimension (current implementation): ", dim!(myarray));
	writeln("colorscheme dimension (current implementation): ", dim!(colorscheme));
	
	writeln("int[] dimension: ", dim!(int[]));
	writeln("int[16] dimension: ", dim!(int[16]));
	writeln("string dimension: ", dim!(string));
	
	// Create instances
	myarray myArrayInstance = myarray([1, 2, 3, 4, 5]);
	colorscheme colorSchemeInstance = colorscheme("default", [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]);
	
	writeln("User struct examples created successfully");
	
	// For user-defined structs, users need to specify N explicitly
	// This is also valid according to api.md "N=-1 optionally allow dim to be overloaded in case inference of user data types fails"
}