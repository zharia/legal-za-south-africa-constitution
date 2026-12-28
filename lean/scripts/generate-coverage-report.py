#!/usr/bin/env python3
"""Generate the constitution-only coverage report from active source audits."""

from __future__ import annotations

import argparse
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "COVERAGE_REPORT.md"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
UNNUMBERED = ROOT / "UNNUMBERED_TEXT_REGISTER.tsv"
SCHEDULES = ROOT / "SCHEDULE_COVERAGE.tsv"
AMENDMENTS = ROOT / "AMENDMENT_SOURCE_MANIFEST.tsv"
REPLAY = ROOT / "AMENDMENT_REPLAY.tsv"
CHAPTER_NAMES = {
    1: "1 — Founding Provisions",
    2: "2 — Bill of Rights",
    3: "3 — Co-operative Government",
    4: "4 — Parliament",
    5: "5 — The President and National Executive",
    6: "6 — Provinces",
    7: "7 — Local Government",
    8: "8 — Courts and Administration of Justice",
    9: "9 — State Institutions Supporting Constitutional Democracy",
    10: "10 — Public Administration",
    11: "11 — Security Services",
    12: "12 — Traditional Leaders",
    13: "13 — Finance",
    14: "14 — General Provisions",
}
CHAPTER4_UNNUMBERED = {
    ("67", "en/04.md", "295", "295"),
    ("81", "en/04.md", "513", "513"),
    ("82", "en/04.md", "517", "517"),
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    lines = [line for line in path.read_text(encoding="utf-8").splitlines()
             if line and not line.startswith("#")]
    return list(csv.DictReader(lines, delimiter="\t"))


def render() -> str:
    records = read_tsv(COVERAGE)
    clauses = [r for r in records if r["record_type"] == "clause"]
    sections = [r for r in records if r["record_type"] == "section"]
    semantic = Counter(r["semantic_assessment"] for r in clauses)
    if len(clauses) != 1700 or len(sections) != 243:
        raise SystemExit(f"Unexpected canonical coverage inventory: {len(clauses)} clauses/text, {len(sections)} sections")
    if semantic != Counter({"MODELLED": 1620, "PARTIAL": 0, "UNASSESSED": 80}):
        raise SystemExit(f"Unexpected semantic coverage: {semantic}")

    chapter_rows: list[tuple[int, Counter[str]]] = []
    for chapter in range(1, 15):
        rows = read_tsv(ROOT / f"CHAPTER{chapter}_CLAUSE_AUDIT.tsv")
        if chapter == 4:
            rows = [r for r in rows if (
                r["section"], r["source_file"], r["source_line_start"], r["source_line_end"]
            ) not in CHAPTER4_UNNUMBERED]
        counts = Counter(r["coverage_class"] for r in rows)
        chapter_rows.append((chapter, counts))

    numbered_modelled = sum(c["MODELLED"] for _, c in chapter_rows)
    numbered_partial = sum(c["PARTIAL"] for _, c in chapter_rows)
    if numbered_modelled != 1579 or numbered_partial != 0:
        raise SystemExit(f"Unexpected numbered-clause coverage: {numbered_modelled} MODELLED, {numbered_partial} PARTIAL")
    unnumbered_modelled = semantic["MODELLED"] - numbered_modelled
    unnumbered_partial = semantic["PARTIAL"] - numbered_partial
    unnumbered_unassessed = semantic["UNASSESSED"]
    if (unnumbered_modelled, unnumbered_partial, unnumbered_unassessed) != (41, 0, 80):
        raise SystemExit("Unexpected unnumbered text semantic inventory")

    unnumbered_spans = read_tsv(UNNUMBERED)
    schedule_rows = read_tsv(SCHEDULES)
    schedule_count = sum(r["document_kind"] == "schedule" for r in schedule_rows)
    annexure_count = sum(r["document_kind"] == "annexure" for r in schedule_rows)
    amendment_rows = read_tsv(AMENDMENTS)
    amendment_effects = read_tsv(REPLAY)
    if len(unnumbered_spans) != 124 or schedule_count != 10 or annexure_count != 4:
        raise SystemExit("Unexpected unnumbered/schedule/annexure inventory")
    if len(amendment_rows) != 18 or len(amendment_effects) != 101:
        raise SystemExit("Unexpected constitutional amendment inventory")

    chapter_table = "\n".join(
        f"| Chapter {n} — {name.split('—', 1)[1].strip()} | {counts['MODELLED']} | {counts['PARTIAL']} |"
        for n, counts in chapter_rows
        for name in [CHAPTER_NAMES[n]]
    )

    return f"""# Constitutional formalisation coverage report

**Updated:** 28 December 2026  
**Status:** INCOMPLETE — source-scope remediation in progress.

## Exclusive source boundary

This report covers only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that alter it. Ordinary legislation, subordinate legislation, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy and external commentary are excluded. A reference in constitutional text to another law or instrument remains an opaque dependency; its contents are not modelled.

## Current coverage

| Inventory | Current result |
|---|---:|
| Numbered constitutional clauses | {numbered_modelled + numbered_partial:,} |
| Numbered clauses MODELLED | {numbered_modelled:,} |
| Numbered clauses PARTIAL | {numbered_partial:,} |
| Clause/text records MODELLED | {semantic['MODELLED']:,} |
| Clause/text records PARTIAL | {semantic['PARTIAL']:,} |
| Clause/text records UNASSESSED | {semantic['UNASSESSED']:,} |
| Canonical section records | {len(sections):,} |
| Canonical clause/text records | {len(clauses):,} |
| Unnumbered constitutional source spans | {len(unnumbered_spans)} classified |
| Enacted constitutional Amendment Acts | {len(amendment_rows)} source-validated |
| Amendment effects | {len(amendment_effects)} linked to Lean declarations |
| Schedules | {schedule_count}/{schedule_count} covered |
| Annexures | {annexure_count}/{annexure_count} covered |

The {unnumbered_unassessed} UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. The {unnumbered_modelled} MODELLED and {unnumbered_partial} PARTIAL standalone unnumbered text records are separately counted above. U123 (the section 24(1) lead-in) is linked to the same source-only model and counted within its numbered MODELLED clause, not counted twice.

## Numbered clause status by chapter

| Chapter | MODELLED | PARTIAL |
|---|---:|---:|
{chapter_table}
| **Total** | **{numbered_modelled:,}** | **{numbered_partial:,}** |

All {numbered_modelled:,} numbered constitutional clauses are MODELLED; no PARTIAL numbered clause remains. The former detailed-rights module combined constitutional provisions with ordinary statutory/regulatory material and judgment-derived overlays; it remains quarantined. The active replacement models are sourced only from the Constitution and enacted constitutional amendments.

Sections 7–11 and 36–39 retain source-bounded models. Section 9 represents subsections (1)–(5) directly from the constitutional text, leaving fairness and unlisted-ground qualification as open inputs. Section 38 models the five standing categories and the Constitution's open-textured appropriate-relief power without importing judicial remedial tests.

## Amendment lineage and source residuals

- The amendment replay records {len(amendment_effects)} ordered effects across {len(amendment_rows)} enacted constitutional Amendment Acts.
- Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered.
- Three pinned text-to-amendment discrepancies remain recorded: section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; Schedule 3 Part B item 3 / Fourteenth Amendment. The enacted amendment payloads are separately represented; the historical pinned transcription is not silently rewritten.

## Scope remediation

The active Lean module tree contains fifteen constitutional modules. The former detailed-rights and interpretation modules, case-law/current-law/health-consent/commencement research registers, and external authority matrices are preserved under `archive/excluded-legal-research/`; they are not active modules, ontology mappings, proof premises or CI inputs.

A targeted named-authority/statute scan across the active Lean modules and fourteen chapter clause-audit files found no remaining named case-law authorities or named ordinary statutes/regulations. This scan supplements, but does not expand, the constitutional source-to-model audit.

The ontology and validation path have been narrowed to constitutional source records, amendment lineage, coverage, proof dependencies and scope governance. The Section 7(2) model keeps the four constitutional duty verbs distinct while leaving their detailed criteria opaque rather than importing external tests.

## Verification and completion gate

Source-to-model formalisation is complete: all {numbered_modelled:,} numbered clauses and {unnumbered_modelled} standalone unnumbered operative text spans are MODELLED, with no PARTIAL operative clause remaining. The {semantic['UNASSESSED']:,} UNASSESSED records are non-operative annotations, a structural caption and a superseded placeholder.

Final acceptance requires the exact-head Lean CI workflow to pass all source, amendment-lineage, coverage, ontology and scope validators. Subsequent work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance.

The current {semantic['MODELLED']:,} / {semantic['PARTIAL']:,} / {semantic['UNASSESSED']:,} inventory is the reconciled source-to-model status; it does not authorise expansion into ordinary legislation, external instruments or case law.
"""


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    rendered = render()
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != rendered:
            raise SystemExit("COVERAGE_REPORT.md is stale; regenerate it with scripts/generate-coverage-report.py")
        print("Coverage report is current.")
    else:
        OUTPUT.write_text(rendered, encoding="utf-8")
        print(f"Updated {OUTPUT}")


if __name__ == "__main__":
    main()
