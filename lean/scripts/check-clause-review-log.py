#!/usr/bin/env python3
"""Validate the section-level constitutional review log."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "CLAUSE_REVIEW_LOG.tsv"
EXPECTED_SECTIONS = set(range(7, 40))
ALLOWED_REVIEW = {"TARGETED_MODEL_REVIEWED", "SCOPE_REMEDIATION_PENDING"}
ALLOWED_CURRENCY = {"HISTORICAL_SOURCE_ONLY"}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(
            (line for line in stream if not line.startswith("#")),
            delimiter="\t",
        )
        required = {
            "section", "source_file", "source_line_start", "source_line_end",
            "lean_file", "declarations", "review_status",
            "legal_currency_status", "review_scope", "remaining_limitations",
        }
        if set(reader.fieldnames or []) != required:
            raise SystemExit("Review-log columns do not match the required schema")
        rows = list(reader)

    coverage_path = ROOT / "CLAUSE_COVERAGE.tsv"
    with coverage_path.open(encoding="utf-8", newline="") as stream:
        coverage_reader = csv.DictReader(
            (line for line in stream if not line.startswith("#")),
            delimiter="\t",
        )
        section_spans = {
            int(row["section"]): row
            for row in coverage_reader
            if row["record_type"] == "section"
        }
    source_lines = (ROOT.parent / "en" / "02.md").read_text(encoding="utf-8").splitlines()

    seen: set[int] = set()
    for line_number, row in enumerate(rows, start=2):
        try:
            section = int(row["section"])
            start = int(row["source_line_start"])
            end = int(row["source_line_end"])
        except (TypeError, ValueError):
            raise SystemExit(f"Invalid numeric field at review-log line {line_number}")
        if section in seen:
            raise SystemExit(f"Duplicate section {section} at review-log line {line_number}")
        seen.add(section)
        if start < 1 or end < start or end > len(source_lines):
            raise SystemExit(f"Invalid source line range at review-log line {line_number}")
        expected_heading = "## 26." if section == 36 else f"## {section}."
        if not source_lines[start - 1].startswith(expected_heading):
            raise SystemExit(
                f"Section {section} does not start at its expected source heading "
                f"(line {start}, review-log line {line_number})"
            )
        next_heading = next(
            (index + 1 for index in range(start, len(source_lines))
             if source_lines[index].startswith("## ")),
            len(source_lines) + 1,
        )
        if end >= next_heading:
            raise SystemExit(
                f"Section {section} review range crosses the next heading "
                f"(review-log line {line_number})"
            )
        if row["source_file"] != "en/02.md":
            raise SystemExit(f"Unexpected source file at review-log line {line_number}")
        if end > len(source_lines):
            raise SystemExit(f"Source line range exceeds en/02.md at review-log line {line_number}")
        span = section_spans.get(section)
        if span is None or not span["line_start"]:
            raise SystemExit(
                f"Missing indexed source span for section {section} "
                f"at review-log line {line_number}"
            )
        if start < int(span["line_start"]) or end > int(span["line_end"]):
            raise SystemExit(
                f"Review range {start}–{end} lies outside section {section} source span "
                f"at review-log line {line_number}"
            )
        if not row["lean_file"].startswith("lean/SouthAfricaConstitution/"):
            raise SystemExit(f"Unexpected Lean path at review-log line {line_number}")
        lean_paths = [
            ROOT / path.strip().removeprefix("lean/")
            for path in row["lean_file"].split(";")
        ]
        missing_paths = [path for path in lean_paths if not path.is_file()]
        if missing_paths:
            raise SystemExit(
                f"Missing Lean file(s) at review-log line {line_number}: {missing_paths}"
            )
        lean_content = "\n".join(path.read_text(encoding="utf-8") for path in lean_paths)
        declaration_names = [name.strip() for name in row["declarations"].split(";") if name.strip()]
        if row["review_status"] == "TARGETED_MODEL_REVIEWED":
            if not declaration_names or any(name not in lean_content for name in declaration_names):
                raise SystemExit(f"Unresolved Lean declaration mapping at review-log line {line_number}")
        elif declaration_names:
            raise SystemExit(f"Scope-pending section must not claim Lean declaration mappings at review-log line {line_number}")
        for field in ("review_scope", "remaining_limitations"):
            if not row[field].strip():
                raise SystemExit(f"Empty {field} at review-log line {line_number}")
        if row["review_status"] == "TARGETED_MODEL_REVIEWED" and not row["declarations"].strip():
            raise SystemExit(f"Reviewed section has no declaration anchors at review-log line {line_number}")
        if row["review_status"] == "SCOPE_REMEDIATION_PENDING" and row["declarations"].strip():
            raise SystemExit(f"Scope-pending section must not claim active model declarations at review-log line {line_number}")
        if row["review_status"] not in ALLOWED_REVIEW:
            raise SystemExit(f"Unknown review status at review-log line {line_number}")
        if row["legal_currency_status"] not in ALLOWED_CURRENCY:
            raise SystemExit(
                f"Missing or unsupported legal-currency status at review-log line {line_number}"
            )

    if seen != EXPECTED_SECTIONS:
        missing = sorted(EXPECTED_SECTIONS - seen)
        extra = sorted(seen - EXPECTED_SECTIONS)
        raise SystemExit(f"Review log must cover sections 7–39; missing={missing}, extra={extra}")
    print(f"Review log valid: {len(rows)} section entries, all explicitly historical-source-only.")


if __name__ == "__main__":
    main()
