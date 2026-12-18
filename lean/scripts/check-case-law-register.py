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

    if len(rows) != 11:
        raise SystemExit(f"Expected eleven initial authority records, found {len(rows)}")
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

    by_citation = {row["neutral_citation"]: row for row in rows}
    doctors = by_citation.get("[2006] ZACC 11")
    if doctors is None or "129" not in doctors["pinpoint_paragraphs"]:
        raise SystemExit("Doctors for Life must retain the two-component participation-duty pinpoint")
    recent = by_citation.get("[2026] ZACC 44")
    if recent is None or "Majiedt J" not in recent["pinpoint_paragraphs"] or "Kollapen J" not in recent["pinpoint_paragraphs"]:
        raise SystemExit("The 2026 consolidated public-participation authority must preserve both judgments")
    fose = by_citation.get("[1997] ZACC 6")
    if fose is None or "Interim Constitution s 7(4)(a)" not in fose["constitutional_provisions"] or "not as a direct interpretation" not in fose["proposition_recorded"]:
        raise SystemExit("Fose must retain its interim-Constitution remedial lineage qualification")
    print(f"Validated {len(rows)} initial Constitutional Court authority records; none is marked fully integrated.")


if __name__ == "__main__":
    main()
