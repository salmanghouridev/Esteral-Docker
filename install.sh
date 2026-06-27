#!/bin/bash
set -e

echo "=== Building Esterel Development Environment (Apple Silicon / Docker) ==="
docker compose build esterel-env
echo "=== Build Complete! ==="
echo "You can now run './run.sh' to enter the interactive container environment."
