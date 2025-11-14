# USV Test Files

This directory contains test files for the Unicode Separated Values (USV) parser implementation.

## File Descriptions

- `basic_example.usv` - Basic example with simple data
- `products.usv` - Product catalog example with various data types
- `edge_cases.usv` - Edge cases including empty fields, newlines, and Unicode characters
- `separator_only.usv` - Files with only separator characters for parsing edge cases

## Separator Characters Used

- Field separator: U+001F (Unit Separator, ␟)
- Record separator: U+001E (Record Separator, ␞)

## Test Considerations

When testing the USV parser, consider:
1. Proper parsing of fields separated by U+001F
2. Proper parsing of records separated by U+001E
3. Handling of empty fields
4. Handling of Unicode characters
5. Handling of special characters and newlines within fields