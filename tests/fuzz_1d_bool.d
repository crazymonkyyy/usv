import usv;
import std.stdio;
import std.random;

void main() {
	writeln("Fuzz testing 1D bool arrays with round trip...");
	
	// Generate random bool arrays for fuzzing
	auto rnd = Random(77889);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 100, rnd);  // Random size between 1-100
	bool[] testData;
	
	// Fill with random values
	foreach (j; 0..size) {
	bool val = uniform(0, 2, rnd) == 1;
	testData ~= val;
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for bool array");
	allPassed = false;
	}
	}
	
	writeln("Bool 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}