#!/usr/bin/env python3
"""Build the deterministic, source-traceable Constitutional Atlas data bundle.

Run from any directory:
  python3 scripts/build-constitutional-atlas.py
  python3 scripts/build-constitutional-atlas.py --check
"""
from __future__ import annotations

import argparse
import csv
import difflib
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAP_PATH = ROOT / "pages/assets/data/constitution-map.json"
COVERAGE_PATH = ROOT / "lean/PROVISION_COVERAGE.tsv"
REPLAY_PATH = ROOT / "lean/AMENDMENT_REPLAY.tsv"
AMENDMENT_MANIFEST_PATH = ROOT / "lean/AMENDMENT_SOURCE_MANIFEST.tsv"
OUTPUT = ROOT / "pages/assets/data/atlas/atlas-bundle.json"
REPOSITORY = "zharia/legal-za-south-africa-constitution"

REFERENCE = re.compile(
    r"\b(?:sections?|ss?\.?)\s+"
    r"((?:\d{1,3}[A-Z]?(?:\(\d+\))*(?:\([a-z]\))?)"
    r"(?:\s*(?:,|and|or|to|–|-)\s*"
    r"\d{1,3}[A-Z]?(?:\(\d+\))*(?:\([a-z]\))?)*)",
    re.IGNORECASE,
)
NUMBER = re.compile(r"\d{1,3}[A-Z]?", re.IGNORECASE)
SECTION_TARGET = re.compile(r"\b(?:s(?:ection)?\.?)\s*(\d{1,3}[A-Z]?)", re.IGNORECASE)


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def git_blob_sha(data: bytes) -> str:
    header = f"blob {len(data)}\0".encode("ascii")
    return hashlib.sha1(header + data).hexdigest()


def canonical_number(value: str) -> str:
    return value.upper()


def expand_references(captured: str) -> list[str]:
    tokens = [match.group(0).upper() for match in NUMBER.finditer(captured)]
    expanded: list[str] = []
    for index, token in enumerate(tokens):
        if index:
            previous = tokens[index - 1]
            previous_at = captured.upper().find(previous)
            token_at = captured.upper().find(token, previous_at + len(previous))
            between = captured[previous_at + len(previous):token_at]
            if re.search(r"\bto\b|[-–]", between, re.IGNORECASE):
                start, end = int(re.match(r"\d+", previous).group()), int(re.match(r"\d+", token).group())
                if end > start and end - start <= 12:
                    expanded.extend(str(number) for number in range(start + 1, end))
                    expanded.append(token)
                    continue
        expanded.append(token)
    return expanded


