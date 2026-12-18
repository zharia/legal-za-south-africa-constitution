#!/usr/bin/env python3
"""Validate the right-specific doctrinal starting points for all 108 s 7(2) cells."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "SECTION7_DUTY_FRAMEWORK.tsv"
FIELDS = {
    "section", "right", "state_duty", "doctrinal_starting_point",
    "right_specific_inquiry", "primary_authority", "applicability_status",
    "discharge_status", "review_status", "notes",
}
DUTIES = {"respect", "protect", "promote", "fulfil"}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != FIELDS:
            raise SystemExit("Invalid section 7 doctrinal framework header")
        rows = list(reader)

    pairs = [(row["right"], row["state_duty"]) for row in rows]
    if len(rows) != 108 or len(set(pairs)) != 108:
        raise SystemExit(f"Expected 108 unique right/duty framework rows; found {len(rows)}")
    if len({row["right"] for row in rows}) != 27:
        raise SystemExit("Section 7 framework must cover all 27 principal rights")
    if {row["state_duty"] for row in rows} != DUTIES:
        raise SystemExit("Section 7 framework must cover respect, protect, promote and fulfil")

    with (ROOT / "SECTION7_DUTY_MATRIX.tsv").open(encoding="utf-8", newline="") as handle:
        matrix_rows = list(csv.DictReader(handle, delimiter="\\t"))
    matrix_pairs = {(row["right"], row["state_duty"]) for row in matrix_rows}
    if set(pairs) != matrix_pairs:
        raise SystemExit("Doctrinal framework does not match the canonical 108-cell duty matrix")
    section_by_right = {row["right"]: row["section"] for row in matrix_rows}
    if any(row["section"] != section_by_right[row["right"]] for row in rows):
        raise SystemExit("Doctrinal framework section number does not match the canonical matrix")

    for row in rows:
        for field in FIELDS:
            if not row[field].strip():
                raise SystemExit(f"Section {row['section']} {row['right']}/{row['state_duty']} lacks {field}")
        if "ss 7(2)" not in row["primary_authority"] or "Sonke Gender Justice" not in row["primary_authority"]:
            raise SystemExit(f"{row['right']}/{row['state_duty']} lacks the general section 7(2) authority")
        if row["applicability_status"] != "CONTEXTUAL_UNASSESSED":
            raise SystemExit(f"{row['right']}/{row['state_duty']} overstates contextual applicability")
        if row["discharge_status"] != "FACTUAL_UNASSESSED":
            raise SystemExit(f"{row['right']}/{row['state_duty']} overstates factual discharge")
        if row["review_status"] != "DOCTRINAL_STARTING_POINT_RECORDED":
            raise SystemExit(f"{row['right']}/{row['state_duty']} has an invalid review status")

    housing = [row for row in rows if row["section"] == "26"]
    health = [row for row in rows if row["section"] == "27"]
    if any("Grootboom" not in row["primary_authority"] for row in housing):
        raise SystemExit("Section 26 rows must retain the Grootboom authority")
    if any("Treatment Action Campaign" not in row["primary_authority"] for row in health):
        raise SystemExit("Section 27 rows must retain Treatment Action Campaign authority")

    print("Validated 108 right-specific section 7(2) doctrinal starting points; contextual applicability and factual discharge remain explicitly unassessed.")


if __name__ == "__main__":
    main()
