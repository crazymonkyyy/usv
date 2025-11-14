# Dim Template Specification

## Overview
The `dim` template determines the dimensionality of a type to support proper parsing and serialization in the USV format.

## Current Requirements (from api.md)
- `int[]` → 1D
- `int[][]` → 2D
- `int[10][10]` → 2D
- `string[]` → 1D (strings are considered fundamental data types)
- User-defined structs: Should be +1 the lowest member dim EXCEPT if the last member is the largest
  - `myarray{int[] data}` (int[] is 1D, so struct should be 2D, but can be flattened by 1 layer)
  - `colorscheme{string name, int[16] colors}` (name is metadata, int[16] is 1D, so struct should be 2D)

## Enhanced Requirements: Range and Operator Support

### Range Types
The dim template should recognize and handle range types:

#### Input Ranges
Types that are input ranges should be treated as containers with 1 additional dimension:
- If T is an input range, and ElementType!T has dim N, then T has dim N+1

#### Common Range Types to Support
- Dynamic arrays: `T[]` - already supported
- Static arrays: `T[N]` - already supported  
- Appending ranges (operator ~= support): Types that support appending should be treated as containers
- Forward ranges: Should have same dimensionality as input ranges
- Bidirectional ranges: Should have same dimensionality as input ranges
- Random access ranges: Should have same dimensionality as input ranges

### Operator Overloading Support
Types that overload operators indicating container behavior should be handled appropriately:

#### Append Operator (~=)
Types that overload operator `~=` should be treated as containers:
- If the type supports appending elements, it should be treated as a container
- The dimension should be based on the element type being appended

### Range Traits Integration
The dim template should leverage D's range traits:
- Use `std.range.primitives` to detect range capabilities:
  - `isInputRange`, `isForwardRange`, `isBidirectionalRange`, `isRandomAccessRange`
- Use `std.traits` for element type detection:
  - `ElementType` to determine the base element type of containers

## Updated Implementation Strategy

### For Arrays and Basic Types (Existing Behavior)
- Static Arrays (`T[N]`): `1 + dim!(ElementType!T)`
- Dynamic Arrays (`T[]`): `1 + dim!(ElementType!T)`
- Non-container Types: `0`

### For User-Defined Types (New Behavior)
- If type is a range: `1 + dim!(ElementType!T)`
- If type supports `~=` operator: `1 + dim!(ElementType of append operations)`
- Otherwise: `0`

### Example Scenarios
```d
// Arrays (existing)
int[] → dim = 1
int[][] → dim = 2

// Ranges (new)
CustomRange!(int) → dim = 1 (if ElementType is int)
CustomRange!(int[]) → dim = 2 (if ElementType is int[] which has dim 1)

// Operator Overloading (new)
CustomContainer!T → dim = 1 + dim!ElementType (if it supports ~=)
```

## Implementation Constraints

### Type Traits to Use
- `std.traits`: `isStaticArray`, `isArray`, `isSomeString`, `ElementType`, `isTuple`, etc.
- `std.range.primitives`: `isInputRange`, `isForwardRange`, etc.
- Compile-time introspection for operator support

### Performance Requirements
- Implementation must be compile-time evaluated (no runtime overhead)
- Must not create infinite recursion in template instantiation
- Should handle nested templated types appropriately

## Test Requirements
The implementation should correctly handle all test cases including:
- Basic arrays
- Static arrays
- Multi-dimensional arrays  
- User-defined structs
- Types with custom range implementations
- Types with operator overloads