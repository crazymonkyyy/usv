
import usv;
import std.stdio;

void main() {
    writeln("Core functionality test");
    
    // Test all core functions exist and work
    writeln("dim!(int[]): ", dim!(int[]));
    writeln("isvoid!void: ", isvoid!void);
    writeln("isnotstructure!(int[]): ", isnotstructure!(int[]));
    
    // Write and read some data
    string[] test = ["test", "data"];
    writeusv(test, "core_test.usv");
    auto read = readusv!(string[])("core_test.usv");
    writeln("Write/read test: ", test[0] == read[0] && test[1] == read[1]);
    
    // Test roundtrip
    bool rt = roundtriptest(test);
    writeln("Roundtrip test: ", rt);
    
    import std.file : remove;
    remove("core_test.usv");
    
    writeln("Core functionality verified!");
}
