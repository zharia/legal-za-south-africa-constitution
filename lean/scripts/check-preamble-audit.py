#!/usr/bin/env python3
"""Validate complete source-to-model coverage of the constitutional Preamble."""

from __future__ import annotations

import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT.parent / "en" / "0-5-preamble.md"
LEAN = ROOT / "SouthAfricaConstitution.lean"
AUDIT = ROOT / "PREAMBLE_AUDIT.tsv"

EXPECTED = {
    "P001": (11, 11, ("PreamblePeopleDeclaration.complete",)),
    "P002": (13, 13, ("PreambleAcknowledgement.recognisesInjusticesOfPast",)),
    "P003": (15, 15, ("PreambleAcknowledgement.honoursThoseWhoSufferedForJusticeAndFreedom",)),
    "P004": (17, 17, ("PreambleAcknowledgement.respectsThoseWhoBuiltAndDevelopedCountry",)),
    "P005": (19, 19, ("PreambleAcknowledgement.affirmsCountryBelongsToAllUnitedInDiversity",)),
    "P006": (21, 21, ("PreambleAdoption.complete", "preamble_adoption_requires_freely_elected_representatives",
                     "preamble_adoption_identifies_constitution_as_supreme_law_of_republic",
                     "preamble_adoption_preserves_all_four_purposes")),
    "P007": (23, 23, ("PreamblePurpose.healPastDivisionsAndEstablishRightsBasedSociety",)),
    "P008": (24, 24, ("PreamblePurpose.establishDemocraticOpenAndEquallyProtectedSociety",)),
    "P009": (25, 25, ("PreamblePurpose.improveQualityOfLifeAndFreeHumanPotential",)),
    "P010": (26, 26, ("PreamblePurpose.buildUnitedDemocraticSovereignSouthAfrica",)),
    "P011": (28, 34, ("PreambleClosingInvocation", "preamble_has_seven_closing_invocations",
                     "preamble_closing_invocations_are_distinct")),
}


def fail(message: str) -> None:
    print(f"Preamble audit: {message}", file=sys.stderr)
    raise SystemExit(1)


source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
lean_text = LEAN.read_text(encoding="utf-8")
with AUDIT.open(encoding="utf-8", newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))

if len(rows) != len(EXPECTED):
    fail(f"expected {len(EXPECTED)} audit rows, found {len(rows)}")

seen: set[str] = set()
covered_lines: set[int] = set()
for row in rows:
    record_id = row["record_id"]
    if record_id not in EXPECTED or record_id in seen:
        fail(f"unknown or duplicate record id: {record_id}")
    seen.add(record_id)
    start, end, declarations = EXPECTED[record_id]
    if (int(row["source_line_start"]), int(row["source_line_end"])) != (start, end):
        fail(f"{record_id} source boundary differs from the canonical Preamble")
    if row["source_file"] != "en/0-5-preamble.md":
        fail(f"{record_id} points to an unexpected source file")
    if row["coverage_class"] != "MODELLED" or row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
        fail(f"{record_id} overstates or misclassifies its status")
    for declaration in declarations:
        if declaration not in row["lean_declarations"] or declaration not in lean_text:
            fail(f"{record_id} lacks source-to-model declaration {declaration}")
    for line_no in range(start, end + 1):
        if line_no > len(source_lines) or not source_lines[line_no - 1].strip():
            fail(f"{record_id} points outside the operative Preamble text")
        if line_no in covered_lines:
            fail(f"duplicate source-line coverage at line {line_no}")
        covered_lines.add(line_no)

if seen != set(EXPECTED):
    fail("one or more Preamble source records are missing")

required_lines = {11, 13, 15, 17, 19, 21, 23, 24, 25, 26, 28, 29, 30, 31, 32, 33, 34}
if covered_lines != required_lines:
    fail(f"source-line coverage mismatch: missing={sorted(required_lines - covered_lines)}, "
         f"extra={sorted(covered_lines - required_lines)}")

print(f"Preamble audit passed: {len(rows)} source records, {len(covered_lines)} operative source lines.")
