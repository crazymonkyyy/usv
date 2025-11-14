#!/bin/bash
# Test runner for USV files that shows compilation errors clearly
if [ $# -eq 0 ]; then
    echo "Usage: $0 <test_file.d>"
    exit 1
fi

TEST_FILE="$1"
BASE_NAME=$(basename "$TEST_FILE" .d)

echo "Testing file: $TEST_FILE"
echo "Compiling..."

# Try to compile both usv.d and the test file together
if dmd -c usv.d "$TEST_FILE"; then
    echo "Compilation successful!"
    
    # Check if the compiled file has a main function
    if grep -q "main" "$TEST_FILE"; then
        # Try to link and run
        if dmd -of"${BASE_NAME}_run" usv.o "${BASE_NAME}.o"; then
            echo "Linking successful, running..."
            ./"${BASE_NAME}_run"
            RUN_RESULT=$?
            echo "Run exit code: $RUN_RESULT"
            rm -f "${BASE_NAME}_run"
        else
            echo "Linking failed"
            exit 1
        fi
    else
        echo "File does not contain main function, compilation test passed"
    fi
    
    # Cleanup object files
    rm -f usv.o "${BASE_NAME}.o"
else
    echo "COMPILATION FAILED for $TEST_FILE"
    dmd -c usv.d "$TEST_FILE" 2>&1
    exit 1
fi

