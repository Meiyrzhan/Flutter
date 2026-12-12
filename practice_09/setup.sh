#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
if ! command -v flutter >/dev/null 2>&1; then
  echo 'Flutter is not on PATH. Check your Flutter installation.' >&2
  exit 1
fi

if [[ ! -f linux/CMakeLists.txt || ! -d android ]]; then
  temp_dir="$(mktemp -d)"
  trap 'rm -rf "$temp_dir"' EXIT
  flutter create --project-name practice_09 --platforms=linux,android "$temp_dir/practice_09"
  if [[ ! -d linux ]]; then
    cp -a "$temp_dir/practice_09/linux" .
  fi
  if [[ ! -d android ]]; then
    cp -a "$temp_dir/practice_09/android" .
  fi
  if [[ ! -f .metadata ]]; then
    cp "$temp_dir/practice_09/.metadata" .
  fi
fi

flutter pub get
