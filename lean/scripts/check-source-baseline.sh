#!/usr/bin/env bash
set -euo pipefail

# Run from the Lean project directory in CI.
manifest="SOURCE_MANIFEST.tsv"
if [[ ! -f "$manifest" ]]; then
  echo "Missing source manifest: $manifest" >&2
  exit 1
fi

checked=0
while IFS=$'\t' read -r path expected; do
  [[ -z "${path:-}" || "$path" == \#* ]] && continue
  actual="$(git rev-parse "HEAD:$path" 2>/dev/null || true)"
  if [[ -z "$actual" ]]; then
    echo "Source file missing from checkout: $path" >&2
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    echo "Source baseline changed: $path" >&2
    echo "  expected $expected" >&2
    echo "  actual   $actual" >&2
    exit 1
  fi
  checked=$((checked + 1))
done < "$manifest"

echo "Verified $checked source files against the pinned English corpus."
