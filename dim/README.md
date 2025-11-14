# Dim Template Development

This directory contains files for developing and testing the enhanced `dim` template implementation that properly handles user-defined types, ranges, and operator overloads.

## Files

- `spec.md`: Complete specification for the enhanced `dim` template
- `test_data_structures.d`: Enhanced test data structures for dim template testing
- `test_current.d`: Tests for the current dim implementation
- `experiment.d`: Experimental implementations of dim template
- `dev_env.sh`: Development environment script

## Development Environment

Use the development environment script to test different aspects:

```bash
# Show help
./dim/dev_env.sh help

# Test current implementation
./dim/dev_env.sh test_current

# Test enhanced implementation
./dim/dev_env.sh test_enhanced

# Run all dim-related tests
./dim/dev_env.sh test_all
```

## Current Status

The current `dim` implementation in `usv.d` only handles arrays and treats all other types as 0-dimensional. The goal is to enhance it to properly handle:

1. User-defined structs according to `api.md` requirements
2. Range types with proper dimension calculation
3. Types that overload operators like `~=` (appending)

## Next Steps

1. Implement the enhanced `dim` template according to the specification
2. Update the main `usv.d` file with the enhanced implementation
3. Verify all existing functionality still works
4. Add comprehensive tests for new capabilities

## API Requirements from `api.md`

- User structs dim should be +1 the lowest member dim EXCEPT if the last member is the largest
- For example:
  - `myarray{int[] data}`: where int[] has dim 1, struct should have dim 2 (but can be flattened by 1 layer)
  - `colorscheme{string name, int[16] colors}`: name is metadata, int[16] has dim 1, so struct should be dim 2