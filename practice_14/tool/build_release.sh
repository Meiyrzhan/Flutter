#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ -f android/key.properties ]] || { echo 'Run python3 tool/setup_signing.py first.' >&2; exit 1; }
version=$(awk '/^version: / {print $2}' pubspec.yaml)
archive="releases/$version"
[[ ! -e "$archive" ]] || { echo "Archive already exists: $archive. Bump the version for another release or preserve the old archive elsewhere." >&2; exit 1; }
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json
mkdir -p "$archive"
cp build/app/outputs/flutter-apk/app-arm64-v8a-release.apk "$archive/"
cp -a build/symbols "$archive/"
sha256sum "$archive/app-arm64-v8a-release.apk" > "$archive/SHA256SUMS"
ls -lh build/app/outputs/flutter-apk/*-release.apk
# Verify the installed APK signing certificate, including v2/v3 signatures.
sdk=${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}
signer=$(find "$sdk/build-tools" -type f -name apksigner 2>/dev/null | sort -V | tail -1 || true)
if [[ -n "$signer" ]]; then
  "$signer" verify --print-certs "$archive/app-arm64-v8a-release.apk" | tee "$archive/certificate.txt"
else
  echo 'apksigner not found; locate it in Android SDK build-tools and verify the archived APK manually.'
fi
printf 'Archived release and matching symbols: %s\n' "$archive"
