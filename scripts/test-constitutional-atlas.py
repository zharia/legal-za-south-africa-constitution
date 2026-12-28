#!/usr/bin/env python3
"""Structural and provenance tests for the generated Constitutional Atlas bundle."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUNDLE = ROOT / "pages/assets/data/atlas/atlas-bundle.json"
MAP = ROOT / "pages/assets/data/constitution-map.json"
bundle = json.loads(BUNDLE.read_text(encoding="utf-8"))
map_data = json.loads(MAP.read_text(encoding="utf-8"))

def require(condition, message):
    if not condition:
        raise SystemExit(message)

chapters = bundle["chapters"]
sections = bundle["sections"]
relationships = bundle["relationships"]
textual = [r for r in relationships if r["kind"] == "textual_reference"]
amendment_edges = [r for r in relationships if r["kind"] == "amendment_effect"]
by_id = {section["id"]: section for section in sections}
numbers = [section["number"] for section in sections]
expected = {str(number) for number in range(1, 244)} | {"230A"}

require(bundle["schemaVersion"] == 1, "Unsupported Atlas schema version")
require(len(chapters) == 14, f"Expected 14 chapters, found {len(chapters)}")
require(len(sections) == 244, f"Expected 244 sections, found {len(sections)}")
require(len(numbers) == len(set(numbers)) and set(numbers) == expected,
        "Section inventory must be exactly 1–243 plus 230A")
require(len(bundle["fragments"]) == len(sections),
        "Every section must have a whole-section fallback fragment")
require(len(bundle["amendments"]) == 18, "Expected 18 enacted constitutional Amendment Acts")
require(sum(a["effectCount"] for a in bundle["amendments"]) == 101,
        "Amendment effects must reconcile to 101 replay rows")
require(bundle["counts"]["unresolvedCommencementEffects"] == 97,
        "The 97 unresolved commencement records must remain unresolved")
require(bundle["counts"]["textualReferences"] == len(textual),
        "Textual-reference count does not reconcile")
require(bundle["counts"]["amendmentEffectsWithSectionTarget"] == len(amendment_edges),
        "Amendment edge count does not reconcile")
require(not bundle["audit"]["rejected"],
        "Unresolved reference candidates require explicit review before release")

for section in sections:
    source = ROOT / section["source"]["path"]
    lines = source.read_text(encoding="utf-8").split("\n")
    start, end = section["source"]["startLine"], section["source"]["endLine"]
    require(start >= 1 and end >= start and end <= len(lines),
            f"Invalid source span for section {section['number']}")
    require(bool(section["text"].strip()), f"Empty source span for section {section['number']}")
    require(section["source"]["headingResolution"] == "ordered-title-match",
            f"Unexpected heading-resolution strategy for section {section['number']}")
    heading = re.sub(r"^\s*#{1,6}\s*", "", lines[start - 1].strip())
    heading = re.sub(r"^\d{1,3}[A-Z]?(?:\.\s*|\s+)", "", heading, flags=re.IGNORECASE)
    heading = re.sub(r"[*_]", "", heading)
    heading = re.sub(r"[^a-z0-9]+", " ", heading.lower()).strip()
    title = re.sub(r"[^a-z0-9]+", " ", section["title"].lower()).strip()
    require(heading == title, f"Resolved source heading does not match section {section['number']}")
    require("\n".join(lines[start - 1:end]) == section["text"],
            f"Source text mismatch for section {section['number']}")
    require(section["source"]["blobSha"], f"Missing source blob hash for {section['number']}")
    require(section["source"]["repositoryUrl"].endswith(f"#L{start}-L{end}"),
            f"Invalid source URL for section {section['number']}")

for relation in textual:
    require(relation["sourceSectionId"] in by_id, "Textual relationship has invalid source")
    require(relation["targetSectionId"] in by_id, "Textual relationship has invalid target")
    evidence = relation["evidence"]
    source = ROOT / evidence["path"]
    lines = source.read_text(encoding="utf-8").split("\n")
    require(1 <= evidence["line"] <= len(lines), "Relationship evidence line is out of range")
    require(lines[evidence["line"] - 1].strip() == evidence["text"],
            f"Relationship evidence does not match source line {evidence['path']}:{evidence['line']}")
    require(not evidence["text"].startswith(">"),
            "Editorial amendment note was incorrectly admitted as legal relationship evidence")

for relation in amendment_edges:
    require(relation["sourceSectionId"] is None, "Amendment effects must not masquerade as section-to-section references")
    require(relation["targetSectionId"] in by_id, "Amendment effect has invalid section target")

for amendment in bundle["amendments"]:
    require(bool(re.fullmatch(r"[0-9a-f]{64}", amendment["sourceSha256"])),
            f"Missing or malformed primary-source SHA-256 for {amendment['id']}")
    require(amendment["sourceVerification"], f"Missing source verification status for {amendment['id']}")
    require(amendment["effectCount"] == len(amendment["effects"]),
            f"Effect count mismatch for {amendment['id']}")
    for effect in amendment["effects"]:
        if effect["commencementStatus"] == "unresolved_from_in_scope_source":
            require(effect["effectiveDate"] is None,
                    f"Unresolved commencement was assigned a date: {effect['id']}")


term_edges = [r for r in relationships if r["kind"] == "defined_term_occurrence"]
require(len(bundle["definedTerms"]) == 3, "Expected the three express section 239 definitions")
require(len(term_edges) == 192, f"Expected 192 exact defined-term occurrences, found {len(term_edges)}")
require(bundle["counts"]["definedTermOccurrences"] == len(term_edges),
        "Defined-term occurrence count does not reconcile")
for relation in term_edges:
    require(relation["sourceSectionId"] == "section-239", "Defined-term edge must originate at section 239")
    require(relation["targetSectionId"] in by_id, "Defined-term occurrence has invalid target")
    evidence = relation["evidence"]
    source_lines = (ROOT / evidence["path"]).read_text(encoding="utf-8").split("\n")
    source_line = source_lines[evidence["line"] - 1]
    require(source_line.strip() == evidence["text"], "Defined-term evidence line does not match source")
    require(source_line[evidence["startColumn"]:evidence["endColumn"]].lower() == relation["definedTerm"].lower(),
            "Defined-term evidence span does not match the defined phrase")
    definition = relation["definitionEvidence"]
    definition_lines = (ROOT / definition["path"]).read_text(encoding="utf-8").split("\n")
    require(definition_lines[definition["line"] - 1].strip() == definition["text"],
            "Defined-term definition evidence does not match section 239")

matrix = bundle["aggregates"]["chapterMatrix"]["values"]
require(len(matrix) == 14 and all(len(row) == 14 for row in matrix),
        "Chapter relationship matrix must be 14 by 14")
require(sum(map(sum, matrix)) == len(textual),
        "Chapter matrix does not reconcile to all textual references")
require(sum(link["value"] for link in bundle["aggregates"]["chapterLinks"]) == sum(
    1 for relation in textual if relation["sourceChapter"] != relation["targetChapter"]
), "Chapter chord links do not reconcile to cross-chapter textual references")

print(
    "Atlas checks passed: 14 chapters, 244 sections, "
    f"{len(textual)} evidence-backed textual references, "
    f"{len(bundle['amendments'])} Amendment Acts, "
    f"{sum(a['effectCount'] for a in bundle['amendments'])} amendment effects."
)
