import usv;
import std.stdio;

void main() {
	writeln("TO Implementation: Default Behavior");
	
	// Using default TO=void which internally uses std.conv.to
	string[] stringData = ["hello", "world", "test"];
	bool success = roundtriptest(stringData);
	writeln("String array with default TO: ", success);
	
	int[] intData = [1, 2, 3, 4, 5];
	bool intSuccess = roundtriptest(intData);
	writeln("Int array with default TO: ", intSuccess);
	
	writeln("This demonstrates the default TO behavior (using std.conv.to internally).");
	writeln("This is equivalent to a TO that 'ignores' custom conversion and uses standard conversion.");
}