#!/usr/bin/env python3
"""Validate targeted Chapter 14 source-to-model review records.

The log records limited source/model mapping, not exhaustive semantic review or
current-law verification. Its historical-only status is intentionally enforced.
"""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOG = ROOT / "CHAPTER14_REVIEW_LOG.tsv"
SOURCE = ROOT.parent / "en" / "14.md"
LEAN = ROOT / "SouthAfricaConstitution" / "GeneralProvisions.lean"
EXPECTED = set(range(231, 244))
FIELDS = {
    "section", "source_file", "source_line_start", "source_line_end",
    "lean_file", "declarations", "review_status", "legal_currency_status",
    "review_scope", "remaining_limitations",
}


def fail(message: str) -> None:
    raise SystemExit(f"Chapter 14 review-log validation failed: {message}")


def main() -> None:
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
    with LOG.open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(stream, delimiter="\\t")
        if set(reader.fieldnames or []) != FIELDS:
            fail("header fields do not match the required schema")
        rows = list(reader)

    seen: set[int] = set()
    for line, row in enumerate(rows, start=2):
        try:
            section = int(row["section"])
            start = int(row["source_line_start"])
            end = int(row["source_line_end"])
        except ValueError:
            fail(f"line {line}: invalid numeric field")
        if section in seen:
            fail(f"line {line}: duplicate section {section}")
        seen.add(section)
        if row["source_file"] != "en/14.md":
            fail(f"line {line}: unexpected source file")
        if row["lean_file"] != "lean/SouthAfricaConstitution/GeneralProvisions.lean":
            fail(f"line {line}: unexpected Lean module")
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {line}: invalid source line range")
        if not source_lines[start - 1].startswith(f"### {section}."):
            fail(f"line {line}: source range does not begin at section {section}")
        next_heading = next(
            (i + 1 for i in range(start, len(source_lines))
             if i + 1 > start and source_lines[i].startswith("### ")),
            len(source_lines) + 1,
        )
        if end >= next_heading:
            fail(f"line {line}: source range crosses the next section heading")
        if row["review_status"] != "TARGETED_MODEL_REVIEWED":
            fail(f"line {line}: unsupported review status")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: review log must not claim current-law currency")
        if not row["review_scope"].strip() or not row["remaining_limitations"].strip():
            fail(f"line {line}: scope and limitations are mandatory")
        declarations = [item.strip() for item in row["declarations"].split(";")]
        if not declarations or any(not item or item not in lean_text for item in declarations):
            fail(f"line {line}: one or more Lean declarations are missing")
    if seen != EXPECTED:
        fail(f"expected sections 231–243 exactly; found {sorted(seen)}")
    print("Validated 13 targeted Chapter 14 source/model review records; all remain historical-source-only.")


if __name__ == "__main__":
    main()
