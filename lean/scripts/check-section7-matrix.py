#!/usr/bin/env python3
"""Validate the 108-cell section 7(2) assessment register."""

from __future__ import annotations

import csv
import datetime as dt
import sys
from pathlib import Path

EXPECTED = {
    9: "equality",
    10: "humanDignity",
    11: "life",
    12: "freedomAndSecurityOfPerson",
    13: "slaveryServitudeForcedLabour",
    14: "privacy",
    15: "religionBeliefOpinion",
    16: "expression",
    17: "assemblyDemonstrationPicketPetition",
    18: "association",
    19: "politicalRights",
    20: "citizenship",
    21: "movementAndResidence",
    22: "tradeOccupationProfession",
    23: "labourRelations",
    24: "environment",
    25: "property",
    26: "housing",
    27: "healthFoodWaterSocialSecurity",
    28: "children",
    29: "education",
    30: "languageAndCulture",
    31: "culturalReligiousLinguisticCommunities",
    32: "accessToInformation",
    33: "justAdministrativeAction",
    34: "accessToCourts",
    35: "arrestedDetainedAccusedPersons",
}
DUTIES = {"respect", "protect", "promote", "fulfil"}

# Textual implementation duties/powers that must remain visible alongside
# the general section 7(2) inquiry. These are not interchangeable and do not
# imply that every section 7(2) duty is engaged for the corresponding right.
RIGHT_SPECIFIC_AUTHORITIES = {
    (11, "life", "protect"): ("Carmichele v Minister of Safety and Security [2001] ZACC 22 paras 44–45",),
    (10, "humanDignity", "respect"): ("Dawood [2000] ZACC 8 paras 35–37",),
    (12, "freedomAndSecurityOfPerson", "protect"): ("S v Baloyi [1999] ZACC 19 para 11",),
}
RIGHT_SPECIFIC_SOURCES = {
    9: ("s 9(4)",),
    23: ("ss 23(5)–(6)",),
    24: ("s 24(b)",),
    25: ("ss 25(5), 25(9)",),
    26: ("s 26(2)",),
    27: ("s 27(2)",),
    29: ("ss 29(1)(b), 29(2)",),
    32: ("s 32(2)",),
    33: ("s 33(3)",),
}
FIELDS = {
    "section", "right", "state_duty", "applicability_status",
    "discharge_status", "legal_authority", "assessment_context",
    "factual_evidence", "reasoning", "review_status", "reviewer",
    "review_date", "notes",
}
APPLICABILITY = {"UNASSESSED", "APPLICABLE", "NOT_APPLICABLE"}
DISCHARGE = {"UNASSESSED", "DISCHARGED", "NOT_DISCHARGED", "NOT_APPLICABLE"}
REVIEW = {"UNASSESSED", "SOURCE_REVIEWED", "LEGAL_REVIEWED", "INDEPENDENTLY_REVIEWED"}


def fail(message: str) -> None:
    print(f"Section 7(2) matrix error: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    path = Path(__file__).resolve().parents[1] / "SECTION7_DUTY_MATRIX.tsv"
    with path.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != FIELDS:
            fail("header fields do not match the required schema")
        rows = list(reader)

    expected = {(section, right, duty) for section, right in EXPECTED.items() for duty in DUTIES}
    seen: set[tuple[int, str, str]] = set()
    for line, row in enumerate(rows, start=2):
        try:
            section = int(row["section"])
        except ValueError:
            fail(f"line {line}: section is not an integer")
        key = (section, row["right"], row["state_duty"])
        if key in seen:
            fail(f"line {line}: duplicate right/duty pair {key}")
        seen.add(key)
        if section not in EXPECTED or row["right"] != EXPECTED[section]:
            fail(f"line {line}: section/right mapping is invalid: {key}")
        if row["state_duty"] not in DUTIES:
            fail(f"line {line}: unknown state duty {row['state_duty']!r}")
        if not row["legal_authority"]:
            fail(f"line {line}: every right/duty cell needs a constitutional source reference")
        for source in RIGHT_SPECIFIC_SOURCES.get(section, ()):
            if source not in row["legal_authority"]:
                fail(f"line {line}: missing right-specific source reference {source}")
        for authority in RIGHT_SPECIFIC_AUTHORITIES.get(key, ()):
            if authority not in row["legal_authority"]:
                fail(f"line {line}: missing right-specific authority {authority}")
        if row["applicability_status"] not in APPLICABILITY:
            fail(f"line {line}: invalid applicability status")
        if row["discharge_status"] not in DISCHARGE:
            fail(f"line {line}: invalid discharge status")
        if row["review_status"] not in REVIEW:
            fail(f"line {line}: invalid review status")

        evidence = [row["legal_authority"], row["factual_evidence"], row["reasoning"]]
        if row["review_status"] == "UNASSESSED":
            if row["applicability_status"] != "UNASSESSED" or row["discharge_status"] != "UNASSESSED":
                fail(f"line {line}: unassessed row has an assessment outcome")
            if row["assessment_context"] or row["factual_evidence"] or row["reasoning"] or row["reviewer"] or row["review_date"]:
                fail(f"line {line}: unassessed row contains contextual findings or reviewer metadata")
        else:
            if not row["assessment_context"]:
                fail(f"line {line}: reviewed row must identify the bounded factual/legal assessment context")
            if not all(evidence):
                fail(f"line {line}: reviewed row needs legal authority, factual evidence and reasoning")
            if not row["reviewer"] or not row["review_date"]:
                fail(f"line {line}: reviewed row needs reviewer and ISO review date")
            try:
                dt.date.fromisoformat(row["review_date"])
            except ValueError:
                fail(f"line {line}: review_date must be YYYY-MM-DD")
            if row["applicability_status"] == "UNASSESSED":
                fail(f"line {line}: reviewed row has unassessed applicability")
            if row["applicability_status"] == "APPLICABLE" and row["discharge_status"] not in {"DISCHARGED", "NOT_DISCHARGED"}:
                fail(f"line {line}: applicable duty needs a discharge assessment")
            if row["applicability_status"] == "NOT_APPLICABLE" and row["discharge_status"] != "NOT_APPLICABLE":
                fail(f"line {line}: inapplicable duty must use NOT_APPLICABLE discharge status")
            if row["applicability_status"] == "NOT_APPLICABLE" and not row["assessment_context"]:
                fail(f"line {line}: NOT_APPLICABLE must be limited to a defined context, never a categorical right/duty exclusion")

    if seen != expected:
        missing = sorted(expected - seen)
        extra = sorted(seen - expected)
        fail(f"matrix domain mismatch; missing={missing[:5]}, extra={extra[:5]}")
    if len(rows) != 108:
        fail(f"expected exactly 108 rows, found {len(rows)}")

    assessed = sum(row["review_status"] != "UNASSESSED" for row in rows)
    print(f"Validated {len(rows)} unique section 7(2) right/duty cells; {assessed} assessed, {len(rows)-assessed} unassessed.")


if __name__ == "__main__":
    main()
