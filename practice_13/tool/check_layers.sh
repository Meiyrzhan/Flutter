#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
bad_http=$(grep -rl 'package:http' lib/ | grep -v -e 'core/api/' -e '_repository.dart' || true)
bad_ui=$(grep -rlE 'package:flutter/material|package:material_ui' lib/ | grep -e '_model.dart' -e '_repository.dart' -e 'core/api/' || true)
if [[ -n "$bad_http$bad_ui" ]]; then
  [[ -z "$bad_http" ]] || printf '%s\n' "$bad_http"
  [[ -z "$bad_ui" ]] || printf '%s\n' "$bad_ui"
  exit 1
fi
