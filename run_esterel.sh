#!/bin/bash
# run_esterel.sh - Compile and run Esterel programs in a single command.

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <file.strl> [optional simulation options, e.g. -c 20]"
    echo "Example: $0 examples/hello.strl -c 20"
    exit 1
fi

STRL_FILE="$1"
shift # Shift arguments to capture simulation options (like -c 10) in $@

if [ ! -f "$STRL_FILE" ]; then
    echo "Error: File '$STRL_FILE' not found."
    exit 1
fi

# Extract the basename without the path and .strl extension
BASENAME=$(basename "$STRL_FILE" .strl)

echo "=== Step 1: Compiling Esterel to C ==="
cec -B "$BASENAME" "$STRL_FILE"

if [ ! -f "${BASENAME}.c" ] || [ ! -f "${BASENAME}.main.c" ]; then
    echo "Error: Esterel compiler failed to generate C files."
    exit 1
fi

echo "=== Step 2: Compiling C files with GCC ==="
gcc "${BASENAME}.c" "${BASENAME}.main.c" -o "${BASENAME}.exec"

if [ ! -f "${BASENAME}.exec" ]; then
    echo "Error: GCC compilation failed."
    exit 1
fi

echo "=== Step 3: Running Simulation ==="
# Default to running 5 steps if no arguments are passed
if [ "$#" -eq 0 ]; then
    echo "Running 5 steps of simulation (default). Pass arguments like -c 20 for more."
    ./"${BASENAME}.exec" -c 5
else
    ./"${BASENAME}.exec" "$@"
fi

# Clean up compiled files to keep your directory clean
rm -f "${BASENAME}.c" "${BASENAME}.main.c" "${BASENAME}.exec"
