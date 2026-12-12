#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

if ! command -v flutter >/dev/null 2>&1; then
  echo 'Flutter is not in PATH. Install/configure the Flutter SDK first.' >&2
  exit 1
fi
if ! command -v dart >/dev/null 2>&1; then
  echo 'Dart is not in PATH. Add Flutter SDK bin/ to PATH first.' >&2
  exit 1
fi

echo 'Generating missing platform runners...'
flutter create --project-name shop --platforms=linux,android,web .
echo 'Fetching dependencies and formatting...'
flutter pub get
dart format .
echo 'Checking code and behavior...'
flutter analyze
flutter test test/cart_test.dart test/widget_test.dart
echo 'Generating Flutter-rendered screenshots...'
flutter test test/screenshot_test.dart
printf '\nAll checks passed. Inspect screenshot_books.png and screenshot_cart.png.\n'
printf 'Then: git add . && git commit -m "Verified Flutter build and screenshots"\n'
