#!/usr/bin/env python3
"""Validate the source-line clause register without treating it as semantic coverage."""

from __future__ import annotations

import csv
import sys
from pathlib import Path

ROOT = Path("..")
REGISTER = Path("CLAUSE_COVERAGE.tsv")
INDEX = Path("PROVISION_COVERAGE.tsv")
UNNUMBERED_REGISTER = Path("UNNUMBERED_TEXT_REGISTER.tsv")
CHAPTER1_AUDIT = Path("CHAPTER1_CLAUSE_AUDIT.tsv")
CHAPTER2_AUDIT = Path("CHAPTER2_CLAUSE_AUDIT.tsv")
CHAPTER3_AUDIT = Path("CHAPTER3_CLAUSE_AUDIT.tsv")
CHAPTER4_AUDIT = Path("CHAPTER4_CLAUSE_AUDIT.tsv")
CHAPTER5_AUDIT = Path("CHAPTER5_CLAUSE_AUDIT.tsv")
CHAPTER6_AUDIT = Path("CHAPTER6_CLAUSE_AUDIT.tsv")
CHAPTER7_AUDIT = Path("CHAPTER7_CLAUSE_AUDIT.tsv")
CHAPTER8_AUDIT = Path("CHAPTER8_CLAUSE_AUDIT.tsv")
CHAPTER9_AUDIT = Path("CHAPTER9_CLAUSE_AUDIT.tsv")
CHAPTER10_AUDIT = Path("CHAPTER10_CLAUSE_AUDIT.tsv")
CHAPTER11_AUDIT = Path("CHAPTER11_CLAUSE_AUDIT.tsv")
CHAPTER13_AUDIT = Path("CHAPTER13_CLAUSE_AUDIT.tsv")
CHAPTER12_AUDIT = Path("CHAPTER12_CLAUSE_AUDIT.tsv")
CHAPTER14_AUDIT = Path("CHAPTER14_CLAUSE_AUDIT.tsv")
REQUIRED_COLUMNS = {
    "record_type", "section", "clause_path", "source_file", "line_start",
    "line_end", "lean_module", "source_mapping_status",
    "semantic_assessment", "legal_currency_status", "notes", "provision_ref",
}


def unnumbered_semantic_assessment(row: dict[str, str]) -> str:
    if row["review_status"] != "MODEL_SCOPE_RECONCILED":
        return "UNASSESSED"
    if row["reconciliation_status"] in {
        "MODEL_SCOPE_RECONCILED", "NEW_MODEL_ADDED", "NEW_MODEL_REFINEMENT",
    }:
        return "MODELLED"
    if row["reconciliation_status"] == "MODEL_LINKED_REVIEW_REMAINS":
        return "PARTIAL"
    return "UNASSESSED"


