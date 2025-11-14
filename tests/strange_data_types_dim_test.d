/**
 * Test dim functionality with 10 strange/unusual data types as specified in issues.md
 */
import usv;
import std.stdio;
import std.typecons;
import std.range.primitives;
import std.datetime;

// 1. Self-referencing structure 
struct SelfNode {
    int value;
    SelfNode* next;
}

// 2. Union-like structure using Variant (simulated with template constraint)
struct UnionLike(T, U) {
    T first;
    U second;
    bool firstSelected;
}

// 3. Circular buffer structure
struct CircularBuffer(T) {
    T[] buffer;
    size_t head;
    size_t tail;
    bool full;
    
    @property bool empty() {
        return !full && head == tail;
    }
}

// 4. Nested template structure
struct NestedTemplate(T) {
    T[][][] data;
    string metadata;
}

// 5. Structure with static arrays of various sizes
struct StaticArrayHolder {
    int[5] small;
    double[100] large;
    string[3] text;
}

// 6. Structure with function aliases (can't store function pointers directly in struct)
struct FunctionHolder {
    string name;
    int dummyOp;  // Placeholder since we can't store function pointers directly
}

// 7. Structure that implements range interface
struct RangeStruct {
    int[] data;
    size_t index;
    
    @property bool empty() { return index >= data.length; }
    @property ref int front() { return data[index]; }
    void popFront() { index++; }
}

// 8. Tagged union structure (simulated with separate fields)
struct TaggedUnion {
    enum Type { INTEGER, STRING, FLOAT }
    Type tag;
    int intValue;
    string stringValue;
    float floatValue;
}

// 9. Structure with complex nesting
struct ComplexNest {
    int[] a;
    int[][] b;
    int[][][] c;
    int[][][][] d;
    string name;
}

// 10. Structure with Nullable and other complex types
struct MixedComplex {
    Nullable!int simple;
    Nullable!(int[]) complex;
    Tuple!(int, string, double) tupleField;
    int[5][3][2] staticNested;
}

void main() {
    writeln("Testing dim functionality with strange data types...\n");
    
    writeln("=== Testing 10 Strange Data Types ===");
    
    // 1. Self-referencing structure
    writeln("1. Self-referencing structure (SelfNode): ", dim!(SelfNode));
    
    // 2. Union-like structure
    writeln("2. Union-like structure (UnionLike!(int, string)): ", dim!(UnionLike!(int, string)));
    
    // 3. Circular buffer
    writeln("3. Circular buffer (CircularBuffer!int): ", dim!(CircularBuffer!int));
    
    // 4. Nested template structure
    writeln("4. Nested template (NestedTemplate!string): ", dim!(NestedTemplate!string));
    
    // 5. Static array holder
    writeln("5. Static array holder: ", dim!(StaticArrayHolder));
    
    // 6. Function holder
    writeln("6. Function holder: ", dim!(FunctionHolder));
    
    // 7. Range structure
    writeln("7. Range structure (RangeStruct): ", dim!(RangeStruct));
    
    // 8. Tagged union
    writeln("8. Tagged union: ", dim!(TaggedUnion));
    
    // 9. Complex nesting
    writeln("9. Complex nesting (ComplexNest): ", dim!(ComplexNest));
    
    // 10. Mixed complex
    writeln("10. Mixed complex (MixedComplex): ", dim!(MixedComplex));
    
    writeln("\n=== Testing Strange Nested Combinations ===");
    
    // Additional combinations of the strange types
    writeln("Nested strange type 1 (SelfNode[]): ", dim!(SelfNode[]));
    writeln("Nested strange type 2 (UnionLike!(int, string)[][]): ", dim!(UnionLike!(int, string)[][]));
    writeln("Nested strange type 3 (CircularBuffer!double[]): ", dim!(CircularBuffer!double[]));
    writeln("Nested strange type 4 (RangeStruct[][][]): ", dim!(RangeStruct[][][]));
    writeln("Nested strange type 5 (TaggedUnion[][]): ", dim!(TaggedUnion[][]));
    
    writeln("\n=== Testing Extremely Complex Combinations ===");
    
    // Very complex combinations
    writeln("Very complex 1 (UnionLike!(CircularBuffer!int, RangeStruct)[]): ", 
           dim!(UnionLike!(CircularBuffer!int, RangeStruct)[]));
    writeln("Very complex 2 (NestedTemplate!(MixedComplex)[][]): ", 
           dim!(NestedTemplate!(MixedComplex)[][]));

    
    writeln("\nAll strange data type dimension tests completed!");
}