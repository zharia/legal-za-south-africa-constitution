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

    if len(rows) != 124:
        raise SystemExit(f"Expected 124 unnumbered source records; found {len(rows)}")
    ids = [row["record_id"] for row in rows]
    expected_ids = [f"U{number:03d}" for number in range(1, 125)]
    if ids != expected_ids:
        raise SystemExit("Unnumbered source record IDs must be contiguous U001–U124")

    allowed_record_kinds = {
        "UNNUMBERED_OPERATIVE_TEXT",
        "AMENDMENT_OR_COMMENCEMENT_PROVENANCE_NOTE",
        "CONSTITUTIONAL_REFERENCE_TABLE",
        "SUPERSEDED_PROVISION_PLACEHOLDER",
    }
    counts: dict[str, int] = {}
    for row in rows:
        if "CASE_LAW_REGISTER" in row["model_reference"] or "ZACC" in row["model_reference"]:
            raise SystemExit(f"{row['record_id']} contains an out-of-scope case-law reference")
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
        if status == "SOURCE_METADATA_CLASSIFIED":
            if row["record_kind"] != "AMENDMENT_OR_COMMENCEMENT_PROVENANCE_NOTE":
                raise SystemExit(f"{row['record_id']} metadata classification does not match its record kind")
            if "corresponding enacted constitutional Amendment Act" not in row["audit_note"]:
                raise SystemExit(f"{row['record_id']} provenance note must remain bounded to the constitutional Amendment Act")
            if any(term in row["audit_note"].lower() for term in ("gazette instrument", "ordinary act", "case law", "regulation", "policy")):
                raise SystemExit(f"{row['record_id']} provenance note introduces an out-of-scope source")

    def model_refs(row: dict[str, str]) -> set[str]:
        # Strip the leading module path before splitting the semicolon-delimited
        # declaration list; the first declaration follows the module colon.
        declarations = row["model_reference"].split(":", 1)[-1]
        return set(declarations.replace(" ", "").split(";"))

    section1 = next(row for row in rows if row["record_id"] == "U122")
    if not {"RepublicFoundingStatus", "foundingValueGroups", "section1_founding_value_count"}.issubset(
        model_refs(section1)
    ):
        raise SystemExit("U122 must map the Section 1 founding-status and value catalogue model")

    section24 = next(row for row in rows if row["record_id"] == "U123")
    if not {
        "Section24UniversalEnvironmentalEntitlement",
        "section24_everyone_has_right_to_environment_not_harmful_to_health_or_wellbeing",
        "section24_everyone_has_right_to_environment_protected_for_present_and_future_generations",
    }.issubset(model_refs(section24)):
        raise SystemExit("U123 must map both universal Section 24 environmental entitlements")

    section38 = next(row for row in rows if row["record_id"] == "U124")
    if not {
        "Section38GroundedEnforcementClaim",
        "Section38StandingFacts.establishes",
        "section38_declaration_of_rights_is_a_form_of_appropriate_relief",
    }.issubset(model_refs(section38)):
        raise SystemExit("U124 must map the grounded Section 38 standing and remedial model")

    # Every source marker explicitly labelled unnumbered must be represented
    # by a source-span record. This catches omissions that contiguous IDs alone
    # cannot reveal.
    for source_path in sorted((ROOT.parent / "en").glob("*.md")):
        relative_path = source_path.relative_to(ROOT.parent).as_posix()
        for line_number, line in enumerate(
            source_path.read_text(encoding="utf-8").splitlines(), start=1
        ):
            if "unnumbered" not in line:
                continue
            covered = any(
                row["source_file"] == relative_path
                and int(row["line_start"]) <= line_number <= int(row["line_end"])
                for row in rows
            )
            if not covered:
                raise SystemExit(
                    f"Unnumbered source marker missing from register: "
                    f"{relative_path}:{line_number}"
                )

    section13 = next(row for row in rows if row["record_id"] == "U006")
    section13_anchors = {
        "section13_every_included_prohibition_is_universal",
        "section13_prohibition_catalogue_is_duplicate_free",
    }
    if not section13_anchors.issubset(model_refs(section13)):
        raise SystemExit("U006 must map the universal Section 13 prohibition model and duplicate-free catalogue theorem")

    counts.setdefault("SUBSTANTIVE_REVIEW_REQUIRED", 0)

    expected_counts = {
        "SOURCE_METADATA_CLASSIFIED": 78,
        "SUBSTANTIVE_REVIEW_REQUIRED": 0,
        "SOURCE_STRUCTURE_LINKED": 1,
        "MODEL_SCOPE_RECONCILED": 44,
        "HISTORICAL_SUPERSEDED": 1,
    }
    if counts != expected_counts:
        raise SystemExit(f"Unexpected unnumbered-text classification counts: {counts}")

    def require(path: str, phrases: list[str]) -> None:
        source = (ROOT / path).read_text(encoding="utf-8")
        for phrase in phrases:
            if phrase not in source:
                raise SystemExit(f"{path} missing required model element: {phrase}")

    require("SouthAfricaConstitution.lean", [
        "RepublicFoundingStatus",
        "foundingValueGroups",
        "section1_founding_value_count",
    ])
    require("SouthAfricaConstitution/Rights/Detailed.lean", [
        "Section24UniversalEnvironmentalEntitlement",
        "section24_everyone_has_right_to_environment_not_harmful_to_health_or_wellbeing",
        "section24_everyone_has_right_to_environment_protected_for_present_and_future_generations",
        "section24_environmental_measure_catalogue_is_duplicate_free",
        "section24_every_environmental_measure_is_listed",
    ])
    require("SouthAfricaConstitution/Rights.lean", [
        "Section38GroundedEnforcementClaim",
        "Section38StandingFacts.establishes",
        "section38_declaration_of_rights_is_a_form_of_appropriate_relief",
    ])
    require("SouthAfricaConstitution/Parliament.lean", [
        "afterPublicationEntrustedToConstitutionalCourt",
        "section82_requires_constitutional_court_custody",
        "Section48UniversalAssemblyOath",
        "Section48UniversalAssemblyOath.compliant",
        "section48_every_member_takes_oath_before_functions",
        "section48_late_oath_is_not_compliant",
        "Section54UniversalParticipation",
        "Section54UniversalParticipation.compliant",
        "section54_every_eligible_nonmember_executive_may_participate_without_vote",
        "section54_cabinet_vote_is_not_compliant",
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
        "structure DefenceCivilianSecretariat",
        "establishedByNationalLegislation",
        "functionsUnderDirectionOfResponsibleCabinetMember",
        "section204_defence_civilian_secretariat",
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
    require("SouthAfricaConstitution/Judiciary.lean", [
        "Section173Court",
        "Section173Authority.valid",
        "Section173Authority.exerciseCompliant",
        "InherentJudicialPower.valid",
        "InherentJudicialPower.exerciseCompliant",
        "section173_inherent_power_vested_in_listed_superior_courts",
        "section173_exercise_must_take_interests_of_justice_into_account",
        "section173_power_without_current_exercise_is_valid",
        "section173_authority_is_limited_to_three_named_courts",
        "section173_either_inherent_power_requires_interests_of_justice",
        "section173_process_regulation_requires_interests_of_justice",
        "section173_common_law_development_requires_interests_of_justice",
        "section173_constitutional_court_has_inherent_authority",
        "section173_supreme_court_of_appeal_has_inherent_authority",
        "section173_high_court_has_inherent_authority",
        "section173_process_regulation_with_justice_is_compliant",
        "section173_common_law_development_with_justice_is_compliant",
        "section173_process_regulation_without_justice_is_invalid",
        "section173_common_law_development_without_justice_is_invalid",
    ])

    parliament = (ROOT / "SouthAfricaConstitution/Parliament.lean").read_text(encoding="utf-8")
    if "signedOriginalEntrustedToPresident" in parliament or "presidentKeepsOriginalSafely" in parliament:
        raise SystemExit("Section 82 retains the incorrect President-custody model")

    mapped = sum(bool(row["model_reference"]) for row in rows)
    print(
        "Validated 124 unnumbered source spans: "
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
