#!/usr/bin/env sh
# Bootstrapper for the pinned Gradle distribution (binary wrapper JAR is not needed).
set -eu
GRADLE_VERSION="8.1.1"
GRADLE_USER_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
CACHE_DIR="$GRADLE_USER_HOME/manual-dists"
GRADLE_HOME="$CACHE_DIR/gradle-$GRADLE_VERSION"
GRADLE_BIN="$GRADLE_HOME/bin/gradle"
if [ ! -x "$GRADLE_BIN" ]; then
    mkdir -p "$CACHE_DIR"
    ZIP_FILE="$CACHE_DIR/gradle-$GRADLE_VERSION-bin.zip"
    URL="https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"
    if command -v curl >/dev/null 2>&1; then
        curl -fL --retry 3 "$URL" -o "$ZIP_FILE"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$ZIP_FILE" "$URL"
    else
        echo "Error: curl or wget is required to bootstrap Gradle." >&2
        exit 1
    fi
    if ! command -v unzip >/dev/null 2>&1; then
        echo "Error: unzip is required to extract Gradle." >&2
        exit 1
    fi
    unzip -q -o "$ZIP_FILE" -d "$CACHE_DIR"
    rm -f "$ZIP_FILE"
fi
exec "$GRADLE_BIN" "$@"
