#!/bin/bash
set -e

# Version corresponds to the sqlite3 package used in pubspec.lock
SQLITE_VERSION="3.3.0"

# Target directories
WEB_DIR="./web"
mkdir -p "$WEB_DIR"

echo "Downloading sqlite3.wasm v${SQLITE_VERSION}..."
curl -L -o "$WEB_DIR/sqlite3.wasm" "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-${SQLITE_VERSION}/sqlite3.wasm"

echo "Checking dart executable availability..."
if ! command -v dart >/dev/null; then
    echo "Using flutter runtime to invoke dart..."
    DART_CMD="flutter pub run dart"
else
    DART_CMD="dart"
fi

echo "Compiling web_worker.dart.js..."
# Use dart2js compiler inside dart
$DART_CMD compile js lib/core/database/connection/web_worker.dart -o "$WEB_DIR/worker.dart.js"

echo "Web database assets successfully configured!"
