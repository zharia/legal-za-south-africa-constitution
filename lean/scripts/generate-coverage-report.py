#!/usr/bin/env python3
"""Generate a candid summary of clause-index and review status."""

from __future__ import annotations

import argparse
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
REVIEWS = ROOT / "CLAUSE_REVIEW_LOG.tsv"
CHAPTER14_REVIEWS = ROOT / "CHAPTER14_REVIEW_LOG.tsv"
CHAPTER14_AUDIT = ROOT / "CHAPTER14_CLAUSE_AUDIT.tsv"
OUTPUT = ROOT / "COVERAGE_REPORT.md"


def read_tsv(path: Path) -> list[dict[str, str]]:
    lines = [line for line in path.read_text(encoding="utf-8").splitlines()
             if line and not line.startswith("#")]
    return list(csv.DictReader(lines, delimiter="\t"))


# CI compares this generated artifact byte-for-byte with the checked-in report.
def render() -> str:
    rows = read_tsv(COVERAGE)
    sections = [r for r in rows if r["record_type"] == "section"]
    clauses = [r for r in rows if r["record_type"] == "clause"]
    reviews = read_tsv(REVIEWS)
    chapter14_reviews = read_tsv(CHAPTER14_REVIEWS)
    chapter14_audit = read_tsv(CHAPTER14_AUDIT)
    if len(chapter14_audit) != 34:
        raise SystemExit(f"Expected 34 Chapter 14 clause audit rows, found {len(chapter14_audit)}")
    chapter14_classes = Counter(r["coverage_class"] for r in chapter14_audit)
    if chapter14_classes != Counter({"MODELLED": 34, "PARTIAL": 0, "UNMODELLED": 0}):
        raise SystemExit(f"Unexpected Chapter 14 clause audit classification: {chapter14_classes}")
    if {int(r["section"]) for r in chapter14_reviews} != set(range(231, 244)):
        raise SystemExit("Expected targeted Chapter 14 review entries for sections 231–243")
    if any(r["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY" for r in chapter14_reviews):
        raise SystemExit("Chapter 14 review log must remain historical-source-only")
    all_reviews = reviews + chapter14_reviews

    if len(sections) != 243:
        raise SystemExit(f"Expected 243 section records, found {len(sections)}")
    if len(clauses) != 1693:
        raise SystemExit(f"Expected 1,693 clause/text records, found {len(clauses)}")
    if len({r["section"] for r in sections}) != 243:
        raise SystemExit("Section index contains duplicate or missing section numbers")
    if any(r["semantic_assessment"] != "UNASSESSED" for r in sections):
        raise SystemExit("Section heading records must remain UNASSESSED")
    if Counter(r["semantic_assessment"] for r in clauses) != Counter({"MODELLED": 34, "UNASSESSED": 1659}):
        raise SystemExit("Clause assessment counts differ from the Chapter 14 audit baseline")

    by_source = Counter(r["source_file"] for r in clauses)
    reviewed_sections = sorted({r["section"] for r in all_reviews}, key=int)
    mapping = Counter(r["source_mapping_status"] for r in clauses)
    statuses = Counter(r["semantic_assessment"] for r in clauses)

    lines = [
        "# Clause coverage and review status",
        "",
        "Generated from CLAUSE_COVERAGE.tsv, CLAUSE_REVIEW_LOG.tsv, CHAPTER14_REVIEW_LOG.tsv and CHAPTER14_CLAUSE_AUDIT.tsv.",
        "This report distinguishes source indexing from semantic legal review.",
        "",
        "## Indexed source corpus",
        "",
        "| Measure | Count |",
        "|---|---:|",
        f"| Constitutional section headings | {len(sections):,} |",
        f"| Numbered clause and unnumbered text records | {len(clauses):,} |",
        f"| Bill of Rights targeted review entries | {len(reviews):,} |",
        f"| Chapter 14 targeted review entries | {len(chapter14_reviews):,} |",
        f"| Total targeted section-level model review entries | {len(all_reviews):,} |",
        f"| Sections with at least one targeted review entry | {len(reviewed_sections):,} |",
        "",
        "## Clause records by source chapter",
        "",
        "| Source | Clause/text records |",
        "|---|---:|",
    ]
    for source in sorted(by_source):
        lines.append(f"| {source} | {by_source[source]:,} |")

    lines += [
        "",
        "## Semantic assessment status",
        "",
        "| Status | Clause/text records |",
        "|---|---:|",
    ]
    for status, count in sorted(statuses.items()):
        lines.append(f"| {status} | {count:,} |")

    lines += [
        "",
        "## Source mapping status",
        "",
        "| Status | Clause/text records |",
        "|---|---:|",
    ]
    for status, count in sorted(mapping.items()):
        lines.append(f"| {status} | {count:,} |")

    lines += [
        "",
        "## Chapter 14 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter14_classes['MODELLED']} |",
        f"| Partially modelled | {chapter14_classes['PARTIAL']} |",
        f"| Unmodelled | {chapter14_classes['UNMODELLED']} |",
        "",
        "The generated source register incorporates the Chapter 14 clause audit; its 34 MODELLED records remain historical-source-only and do not establish current law.",
        "",
        "## Interpretation",
        "",
        f"- The {len(clauses):,} clause/text records are a navigational index into the pinned English Markdown snapshot.",
        "- Generated clause paths are inferred from Markdown list indentation and have not been editorially validated.",
        "- A Lean module mapping is not proof that the clause's complete legal meaning is formalised.",
        f"- The separate Chapter 14 audit classifies 34 clauses; {len(clauses) - len(chapter14_audit):,} clause/text records elsewhere remain without clause-level audit.",
        f"- The generated source register records 34 Chapter 14 clauses as MODELLED at historical-source level; {len(clauses) - len(chapter14_audit):,} other clause/text records remain UNASSESSED.",
        f"- The {len(all_reviews):,} targeted review-log entries record selected section-level model refinements only; they do not certify exhaustive review of every subsection or paragraph within those sections.",
        f"- The {len(reviews):,} Bill of Rights entries and {len(chapter14_reviews):,} Chapter 14 entries are explicitly HISTORICAL_SOURCE_ONLY; neither establishes current-law currency or factual compliance.",
        "- Current-law verification, amendment/commencement analysis, binding precedent integration and independent legal review remain separate tasks.",
        "",
        "## Targeted section review entries",
        "",
        ", ".join(str(section) for section in reviewed_sections) if reviewed_sections else "None.",
        "",
        "Generated by scripts/generate-coverage-report.py. Do not edit this file by hand.",
        "",
    ]
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    expected = render()
    if args.check:
        if not OUTPUT.exists():
            raise SystemExit("COVERAGE_REPORT.md is missing; run scripts/generate-coverage-report.py")
        actual = OUTPUT.read_text(encoding="utf-8")
        if actual != expected:
            expected_lines = expected.splitlines()
            actual_lines = actual.splitlines()
            first_difference = next(
                (index + 1 for index, pair in enumerate(
                    zip(expected_lines, actual_lines)
                ) if pair[0] != pair[1]),
                min(len(expected_lines), len(actual_lines)) + 1,
            )
            raise SystemExit(
                "COVERAGE_REPORT.md is stale; run scripts/generate-coverage-report.py "
                f"(expected {len(expected)} chars/{len(expected_lines)} lines, "
                f"found {len(actual)} chars/{len(actual_lines)} lines; "
                f"first differing line {first_difference})"
            )
        print("Clause coverage report is reproducible.")
        return
    OUTPUT.write_text(expected, encoding="utf-8")
    print(f"Generated {OUTPUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
