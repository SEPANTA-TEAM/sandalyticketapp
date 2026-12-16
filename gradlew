#!/bin/bash
# Gradle Wrapper script for Unix

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

GRADLE_VERSION="8.1"
GRADLE_SHA="62e345cd5d3cc3e34e2eaa0d184b5c0a26263c20a0e5e28f2288655eb119ab6d"

GRADLE_HOME="${SCRIPT_DIR}/.gradle"
GRADLE_ZIP="${GRADLE_HOME}/gradle-${GRADLE_VERSION}-bin.zip"
GRADLE_DIR="${GRADLE_HOME}/gradle-${GRADLE_VERSION}"

# دانلود Gradle اگر موجود نباشد
if [ ! -d "$GRADLE_DIR" ]; then
    echo "دانلود Gradle $GRADLE_VERSION..."
    mkdir -p "$GRADLE_HOME"
    curl -L "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o "$GRADLE_ZIP"
    
    # بررسی checksum
    echo "$GRADLE_SHA  $GRADLE_ZIP" | sha256sum -c - || {
        echo "خطا: Gradle checksum مطابقت ندارد"
        exit 1
    }
    
    unzip -q "$GRADLE_ZIP" -d "$GRADLE_HOME"
    rm "$GRADLE_ZIP"
fi

# اجرای Gradle
"${GRADLE_DIR}/bin/gradle" "$@"
