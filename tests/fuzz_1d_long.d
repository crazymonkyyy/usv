import usv;
import std.stdio;
import std.random;

void main() {
	writeln("Fuzz testing 1D long arrays with round trip...");
	
	// Generate random long arrays for fuzzing
	auto rnd = Random(11223);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 50, rnd);  // Random size between 1-50
	long[] testData;
	
	// Fill with random values
	foreach (j; 0..size) {
	long val = cast(long)uniform(0, 1_000_000, rnd);
	// Add some negative values too
	if (uniform(0, 2, rnd) == 1) val = -val;
	testData ~= val;
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for long array");
	allPassed = false;
	}
	}
	
	writeln("Long 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}