# Project Directives

## Core Principles

### NO DUB (No DUB Build System)
- Do NOT use the DUB package and build system
- Avoid dub.json configuration files
- Prefer simple build approaches or manual compilation
- Focus on minimal dependencies and straightforward compilation

### KISS (Keep It Simple Stupid)
- Choose the simplest approach that works
- Avoid over-engineering solutions
- Prefer straightforward implementations
- Remove unnecessary complexity

### OBEY MY API (Follow Defined Interfaces)
- Adhere strictly to established API contracts
- Maintain backward compatibility when possible
- Follow documented interfaces precisely
- Respect the public interface boundaries

## Implementation Guidelines

1. **Simplicity First**: Always choose the simplest solution that meets requirements
2. **Clear Naming**: Use descriptive, unambiguous names for variables, functions, and modules
3. **Documentation**: Document the purpose and usage of public APIs
4. **Testing**: Include appropriate tests for all functionality
5. **Consistency**: Follow consistent patterns throughout the codebase

## Project Context

This is a D implementation of Unicode Separated Values (USV) parser. USV uses Unicode separator characters to structure data:

- Unit Separator: U+001F (␟)
- Record Separator: U+001E (␞)
- Group Separator: U+001D (␝)
- File Separator: U+001C (␜)
- Escape: U+001B (␛)
- End of Transmission: U+0004 (␄)