def build() -> dict:
    map_data = json.loads(MAP_PATH.read_text(encoding="utf-8"))
    coverage_rows = read_tsv(COVERAGE_PATH)
    replay_rows = read_tsv(REPLAY_PATH)
    amendment_manifest_rows = read_tsv(AMENDMENT_MANIFEST_PATH)
    amendment_manifest = {row["instrument_id"]: row for row in amendment_manifest_rows}
    coverage = {row["section"]: row for row in coverage_rows}

    all_map_sections = [
        (chapter, section)
        for chapter in map_data["chapters"]
        for section in chapter["sections"]
    ]
    section_lookup = {canonical_number(str(section["number"])): (chapter, section)
                      for chapter, section in all_map_sections}
    source_cache: dict[str, tuple[list[str], str]] = {}
    section_records: list[dict] = []

    for chapter in map_data["chapters"]:
        source_path = f"en/{chapter['file']}"
        source_file = ROOT / source_path
        source_bytes = source_file.read_bytes()
        source_text = source_bytes.decode("utf-8")
        source_lines = source_text.split("\n")
        source_cache[source_path] = (source_lines, git_blob_sha(source_bytes))
        def section_order(item: dict) -> tuple[int, str]:
            number_match = re.match(r"^(\d+)([A-Z]?)$", str(item["number"]), re.IGNORECASE)
            if not number_match:
                raise ValueError(f"Invalid canonical section number: {item['number']}")
            return int(number_match.group(1)), number_match.group(2).upper()

        def normalized_heading(value: str) -> str:
            value = re.sub(r"^\s*#{1,6}\s*", "", value.strip())
            value = re.sub(r"^\d{1,3}[A-Z]?(?:\.\s*|\s+)", "", value, flags=re.IGNORECASE)
            value = re.sub(r"[*_]", "", value)
            value = re.sub(r"\s+", " ", value)
            return re.sub(r"[^a-z0-9]+", " ", value.lower()).strip()

        ordered = sorted(chapter["sections"], key=section_order)
        headings = [
            (line_number, normalized_heading(line))
            for line_number, line in enumerate(source_lines, start=1)
            if re.match(r"^\s*#{1,6}\s+", line)
        ]
        resolved: list[tuple[dict, int]] = []
        previous_heading_line = 0
        for section in ordered:
            title_key = normalized_heading(section["title"])
            candidates = [
                line_number for line_number, heading_key in headings
                if line_number > previous_heading_line and heading_key == title_key
            ]
            if not candidates:
                raise ValueError(
                    f"Cannot resolve a unique in-order source heading for section "
                    f"{section['number']} ({section['title']}) in {source_path}"
                )
            start = candidates[0]
            resolved.append((section, start))
            previous_heading_line = start

        for index, (section, start) in enumerate(resolved):
            number = str(section["number"])
            coverage_row = coverage.get(number)
            if coverage_row is None and number == "230A":
                coverage_row = coverage.get("230")
            if coverage_row is None:
                raise ValueError(f"Canonical section {number} has no coverage mapping")

            end = resolved[index + 1][1] - 1 if index + 1 < len(resolved) else len(source_lines)
            lines, blob_sha = source_cache[source_path]
            section_id = f"section-{number.lower()}"
            section_records.append({
                "id": section_id,
                "number": number,
                "title": section["title"],
                "chapter": chapter["number"],
                "chapterId": chapter["id"],
                "chapterTitle": chapter["title"],
                "source": {
                    "path": source_path,
                    "startLine": start,
                    "endLine": end,
                    "blobSha": blob_sha,
                    "headingResolution": "ordered-title-match",
                    "coverageModule": coverage_row["lean_module"],
                    "coverageNote": (
                        "Section 230A is separately indexed; see clause coverage and provision variants."
                        if number == "230A" else coverage_row["source_note"]
                    ),
                    "repositoryUrl": (
                        f"https://github.com/{REPOSITORY}/blob/master/{source_path}"
                        f"#L{start}-L{end}"
                    ),
                },
                "text": "\n".join(lines[start - 1:end]),
                "fragmentMode": "whole-section",
                "fragmentIds": [section_id],
            })

    textual: list[dict] = []
    rejected: list[dict] = []
    seen: set[tuple] = set()

    for section in section_records:
        for offset, line in enumerate(section["text"].split("\n")):
            trimmed = line.strip()
            if (
                not trimmed
                or trimmed.startswith("#")
                or trimmed.startswith(">")
                or trimmed.startswith("{:")
                or re.search(r"\[Sub-s\.|\[S\.|\[Date of commencement", trimmed, re.IGNORECASE)
            ):
                continue

            for match in REFERENCE.finditer(line):
                for target_number in expand_references(match.group(1)):
                    target = section_lookup.get(target_number)
                    evidence_line = section["source"]["startLine"] + offset
                    key = (section["id"], target_number, evidence_line, match.start())
                    if key in seen:
                        continue
                    seen.add(key)
                    record = {
                        "id": (
                            f"ref-{section['number']}-{target_number}-{evidence_line}-"
                            f"{len(textual) + len(rejected) + 1}"
                        ),
                        "kind": "textual_reference",
                        "sourceSectionId": section["id"],
                        "sourceChapter": section["chapter"],
                        "targetSectionId": (
                            f"section-{target_number.lower()}" if target else None
                        ),
                        "targetChapter": target[0]["number"] if target else None,
                        "targetNumber": target_number,
                        "referenceText": match.group(0),
                        "evidence": {
                            "path": section["source"]["path"],
                            "line": evidence_line,
                            "text": trimmed,
                            "sourceBlobSha": section["source"]["blobSha"],
                        },
                    }
                    if target:
                        textual.append(record)
                    else:
                        rejected.append({
                            **record,
                            "rejection": "target_not_in_canonical_constitution_section_inventory",
                        })

    definition_section = next(section for section in section_records if section["number"] == "239")
    definition_pattern = re.compile(r"“([^”]+)”\s+(means|includes)", re.IGNORECASE)
    defined_terms: list[dict] = []
    for match in definition_pattern.finditer(definition_section["text"]):
        line_offset = definition_section["text"][:match.start()].count("\n")
        definition_line = definition_section["text"].split("\n")[line_offset]
        term = match.group(1)
        slug = re.sub(r"[^a-z0-9]+", "-", term.lower()).strip("-")
        defined_terms.append({
            "id": f"term-{slug}",
            "term": term,
            "definitionSectionId": definition_section["id"],
            "definitionType": match.group(2).lower(),
            "definitionEvidence": {
                "path": definition_section["source"]["path"],
                "line": definition_section["source"]["startLine"] + line_offset,
                "text": definition_line.strip(),
                "sourceBlobSha": definition_section["source"]["blobSha"],
            },
        })

    defined_term_edges: list[dict] = []
    for term in defined_terms:
        occurrence_pattern = re.compile(r"\b" + re.escape(term["term"]) + r"\b", re.IGNORECASE)
        for section in section_records:
            if section["id"] == definition_section["id"]:
                continue
            for offset, line in enumerate(section["text"].split("\n")):
                trimmed = line.strip()
                if (
                    not trimmed
                    or trimmed.startswith("#")
                    or trimmed.startswith(">")
                    or trimmed.startswith("{:")
                    or trimmed.startswith("[Sub-s.")
                    or trimmed.startswith("[S.")
                    or trimmed.startswith("[Date of commencement")
                ):
                    continue
                for match in occurrence_pattern.finditer(line):
                    defined_term_edges.append({
                        "id": (
                            f"term-occ-{term['id']}-{section['number']}-"
                            f"{section['source']['startLine'] + offset}-{match.start()}"
                        ),
                        "kind": "defined_term_occurrence",
                        "sourceSectionId": term["definitionSectionId"],
                        "sourceChapter": definition_section["chapter"],
                        "targetSectionId": section["id"],
                        "targetChapter": section["chapter"],
                        "targetNumber": section["number"],
                        "definedTermId": term["id"],
                        "definedTerm": term["term"],
                        "referenceText": match.group(0),
                        "evidence": {
                            "path": section["source"]["path"],
                            "line": section["source"]["startLine"] + offset,
                            "text": trimmed,
                            "startColumn": match.start(),
                            "endColumn": match.end(),
                            "sourceBlobSha": section["source"]["blobSha"],
                        },
                        "definitionEvidence": term["definitionEvidence"],
                    })

    grouped: dict[str, list[dict[str, str]]] = {}
    for row in replay_rows:
        instrument_id = row["instrument_id"].split("-")[0]
        grouped.setdefault(instrument_id, []).append(row)

    amendments: list[dict] = []
    for instrument_id in sorted(grouped):
        rows = grouped[instrument_id]
        first = rows[0]
        manifest_row = amendment_manifest[instrument_id]
        effects: list[dict] = []
        for row in rows:
            match = SECTION_TARGET.search(row["target"])
            target_number = match.group(1).upper() if match else None
            target = section_lookup.get(target_number) if target_number else None
            date_match = re.match(r"^(\d{4}-\d{2}-\d{2})", row["effective_date"])
            effective_date = date_match.group(1) if date_match else None
            effects.append({
                "id": row["instrument_id"],
                "instrumentId": instrument_id,
                "act": row["act"],
                "gazetteDate": row["gazette_date"],
                "target": row["target"],
                "changeKind": row["change_kind"],
                "operativeEffect": row["operative_effect"],
                "subsequentHistory": row["subsequent_history"],
                "leanAnchor": row["lean_anchor"],
                "replayDisposition": row["replay_disposition"],
                "remainingWork": row["remaining_work"],
                "primarySource": row["primary_source"],
                "targetSectionId": (
                    f"section-{target_number.lower()}" if target else None
                ),
                "targetSectionNumber": target_number,
                "effectiveDateRaw": row["effective_date"],
                "effectiveDate": effective_date,
                "commencementStatus": (
                    "date_recorded_in_amendment_replay"
                    if effective_date else "unresolved_from_in_scope_source"
                ),
            })

        affected = list(dict.fromkeys(effect["targetSectionNumber"] for effect in effects
                                      if effect["targetSectionNumber"]))
        dates = list(dict.fromkeys(effect["effectiveDate"] for effect in effects
                                   if effect["effectiveDate"]))
        unresolved = any(not effect["effectiveDate"] for effect in effects)
        year_match = re.search(r"\b(?:19|20)\d{2}\b", first["act"])
        amendments.append({
            "id": instrument_id,
            "instrumentId": instrument_id,
            "title": manifest_row["act_title"],
            "actNumber": manifest_row["act_number"],
            "year": manifest_row["year"],
            "gazetteNumber": manifest_row["gazette_number"],
            "gazetteDate": manifest_row["gazette_date"],
            "sourceUrl": manifest_row["official_primary_source_url"],
            "sourceSha256": manifest_row["sha256"],
            "sourceVerification": manifest_row["source_verification"],
            "shaStatus": manifest_row["sha_status"],
            "commencementSource": manifest_row["commencement_source"] or None,
            "manifestCommencementStatus": manifest_row["commencement_status"],
            "commencementDate": (
                dates[0] if not unresolved and len(dates) == 1 else None
            ),
            "commencementStatus": (
                "date_stated_or_deemed_in_replay"
                if not unresolved and len(dates) == 1
                else "unresolved_from_in_scope_source"
            ),
            "affectedSections": affected,
            "effectCount": len(effects),
            "effects": effects,
        })

    amendment_edges: list[dict] = []
    for amendment in amendments:
        for effect in amendment["effects"]:
            if not effect["targetSectionId"]:
                continue
            target = section_lookup.get(effect["targetSectionNumber"])
            amendment_edges.append({
                "id": f"amend-{effect['id']}",
                "kind": "amendment_effect",
                "sourceSectionId": None,
                "sourceChapter": None,
                "targetSectionId": effect["targetSectionId"],
                "targetChapter": target[0]["number"] if target else None,
                "targetNumber": effect["targetSectionNumber"],
                "instrumentId": amendment["id"],
                "effectId": effect["id"],
                "evidence": {
                    "sourceUrl": amendment["sourceUrl"],
                    "sourceSha256": amendment["sourceSha256"],
                    "replayDisposition": effect["replayDisposition"],
                    "operativeEffect": effect["operativeEffect"],
                },
            })

    matrix = [
        [
            sum(
                1 for relation in textual
                if relation["sourceChapter"] == source["number"]
                and relation["targetChapter"] == target["number"]
            )
            for target in map_data["chapters"]
        ]
        for source in map_data["chapters"]
    ]
    chapter_links = [
        {
            "sourceChapter": map_data["chapters"][source_index]["number"],
            "targetChapter": map_data["chapters"][target_index]["number"],
            "value": matrix[source_index][target_index],
        }
        for source_index in range(len(map_data["chapters"]))
        for target_index in range(len(map_data["chapters"]))
        if source_index != target_index and matrix[source_index][target_index]
    ]

    effect_count = sum(amendment["effectCount"] for amendment in amendments)
    unresolved_effect_count = sum(
        1 for amendment in amendments for effect in amendment["effects"]
        if not effect["effectiveDate"]
    )
    return {
        "schemaVersion": 1,
        "product": "South African Constitutional Atlas",
        "generatedFrom": [
            "pages/assets/data/constitution-map.json",
            "lean/PROVISION_COVERAGE.tsv",
            "lean/AMENDMENT_REPLAY.tsv",
            "lean/AMENDMENT_SOURCE_MANIFEST.tsv",
            "en/*.md",
        ],
        "scope": (
            "Constitution of the Republic of South Africa, 1996, and enacted "
            "constitutional Amendment Acts only"
        ),
        "sourceBoundary": (
            "No ordinary legislation, separate commencement instruments, case law, "
            "commentary, policy or inferred relationships are included."
        ),
        "generatedDeterministically": True,
        "counts": {
            "chapters": len(map_data["chapters"]),
            "sections": len(section_records),
            "textualReferences": len(textual),
            "rejectedCandidates": len(rejected),
            "amendmentActs": len(amendments),
            "amendmentEffects": effect_count,
            "amendmentEffectsWithSectionTarget": len(amendment_edges),
            "unresolvedCommencementEffects": unresolved_effect_count,
            "definedTerms": len(defined_terms),
            "definedTermOccurrences": len(defined_term_edges),
        },
        "chapters": [
            {
                "id": chapter["id"],
                "number": chapter["number"],
                "title": re.sub(r"^Chapter \d+:\s*", "", chapter["title"]),
                "sourcePath": f"en/{chapter['file']}",
                "sectionIds": [
                    f"section-{str(section['number']).lower()}"
                    for section in chapter["sections"]
                ],
                "sectionCount": len(chapter["sections"]),
            }
            for chapter in map_data["chapters"]
        ],
        "sections": section_records,
        "fragments": [
            {
                "id": section["id"],
                "sectionId": section["id"],
                "kind": "section",
                "label": f"Section {section['number']}",
                "startLine": section["source"]["startLine"],
                "endLine": section["source"]["endLine"],
                "sourcePath": section["source"]["path"],
            }
            for section in section_records
        ],
        "relationships": textual + defined_term_edges + amendment_edges,
        "audit": {
            "acceptedTextualReferences": len(textual),
            "rejectedCandidates": len(rejected),
            "rejected": rejected,
            "acceptedDefinedTermOccurrences": len(defined_term_edges),
        },
        "relationshipTypes": ["textual_reference", "defined_term_occurrence", "amendment_effect"],
        "amendments": amendments,
        "amendmentTotals": {
            "acts": len(amendments),
            "effects": effect_count,
            "effectsWithSectionTarget": len(amendment_edges),
            "unresolvedCommencementEffects": unresolved_effect_count,
        },
        "aggregates": {
            "chapterMatrix": {
                "chapters": [
                    {
                        "number": chapter["number"],
                        "title": re.sub(r"^Chapter \d+:\s*", "", chapter["title"]),
                    }
                    for chapter in map_data["chapters"]
                ],
                "values": matrix,
            },
            "chapterLinks": chapter_links,
        },
        "definedTerms": defined_terms,
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true",
                        help="fail if the committed bundle differs from generated output")
    args = parser.parse_args()
    generated = json.dumps(build(), ensure_ascii=False, indent=2) + "\n"
    if args.check:
        if not OUTPUT.exists():
            print(f"Missing generated bundle: {OUTPUT}", file=sys.stderr)
            return 1
        current = OUTPUT.read_text(encoding="utf-8")
        if current != generated:
            print("Constitutional Atlas bundle is stale; first generated differences follow:", file=sys.stderr)
            diff = difflib.unified_diff(
                current.splitlines(), generated.splitlines(),
                fromfile="committed bundle", tofile="generated bundle", n=2
            )
            for index, line in enumerate(diff):
                if index >= 100:
                    print("... diff truncated ...", file=sys.stderr)
                    break
                print(line, file=sys.stderr)
            return 1
        print("Constitutional Atlas bundle is deterministic and current.")
        return 0
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(generated, encoding="utf-8")
    print(f"Generated {OUTPUT.relative_to(ROOT)} ({len(generated)} characters).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
