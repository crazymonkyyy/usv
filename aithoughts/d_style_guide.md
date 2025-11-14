# D Language Style Guide - Based on crazymonkyyy's Coding Patterns

## 1. Naming Conventions

### Functions and Variables
- Use camelCase for function names and variables
- Short, concise names are preferred (e.g., `foo`, `bar`, `i`)
- Single letter variables acceptable in small scopes (e.g., `i`, `j`, `c`)

### Templates and Types
- Use camelCase for template names
- Template parameters typically use single uppercase letters (e.g., `T`, `S`, `R`)
- Complex templates may use descriptive names (e.g., `myelementtype`, `ndfield`)

### Constants and Enums
- Use camelCase for enum values
- Constants may use various conventions but often camelCase (e.g., `defualtndcharorder`)

## 2. Commenting Style

### Inline Comments
- Use `//` for inline comments
- Comments are often conversational in nature
- Commented out code is common (e.g., `//myelementtype!int.stringof.writeln;`)

### Documentation
- Use `///` for documentation comments (though not heavily used in the examples)
- Comments often explain intent rather than implementation details
- Algorithmic or conceptual explanations are common in comments

## 3. Code Structure

### Indentation
- Use 1 tab character for indentation (equivalent to 4 spaces in most editors)
- Consistent tab-based indentation throughout

### Bracing Style
- Opening brace on the same line as the declaration/condition
- Closing brace on its own line aligned with the outer scope
```d
if (condition) {
    // code
} else {
    // code
}
```

### Line Breaks
- Keep lines reasonably short (typically under 80-100 characters)
- Break long expressions with continuation on next line with additional indentation
- Multiple statements can be on one line when appropriate

## 4. Template Patterns

### Template Definitions
- Use `template` keyword followed by name and parameters
- Template parameters often use single letters (T, U, R)
- Constraints in template parameters are common

### Template Usage
- Template specializations are explicit
- Templates often use compile-time introspection (e.g., `isInputRange`, `ElementType`)

## 5. Type System Usage

### Type Inference
- Heavily uses `auto` for return types and local variables
- `typeof` used when needed for complex type expressions
- `mixin` templates for advanced type manipulation

### Range Usage
- Extensive use of D's range idioms
- `isInputRange`, `ElementType`, `front`, `popFront`, `empty` patterns
- Functional composition with ranges

## 6. Compile-time Features

### Compile-time Introspection
- Use of `__traits` for compile-time inspection
- `is()` expressions for type checking
- Static assertions for compile-time verification

### String Mixins
- Use of `mixin` for compile-time code generation
- Dynamic code generation during compilation

### Version Compiling
- Use of `version()` blocks for conditional compilation
- Compiler-specific code handling (e.g., DigitalMars, LDC, OpenD)

## 7. Unit Testing

### Unit Test Structure
- Unit tests placed adjacent to the code they test
- Use `unittest` block for testing
- Tests often use `assert()` for verification

### Test Organization
- Tests may be commented out during development
- Tests sometimes serve as examples of usage
- Static assertions used for compile-time verification

## 8. Advanced Features

### User Defined Attributes (UDA)
- Use of UDAs for marking functions (e.g., `@"hotload"`)
- UDAs for code generation and processing

### Compile-time Counters
- Creative use of global compile-time state
- Memory-mapped counters using `cast(immutable(void)*)`

### Template Specialization
- Conditional compilation based on template parameters
- Complex template logic with compile-time conditions

## 9. Code Organization

### File Structure
- Multiple related functions/templates in single files
- Headers and implementation are often mixed
- Use of import statements at the top of files (e.g., `import std;`)

### Conventions
- Unusual spellings sometimes used (e.g., "defualt" instead of "default")
- Code often includes experimental or research features
- Heavy use of D's metaprogramming capabilities

## 10. Idiomatic Patterns

### Functional Programming
- Heavy use of ranges and lazy evaluation
- Function composition with standard library algorithms
- Lambda expressions and delegates

### Metaprogramming
- Template metaprogramming as a core part of the codebase
- Compile-time code generation and evaluation
- Advanced type system features used extensively