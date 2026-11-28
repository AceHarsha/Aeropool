#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${NEXT_PUBLIC_API_BASE_URL:?Set NEXT_PUBLIC_API_BASE_URL to your reachable backend /api/v1 URL}"
export JAVA_HOME="${JAVA_HOME:-/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home}"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
npm run build --workspace=packages/shared
npm run build:mobile
npm run android:sync
(cd apps/web/android && ./gradlew assembleDebug)
mkdir -p dist/android
cp apps/web/android/app/build/outputs/apk/debug/app-debug.apk dist/android/AeroPool-debug.apk
test -s dist/android/AeroPool-debug.apk
"$ANDROID_HOME/build-tools/35.0.0/apksigner" verify dist/android/AeroPool-debug.apk
ls -lh dist/android/AeroPool-debug.apk
