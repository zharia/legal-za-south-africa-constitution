#!/usr/bin/env python3
"""Regenerate the clause-level source register from the pinned Markdown corpus."""

from __future__ import annotations

import argparse
import csv
import re
import sys
from pathlib import Path

ROOT = Path("..")
REGISTER = Path("CLAUSE_COVERAGE.tsv")
INDEX = Path("PROVISION_COVERAGE.tsv")
UNNUMBERED_REGISTER = Path("UNNUMBERED_TEXT_REGISTER.tsv")
PROVISION_VARIANTS = Path("PROVISION_VARIANTS.tsv")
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
SOURCE_FILES = [f"en/{number:02d}.md" for number in range(1, 15)]
HEADER = [
    "record_type", "section", "clause_path", "source_file", "line_start",
    "line_end", "lean_module", "source_mapping_status", "semantic_assessment",
    "legal_currency_status", "notes", "provision_ref",
]
COMMENTS = (
    "# Clause-level source register generated from the pinned English Markdown snapshot.\n"
    "# Source baseline commit: e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49\n"
    "# IMPORTANT: Chapter 1–14 numbered-clause outcomes are joined from clause audits and remain HISTORICAL_SOURCE_ONLY. Unnumbered text semantic status is derived only from explicit reconciliation records: reconciled models are MODELLED, linked-but-review-open models are PARTIAL, and metadata/structural records remain UNASSESSED. Module mapping alone is not proof of semantic coverage.\n"
    "# line_start/line_end are 1-based source-file lines. Clause paths are inferred from ordered-list indentation and require editorial validation.\n"
)


def clean(value: str) -> str:
    return re.sub(r"\s+", " ", value.replace("\t", " ").replace("\r", " ").replace("\n", " ")).strip()


