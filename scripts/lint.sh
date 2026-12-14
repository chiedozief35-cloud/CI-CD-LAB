#!/usr/bin/env bash

set -euo pipefail

echo "Starting Bash lint checks..."

files=(
    "app.sh"
    "tests/test.sh"
    "scripts/lint.sh"
    "scripts/build.sh"
)

for file in "${files[@]}"; do
    echo "Checking $file"
    bash -n "$file"
done

echo "All Bash syntax checks passed."