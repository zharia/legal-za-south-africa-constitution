# Constitutional Atlas — Release Notes

**Release:** 1.0.0  
**State:** Released and deployed  
**Date:** 28 December 2026  
**Scope:** Constitution of the Republic of South Africa, 1996, and enacted constitutional Amendment Acts only.

## What is delivered

The primary public explorer is a six-view Constitutional Atlas powered by Apache ECharts 6.1.0:

1. **Relationships:** section-neighbourhood graph with independent defined-term and amendment-effect layers.
2. **Structure:** chapter/section sunburst hierarchy.
3. **Read the text:** complete pinned source span for each selected section.
4. **Amendments:** Gazette chronology and 101 recorded effects across 18 enacted constitutional Amendment Acts.
5. **Chapter matrix:** fourteen-by-fourteen directional counts of explicit textual references.
6. **Chapter chord:** native directed ECharts chord diagram aggregating cross-chapter textual references.

The views share selection state and deep links. Search covers section numbers, titles and exact pinned source text. The inspector exposes relationship evidence and source links. A semantic section index provides a non-chart navigation path.

## Data inventory

| Measure | Release-candidate count |
|---|---:|
| Chapters | 14 |
| Canonical section entries | 244 (1–243 plus 230A) |
| Explicit textual-reference records | 125 |
| Express section 239 defined terms | 3 |
| Exact defined-term occurrences | 192 |
| Enacted constitutional Amendment Acts | 18 |
| Amendment replay effects | 101 |
| Effects with numbered section target | 72 |
| Unresolved effect-level commencement records | 97 |
| Unresolved textual-reference targets | 0 |

These are inventory counts for the pinned repository source corpus and its existing replay register. The textual-reference extractor is conservative and syntactic; 125 is the number recognised by the current rule set, not a claim that every possible citation form has been discovered.

## Source integrity

- Each section is linked to its exact pinned English source file, heading-derived line range and Git blob SHA.
- Heading spans are resolved by canonical title in section-number order. This avoids trusting stale line hints where section titles repeat.
- Defined-term occurrences link both to the section 239 definition line and the exact occurrence line/character span.
- Each Amendment Act record links to its official primary source and carries the source-manifest SHA-256 and verification status.
- The bundle is deterministically generated and checked byte-for-byte in CI.
- The 97 unresolved commencement records remain unresolved. No date is inferred and no separate commencement instrument is consulted.

## Relationship semantics

- **Blue solid:** explicit section-to-section textual reference.
- **Cyan dotted:** exact occurrence of a term expressly defined in section 239.
- **Gold:** recorded effect of an enacted constitutional Amendment Act.
- Matrix and chord counts include explicit textual references only. They do not mix in defined-term occurrences or amendment effects.
- No thematic, semantic, inferred, case-law or ordinary-legislation relationships are included.

## Accessibility and responsive behaviour

The release includes native HTML controls, URL-addressable selections, a semantic section index, reduced-motion support, responsive layouts, a mobile horizontal-overflow check, a 1.5 MB uncompressed bundle budget and axe-core WCAG 2.2 AA checks on both graph and reader views in Chromium.

## Known limitations

1. The pinned English Markdown corpus is a historical source snapshot, not an authoritative consolidated statement of current law.
2. Whole-section reader fragments are used where subsection/paragraph boundaries cannot be resolved deterministically.
3. The defined-term layer records exact lexical occurrences; it does not interpret contextual meaning or legal effect.
4. The explicit-reference extractor recognises the supported section-reference syntax only. Unrecognised forms are not inferred.
5. Amendment-effect descriptions are replay records, not verbatim quotations. Each record links to its primary enacted source and retains its manifest hash.
6. The 97 commencement records remain unresolved from the in-scope source material.

## Reproducible checks

From the repository root:

    python3 scripts/build-constitutional-atlas.py --check
    python3 scripts/test-constitutional-atlas.py
    node --check pages/assets/js/constitution-atlas.js

The Pages workflow additionally builds the site, runs Chromium journeys over all six views, checks URL state and mobile layout, and runs axe-core accessibility rules.

See the [user guide](CONSTITUTIONAL_ATLAS_USER_GUIDE.md), [data model](CONSTITUTIONAL_ATLAS_DATA_MODEL.md), [programme specification](CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md) and [execution log](CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md).


## Final release acceptance

Pages run [52339695950](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52339695950) completed successfully. Its deployed artifact was downloaded and inspected: 190,410 bytes, SHA-256 f2606fa4efb7912dfda730235d0a50184c23c7ec8b0d8ae1297c3fc06d8d45b7. The built Atlas bundle is 990,174 bytes uncompressed. All deterministic data, browser, keyboard, mobile and accessibility gates passed.