def unnumbered_semantic_assessment(row: dict[str, str]) -> str:
    """Map explicit source-to-model reconciliation to semantic coverage."""
    if row["review_status"] != "MODEL_SCOPE_RECONCILED":
        return "UNASSESSED"
    if row["reconciliation_status"] in {
        "MODEL_SCOPE_RECONCILED", "NEW_MODEL_ADDED", "NEW_MODEL_REFINEMENT",
    }:
        return "MODELLED"
    if row["reconciliation_status"] == "MODEL_LINKED_REVIEW_REMAINS":
        return "PARTIAL"
    return "UNASSESSED"


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true", help="fail if the checked-in register is stale")
    args = parser.parse_args()

    with INDEX.open(encoding="utf-8", newline="") as handle:
        provisions = list(csv.DictReader(handle, delimiter="\t"))
    module_by_section = {int(row["section"]): row for row in provisions}
    audit_rows = []
    for audit_path in (CHAPTER1_AUDIT, CHAPTER2_AUDIT, CHAPTER3_AUDIT, CHAPTER4_AUDIT, CHAPTER5_AUDIT, CHAPTER6_AUDIT, CHAPTER7_AUDIT, CHAPTER8_AUDIT, CHAPTER9_AUDIT, CHAPTER10_AUDIT, CHAPTER11_AUDIT, CHAPTER12_AUDIT, CHAPTER13_AUDIT, CHAPTER14_AUDIT):
        with audit_path.open(encoding="utf-8", newline="") as handle:
            audit_rows.extend(csv.DictReader(handle, delimiter="\t"))
    # Sections 67, 81 and 82 contain separately audited unnumbered
    # operative text; keep those records out of the numbered-clause index.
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
        (row.get("provision_ref", row["section"]), row["source_file"], int(row["source_line_start"]), int(row["source_line_end"])): row
        for row in numbered_audit_rows
    }
    observed_unnumbered_spans = {
        (row["section"], row["source_file"], row["source_line_start"], row["source_line_end"])
        for row in unnumbered_audit_rows
    }
    if observed_unnumbered_spans != unnumbered_audit_spans or len(unnumbered_audit_rows) != 3:
        raise SystemExit("sections 67, 81 and 82 unnumbered operative text must each remain separately audited exactly once")
    if len(numbered_audit_rows) != 1579 or len(audit_by_span) != 1579:
        raise SystemExit("Chapter 1–14 numbered audits must contain 1,579 unique numbered-clause source spans")

    with UNNUMBERED_REGISTER.open(encoding="utf-8", newline="") as handle:
        unnumbered_rows = list(csv.DictReader(handle, delimiter="\t"))

    with PROVISION_VARIANTS.open(encoding="utf-8", newline="") as handle:
        variant_rows = list(csv.DictReader(handle, delimiter="\t"))
    variants_by_span = {
        (row["source_file"], int(row["line_start"]), int(row["line_end"])): row
        for row in variant_rows if row["record_type"] == "clause"
    }
    unnumbered_by_span = {
        (row["source_file"], int(row["line_start"]), int(row["line_end"])): row
        for row in unnumbered_rows
    }
    if len(unnumbered_rows) != 124 or len(unnumbered_by_span) != 124:
        raise SystemExit("UNNUMBERED_TEXT_REGISTER.tsv must contain 124 unique source spans")

    source_sections: dict[int, dict[str, object]] = {}
    for source in SOURCE_FILES:
        lines = (ROOT / source).read_text(encoding="utf-8").splitlines()
        headings: list[dict[str, object]] = []
        for index, line in enumerate(lines):
            # The English source omits the number from the "Provincial Revenue
            # Funds" heading. Resolve it by its unique title while preserving
            # the source defect in the generated section mapping status.
            if source == "en/05.md" and line.strip() == "## 95 Oath or affirmation":
                headings.append({
                    "number": 95,
                    "source_number": 95,
                    "title": "Oath or affirmation",
                    "index": index,
                    "number_omitted": True,
                    "source_note": "source heading omits the period after section number; matched by title to canonical section 95",
                })
                continue
            if source == "en/06.md" and line.strip() == "### Conflicts between national and provincial legislation":
                headings.append({
                    "number": 146,
                    "source_number": 146,
                    "title": "Conflicts between national and provincial legislation",
                    "index": index,
                    "number_omitted": True,
                })
                continue
            if source == "en/13.md" and line.strip() == "### Provincial Revenue Funds":
                headings.append({
                    "number": 226,
                    "source_number": 226,
                    "title": "Provincial Revenue Funds",
                    "index": index,
                    "number_omitted": True,
                })
                continue
            match = re.match(r"^#{2,3}\s+(\d+)\.\s+(.+?)\s*$", line)
            if match:
                title = re.sub(r"\s+#.*$", "", match.group(2))
                source_number = int(match.group(1))
                # In en/02.md the section 36 heading is incorrectly labelled
                # "26. Limitation of rights". Preserve that source label while
                # assigning its content to constitutional section 36. Section 26
                # remains the separately headed Housing provision.\n                # In en/04.md the Speaker and Deputy Speaker heading is also\n                # misnumbered 53; it is constitutional section 52, distinct\n                # from the correctly numbered Decisions section 53.
                canonical_number = (
                    36 if source == "en/02.md"
                    and source_number == 26
                    and title.lower().startswith("limitation of rights")
                    else 52 if source == "en/04.md"
                    and source_number == 53
                    and title.lower().startswith("speaker and deputy speaker")
                    else 192 if source == "en/09.md"
                    and source_number == 193
                    and title.lower().startswith("broadcasting authority")
                    else source_number
                )
                headings.append({
                    "number": canonical_number,
                    "source_number": source_number,
                    "title": title,
                    "index": index,
                })
        for position, heading in enumerate(headings):
            end_index = int(headings[position + 1]["index"]) if position + 1 < len(headings) else len(lines)
            source_sections[int(heading["number"])] = {
                **heading, "end": end_index, "lines": lines, "source": source,
            }

    rows: list[list[object]] = []
    for provision in provisions:
        number = int(provision["section"])
        source = provision["source"]
        module = provision["lean_module"]
        section = source_sections.get(number)
        if section is None:
            rows.append([
                "section", number, "", source, "", "", module,
                "SOURCE_HEADING_MISSING_OR_DEFECTIVE", "UNASSESSED",
                "NOT_A_CURRENT_LAW_AUDIT", provision.get("source_note", "") or
                "No matching numbered Markdown heading", str(number),
            ])
            continue

        lines = section["lines"]
        start_index = int(section["index"])
        end_index = int(section["end"])
        block = lines[start_index + 1:end_index]
        amendment_note = (
            "AMENDMENT_OR_COMMENCEMENT_NOTE_PRESENT"
            if any(re.search(r"\[Sub-s\.|\[Date of commencement|\[S\. \d+ amended|\[Item \d+ amended", line, re.I) for line in block)
            else "NO_NOTE_DETECTED"
        )
        misnumbered = int(section["source_number"]) != number or bool(section.get("number_omitted"))
        mapping_status = (
            "SOURCE_HEADING_MISNUMBERED" if misnumbered
            else "HEADING_LOCATED_UNASSESSED"
        )
        source_note = (
            str(section["source_note"]) if section.get("source_note") else
            "source heading omits section number; matched by title "
            f"to canonical section {number}"
            if section.get("number_omitted") else
            f"source heading is numbered {section['source_number']}; "
            f"canonical section is {number}"
            if misnumbered else clean(str(section["title"]))
        )
        rows.append([
            "section", number, "", source, start_index + 1, end_index, module,
            mapping_status, "UNASSESSED", "NOT_A_CURRENT_LAW_AUDIT",
            f"{amendment_note}; {source_note}", str(number),
        ])

        counters: dict[int, int] = {}
        plain_start: int | None = None
        plain_end: int | None = None
        plain_text: list[str] = []

        def flush_plain() -> None:
            nonlocal plain_start, plain_end, plain_text
            if plain_start is not None:
                rows.append([
                    "clause", number, "text", source, plain_start, plain_end, module,
                    "UNNUMBERED_TEXT_UNASSESSED", "UNASSESSED",
                    "NOT_A_CURRENT_LAW_AUDIT", clean(" ".join(plain_text))[:240], str(number),
                ])
                plain_start = None
                plain_end = None
                plain_text = []

        for offset, line in enumerate(block):
            line_number = start_index + 2 + offset
            match = re.match(r"^([ \t]*)(\d+)\.\s*(.*)$", line)
            if match:
                flush_plain()
                indent = len(match.group(1).replace("\t", "    "))
                depth = indent // 4
                counters = {key: value for key, value in counters.items() if key <= depth}
                ordinal = counters.get(depth, 0) + 1
                counters[depth] = ordinal
                parents = [value for key, value in sorted(counters.items()) if key < depth]
                clause_path = ".".join(map(str, [*parents, ordinal]))
                variant = variants_by_span.get((source, line_number, line_number))
                provision_ref = variant["provision_ref"] if variant else str(number)
                if variant:
                    clause_path = variant["clause_path"]
                rows.append([
                    "clause", number, clause_path, source, line_number, line_number,
                    module, "NUMBERED_CLAUSE_UNASSESSED", "UNASSESSED",
                    "NOT_A_CURRENT_LAW_AUDIT", clean(match.group(3))[:240], provision_ref,
                ])
            elif (
                line.strip()
                and not line.startswith("{:")
                and not line.startswith(">")
                and not line.startswith("{%")
                and not line.startswith("{{")
                and not line.startswith("#")
            ):
                if plain_start is None:
                    plain_start = line_number
                plain_end = line_number
                plain_text.append(line)
            else:
                flush_plain()
        flush_plain()

    audited_spans: set[tuple[str, str, int, int]] = set()
    classified_unnumbered_spans: set[tuple[str, int, int]] = set()
    for row in rows:
        if row[0] != "clause":
            continue
        key = (str(row[11]), str(row[3]), int(row[4]), int(row[5]))
        audit = audit_by_span.get(key)
        if audit is not None:
            row[7] = "SOURCE_SPAN_REVIEWED"
            row[8] = audit["coverage_class"]
            row[9] = audit["legal_currency_status"]
            row[2] = audit["clause_path"]
            audited_spans.add(key)
            # Some explicitly unnumbered source markers introduce a numbered
            # subsection. Their span is classified by the clause audit, but
            # must still be acknowledged in the supplementary register.
            source_key = (str(row[3]), int(row[4]), int(row[5]))
            if source_key in unnumbered_by_span:
                classified_unnumbered_spans.add(source_key)
        elif row[2] == "text":
            source_key = (str(row[3]), int(row[4]), int(row[5]))
            unnumbered = unnumbered_by_span.get(source_key)
            if unnumbered is None:
                raise SystemExit(f"Unnumbered source span has no reconciliation record: {source_key}")
            row[7] = unnumbered["review_status"]
            row[8] = unnumbered_semantic_assessment(unnumbered)
            classified_unnumbered_spans.add(source_key)
    if audited_spans != set(audit_by_span):
        raise SystemExit("Chapter clause audits do not match generated source spans")
    if classified_unnumbered_spans != set(unnumbered_by_span):
        raise SystemExit("Unnumbered source register does not match generated source spans")

    body = "\n".join("\t".join(str(value if value is not None else "") for value in row) for row in rows)
    generated = COMMENTS + "\t".join(HEADER) + "\n" + body + "\n"
    destination = REGISTER
    if args.check:
        if not destination.is_file():
            print("CLAUSE_COVERAGE.tsv is missing; regenerate it with scripts/generate-clause-coverage.py", file=sys.stderr)
            raise SystemExit(1)
        actual = destination.read_text(encoding="utf-8")
        if actual != generated:
            expected_lines = generated.splitlines()
            actual_lines = actual.splitlines()
            first = next(
                (i + 1 for i, pair in enumerate(zip(expected_lines, actual_lines)) if pair[0] != pair[1]),
                min(len(expected_lines), len(actual_lines)) + 1,
            )
            expected_line = expected_lines[first - 1] if first <= len(expected_lines) else "<EOF>"
            actual_line = actual_lines[first - 1] if first <= len(actual_lines) else "<EOF>"
            print(
                f"CLAUSE_COVERAGE.tsv is stale at line {first}; regenerate it with "
                f"scripts/generate-clause-coverage.py\\nExpected: {expected_line!r}\\nActual:   {actual_line!r}",
                file=sys.stderr,
            )
            raise SystemExit(1)
        print(f"Reproduced {len(rows)} clause-register records from the pinned English corpus.")
    else:
        destination.write_text(generated, encoding="utf-8")
        print(f"Wrote {len(rows)} clause-register records to {REGISTER}.")


if __name__ == "__main__":
    main()
