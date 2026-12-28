#!/usr/bin/env python3
"""Validate the 24-record Chapter 1 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER1_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCES = ROOT.parent / "en" / "01.md"
LEAN_FILES = [
    ROOT / "SouthAfricaConstitution.lean",
    ROOT / "SouthAfricaConstitution" / "Schedules.lean",
]
FIELDS = {
    "section", "clause_path", "source_file", "source_line_start",
    "source_line_end", "coverage_class", "lean_declarations",
    "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        lines = (line for line in stream if line.strip() and not line.startswith("#"))
        return list(csv.DictReader(lines, delimiter="\t"))
def fail(message: str) -> None:
    raise SystemExit(f"Chapter 1 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and 1 <= int(row["section"]) <= 6
    ]
    if len(indexed) != 24 or len(audit) != 24:
        fail(f"expected 24 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCES.read_text(encoding="utf-8").splitlines()
    lean_text = "\n".join(path.read_text(encoding="utf-8") for path in LEAN_FILES)
    if "inductive Section1FoundingElement" in lean_text:
        fail("section 1 founding values must have one canonical catalogue, not duplicate inductive types")
    if ("def section1FoundingElements : List FoundingValue :=" not in lean_text or
            "foundingValueGroups.flatten" not in lean_text):
        fail("the flat section 1 catalogue must derive from the grouped canonical list")
    if "IndigenousLanguageAdvancement" in lean_text:
        fail("obsolete section 6(2) outcome model must not reintroduce outcome attainment as a discharge condition")
    if "s.officialLanguagesUsed.length ≥ 2 ∧ s.officialLanguagesUsed.Nodup" not in lean_text:
        fail("section 6(3)(a) must require two distinct official-language entries")
    seen: set[tuple[str, str]] = set()

    for line, row in enumerate(audit, start=2):
        key = (row["section"], row["source_line_start"])
        if key in seen:
            fail(f"line {line}: duplicate clause key {key}")
        seen.add(key)
        indexed_row = index_by_key.get(key)
        if indexed_row is None:
            fail(f"line {line}: clause {key} is not in the generated source index")
        for audit_field, index_field in (
            ("clause_path", "clause_path"),
            ("source_file", "source_file"),
            ("source_line_start", "line_start"),
            ("source_line_end", "line_end"),
        ):
            if row[audit_field] != indexed_row[index_field]:
                fail(f"line {line}: {audit_field} differs from generated source index")
        start, end = int(row["source_line_start"]), int(row["source_line_end"])
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {line}: source range outside en/01.md")
        if row["source_file"] != "en/01.md":
            fail(f"line {line}: unexpected source file")
        expected_class = (
            "MODELLED"
            if (key[0] == "1" and 19 <= start <= 23)
            or (key[0] == "3" and 32 <= start <= 36)
            or (key[0] == "6" and start in {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61})
            else "PARTIAL"
        )
        if row["coverage_class"] != expected_class:
            fail(
                f"line {line}: expected {expected_class} for Chapter 1 source span {key}"
            )
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

        # Clause-specific guards for refinements discovered during the
        # foundational audit. These prevent a broad section-level record from
        # silently standing in for the operative subclause model.
        if key == ("1", "19"):
            required = {"foundingValues", "section1_founding_status_uses_all_enumerated_values"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 1 must link the Republic's founding status to its enumerated values")
        citizenship_fields = {
            ("3", "32"): {
                "Section3CommonCitizenship",
                "Section3CommonCitizenship.valid",
                "isCitizen",
                "citizenshipStatus",
                "section3_1_every_citizen_has_common_south_african_status",
                "section3_1_non_common_status_countermodel",
                "section3_1_common_status_is_required",
            },
            ("3", "33"): {
                "CitizenshipFramework",
                "Section3CommonCitizenship.valid",
                "isCitizen",
                "citizensEquallyEntitledToRightsPrivilegesAndBenefits",
                "citizensEquallySubjectToDutiesAndResponsibilities",
                "section3_equal_entitlement_applies_to_every_citizen_pair",
                "section3_equal_duty_applies_to_every_citizen_pair",
            },
            ("3", "34"): {
                "citizensEquallyEntitledToRightsPrivilegesAndBenefits",
                "isCitizen",
                "section3_equal_entitlement_applies_to_every_citizen_pair",
                "section3_unequal_entitlement_countermodel",
                "section3_unequal_entitlement_is_invalid",
            },
            ("3", "35"): {
                "citizensEquallySubjectToDutiesAndResponsibilities",
                "isCitizen",
                "section3_equal_duty_applies_to_every_citizen_pair",
                "section3_unequal_duty_countermodel",
                "section3_unequal_duty_is_invalid",
            },
            ("3", "36"): {
                "CitizenshipLegislationDuty.discharge",
                "nationalLegislationDuty",
                "section3_complete_framework_preserves_all_four_rules",
                "section3_3_requires_all_three_legislative_subjects",
                "section3_legislation_must_cover_acquisition_loss_restoration",
                "section3_3_omits_acquisition_countermodel",
                "section3_3_omits_loss_countermodel",
                "section3_3_omits_restoration_countermodel",
                "section3_3_acquisition_cannot_be_omitted",
                "section3_3_loss_cannot_be_omitted",
                "section3_3_restoration_cannot_be_omitted",
            },
        }
        if key in citizenship_fields:
            if not citizenship_fields[key].issubset(set(declarations)):
                fail(f"line {line}: citizenship clause must map its exact operative fields")
            if "CitizenshipFramework.complete" in declarations:
                fail(f"line {line}: do not use the whole citizenship conjunction as a substitute for the clause-specific field")
        if key == ("6", "51"):
            required = {
                "LanguageGovernment",
                "languageGovernments",
                "GovernmentLanguagePolicy.compliant",
                "section6_3_a_each_government_must_use_two_distinct_languages",
                "section6_3_a_minimum_applies_to_each_government",
                "section6_3_a_requires_two_distinct_official_languages",
                "section6_3_a_rejects_duplicate_language_entries",
                "section6_3_a_every_government_considers_all_five_factors",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 6(3)(a) must enforce the two-language minimum for every national/provincial government")
        if key == ("6", "52"):
            required = {
                "MunicipalLanguagePolicy",
                "MunicipalLanguageAdministration.compliant",
                "section6_3_b_every_municipality_must_consider_usage_and_preferences",
                "section6_3_b_omits_usage_for_one_municipality",
                "section6_3_b_usage_consideration_cannot_be_omitted",
                "section6_3_b_omits_preferences_for_one_municipality",
                "section6_3_b_preferences_cannot_be_omitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 6(3)(b) must quantify the usage/preference duty over all municipalities")
        if key == ("6", "48"):
            required = {
                "HistoricalOfficialLanguage",
                "historicalOfficialLanguages",
                "historical_official_languages_count",
                "historical_official_languages_are_distinct",
                "HistoricalOfficialLanguage.toAmended",
                "section6_1_amendment_preserves_original_languages",
                "section6_1_amendment_increases_catalogue_by_one",
                "section6_1_amendment_adds_south_african_sign_language",
                "eighteenth_amendment_section6_1_exact_source_text",
            }
            if not required.issubset(set(declarations)):
                fail("section 6(1) must preserve the historical list, amendment delta and exact amendment payload")
            if "commencement remains unresolved" not in row["unresolved_gap"].lower() or "no separate commencement instrument is consulted" not in row["unresolved_gap"].lower():
                fail("section 6(1) must leave commencement unresolved without separate-instrument evidence")
        if key == ("6", "50"):
            required = {
                "Section6_3Branch",
                "section6_3Branches",
                "section6_3_parent_has_exactly_two_operative_branches",
                "section6_3_parent_branch_catalogue_is_duplicate_free",
            }
            if not required.issubset(set(declarations)):
                fail("section 6(3) parent must map exactly its two operative branches")
        if key == ("6", "49"):
            required = {
                "Section6_2LanguageDuty.discharge",
                "section6_2_discharge_requires_practical_and_positive_measures",
                "section6_2_discharge_targets_every_indigenous_language",
                "section6_2_discharge_preserves_both_stated_ends",
                "section6_2_advancement_duty_covers_each_indigenous_language",
                "section6_2_omits_practical_measures_for_one_language",
                "section6_2_practical_measures_cannot_be_omitted",
                "section6_2_omits_positive_measures_for_one_language",
                "section6_2_positive_measures_cannot_be_omitted",
                "section6_2_omits_status_elevation_for_one_language",
                "section6_2_status_elevation_cannot_be_omitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 6(2) must preserve indigenous-language scope and both ends")
        if key == ("6", "53"):
            required = {
                "LanguageGovernment",
                "languageGovernments",
                "section6_has_national_and_nine_provincial_governments",
                "Section6_4LanguageAdministration.compliant",
                "section6_4_regulation_and_monitoring_apply_to_every_government_language_pair",
                "section6_4_parity_and_equitable_treatment_apply_to_every_official_language",
                "section6_4_compliance_preserves_subsection2",
                "section6_4_other_measures_are_required_for_each_pair",
                "section6_4_parity_is_required_for_every_official_language",
                "section6_4_equitable_treatment_is_independent",
                "section6_4_omits_legislative_measures_for_gauteng_sign_language",
                "section6_4_legislative_measures_are_required_for_each_pair",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 6(4) must preserve subsection (2) and cover all official languages")
            if "OfficialLanguageAdministration.compliant" in declarations:
                fail(f"line {line}: use the clause-specific section 6(4) model, not the superseded broad record")
        section6_5_fields = {
            ("6", "54"): {
                "LanguageBoardMandate.dischargeShown",
                "section6_5_board_mandate_preserves_establishment_and_both_subsections",
            },
            ("6", "55"): {
                "LanguageBoardDevelopmentDuty.compliant",
                "section6_5_a_requires_promotion_and_condition_creation",
                "section6_5_a_covers_all_khoi_nama_and_san_languages",
                "eighteenth_amendment_section6_5_a_exact_duty_groups",
            },
            ("6", "56"): {
                "OfficialLanguage",
                "officialLanguages",
                "official_languages_exact_eighteenth_amendment_order",
                "section6_5_a_requires_promotion_and_condition_creation",
                "south_african_sign_language_is_official",
            },
            ("6", "57"): {
                "KhoiNamaSanLanguage",
                "KhoiNamaSanLanguageGroup",
                "LanguageBoardDevelopmentDuty.compliant",
                "section6_5_a_covers_all_khoi_nama_and_san_languages",
            },
            ("6", "58"): {
                "eighteenthAmendmentSection6_5_aSourceText",
                "eighteenth_amendment_section6_5_a_exact_source_text",
                "EighteenthAmendmentSection6ChangeSet.valid",
                "eighteenth_amendment_section6_change_set",
                "eighteenth_amendment_section6_effects",
                "eighteenth_amendment_section6_effects_are_valid",
                "eighteenth_amendment_removes_former_separate_sign_language_limb",
            },
            ("6", "59"): {
                "LanguageBoardRespectDuty.compliant",
                "section6_5_b_community_languages_require_promotion_and_respect",
                "section6_5_b_religious_languages_require_promotion_and_respect",
            },
            ("6", "60"): {
                "CommunityLanguage",
                "section6CommunityLanguageExamples",
                "section6_community_language_examples_count",
                "section6_community_language_examples_are_distinct",
                "section6_5_b_community_languages_require_promotion_and_respect",
                "section6_5_b_community_respect_is_required",
            },
            ("6", "61"): {
                "ReligiousLanguage",
                "section6ReligiousLanguageExamples",
                "section6_religious_language_examples_count",
                "section6_religious_language_examples_are_distinct",
                "section6_5_b_religious_languages_require_promotion_and_respect",
                "section6_5_b_religious_promotion_is_required",
            },
        }
        if key in section6_5_fields and not section6_5_fields[key].issubset(set(declarations)):
            fail(f"line {line}: section 6(5) must map the exact language domain and distinct operative duties")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 1 clause set")
    print("Validated all 24 Chapter 1 clauses: 24 modelled, zero partial; historical-source-only.")


if __name__ == "__main__":
    main()
