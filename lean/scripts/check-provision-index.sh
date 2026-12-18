#!/usr/bin/env bash
set -euo pipefail

index="PROVISION_COVERAGE.tsv"
[[ -f "$index" ]] || { echo "Missing $index" >&2; exit 1; }

awk -F '\t' '
  NR == 1 {
    if ($1 != "section" || $2 != "title" || $3 != "source" || $4 != "lean_module" || $5 != "source_note") {
      print "Invalid provision index header" > "/dev/stderr"; exit 1
    }
    next
  }
  {
    expected = NR - 1
    if (NF != 5 || $1 != expected) {
      printf "Invalid provision index row %d (expected section %d)\n", NR, expected > "/dev/stderr"
      exit 1
    }
    if ($2 == "" || $4 == "") {
      printf "Missing title or Lean module for section %d\n", $1 > "/dev/stderr"
      exit 1
    }
    count++
  }
  END {
    if (count != 243) {
      printf "Expected 243 section rows; found %d\n", count > "/dev/stderr"
      exit 1
    }
    print "Verified sequential source/module coverage index for sections 1–243."
  }
' "$index"
