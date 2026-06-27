#!/bin/bash

echo "=== Starting Esterel Development Environment ==="
echo "Entering interactive container shell... Type 'exit' to leave."
echo "Inside the container, you can run 'cec'."
echo "=================================================="

# Run the container interactively and clean it up on exit
docker compose run --rm esterel-env
