#!/usr/bin/env bash
set -euo pipefail

if [[ "${1:-}" != "--reviewed" || $# -ne 1 ]]; then
  echo "Usage: bash scripts/update-source-baseline.sh --reviewed" >&2
  echo "Only run after the revised English source corpus has been legally/editorially reviewed and committed." >&2
  exit 2
fi

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

branch="$(git branch --show-current)"
if [[ "$branch" != "master" ]]; then
  echo "Refusing to update the source baseline outside master (current branch: $branch)." >&2
  exit 1
fi

if ! git diff --quiet HEAD -- en/; then
  echo "Commit all intended English source changes before updating the baseline." >&2
  exit 1
fi
if [[ -n "$(git ls-files --others --exclude-standard -- en/)" ]]; then
  echo "Untracked English source files exist; add and commit them before updating the baseline." >&2
  exit 1
fi

baseline_commit="$(git rev-parse HEAD)"
manifest="lean/SOURCE_MANIFEST.tsv"
temporary="$(mktemp "${manifest}.XXXXXX")"
trap 'rm -f "$temporary"' EXIT

{
  printf '# Git blob IDs from baseline commit %s\\n' "$baseline_commit"
  printf '# path<TAB>blob_sha\\n'
  git ls-tree -r "$baseline_commit" -- en/ |
    awk '$2 == "blob" && $4 ~ /^en\\/.*\\.md$/ { print $4 "\\t" $3 }' |
    LC_ALL=C sort
} > "$temporary"

count="$(grep -c $'\\t' "$temporary" || true)"
if [[ "$count" -eq 0 ]]; then
  echo "No tracked English Markdown source files found; manifest was not changed." >&2
  exit 1
fi

mv "$temporary" "$manifest"
trap - EXIT
echo "Updated $manifest with $count tracked English Markdown files from $baseline_commit."
echo "Review the diff, then commit the manifest update with the source change."
