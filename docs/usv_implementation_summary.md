# USV Specification Summary - Implementation Goals

## Overview
This is a simplified, practical implementation of Unicode Separated Values (USV) for the D programming language, based on the official IETF specification but following the KISS principle (Keep It Simple Stupid) for maximum usability.

## Implementation Scope

### 4D Support (Current Target)
- Parser supports 1-dimensional (units only) through 4-dimensional USV files
- The hierarchy is: Units → Records → Groups → Files
  - 1D: Units separated by U+001F (Unit Separator ␟)
  - 2D: Records of units separated by U+001E (Record Separator ␞)  
  - 3D: Groups of records separated by U+001D (Group Separator ␝)
  - 4D: Files of groups separated by U+001C (File Separator ␜)

### Supported Features
- **End of Transmission (EOT)**: U+0004 (␄) is supported as a stop marker
  - When encountered, parsing stops and any following content is ignored
  - Useful for streaming data and appending non-USV content after EOT

### Simplified Approach (No Escape Character)
- Implementation does NOT support escape sequences (U+001B ␛)
- All separator characters are treated literally when appearing in content
- This simplifies parsing and follows the KISS principle
- Note: This maintains compatibility with most USV files that don't use escapes

### Separator Characters (Current Implementation)
- Unit Separator: U+001F (␟)
- Record Separator: U+001E (␞) 
- Group Separator: U+001D (␝)
- File Separator: U+001C (␜)
- End of Transmission: U+0004 (␄) - supported as stop marker only

### Unix Line Endings
- Only LF (U+000A) line endings are treated as content
- CR (U+000D) is ignored as content (not treated as a spacer)
- Cross-platform line ending conversion is not part of this implementation

### D Language String Handling
- Uses D's natural UTF-8 string handling
- Works with D's built-in string, immutable string, and const string types
- Leverages D's range-based processing and functional programming features
- Memory efficiency through D's garbage collector and slice management

### No Headers or Metadata
- No special handling for header rows
- No MIME-type parameters processing
- No metadata detection or interpretation
- Parser treats all content uniformly

## Implementation Features

### Supported
- End of Transmission (EOT) U+0004 as stop marker
- 1D-4D parsing functions: parseUnits, parseRecords, parseGroups, parseFiles
- Main parseUSV function that defaults to single file parsing
- Unit tests for basic functionality
- Clean, simple API following KISS principle

### Not Supported
- Escape sequences (U+001B)
- Header detection or special handling
- Cross-platform line ending support (only Unix LF)
- MIME type registration features
- Advanced error recovery strategies

## Parser Goals

### Core Functionality
- Parse USV content into appropriate dimensional structures (1D-4D)
- Automatically detect dimensionality by scanning for separator characters
- Convert USV content to structured D data types appropriate to the dimensionality
- Follow the KISS principle for maximum usability and maintainability

### Error Handling
- Basic validation of input format
- Clear error messages for malformed input
- Graceful handling of unexpected separator sequences