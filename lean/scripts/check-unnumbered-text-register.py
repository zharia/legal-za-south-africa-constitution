#!/usr/bin/env python3
"""Validate classification and model traceability for unnumbered source spans."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REGISTER = ROOT / "UNNUMBERED_TEXT_REGISTER.tsv"
EXPECTED_FIELDS = {
    "record_id", "section", "source_file", "line_start", "line_end",
    "lean_module", "record_kind", "review_status", "source_text",
    "audit_note", "model_reference", "reconciliation_status",
}


def main() -> None:
    with REGISTER.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != EXPECTED_FIELDS:
            raise SystemExit("Invalid unnumbered-text register header")
        rows = list(reader)

    if len(rows) != 121:
        raise SystemExit(f"Expected 121 unnumbered source records; found {len(rows)}")
    ids = [row["record_id"] for row in rows]
    expected_ids = [f"U{number:03d}" for number in range(1, 122)]
    if ids != expected_ids:
        raise SystemExit("Unnumbered source record IDs must be contiguous U001–U121")

    allowed_record_kinds = {
        "UNNUMBERED_OPERATIVE_TEXT",
        "AMENDMENT_OR_COMMENCEMENT_PROVENANCE_NOTE",
        "CONSTITUTIONAL_REFERENCE_TABLE",
        "SUPERSEDED_PROVISION_PLACEHOLDER",
    }
    counts: dict[str, int] = {}
    for row in rows:
        if row["record_kind"] not in allowed_record_kinds:
            raise SystemExit(
                f"{row['record_id']} has invalid record_kind {row['record_kind']!r}"
            )
        status = row["review_status"]
        counts[status] = counts.get(status, 0) + 1
        if not row["source_file"] or not row["line_start"] or not row["line_end"]:
            raise SystemExit(f"{row['record_id']} lacks a source span")
        if not row["audit_note"]:
            raise SystemExit(f"{row['record_id']} lacks an audit note")
        if status in {"SUBSTANTIVE_REVIEW_REQUIRED", "MODEL_SCOPE_RECONCILED"} and not row["model_reference"]:
            raise SystemExit(f"{row['record_id']} has substantive text but no linked model declaration")
        if status == "HISTORICAL_SUPERSEDED" and row["record_id"] != "U054":
            raise SystemExit(f"Unexpected superseded record: {row['record_id']}")
        if status == "SOURCE_STRUCTURE_LINKED" and row["record_id"] != "U013":
            raise SystemExit(f"Unexpected structural-only record: {row['record_id']}")
        if status == "SOURCE_METADATA_CLASSIFIED" and row["record_kind"] != "AMENDMENT_OR_COMMENCEMENT_PROVENANCE_NOTE":
            raise SystemExit(f"{row['record_id']} metadata classification does not match its record kind")

    section13 = next(row for row in rows if row["record_id"] == "U006")
    section13_anchors = {
        "section13_every_included_prohibition_is_universal",
        "section13_prohibition_catalogue_is_duplicate_free",
    }
    if not section13_anchors.issubset(set(section13["model_reference"].replace(" ", "").split(";"))):
        raise SystemExit("U006 must map the universal Section 13 prohibition model and duplicate-free catalogue theorem")

    counts.setdefault("SUBSTANTIVE_REVIEW_REQUIRED", 0)

    expected_counts = {
        "SOURCE_METADATA_CLASSIFIED": 78,
        "SUBSTANTIVE_REVIEW_REQUIRED": 0,
        "SOURCE_STRUCTURE_LINKED": 1,
        "MODEL_SCOPE_RECONCILED": 41,
        "HISTORICAL_SUPERSEDED": 1,
    }
    if counts != expected_counts:
        raise SystemExit(f"Unexpected unnumbered-text classification counts: {counts}")

    def require(path: str, phrases: list[str]) -> None:
        source = (ROOT / path).read_text(encoding="utf-8")
        for phrase in phrases:
            if phrase not in source:
                raise SystemExit(f"{path} missing required model element: {phrase}")

    require("SouthAfricaConstitution/Parliament.lean", [
        "afterPublicationEntrustedToConstitutionalCourt",
        "section82_requires_constitutional_court_custody",
    ])
    require("SouthAfricaConstitution/Rights/Detailed.lean", [
        "section30_language_claim_does_not_require_cultural_participation",
        "section30_cultural_claim_does_not_require_language_use",
        "section13_every_included_prohibition_is_universal",
        "section13_prohibition_catalogue_is_duplicate_free",
    ])
    detailed_rights = (ROOT / "SouthAfricaConstitution/Rights/Detailed.lean").read_text(encoding="utf-8")
    if "section13_no_one_is_protected_from_" in detailed_rights:
        raise SystemExit("Section 13 prohibition theorem names must not invert the protected person's position")
    require("SouthAfricaConstitution/SecurityServices.lean", [
        "civilianDefenceSecretariatUnderDirectionOfResponsibleCabinetMember",
        "section204_secretariat_functions_under_responsible_cabinet_member",
    ])
    require("SouthAfricaConstitution/Finance.lean", [
        "nationalLawProvidesForPremiersParticipationInListCompilation",
        "nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation",
        "section221_oneA_requires_both_list_compilation_participation_routes",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "MunicipalCouncilPrivilegeFramework.authorised",
        "ResidualLocalGovernmentLegislation.authorisedPrescription",
    ])

    parliament = (ROOT / "SouthAfricaConstitution/Parliament.lean").read_text(encoding="utf-8")
    if "signedOriginalEntrustedToPresident" in parliament or "presidentKeepsOriginalSafely" in parliament:
        raise SystemExit("Section 82 retains the incorrect President-custody model")

    mapped = sum(bool(row["model_reference"]) for row in rows)
    print(
        "Validated 121 unnumbered source spans: "
        f"{counts['SOURCE_METADATA_CLASSIFIED']} amendment/commencement notes classified, "
        f"{counts['SUBSTANTIVE_REVIEW_REQUIRED']} substantive records linked to model declarations "
        f"but still requiring semantic/legal review, "
        f"{counts['MODEL_SCOPE_RECONCILED']} source-to-model rules reconciled within stated scope, "
        f"{counts['SOURCE_STRUCTURE_LINKED']} structural caption linked, and "
        f"{counts['HISTORICAL_SUPERSEDED']} deleted-provision placeholder classified as superseded. "
        f"{mapped} records have explicit model/history references."
    )


if __name__ == "__main__":
    main()
