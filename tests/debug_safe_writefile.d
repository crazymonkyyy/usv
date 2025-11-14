/**
 * Debug test for safe writefile functionality to understand why user struct returns false
 */
import usv;
import std.stdio;
import std.conv : to;
import std.file : remove, exists;
import std.path : buildPath;
import std.datetime : Clock;

// Test struct for verification
struct TestStruct {
    string name;
    int value;
    double[] values;
}

void main() {
    writeln("Debugging safe writefile functionality...\n");
    
    // Manual test
    writeln("=== Manual Roundtrip Test ===");
    TestStruct[] testStructs = [
        TestStruct("first", 100, [1.1, 2.2, 3.3]),
        TestStruct("second", 200, [4.4, 5.5])
    ];
    
    // Write manually
    writeusv(testStructs, "debug_struct.usv");
    writeln("  Data written manually");
    
    // Read manually
    auto readData = readusv!(TestStruct[], -1)("debug_struct.usv");
    writeln("  Data read back manually");
    
    // Check data
    writeln("  Original array length: ", testStructs.length);
    writeln("  Read array length: ", readData.length);
    
    if (testStructs.length > 0 && readData.length > 0) {
        writeln("  Original[0]: name='", testStructs[0].name, "' value=", testStructs[0].value, 
                " values=", testStructs[0].values);
        writeln("  Read[0]: name='", readData[0].name, "' value=", readData[0].value, 
                " values=", readData[0].values);
    }
    
    // Compare manually
    bool manualCompare = compareElements!(TestStruct[], TestStruct[])(testStructs, readData);
    writeln("  Manual comparison result: ", manualCompare);
    
    // Now test with safeWriteFile
    writeln("\n=== Safe Writefile Test ===");
    bool safeResult = safeWriteFile(testStructs, "debug_safe.usv");
    writeln("  Safe writefile result: ", safeResult);
    
    // Cleanup
    writeln("\n=== Cleanup ===");
    if ("debug_struct.usv".exists) remove("debug_struct.usv");
    if ("debug_safe.usv".exists) remove("debug_safe.usv");
    writeln("  Temporary files removed");
}