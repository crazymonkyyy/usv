# Syntax Test Directory

This directory contains syntax tests to understand the proper usage and implementation of the USV API, particularly focusing on:

Note: Functional tests are located in the `tests/` directory (not `test/` as might be expected).

## The TO Parameter Challenge

The `TO` template parameter in the API `(T, int N=-1, alias TO=void)` is designed to allow custom conversion functions when `std.conv.to` doesn't work well for certain types. However, there's a conceptual issue:

1. **Forward conversion**: Element → String (for writing to USV format)
2. **Reverse conversion**: String → Element (for reading from USV format)

The current implementation assumes a single `TO` function can handle both conversions, but in practice, different functions might be needed for serialization vs. deserialization.

## Current API Usage
- `void writeusv(T, int N=-1, alias TO=void)(T data, string file)`
- `T readusv(T, int N=-1, alias TO=void)(string file)`
- `bool roundtriptest(T, int N=-1, alias TO=void)(T data)`

## Key Findings
- Basic types (int, string, etc.) work well with default std.conv.to
- Complex user-defined types require custom conversion logic
- The TO parameter needs to support both serialization and deserialization operations
- Dimension detection (`dim!T`) works correctly for both basic and user-defined types