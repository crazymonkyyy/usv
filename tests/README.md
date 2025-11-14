# USV Test Directory

This directory contains test files for different dimensional data structures and example literals.

## Test Files

### Basic Dimension Tests
- `oned_test.d`: Tests for 1-dimensional data (units only)
- `twod_test.d`: Tests for 2-dimensional data (records of units)
- `threed_test.d`: Tests for 3-dimensional data (groups of records)
- `fourd_test.d`: Tests for 4-dimensional data (files of groups)

### User Type Tests
- `user_types_1d.d`: Tests with user-defined struct types in 1D
- `user_types_2d.d`: Tests with user-defined struct types in 2D
- `user_types_3d.d`: Tests with user-defined struct types in 3D
- `user_types_4d.d`: Tests with user-defined struct types in 4D

### User Array Type Tests
- `user_array_types_1d.d`: Tests with user-defined array types (RingArray, etc.) in 1D
- `user_array_types_2d.d`: Tests with user-defined array types in 2D
- `user_array_types_3d.d`: Tests with user-defined array types in 3D
- `user_array_types_4d.d`: Tests with user-defined array types in 4D
- `linked_list_of_ring_arrays.d`: Specific test for linked lists containing ring arrays

### Round Trip Tests
- `roundtrip_test.d`: Original round trip functionality test
- `roundtrip_1d.d`: Round trip tests for 1D basic types
- `roundtrip_2d.d`: Round trip tests for 2D basic types
- `roundtrip_3d.d`: Round trip tests for 3D basic types
- `roundtrip_4d.d`: Round trip tests for 4D basic types
- `roundtrip_user_types_1d.d`: Round trip tests for 1D user-defined types
- `roundtrip_user_types_2d.d`: Round trip tests for 2D user-defined types
- `roundtrip_user_types_3d.d`: Round trip tests for 3D user-defined types
- `roundtrip_user_types_4d.d`: Round trip tests for 4D user-defined types
- `roundtrip_user_array_types_1d.d`: Round trip tests for 1D user array types
- `roundtrip_user_array_types_2d.d`: Round trip tests for 2D user array types
- `roundtrip_user_array_types_3d.d`: Round trip tests for 3D user array types
- `roundtrip_user_array_types_4d.d`: Round trip tests for 4D user array types
- `roundtrip_linked_list_of_ring_arrays.d`: Round trip test with linked list of ring arrays concept

### Fuzz Tests
- `fuzz_1d_int.d`: Fuzz testing for 1D int arrays with round trip
- `fuzz_1d_string.d`: Fuzz testing for 1D string arrays with round trip
- `fuzz_1d_double.d`: Fuzz testing for 1D double arrays with round trip
- `fuzz_1d_long.d`: Fuzz testing for 1D long arrays with round trip
- `fuzz_1d_float.d`: Fuzz testing for 1D float arrays with round trip
- `fuzz_1d_bool.d`: Fuzz testing for 1D bool arrays with round trip

### Dimension Tests
- `dim_nested_types.d`: Tests for dimension detection of nested user types (e.g., Container!(Wrapper!int))

### Roundtrip Tests for Nested Types
- `roundtrip_nested_types.d`: Roundtrip tests for nested user types, demonstrating limitations with complex user-defined types

### Example Literals
- `example_literals.d`: Literal examples of different dimensional data structures
- `usv_format_examples.d`: Examples of actual USV format with separator characters
- `api_test.d`: Tests for API functions like `dim`, `isvoid`, `isnotstructure`

### Separator Constants
- Unit Separator: U+001F (␟)
- Record Separator: U+001E (␞)
- Group Separator: U+001D (␝)
- File Separator: U+001C (␜)
- End of Transmission: U+0004 (␄)

## Dimension Detection
- `int[]` is 1D
- `int[][]` is 2D
- `int[][][]` is 3D
- `int[][][][]` is 4D
- Static arrays like `int[10][10]` are 2D
- User-defined types follow the dim(T) template logic