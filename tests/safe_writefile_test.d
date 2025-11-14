/**
 * Test for safe writefile function that ensures data survives round trip
 */
import usv;
import std.stdio;
import std.conv : to;
import std.file : remove, exists;
import std.path : buildPath;
import std.datetime : Clock;

// Safe writefile function that tests if data survives the round trip
bool safeWriteFile(T, int N = -1, alias TO = void)(T data, string file) {
    import std.file : write;
    
    try {
        // Write the data
        string content;
        
        static if (N == -1) {
            enum actualDim = dim!T;
            content = formatUSV!(TO, actualDim, T)(data);
        } else {
            content = formatUSV!(TO, N, T)(data);
        }
        
        write(file, content);
        
        // Now read it back to verify the round trip
        T readData;
        
        static if (N == -1) {
            readData = readusv!(T, -1, TO)(file);
        } else {
            readData = readusv!(T, N, TO)(file);
        }
        
        // Compare original and read data
        return compareElements!(T, T, TO)(data, readData);
        
    } catch (Exception e) {
        writeln("Safe writefile failed with exception: ", e.msg);
        return false;
    }
}

// Test struct for verification
struct TestStruct {
    string name;
    int value;
    double[] values;
}

void main() {
    writeln("Testing safe writefile functionality...\n");
    
    // Test 1: Basic array types
    writeln("=== Test 1: Basic Array Types ===");
    int[] intArray = [1, 2, 3, 4, 5];
    bool intSuccess = safeWriteFile(intArray, "temp_int_array.usv");
    writeln("  Int array round trip: ", intSuccess);
    
    string[] stringArray = ["hello", "world", "usv"];
    bool stringSuccess = safeWriteFile(stringArray, "temp_string_array.usv");
    writeln("  String array round trip: ", stringSuccess);
    
    // Test 2: 2D arrays
    writeln("\n=== Test 2: 2D Array Types ===");
    string[][] string2d = [
        ["Name", "Age", "City"],
        ["John", "30", "New York"],
        ["Jane", "25", "LA"]
    ];
    bool success2d = safeWriteFile(string2d, "temp_2d_array.usv");
    writeln("  2D string array round trip: ", success2d);
    
    // Test 3: User-defined struct
    writeln("\n=== Test 3: User-Defined Struct ===");
    TestStruct[] testStructs = [
        TestStruct("first", 100, [1.1, 2.2, 3.3]),
        TestStruct("second", 200, [4.4, 5.5])
    ];
    bool structSuccess = safeWriteFile(testStructs, "temp_struct_array.usv");
    writeln("  User-defined struct array round trip: ", structSuccess);
    
    // Test 4: With custom TO function
    writeln("\n=== Test 4: Custom TO Function ===");
    int[] customArray = [10, 20, 30, 40];
    bool customSuccess = safeWriteFile!(int[], -1, void)(customArray, "temp_custom.usv");
    writeln("  Array with default TO function: ", customSuccess);
    
    // Test 5: 3D array
    writeln("\n=== Test 5: 3D Array ===");
    string[][][] string3d = [
        [
            ["type", "count"],
            ["fruit", "5"]
        ],
        [
            ["name", "size"],
            ["box1", "large"]
        ]
    ];
    bool success3d = safeWriteFile(string3d, "temp_3d_array.usv");
    writeln("  3D string array round trip: ", success3d);
    
    // Cleanup temporary files
    writeln("\n=== Cleanup ===");
    string[] tempFiles = [
        "temp_int_array.usv",
        "temp_string_array.usv", 
        "temp_2d_array.usv",
        "temp_struct_array.usv",
        "temp_custom.usv",
        "temp_3d_array.usv"
    ];
    
    foreach(file; tempFiles) {
        if (file.exists) {
            remove(file);
            writeln("  Removed: ", file);
        }
    }
    
    writeln("\nSafe writefile tests completed!");
}