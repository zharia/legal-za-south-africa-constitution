#!/usr/bin/env python3
"""Validate complete source-to-model coverage of the constitutional Preamble."""

from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT.parent / "en" / "0-5-preamble.md"
LEAN = ROOT / "SouthAfricaConstitution.lean"
AUDIT = ROOT / "PREAMBLE_AUDIT.tsv"

EXPECTED = {
    "P001": (11, 11, ("peopleOfSouthAfricaAreSpeaker",
                     "preamble_people_declaration_names_its_speaker")),
    "P002": (13, 13, ("PreambleAcknowledgement", "preambleAcknowledgements", "acknowledgements",
                     "preamble_declaration_preserves_all_four_acknowledgements",
                     "recognisesInjusticesOfPast")),
    "P003": (15, 15, ("PreambleAcknowledgement", "preambleAcknowledgements", "acknowledgements",
                     "preamble_declaration_preserves_all_four_acknowledgements",
                     "honoursThoseWhoSufferedForJusticeAndFreedom")),
    "P004": (17, 17, ("PreambleAcknowledgement", "preambleAcknowledgements", "acknowledgements",
                     "preamble_declaration_preserves_all_four_acknowledgements",
                     "respectsThoseWhoBuiltAndDevelopedCountry")),
    "P005": (19, 19, ("PreambleAcknowledgement", "preambleAcknowledgements", "acknowledgements",
                     "preamble_declaration_preserves_all_four_acknowledgements",
                     "affirmsCountryBelongsToAllUnitedInDiversity")),
    "P006": (21, 21, ("PreambleAdoption.complete",
                     "preamble_adoption_requires_freely_elected_representatives",
                     "preamble_adoption_identifies_constitution_as_supreme_law",
                     "preamble_adoption_preserves_all_four_purposes")),
    "P007": (23, 23, ("PreamblePurpose", "preamblePurposes",
                     "healPastDivisionsAndEstablishRightsBasedSociety")),
    "P008": (24, 24, ("PreamblePurpose", "preamblePurposes",
                     "establishDemocraticOpenAndEquallyProtectedSociety")),
    "P009": (25, 25, ("PreamblePurpose", "preamblePurposes",
                     "improveQualityOfLifeAndFreeHumanPotential")),
    "P010": (26, 26, ("PreamblePurpose", "preamblePurposes",
                     "buildUnitedDemocraticSovereignSouthAfrica")),
    "P011": (28, 34, ("PreambleClosingInvocation", "preambleClosingInvocations",
                     "mayGodProtectOurPeople", "nkosiSikelelAfrika",
                     "morenaBolokaSetjhabaSaHeso", "godSeenSuidAfrika",
                     "godBlessSouthAfrica", "mudzimuFhatutshedzaAfurika",
                     "hosiKatekisaAfrika", "preamble_has_seven_closing_invocations",
                     "preamble_closing_invocations_are_distinct")),
}

# Exact source-order checks prevent a generic enum/list name from standing in
# for the particular textual item assigned to each Preamble source span.
EXPECTED_LIST_ITEMS = {
    "preambleAcknowledgements": [
        "recognisesInjusticesOfPast",
        "honoursThoseWhoSufferedForJusticeAndFreedom",
        "respectsThoseWhoBuiltAndDevelopedCountry",
        "affirmsCountryBelongsToAllUnitedInDiversity",
    ],
    "preamblePurposes": [
        "healPastDivisionsAndEstablishRightsBasedSociety",
        "establishDemocraticOpenAndEquallyProtectedSociety",
        "improveQualityOfLifeAndFreeHumanPotential",
        "buildUnitedDemocraticSovereignSouthAfrica",
    ],
    "preambleClosingInvocations": [
        "mayGodProtectOurPeople",
        "nkosiSikelelAfrika",
        "morenaBolokaSetjhabaSaHeso",
        "godSeenSuidAfrika",
        "godBlessSouthAfrica",
        "mudzimuFhatutshedzaAfurika",
        "hosiKatekisaAfrika",
    ],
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

for declaration, expected_items in EXPECTED_LIST_ITEMS.items():
    marker = f"def {declaration}"
    if marker not in lean_text:
        fail(f"missing Lean catalogue {declaration}")
    catalogue = lean_text.split(marker, 1)[1].split("\n\ntheorem", 1)[0]
    if ":=" not in catalogue:
        fail(f"{declaration} has no explicit catalogue value")
    value = catalogue.split(":=", 1)[1]
    actual_items = re.findall(r"\.([A-Za-z][A-Za-z0-9_]*)", value)
    if actual_items != expected_items:
        fail(f"{declaration} does not preserve the exact source-order catalogue")

required_lines = {11, 13, 15, 17, 19, 21, 23, 24, 25, 26, 28, 29, 30, 31, 32, 33, 34}
if covered_lines != required_lines:
    fail(f"source-line coverage mismatch: missing={sorted(required_lines - covered_lines)}, "
         f"extra={sorted(covered_lines - required_lines)}")

print(
    f"Preamble audit passed: {len(rows)} source records, {len(covered_lines)} operative "
    "source lines and exact acknowledgement, purpose and invocation ordering."
)
