import usv;
import std.stdio;
import std.random;

void main() {
	writeln("Fuzz testing 1D float arrays with round trip...");
	
	// Generate random float arrays for fuzzing
	auto rnd = Random(44556);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 50, rnd);  // Random size between 1-50
	float[] testData;
	
	// Fill with random values
	foreach (j; 0..size) {
	float val = uniform(0.0f, 1000.0f, rnd);
	// Add some negative values too
	if (uniform(0, 2, rnd) == 1) val = -val;
	testData ~= val;
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for float array");
	allPassed = false;
	}
	}
	
	writeln("Float 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}