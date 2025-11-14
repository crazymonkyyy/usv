// Experimental dim template implementations

// Current implementation (for reference)
template dim_original(T) {
	import std.traits : isStaticArray, isArray, isSomeString;
	
	static if (isStaticArray!T) {
	enum dim_original = 1 + dim_original!(typeof(T.init[0]));
	} else static if (isArray!T && !isSomeString!T) {
	enum dim_original = 1 + dim_original!(typeof(T.init[0]));
	} else {
	enum dim_original = 0;
	}
}

// Enhanced implementation with range and operator support
template dim(T) {
	import std.traits : isStaticArray, isArray, isSomeString, ElementType, isSomeChar;
	import std.range.primitives : isInputRange;
	
	static if (isStaticArray!T || (isArray!T && !isSomeString!T)) {
	// Arrays (static and dynamic) work as before
	enum dim = 1 + dim!(ElementType!T);
	} 
	else static if (isSomeString!T && !isSomeChar!T) {
	// String but not character - fundamental type
	enum dim = 0;
	}
	else static if (isInputRange!T && !isSomeString!T) {
	// For ranges that aren't strings, add one dimension for the container
	enum dim = 1 + dim!(ElementType!T);
	}
	else static if (isUserDefinedStruct!T) {
	// For user-defined structs, we need to examine the members
	enum dim = calculateStructDim!T;
	}
	else {
	// For basic types like int, float, etc.
	enum dim = 0;
	}
}

// Helper to detect user-defined structs
template isUserDefinedStruct(T) {
	import std.traits : isUnion, isClass, isStaticArray, isArray, isSomeString, isPointer;
	
	static if (isUnion!T || isClass!T) {
	enum isUserDefinedStruct = false; // We'll handle classes separately
	} 
	else static if (isStaticArray!T || isArray!T || isSomeString!T || isPointer!T) {
	enum isUserDefinedStruct = false; // These are handled above
	}
	else {
	// Basic check - if it's an aggregate type but not the ones we handle above
	enum isUserDefinedStruct = !is(typeof(T.init)); // Simplified check
	}
}

// Calculate dimension for user-defined struct
template calculateStructDim(T) {
	import std.traits : getMember, getAttributes, allMembers;
	// This is complex to implement fully in a short template.
	// For now, we'll return 0 as the current implementation does.
	// A full implementation would need to analyze all members recursively.
	
	enum calculateStructDim = 0; // Placeholder
}