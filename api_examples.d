/**
	* API example structures from the USV specification
	* Contains the user-defined struct examples as per the API documentation
	*/

module api_examples;

// User struct examples from api.md specification
struct myarray {
	int[] data;  // as a wrapper can be "flattened" by 1 layer
}

struct colorscheme {
	string name;     // name is meta data
	int[16] colors;  // but there's a fixed number of "cells" needed to parse it
}