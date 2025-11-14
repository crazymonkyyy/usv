import usv;
import std.stdio;
import std.random;
import std.string;

void main() {
	writeln("Fuzz testing 1D string arrays with round trip...");
	
	// Generate random string arrays for fuzzing
	auto rnd = Random(54321);  // Fixed seed for reproducible tests
	
	bool allPassed = true;
	foreach (i; 0..10) {  // Run 10 fuzz tests
	int size = uniform(1, 50, rnd);  // Random size between 1-50
	string[] testData;
	
	// Fill with random strings
	foreach (j; 0..size) {
	int strLen = uniform(1, 20, rnd);
	string randomStr = "";
	foreach (k; 0..strLen) {
	char c = cast(char)uniform('a', 'z'+1, rnd);
	randomStr ~= c;
	}
	testData ~= randomStr;
	}
	
	bool success = roundtriptest(testData);
	if (!success) {
	writeln("Fuzz test ", i, " failed for string array");
	allPassed = false;
	}
	}
	
	writeln("String 1D fuzz tests: ", allPassed ? "PASSED" : "FAILED");
}