#!/bin/bash

# USV Test Runner
# Runs all tests for the USV library

echo "Running USV tests..."

# Cleanup function
cleanup() {
    find . -name "*.o" -delete 2>/dev/null || true  # Remove any .o files
    find . -name "usv" -type f -executable -delete 2>/dev/null || true  # Remove any stray 'usv' executables
}

# Run cleanup at start and exit
cleanup
trap cleanup EXIT

# Compile and run unit tests
echo "Running unit tests..."
dmd -unittest -main -run usv.d
if [ $? -ne 0 ]; then
    echo "Unit tests failed!"
    exit 1
fi

echo "Unit tests passed!"

# Run basic functionality tests
echo "Running basic functionality tests..."
for testfile in tests/*.d; do
    if [ -f "$testfile" ]; then
        echo "Running $(basename "$testfile")..."
        if grep -q "import common;" "$testfile" || grep -q "import tests.common;" "$testfile"; then
            dmd -I. -main usv.d tests/common.d "$testfile" -of"$(basename "$testfile" .d)"
        elif grep -q "import api_examples;" "$testfile"; then
            dmd -I. -main usv.d api_examples.d "$testfile" -of"$(basename "$testfile" .d)"
        else
            dmd -I. -main usv.d "$testfile" -of"$(basename "$testfile" .d)"
        fi
        if [ $? -eq 0 ]; then
            ./"$(basename "$testfile" .d)"
            rm -f "$(basename "$testfile" .d)"  # Clean up executable
            rm -f "$(basename "$testfile" .d).o" 2>/dev/null || true  # Clean up object file
        else
            echo "Failed to compile $(basename "$testfile")"
        fi
    fi
done

# Run syntax tests
echo "Running syntax tests..."
for testfile in syntaxtest/*.d; do
    if [ -f "$testfile" ]; then
        echo "Running $(basename "$testfile")..."
        if grep -q "import common;" "$testfile" || grep -q "import tests.common;" "$testfile"; then
            dmd -I. -main usv.d tests/common.d "$testfile" -of"$(basename "$testfile" .d)"
        elif grep -q "import api_examples;" "$testfile"; then
            dmd -I. -main usv.d api_examples.d "$testfile" -of"$(basename "$testfile" .d)"
        else
            dmd -I. -main usv.d "$testfile" -of"$(basename "$testfile" .d)"
        fi
        if [ $? -eq 0 ]; then
            ./"$(basename "$testfile" .d)"
            rm -f "$(basename "$testfile" .d)"  # Clean up executable
            rm -f "$(basename "$testfile" .d).o" 2>/dev/null || true  # Clean up object file
        else
            echo "Failed to compile $(basename "$testfile")"
        fi
    fi
done

# Run etc tests if they exist
echo "Running etc tests..."
for testfile in etc/*.d; do
    if [ -f "$testfile" ]; then
        echo "Running $(basename "$testfile")..."
        if grep -q "import common;" "$testfile" || grep -q "import tests.common;" "$testfile"; then
            dmd -I. -main usv.d tests/common.d "$testfile" -of"$(basename "$testfile" .d)"
        elif grep -q "import api_examples;" "$testfile"; then
            dmd -I. -main usv.d api_examples.d "$testfile" -of"$(basename "$testfile" .d)"
        else
            dmd -I. -main usv.d "$testfile" -of"$(basename "$testfile" .d)"
        fi
        if [ $? -eq 0 ]; then
            ./"$(basename "$testfile" .d)"
            rm -f "$(basename "$testfile" .d)"  # Clean up executable
            rm -f "$(basename "$testfile" .d).o" 2>/dev/null || true  # Clean up object file
        else
            echo "Failed to compile $(basename "$testfile")"
        fi
    fi
done

echo "All tests completed!"