#!/bin/bash
# Development environment for dim template

echo "Setting up development environment for dim template..."

# Function to test current dim implementation
test_current() {
    echo "Testing current dim implementation..."
    dmd -run dim/test_current.d usv.d
}

# Function to build enhanced dim tests
test_enhanced() {
    echo "Testing enhanced dim implementation..."
    dmd -run dim/test_data_structures.d usv.d
}

# Function to run all dim-related tests
test_all() {
    echo "Running all dim-related tests..."
    ./runtests.sh 2>&1 | grep -A 20 "dim_test\|api_user_structs"
}

# Function to compile with verbose error output
debug_compile() {
    echo "Compiling with debug information..."
    dmd -v -c usv.d
}

# Function to run a specific test
run_test() {
    if [ -z "$1" ]; then
        echo "Usage: run_test <test_file>"
        return 1
    fi
    echo "Running test: $1"
    dmd -run "$1" usv.d
}

# Show help
show_help() {
    echo "Dim Development Environment"
    echo "Commands:"
    echo "  test_current    - Test current dim implementation"
    echo "  test_enhanced   - Test enhanced dim implementation"
    echo "  test_all        - Run all dim-related tests"
    echo "  debug_compile   - Compile with verbose output"
    echo "  run_test <file> - Run a specific test file"
    echo "  help            - Show this help"
}

# Main command dispatcher
case "$1" in
    test_current)
        test_current
        ;;
    test_enhanced)
        test_enhanced
        ;;
    test_all)
        test_all
        ;;
    debug_compile)
        debug_compile
        ;;
    run_test)
        run_test "$2"
        ;;
    help|"")
        show_help
        ;;
    *)
        echo "Unknown command: $1"
        show_help
        ;;
esac