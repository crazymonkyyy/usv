import usv;
import std.stdio;
import std.random;

void main() {
	writeln("Fuzz testing 1D double arrays with round trip...");
	
	// Generate random double arrays for fuzzing
	auto rnd = Random(98765);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 50, rnd);  // Random size between 1-50
	double[] testData;
	
	// Fill with random values
	foreach (j; 0..size) {
	double val = uniform(0.0, 1000.0, rnd);
	// Add some negative values too
	if (uniform(0, 2, rnd) == 1) val = -val;
	testData ~= val;
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for double array");
	allPassed = false;
	}
	}
	
	writeln("Double 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}