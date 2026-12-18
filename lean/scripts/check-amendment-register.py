#!/usr/bin/env python3
"""Check internal consistency of the pinned amendment/current-law snapshot.

This is not an online freshness check. It prevents contradictory repository
metadata; authoritative external status still requires periodic human review.
"""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def require(path: str, phrases: list[str]) -> None:
    content = (ROOT / path).read_text(encoding="utf-8")
    for phrase in phrases:
        if phrase not in content:
            raise SystemExit(f"{path} is missing required amendment-baseline marker: {phrase}")


def reject(path: str, phrases: list[str]) -> None:
    content = (ROOT / path).read_text(encoding="utf-8")
    for phrase in phrases:
        if phrase in content:
            raise SystemExit(f"{path} still contains obsolete amendment model marker: {phrase}")


def check_instrument_audit_coverage() -> None:
    content = (ROOT / "AMENDMENT_REGISTER.md").read_text(encoding="utf-8")
    table_start = content.index("## Enacted amendment Acts")
    table_end = content.index("## Pending amendment Bills", table_start)
    table = content[table_start:table_end]
    rows = [line for line in table.splitlines() if line.startswith("| ") and line.split("|")[1].strip().isdigit()]
    if len(rows) != 18:
        raise SystemExit(f"AMENDMENT_REGISTER.md must contain 18 enacted amendment rows; found {len(rows)}")
    for number, row in enumerate(rows, start=1):
        if not row.split("|")[1].strip() == str(number):
            raise SystemExit(f"AMENDMENT_REGISTER.md enacted amendment numbering is not contiguous at row {number}")
        if "Provision-level audit complete:" not in row:
            raise SystemExit(f"AMENDMENT_REGISTER.md amendment {number} lacks an explicit provision-level audit status")
    for heading in (
        "Completed instrument audits: First to Fifth Amendments",
        "Completed instrument audits: Sixth to Eleventh Amendments",
        "Completed instrument audits: Twelfth to Seventeenth Amendments",
        "Completed instrument audit: Eighteenth Amendment Act 3 of 2023",
    ):
        if heading not in content:
            raise SystemExit(f"AMENDMENT_REGISTER.md is missing audit detail section: {heading}")
    print("Validated provision-level source-audit coverage for all 18 enacted constitutional amendment instruments.")


def main() -> None:
    check_instrument_audit_coverage()
    require("SOURCE_BASELINE.md", [
        "26 March 2026",
        "South African Sign Language",
        "B37-2026",
        "it is not an enacted amendment",
    ])
    require("AMENDMENT_REGISTER.md", [
        "B13-2026",
        "B37-2026",
        "not an enacted Act",
        "not treated as an operative constitutional amendment",
    ])
    require("SouthAfricaConstitution.lean", [
        "southAfricanSignLanguage",
    ])
    require("SouthAfricaConstitution/GeneralProvisions.lean", [
        "B37-2026",
        "not as an enacted amendment",
    ])
    require("SouthAfricaConstitution/Executive.lean", [
        "Schedule2PresidentOath",
        "administeredByChiefJusticeOrDesignatedJudge",
        "devoteToWellbeingOfRepublicAndAllItsPeople",
        "soHelpMeGodWhenOath",
        "first_amendment_schedule2_item1_covers_acting_president",
        "section90_four_previously_sworn_acting_president_does_not_repeat_oath",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "Schedule6AmnestyDateCorrection",
        "originalDateReference = 19931206",
        "correctedReading = 19940511",
        "first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "MunicipalCouncilContinuity",
        "section159_council_remains_competent_until_successor_declared",
    ])
    require("SouthAfricaConstitution/Judiciary.lean", [
        "section178_seven_deputy_chief_justice_acts_when_required",
        "section178_eight_alternate_requires_same_manner_and_temporary_inability",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "FirstAmendmentCommencement.valid",
        "first_amendment_deemed_effective_before_gazette_publication",
        "first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994",
        "ncopPartyDelegateEntitlement",
        "NCOPResidualDelegateAllocation.valid",
    ])
    require("SouthAfricaConstitution/Finance.lean", [
        "FinancialAndFiscalCommissionComposition.valid",
        "section221_oneA_requires_both_list_compilation_participation_routes",
    ])
    reject("SouthAfricaConstitution/LocalGovernment.lean", [
        "CrossBoundaryMunicipality",
    ])
    print("Validated internal amendment baseline: Eighteenth Amendment commencement and pending B13/B37 treatment are consistent.")


if __name__ == "__main__":
    main()
