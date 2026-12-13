#!/usr/bin/env bash

set -e

output=$(bash app.sh)

if [[ "$output" == *"CI/CD application"* ]]; then
    echo "Test passed"
else
    echo "Test failed"
    exit 1
fi