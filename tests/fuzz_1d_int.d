import usv;
import std.stdio;
import std.random;

void main() {
	writeln("Fuzz testing 1D int arrays with round trip...");
	
	// Generate random int arrays for fuzzing
	auto rnd = Random(12345);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 100, rnd);  // Random size between 1-100
	int[] testData;
	
	// Fill with random values
	foreach (j; 0..size) {
	testData ~= cast(int)uniform(-10000, 10000, rnd);
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for int array");
	allPassed = false;
	}
	}
	
	writeln("Int 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}