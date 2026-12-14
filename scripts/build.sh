#!/usr/bin/env bash

set -euo pipefail

echo "Starting application build..."

rm -rf dist
mkdir -p dist/package

cp app.sh dist/package/
cp -r tests dist/package/
cp -r scripts dist/package/

tar -czf dist/ci-cd-app.tar.gz -C dist/package .

echo "Build completed successfully."
echo "Artifact created: dist/ci-cd-app.tar.gz"