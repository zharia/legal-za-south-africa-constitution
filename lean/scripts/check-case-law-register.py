#!/usr/bin/env python3
"""Validate the initial Constitutional Court authority register."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "CASE_LAW_REGISTER.tsv"
EXPECTED = {
    "case_name", "neutral_citation", "court", "judgment_date",
    "constitutional_provisions", "pinpoint_paragraphs",
    "proposition_recorded", "primary_source_url", "integration_status",
    "model_link", "limitations",
}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != EXPECTED:
            raise SystemExit("Invalid case-law register header")
        rows = list(reader)

    if len(rows) != 8:
        raise SystemExit(f"Expected eight initial authority records, found {len(rows)}")
    citations = set()
    for line, row in enumerate(rows, start=2):
        if any(not row[field].strip() for field in EXPECTED):
            raise SystemExit(f"Case-law register line {line} has an empty required field")
        if row["court"] != "Constitutional Court":
            raise SystemExit(f"Case-law register line {line} has an unexpected court")
        if row["integration_status"] != "INITIAL_REFERENCE_ONLY":
            raise SystemExit(f"Case-law register line {line} overstates integration status")
        if not row["primary_source_url"].startswith("https://"):
            raise SystemExit(f"Case-law register line {line} has an invalid source URL")
        if row["neutral_citation"] in citations:
            raise SystemExit(f"Duplicate neutral citation: {row['neutral_citation']}")
        citations.add(row["neutral_citation"])

    print(f"Validated {len(rows)} initial Constitutional Court authority records; none is marked fully integrated.")


if __name__ == "__main__":
    main()
