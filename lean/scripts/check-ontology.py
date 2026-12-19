#!/usr/bin/env python3
"""Validate the canonical constitutional ontology and its repository mappings."""

from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ONTOLOGY = ROOT / "ontology" / "CORE_ONTOLOGY.md"
TERMS = ROOT / "ontology" / "TERMS.tsv"
MAPPINGS = ROOT / "ontology" / "MAPPING_REGISTER.tsv"
TERM_COLUMNS = [
    "id", "preferred_label", "category", "definition",
    "canonical_relationships", "lean_mapping", "status",
]
MAPPING_COLUMNS = [
    "record_id", "artifact_path", "artifact_kind", "ontology_ids",
    "mapping_status", "mapping_basis", "notes",
]
ALLOWED_MAPPING_STATUSES = {
    "REGISTER_MAPPED", "DECLARATION_LINKED", "MODULE_SCOPE_PARTIAL",
}


def fail(message: str) -> None:
    print(f"Ontology validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)


def read_tsv(path: Path, columns: list[str]) -> list[dict[str, str]]:
    if not path.is_file():
        fail(f"missing file: {path.relative_to(ROOT)}")
    with path.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames != columns:
            fail(f"{path.relative_to(ROOT)} has an unexpected TSV header")
        rows = list(reader)
    for line, row in enumerate(rows, start=2):
        if None in row or any(not value.strip() for value in row.values()):
            fail(f"{path.relative_to(ROOT)} line {line} has missing or extra fields")
    return rows


def table_ids(section: str) -> list[str]:
    return re.findall(r"^\| `(ZA-CONST:[A-Za-z]+)` \|", section, re.MULTILINE)


def main() -> None:
    text = ONTOLOGY.read_text(encoding="utf-8")
    if "## 3. Core entity classes" not in text or "## 5. Canonical relationships" not in text:
        fail("canonical ontology is missing its entity or relationship sections")
    entity_section = text.split("## 3. Core entity classes", 1)[1].split("## 4.", 1)[0]
    relationship_section = text.split("## 5. Canonical relationships", 1)[1].split("## 6.", 1)[0]
    entity_ids = table_ids(entity_section)
    relationship_ids = table_ids(relationship_section)
    if len(entity_ids) != len(set(entity_ids)):
        fail("duplicate entity identifiers in canonical ontology")
    if len(relationship_ids) != len(set(relationship_ids)):
        fail("duplicate relationship identifiers in canonical ontology")

    terms = read_tsv(TERMS, TERM_COLUMNS)
    term_ids = [row["id"] for row in terms]
    if len(term_ids) != len(set(term_ids)):
        fail("duplicate term identifiers in TERMS.tsv")
    if set(term_ids) != set(entity_ids):
        fail(
            "TERMS.tsv identifiers do not exactly match ontology entity classes; "
            f"missing={sorted(set(entity_ids) - set(term_ids))}, "
            f"extra={sorted(set(term_ids) - set(entity_ids))}"
        )
    relationship_names = {identifier.split(":", 1)[1] for identifier in relationship_ids}
    for row in terms:
        if not row["id"].startswith("ZA-CONST:") or row["status"] != "ACTIVE":
            fail(f"invalid namespace or status for {row['id']}")
        for relationship in row["canonical_relationships"].split(";"):
            if relationship not in relationship_names:
                fail(f"{row['id']} references undefined relationship {relationship}")

    mappings = read_tsv(MAPPINGS, MAPPING_COLUMNS)
    mapping_ids = [row["record_id"] for row in mappings]
    if len(mapping_ids) != len(set(mapping_ids)):
        fail("duplicate mapping record identifiers")
    mapped_paths = {row["artifact_path"] for row in mappings}
    required_paths = {"lean/SouthAfricaConstitution.lean"}
    required_paths.update(
        str(path.relative_to(ROOT))
        for path in (ROOT / "lean" / "SouthAfricaConstitution").rglob("*.lean")
    )
    required_paths.update(
        str(path.relative_to(ROOT))
        for path in (ROOT / "lean").glob("CHAPTER*_CLAUSE_AUDIT.tsv")
    )
    required_paths.update({
        "lean/CHAPTER14_REVIEW_LOG.tsv",
        "lean/SOURCE_MANIFEST.tsv",
        "lean/PROVISION_COVERAGE.tsv",
        "lean/CLAUSE_COVERAGE.tsv",
        "lean/UNNUMBERED_TEXT_REGISTER.tsv",
        "lean/AMENDMENT_REGISTER.md",
        "lean/AMENDMENT_COMMENCEMENT_AUDIT.md",
        "lean/CASE_LAW_REGISTER.tsv",
        "lean/INTERPRETATION_REGISTER.md",
        "lean/SECTION7_DUTY_MATRIX.tsv",
        "lean/SECTION7_DUTY_FRAMEWORK.tsv",
        "lean/THEOREM_DEPENDENCIES.md",
        "lean/FORMALIZATION_STATUS.md",
        "lean/PROGRESS.md",
        "lean/CURRENT_LAW_SOURCE_AUDIT.md",
        "lean/PROVISION_VARIANTS.tsv",
        "lean/SCHEDULE_1A_MAP_REGISTER.tsv",
        "lean/SCHEDULE6_HISTORICAL_SOURCE.md",
        "lean/PROVISION_COVERAGE.md",
        "lean/COVERAGE_REPORT.md",
        "lean/BUILD_AND_TRUST.md",
        "lean/SOURCE_BASELINE.md",
        "lean/SECTION7_METHOD.md",
        "lean/README.md",
        "README.md",
        "REPOSITORY_INVENTORY.md",
        "lean/STATUS_VOCABULARY.md",
        "lean/SCHEDULE_COVERAGE.tsv",
        "lean/SCHEDULE1_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE2_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE3_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE45_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE6_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE1A_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE6AB_CLAUSE_AUDIT.tsv",
        "lean/SCHEDULE7_CLAUSE_AUDIT.tsv",
    })
    missing_paths = sorted(required_paths - mapped_paths)
    if missing_paths:
        fail(f"required Lean modules or canonical registers lack ontology mappings: {missing_paths}")
    known_ids = set(term_ids)
    for row in mappings:
        path = (ROOT / row["artifact_path"]).resolve()
        if ROOT not in path.parents or not path.is_file():
            fail(f"{row['record_id']} points to a missing or out-of-repository artifact: {row['artifact_path']}")
        ids = row["ontology_ids"].split(";")
        if not ids or any(identifier not in known_ids for identifier in ids):
            fail(f"{row['record_id']} references an unknown ontology identifier")
        if row["mapping_status"] not in ALLOWED_MAPPING_STATUSES:
            fail(f"{row['record_id']} has an unknown mapping status")
        if row["mapping_status"] == "DECLARATION_LINKED":
            source = path.read_text(encoding="utf-8")
            missing = [identifier for identifier in ids if identifier not in source]
            if missing:
                fail(f"{row['record_id']} claims declaration links absent from source: {missing}")

    lean_ids: set[str] = set()
    for source in (ROOT / "lean").rglob("*.lean"):
        lean_ids.update(re.findall(r"ZA-CONST:[A-Za-z]+", source.read_text(encoding="utf-8")))
    unknown_lean_ids = lean_ids - known_ids
    if unknown_lean_ids:
        fail(f"Lean sources reference unknown ontology identifiers: {sorted(unknown_lean_ids)}")

    print(
        f"Validated {len(entity_ids)} ontology concepts, {len(relationship_ids)} relationships, "
        f"{len(terms)} term-index rows, {len(mappings)} artifact mappings and "
        f"{len(lean_ids)} Lean ontology references."
    )
    print(
        "Mapping status: "
        + ", ".join(
            f"{status}={sum(row['mapping_status'] == status for row in mappings)}"
            for status in sorted(ALLOWED_MAPPING_STATUSES)
        )
    )


if __name__ == "__main__":
    main()
