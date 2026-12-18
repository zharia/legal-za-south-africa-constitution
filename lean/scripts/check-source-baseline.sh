#!/usr/bin/env bash
set -euo pipefail

# Run from the Lean project directory in CI.
manifest="SOURCE_MANIFEST.tsv"
if [[ ! -f "$manifest" ]]; then
  echo "Missing source manifest: $manifest" >&2
  exit 1
fi

checked=0
declare -A seen_paths=()
while IFS=$'\t' read -r path expected; do
  [[ -z "${path:-}" || "$path" == \#* ]] && continue

  if [[ "$path" != en/*.md ]]; then
    echo "Invalid source path in manifest (expected en/*.md): $path" >&2
    exit 1
  fi
  if [[ ! "$expected" =~ ^[0-9a-f]{40}$ ]]; then
    echo "Invalid Git blob ID for $path: $expected" >&2
    exit 1
  fi
  if [[ -n "${seen_paths[$path]:-}" ]]; then
    echo "Duplicate source path in manifest: $path" >&2
    exit 1
  fi
  seen_paths["$path"]=1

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

# A manifest that faithfully checks its own entries can still be incomplete.
# Compare it with every tracked English Markdown file so additions cannot
# silently escape the pinned source baseline.
repo_root="$(git rev-parse --show-toplevel)"
mapfile -t tracked_sources < <(
  git -C "$repo_root" ls-tree -r --name-only HEAD -- en/ |
    grep -E '^en/.*\.md$' |
    LC_ALL=C sort
)
mapfile -t manifest_sources < <(
  printf '%s\n' "${!seen_paths[@]}" |
    LC_ALL=C sort
)
if ! diff -u <(printf '%s\n' "${tracked_sources[@]}") <(printf '%s\n' "${manifest_sources[@]}"); then
  echo "Source manifest does not cover the exact set of tracked English Markdown files." >&2
  exit 1
fi

echo "Verified $checked source files against pinned blob IDs; manifest coverage matches all tracked English Markdown files."
