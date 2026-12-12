#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
trace=$(mktemp)
quality=$(mktemp)
trap 'rm -f "$trace" "$quality"' EXIT
flutter test test/features/users/lat_trace_test.dart --dart-define=TRACE_LAT=true --reporter expanded | tee "$trace"
if ! grep -q 'TRACE START' "$trace"; then
  echo 'Trace was not emitted; check the test output.' >&2
  exit 1
fi
{
  printf '\n### Recorded latitude trace\n\n```text\n'
  sed -n '/TRACE START/,/TRACE END/p' "$trace"
  printf '```\n\n'
  printf 'First relevant frame: '
  grep -m1 'Geo.fromJson' "$trace"
  printf '\nPath: '
  grep -m1 'UsersModel.load' "$trace"
  printf '\n'
} >> NOTES.md
{
  echo '$ flutter analyze'; flutter analyze
  echo '$ dart format .'; dart format .
  echo '$ flutter test'; flutter test --reporter expanded
  echo '$ tool/check_layers.sh'; bash tool/check_layers.sh
} | tee "$quality"
{
  printf '\n### Local quality output\n\n```text\n'
  cat "$quality"
  printf '```\n'
} >> README.md
