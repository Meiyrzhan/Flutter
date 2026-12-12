#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
report=$(mktemp)
trap 'rm -f "$report"' EXIT
{
  echo '$ flutter analyze'; flutter analyze
  echo '$ dart format --output=none --set-exit-if-changed lib test tool'; dart format --output=none --set-exit-if-changed lib test tool
  echo '$ flutter test'; flutter test --no-pub --reporter expanded
  echo '$ tool/check_layers.sh'; bash tool/check_layers.sh
  echo '$ grep -rn fromEnvironment lib/'; grep -rn fromEnvironment lib/
  echo '$ git log --all --diff-filter=A --name-only (signing files)'
  if git log --all --diff-filter=A --name-only --format= | grep -E '(^|/)(key\.properties|[^/]+\.(jks|keystore))$'; then
    echo 'Signing material appears in history!' >&2; exit 1
  fi
} | tee "$report"
{ printf '\n### Practice 14 quality output\n\n```text\n'; cat "$report"; printf '```\n'; } >> README.md