def fail(message: str) -> None:
    print(f"Clause coverage validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    if not REGISTER.is_file() or not INDEX.is_file():
        fail("missing CLAUSE_COVERAGE.tsv or PROVISION_COVERAGE.tsv")

    with REGISTER.open(encoding="utf-8", newline="") as handle:
        lines = [line for line in handle if not line.startswith("#")]
    if not lines:
        fail("register contains no tabular data")
    reader = csv.DictReader(lines, delimiter="\t")
    if not REQUIRED_COLUMNS.issubset(reader.fieldnames or []):
        fail("register columns do not match the required schema")
    rows = list(reader)

    with INDEX.open(encoding="utf-8", newline="") as handle:
        index_rows = list(csv.DictReader(handle, delimiter="\t"))

    with UNNUMBERED_REGISTER.open(encoding="utf-8", newline="") as handle:
        unnumbered_rows = list(csv.DictReader(handle, delimiter="\t"))
    unnumbered_by_span = {
        (row["source_file"], row["line_start"], row["line_end"]): row
        for row in unnumbered_rows
    }
    if len(unnumbered_by_span) != 124:
        fail("unnumbered source register must contain 124 unique source spans")
    # Section 67 is a substantive unnumbered paragraph, not a numbered
    # clause. Keep its universal model guard in the unnumbered-source audit
    # rather than inflating the 1,579 numbered-clause audit total.
    section67 = next(
        (row for row in unnumbered_rows if row["record_id"] == "U027"), None
    )
    if section67 is None or (
        section67["section"], section67["source_file"],
        section67["line_start"], section67["line_end"],
        section67["reconciliation_status"],
    ) != ("67", "en/04.md", "295", "295", "MODEL_SCOPE_RECONCILED"):
        fail("section 67 must remain classified as reconciled unnumbered constitutional text")
    section67_module = Path(section67["lean_module"]).read_text(encoding="utf-8")
    for declaration in (
        "Section67UniversalLocalGovernmentParticipation",
        "Section67UniversalLocalGovernmentParticipation.compliant",
        "section67_every_designated_representative_is_part_time_and_non_voting",
        "section67_total_representatives_never_exceed_ten",
    ):
        if declaration not in section67_module:
            fail(f"section 67 unnumbered-text model is missing declaration: {declaration}")
    section161 = next(
        (row for row in unnumbered_rows if row["record_id"] == "U062"), None
    )
    if section161 is None or (
        section161["section"], section161["source_file"],
        section161["line_start"], section161["line_end"],
        section161["reconciliation_status"],
    ) != ("161", "en/07.md", "162", "162", "NEW_MODEL_ADDED"):
        fail("section 161 must remain linked to its reconciled unnumbered constitutional text")
    section161_module = Path(section161["lean_module"]).read_text(encoding="utf-8")
    for declaration in (
        "MunicipalCouncilPrivilegeFramework.authorised",
        "section161_provincial_privileges_require_national_framework",
        "section161_valid_privilege_framework_is_authorised",
        "section161_no_privileges_provided_is_authorised",
        "section161_privileges_without_national_framework_are_unauthorised",
        "section161_privileges_outside_national_framework_are_unauthorised",
    ):
        if declaration not in section161_module:
            fail(f"section 161 unnumbered-text model is missing declaration: {declaration}")
    section164 = next(
        (row for row in unnumbered_rows if row["record_id"] == "U064"), None
    )
    if section164 is None or (
        section164["section"], section164["source_file"],
        section164["line_start"], section164["line_end"],
        section164["reconciliation_status"],
    ) != ("164", "en/07.md", "185", "187", "NEW_MODEL_ADDED"):
        fail("section 164 must remain linked to its reconciled unnumbered constitutional text")
    section164_module = Path(section164["lean_module"]).read_text(encoding="utf-8")
    for declaration in (
        "ResidualLocalGovernmentLegislation.authorisedPrescription",
        "section164_provincial_residual_legislation_requires_framework",
        "section164_national_residual_legislation_is_authorised",
        "section164_provincial_residual_legislation_within_framework_is_authorised",
        "section164_provincial_residual_legislation_outside_framework_is_unauthorised",
        "section164_matter_already_dealt_with_in_constitution_is_unauthorised",
    ):
        if declaration not in section164_module:
            fail(f"section 164 unnumbered-text model is missing declaration: {declaration}")
    expected = {int(row["section"]): row for row in index_rows}
    sections = [row for row in rows if row["record_type"] == "section"]
    clauses = [row for row in rows if row["record_type"] == "clause"]

    if len(sections) != 243 or {int(row["section"]) for row in sections} != set(range(1, 244)):
        fail("register must contain exactly one section record for each section 1–243")
    if len(clauses) != 1700:
        fail(f"register must contain exactly 1,700 clause/text records; found {len(clauses)}")
    if len(sections) + len(clauses) != len(rows):
        fail("unknown record_type encountered")

    # Regression guard for the duplicate "26" source heading in Chapter 2:
    # section 26 is Housing; the later "26. Limitation of rights" is section 36.
    section_rows = {int(row["section"]): row for row in sections}
    housing = section_rows[26]
    limitation = section_rows[36]
    if (
        housing["line_start"], housing["line_end"], housing["notes"].split("; ", 1)[-1]
    ) != ("169", "174", "Housing"):
        fail("section 26 no longer maps to its actual Housing source heading")
    if (
        limitation["line_start"], limitation["line_end"],
        limitation["source_mapping_status"],
    ) != ("292", "301", "SOURCE_HEADING_MISNUMBERED"):
        fail("section 36 no longer maps to the misnumbered limitation source heading")
    if sum(int(row["section"]) == 26 for row in clauses) != 3:
        fail("section 26 Housing clauses are incomplete")
    if sum(int(row["section"]) == 36 for row in clauses) != 7:
        fail("section 36 limitation clauses are incomplete")

    if any(row["source_mapping_status"] == "SOURCE_HEADING_MISSING_OR_DEFECTIVE" for row in sections):
        fail("all constitutional section headings must be located or explicitly title-mapped")

    # Source headings 95, 146 and 226 omit punctuation/section numbers. Their
    # unique titles are resolved to the canonical provision while the defect
    # remains explicit in the source-mapping status.
    for number, start, end, note_fragment, expected_clauses in (
        (95, "123", "126", "omits the period after section number", 1),
        (146, "450", "474", "omits section number", 22),
        (226, "166", "182", "omits section number", 8),
    ):
        row = section_rows[number]
        if (
            row["line_start"], row["line_end"], row["source_mapping_status"]
        ) != (start, end, "SOURCE_HEADING_MISNUMBERED") or note_fragment not in row["notes"]:
            fail(f"section {number} heading title-mapping regression")
        if sum(
            int(clause["section"]) == number and clause["clause_path"] != "text"
            for clause in clauses
        ) != expected_clauses:
            fail(f"section {number} clause boundary regression")

    # A clause source span must be indexed exactly once. Repeated inferred
    # clause_path values can be legitimate where Markdown numbering restarts;
    # source file/line spans are the stable uniqueness key.
    source_spans = set()
    for row in clauses:
        key = (row["section"], row["source_file"], row["line_start"], row["line_end"])
        if key in source_spans:
            fail(f"duplicate clause source span: {key}")
        source_spans.add(key)

    defective_headings = 0
    for row in sections:
        number = int(row["section"])
        source = expected.get(number)
        if source is None:
            fail(f"section {number} is absent from PROVISION_COVERAGE.tsv")
        if row["source_file"] != source["source"] or row["lean_module"] != source["lean_module"]:
            fail(f"section {number} source/module mapping differs from PROVISION_COVERAGE.tsv")
        if row["provision_ref"] != str(number):
            fail(f"section {number} has an unexpected suffix-bearing provision reference")
        if row["semantic_assessment"] != "UNASSESSED":
            fail(f"section {number} was incorrectly marked semantically assessed")
        if row["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"section {number} overstates legal currency")
        if row["source_mapping_status"] == "SOURCE_HEADING_MISSING_OR_DEFECTIVE":
            defective_headings += 1
            if row["line_start"] or row["line_end"]:
                fail(f"section {number} has invalid source line numbers")
        elif row["source_mapping_status"] == "SOURCE_HEADING_MISNUMBERED":
            defective_headings += 1
            validate_lines(row, number)
            if not ((number == 36 and "source heading is numbered 26" in row["notes"]) or (number == 52 and "source heading is numbered 53" in row["notes"]) or (number == 192 and "source heading is numbered 193" in row["notes"]) or (number == 226 and "source heading omits section number" in row["notes"]) or (number == 146 and "source heading omits section number" in row["notes"]) or (number == 95 and "source heading omits the period after section number" in row["notes"])):
                fail(f"unexpected misnumbered heading mapping for section {number}")
        elif row["source_mapping_status"] == "HEADING_LOCATED_UNASSESSED":
            validate_lines(row, number)
        else:
            fail(f"unknown section source-mapping status for section {number}")

    audit_rows = []
    for audit_path in (CHAPTER1_AUDIT, CHAPTER2_AUDIT, CHAPTER3_AUDIT, CHAPTER4_AUDIT, CHAPTER5_AUDIT, CHAPTER6_AUDIT, CHAPTER7_AUDIT, CHAPTER8_AUDIT, CHAPTER9_AUDIT, CHAPTER10_AUDIT, CHAPTER11_AUDIT, CHAPTER12_AUDIT, CHAPTER13_AUDIT, CHAPTER14_AUDIT):
        with audit_path.open(encoding="utf-8", newline="") as handle:
            audit_rows.extend(csv.DictReader(handle, delimiter="\t"))
    # Sections 67, 81 and 82 contain deliberately audited unnumbered
    # operative text. They remain in the Chapter 4 audit, but are not among
    # the 1,579 numbered clause spans. Their detailed source-to-model records
    # are separately maintained in UNNUMBERED_TEXT_REGISTER.
    unnumbered_audit_spans = {
        ("67", "en/04.md", "295", "295"),
        ("81", "en/04.md", "513", "513"),
        ("82", "en/04.md", "517", "517"),
    }
    unnumbered_audit_rows = [
        row for row in audit_rows
        if (row["section"], row["source_file"], row["source_line_start"], row["source_line_end"])
        in unnumbered_audit_spans
    ]
    numbered_audit_rows = [row for row in audit_rows if row not in unnumbered_audit_rows]
    audit_by_span = {
        (row.get("provision_ref", row["section"]), row["source_file"], row["source_line_start"], row["source_line_end"]): row
        for row in numbered_audit_rows
    }
    observed_unnumbered_spans = {
        (row["section"], row["source_file"], row["source_line_start"], row["source_line_end"])
        for row in unnumbered_audit_rows
    }
    if observed_unnumbered_spans != unnumbered_audit_spans or len(unnumbered_audit_rows) != 3:
        fail("sections 67, 81 and 82 unnumbered operative text must each remain separately audited exactly once")
    if len(numbered_audit_rows) != 1579 or len(audit_by_span) != 1579:
        fail(
            "Chapter 1–14 numbered audit count mismatch: "
            f"all_rows={len(audit_rows)}, section67_unnumbered={len(unnumbered_section67)}, "
            f"numbered_rows={len(numbered_audit_rows)}, unique_numbered_spans={len(audit_by_span)}"
        )

    matched_audit: set[tuple[str, str, str, str]] = set()
    matched_unnumbered: set[tuple[str, str, str]] = set()
    for row in clauses:
        number = int(row["section"])
        if number not in expected:
            fail(f"clause references unknown section {number}")
        key = (row["provision_ref"], row["source_file"], row["line_start"], row["line_end"])
        audit = audit_by_span.get(key)
        expected_currency = audit["legal_currency_status"] if audit else "NOT_A_CURRENT_LAW_AUDIT"
        clause_path = row["clause_path"]
        unnumbered_key = (row["source_file"], row["line_start"], row["line_end"])
        unnumbered = unnumbered_by_span.get(unnumbered_key) if clause_path == "text" else None
        expected_status = (
            audit["coverage_class"] if audit
            else unnumbered_semantic_assessment(unnumbered) if clause_path == "text" and unnumbered
            else "UNASSESSED"
        )
        if not audit and clause_path == "text":
            if unnumbered is None:
                fail(f"unnumbered source span lacks classification: {unnumbered_key}")
            matched_unnumbered.add(unnumbered_key)
        expected_mapping = (
            "SOURCE_SPAN_REVIEWED" if audit
            else unnumbered["review_status"] if clause_path == "text" and unnumbered
            else "NUMBERED_CLAUSE_UNASSESSED"
        )
        expected_provision_ref = audit.get("provision_ref", str(number)) if audit else str(number)
        if row["provision_ref"] != expected_provision_ref:
            fail(f"section {number} clause {clause_path} has provision_ref {row['provision_ref']}; expected {expected_provision_ref}")
        mapping_status = row["source_mapping_status"]
        if mapping_status != expected_mapping:
            fail(f"section {number} clause {clause_path} has source-mapping status {mapping_status}; expected {expected_mapping}")
        if row["semantic_assessment"] != expected_status:
            fail(f"section {number} clause {row['clause_path']} has assessment {row['semantic_assessment']}; expected {expected_status}")
        if row["legal_currency_status"] != expected_currency:
            fail(f"section {number} clause {row['clause_path']} has incorrect legal-currency status")
        if audit:
            matched_audit.add(key)
            if unnumbered_key in unnumbered_by_span:
                matched_unnumbered.add(unnumbered_key)
        validate_lines(row, number)

    if matched_audit != set(audit_by_span):
        fail("Chapter clause audits do not match the generated source register")
    if matched_unnumbered != set(unnumbered_by_span):
        fail("Unnumbered-source classifications do not match the generated clause register")

    semantic_counts = {
        status: sum(row["semantic_assessment"] == status for row in clauses)
        for status in ("MODELLED", "PARTIAL", "UNASSESSED")
    }
    expected_semantic_counts = {"MODELLED": 1270, "PARTIAL": 350, "UNASSESSED": 80}
    if semantic_counts != expected_semantic_counts:
        fail(f"clause semantic totals differ from the audited baseline: {semantic_counts}")

    if defective_headings != 6:
        fail(f"expected six explicitly recorded missing/defective headings, found {defective_headings}")

    print(
        f"Validated {len(sections)} section records and {len(clauses)} clause/text records; "
        f"{defective_headings} source-heading defects remain explicit. "
        f"Semantic totals: {semantic_counts['MODELLED']} modelled, {semantic_counts['PARTIAL']} partial, {semantic_counts['UNASSESSED']} unassessed. "
        "These are source-bounded formalisation classifications, not legal-currency findings."
    )


def validate_lines(row: dict[str, str], section: int) -> None:
    source = ROOT / row["source_file"]
    if not source.is_file():
        fail(f"section {section} source file not found: {row['source_file']}")
    try:
        start, end = int(row["line_start"]), int(row["line_end"])
    except ValueError:
        fail(f"section {section} has missing/non-numeric source line numbers")
    line_count = len(source.read_text(encoding="utf-8").splitlines())
    if start < 1 or end < start or end > line_count:
        fail(
            f"section {section} has out-of-range source lines "
            f"{start}–{end} in {row['source_file']} ({line_count} lines)"
        )


if __name__ == "__main__":
    main()
