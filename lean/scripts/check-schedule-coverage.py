#!/usr/bin/env python3
"""Validate the schedule and annexure source inventory against the English corpus."""

from __future__ import annotations

import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REGISTER = ROOT / "lean" / "SCHEDULE_COVERAGE.tsv"
ENGLISH = ROOT / "en"
TERMS = ROOT / "ontology" / "TERMS.tsv"
COLUMNS = [
    "source_file", "document_title", "document_kind", "source_line_count",
    "source_presence_status", "model_mapping_status", "semantic_status",
    "legal_currency_status", "ontology_ids", "notes",
]
EXPECTED = {
    *(f"en/schedule-{suffix}.md" for suffix in ("1", "1a", "2", "3", "4", "5", "6", "6a", "6b", "7")),
    *(f"en/z-annexure-{letter}.md" for letter in "abcd"),
}
MAPPING_STATUSES = {
    "CANDIDATE_ONLY", "TARGETED_SOURCE_REGISTER", "CATALOGUE_MODELLED",
    "TARGETED_HISTORICAL_MODEL", "REPEALED_SOURCE_ONLY", "SOURCE_ONLY",
}
CURRENCY_STATUSES = {
    "NOT_A_CURRENT_LAW_AUDIT", "HISTORICAL_REPEALED_SOURCE",
    "HISTORICAL_TRANSITIONAL_SOURCE",
}


def fail(message: str) -> None:
    print(f"Schedule coverage validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    with REGISTER.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames != COLUMNS:
            fail("unexpected schedule coverage header")
        rows = list(reader)

    paths = [row["source_file"] for row in rows]
    if len(paths) != len(set(paths)):
        fail("duplicate schedule/annexure source file")
    if set(paths) != EXPECTED:
        fail(
            f"schedule/annexure inventory differs from English source files; "
            f"missing={sorted(EXPECTED - set(paths))}, extra={sorted(set(paths) - EXPECTED)}"
        )

    with TERMS.open(encoding="utf-8", newline="") as handle:
        term_rows = list(csv.DictReader(handle, delimiter="\t"))
    known_ids = {row["id"] for row in term_rows}

    for line, row in enumerate(rows, start=2):
        path = ROOT / row["source_file"]
        if not path.is_file():
            fail(f"line {line}: source file missing: {row['source_file']}")
        actual_lines = len(path.read_text(encoding="utf-8").splitlines())
        try:
            recorded_lines = int(row["source_line_count"])
        except ValueError:
            fail(f"line {line}: invalid source_line_count")
        if actual_lines != recorded_lines:
            fail(
                f"line {line}: {row['source_file']} has {actual_lines} lines, "
                f"register records {recorded_lines}"
            )
        if row["source_presence_status"] != "PRESENT":
            fail(f"line {line}: source file must be marked PRESENT")
        if row["model_mapping_status"] not in MAPPING_STATUSES:
            fail(f"line {line}: unknown model_mapping_status")
        if row["semantic_status"] != "UNASSESSED":
            fail(
                f"line {line}: schedule-level semantic status must remain UNASSESSED "
                "until a dedicated item-level audit is complete"
            )
        if row["legal_currency_status"] not in CURRENCY_STATUSES:
            fail(f"line {line}: unknown legal_currency_status")
        ids = row["ontology_ids"].split(";")
        if any(identifier not in known_ids for identifier in ids):
            fail(f"line {line}: unknown ontology identifier")
        if not row["document_title"].strip() or not row["notes"].strip():
            fail(f"line {line}: title and scope note are required")

    schedule_count = sum(row["document_kind"] == "schedule" for row in rows)
    annexure_count = sum(row["document_kind"] == "annexure" for row in rows)
    if (schedule_count, annexure_count) != (10, 4):
        fail(f"expected ten schedules and four annexures, found {(schedule_count, annexure_count)}")
    print(
        f"Validated {len(rows)} schedule/annexure source files "
        f"({schedule_count} schedules, {annexure_count} annexures); "
        "all are source-present, with semantic status explicitly UNASSESSED."
    )


if __name__ == "__main__":
    main()
