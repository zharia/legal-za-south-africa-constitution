#!/usr/bin/env python3
"""Validate the 22-record Chapter 3 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER3_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "03.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Government.lean"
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
    raise SystemExit(f"Chapter 3 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in (40, 41)
    ]
    if len(indexed) != 22 or len(audit) != 22:
        fail(f"expected 22 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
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
            fail(f"line {line}: source range outside en/03.md")
        if row["source_file"] != "en/03.md":
            fail(f"line {line}: unexpected source file")
        if row["coverage_class"] != "MODELLED":
            fail(f"line {line}: Chapter 3 source-bounded clause semantics must be MODELLED")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        required = set()
        if row["section"] == "40" and row["clause_path"] == "1":
            required = {
                "Section40SphereRelationshipFramework",
                "section40_every_sphere_is_distinctive",
                "section40_every_sphere_has_interdependent_counterpart",
                "section40_every_sphere_has_interrelated_counterpart",
                "government_sphere_catalogue_is_duplicate_free",
            }
        if row["section"] == "40" and row["clause_path"] == "2":
            required = {
                "Section40UniversalSphereCompliance",
                "Section40UniversalSphereCompliance.atSphere",
                "section40_every_sphere_observes_chapter_principles",
                "section40_every_sphere_acts_within_chapter_parameters",
                "section40_universal_model_instantiates_compliant_sphere",
            }
        if not required.issubset(set(declarations)):
            fail(f"line {line}: section 40 must preserve universal sphere relationships and both subsection (2) duties")
        if row["section"] == "41" and row["clause_path"] == "2":
            required = {
                "section41_2_requires_an_act_of_parliament",
                "section41_2_requires_structures_and_institutions",
                "section41_2_requires_dispute_settlement_mechanisms",
                "section41_2_act_of_parliament_cannot_be_omitted",
                "section41_2_structures_cannot_be_omitted",
                "section41_2_dispute_settlement_cannot_be_omitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(2) must require an Act of Parliament and both independent legislative subjects")
        if row["section"] == "41" and row["clause_path"] == "2.1":
            required = {"section41_2_requires_structures_and_institutions", "section41_2_structures_cannot_be_omitted"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(2)(a) must require structures and institutions")
        if row["section"] == "41" and row["clause_path"] == "2.2":
            required = {"section41_2_requires_dispute_settlement_mechanisms", "section41_2_dispute_settlement_cannot_be_omitted"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(2)(b) must require dispute-settlement mechanisms")
        if row["section"] == "41" and row["clause_path"] == "3":
            required = {
                "section41_3_settlement_effort_cannot_be_omitted",
                "section41_3_remedy_exhaustion_cannot_be_omitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(3) must independently enforce settlement effort and remedy exhaustion")
        if row["section"] == "41" and row["clause_path"] == "4":
            required = {
                "section41_4_remittal_returns_to_organs_involved",
                "section41_4_wrong_recipient_countermodel",
                "section41_4_wrong_recipient_is_not_authorised",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(4) remittal must return the dispute to the organs of state involved")
        if row["section"] == "41":
            required = set()
            if row["clause_path"] == "1":
                required |= {
                    "CooperativeGovernmentActor",
                    "Section41UniversalCooperativeDuties",
                    "section41_every_sphere_and_organ_observes_each_principal_duty",
                    "section41_every_sphere_and_organ_uses_each_cooperation_mechanism",
                }
            if row["clause_path"] in {"1.1", "1.2", "1.3", "1.4", "1.5", "1.6", "1.7"}:
                required |= {
                    "CooperativeGovernmentActor",
                    "Section41UniversalCooperativeDuties",
                    "section41_every_sphere_and_organ_observes_each_principal_duty",
                }
            if row["clause_path"] == "1.8" or row["clause_path"].startswith("1.8."):
                required |= {
                    "CooperativeGovernmentActor",
                    "Section41UniversalCooperativeDuties",
                    "section41_every_sphere_and_organ_uses_each_cooperation_mechanism",
                }
            if row["clause_path"] == "1.8.3" or row["clause_path"].startswith("1.8.3."):
                required |= {"CooperationInformationAction", "section41_every_information_action_is_listed"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 41(1) must apply each duty/mechanism to every sphere and organ of state")
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 3 clause set")
    print("Validated all 22 Chapter 3 clauses: 22 MODELLED; historical-source-only.")


if __name__ == "__main__":
    main()
