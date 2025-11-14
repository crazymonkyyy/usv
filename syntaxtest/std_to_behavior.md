# D Language std.conv.to Behavior Analysis

## Basic Types Conversion Table

| Source Type | Target Type | std.conv.to Behavior | Success | Notes |
|-------------|-------------|---------------------|---------|-------|
| `int` | `string` | `to!string(42)` → `"42"` | ✅ Yes | Basic integer to string conversion |
| `long` | `string` | `to!string(123L)` → `"123"` | ✅ Yes | Long integer to string |
| `float` | `string` | `to!string(3.14f)` → `"3.14"` | ✅ Yes | Float to string conversion |
| `double` | `string` | `to!string(3.14159)` → `"3.14159"` | ✅ Yes | Double to string conversion |
| `bool` | `string` | `to!string(true)` → `"true"` | ✅ Yes | Boolean to string |
| `char` | `string` | `to!string('A')` → `"A"` | ✅ Yes | Character to string |
| `string` | `int` | `to!int("42")` → `42` | ✅ Yes | String to integer conversion |
| `string` | `long` | `to!long("123")` → `123L` | ✅ Yes | String to long |
| `string` | `float` | `to!float("3.14")` → `3.14f` | ✅ Yes | String to float |
| `string` | `double` | `to!double("3.14159")` → `3.14159` | ✅ Yes | String to double |
| `string` | `bool` | `to!bool("true")` → `true` | ✅ Yes | String to boolean |
| `string` | `char` | `to!char("A")` → `'A'` | ✅ Yes | String to character |

## Array Types

| Source Type | Target Type | std.conv.to Behavior | Success | Notes |
|-------------|-------------|---------------------|---------|-------|
| `int[]` | `string[]` | `to!string[](arr)` | ❌ No | Cannot convert int[] directly to string[] |
| `string` | `int[]` | `to!int[]("1,2,3")` | ❌ No | Cannot parse comma-separated directly |
| Array elements | `string` | `arr.map!(x => to!string(x))` | ✅ Yes | Need element-by-element conversion |

## User-Defined Types

| Source Type | Target Type | std.conv.to Behavior | Success | Notes |
|-------------|-------------|---------------------|---------|-------|
| Custom struct | `string` | `to!string(myStruct)` | ❌ No | Fails without proper `toString` method |
| Custom class | `string` | `to!string(myClass)` | ❌ No | Fails without proper `toString` method |
| `string` | Custom struct | `to!MyStruct("data")` | ❌ No | Requires custom constructor or parsing |

## Complex Types

| Source Type | Target Type | std.conv.to Behavior | Success | Notes |
|-------------|-------------|---------------------|---------|-------|
| `string[]` | `int[]` | `to!int[](["1", "2", "3"])` | ✅ Yes | Works for string[] to numeric[] |
| `int[][]` | `string` | `to!string(nestedArray)` | ❌ No | Cannot convert nested arrays to string directly |
| `int[][]` | `string[][]` | `to!string[][](arr)` | ❌ No | Cannot convert directly |

## Key Takeaways for USV Implementation

1. **Element Conversion**: `std.conv.to` works well for primitive types and can convert individual elements to strings
2. **Array Conversion**: Direct conversion between different array types works when elements are compatible (e.g., `string[]` to `int[]`)
3. **User Types**: Cannot be converted using `std.conv.to` without custom `toString` methods
4. **Nested Types**: Complex nested structures require custom conversion logic
5. **Bidirectional**: `std.conv.to` supports both serialization and deserialization for basic types

## Recommendation for TO Parameter

The TO function should ideally be able to handle both directions:
- **Serialization**: Convert elements from T to string for writing
- **Deserialization**: Convert strings back to T for reading

Since `std.conv.to` works in both directions for basic types, it can serve as the default, but custom TO functions need to be implemented with dual functionality.