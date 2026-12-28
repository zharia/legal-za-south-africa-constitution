# Constitutional Atlas — Implementation Execution Log

**Programme:** Constitutional Atlas, 8-sprint / 16-week increment  
**Implementation started:** 28 December 2026  
**Delivery branch:** master (no feature branch or pull request)  
**Scope:** Constitution of the Republic of South Africa, 1996, and enacted constitutional Amendment Acts only.

## Implementation record

### Data foundation — Sprint 1 and Sprint 2 work

- Added the first generated bundle at pages/assets/data/atlas/atlas-bundle.json.
- Bundle inventory: 14 chapters; 244 canonical section entries (1–243 plus 230A).
- Each section carries its exact pinned source span, line range, source blob SHA, coverage mapping and source URL. Heading spans are resolved by canonical title in section order, not by blindly trusting the older map line hint; this corrects repeated-title offsets (including sections 53 and 65) and yields zero empty spans.
- Deterministic generator added at scripts/build-constitutional-atlas.py.
- Structural/provenance test suite added at scripts/test-constitutional-atlas.py.
- Whole-section fragments are used as the safe baseline; the generator does not invent subsection boundaries.
- The initial explicit-reference extraction yields 125 accepted textual-reference records and zero unresolved targets. This is a deliberately narrow extraction result, not a claim that every possible reference syntax has been discovered. Section 239 supplies three express defined terms; 192 exact occurrences are indexed with definition and occurrence evidence.
- Amendment data includes all 18 enacted constitutional Amendment Acts and all 101 replay effects. Seventy-two effects have a numbered section target. Ninety-seven effect-level commencement records remain unresolved. Every Act record retains the primary-source URL, SHA-256 and verification fields from the amendment source manifest.

### Visual application — Sprint 4 to Sprint 6 implementation

- Added the six-view ECharts application: relationship graph, structural sunburst, section reader, amendment timeline, chapter matrix and directed chapter chord-style view.
- Shared selection state updates the inspector and URL query parameters.
- Search spans section number, title and exact pinned source text.
- Relationship inspector shows incoming/outgoing references with exact line evidence.
- Amendment inspector exposes each effect and its primary Amendment Act source.
- The graph distinguishes explicit textual references from 192 exact defined-term occurrences; the user can toggle defined-term edges. The matrix and native chord aggregates are derived from textual-reference records only; defined-term occurrences and amendment effects remain separate.
- A semantic section list and whole-section reader provide non-chart navigation.

## Verification state

This log distinguishes committed implementation from checks actually executed. No sprint is marked complete until the corresponding exact-head CI and deployed-artifact checks pass.

| Sprint | Status | Commit / evidence | Exit assessment |
|---|---|---|---|
| S1 — Contract lock | Implemented; CI verification pending | Data contract, generator and test suite committed | Awaiting exact deterministic regeneration and review |
| S2 — Hierarchy and fragments | Implemented; CI verification pending | 244 source-spanned section records and whole-section fallback | Awaiting generator/test CI |
| S3 — Relationships and amendments | Implemented; CI verification pending | 125 explicit-reference records; 18 Acts; 101 effects; 97 unresolved dates | Narrow extractor; evidence and count checks pending |
| S4 — Atlas graph and state | Implemented; CI verification pending | Six-view application and URL state | Awaiting browser journey checks |
| S5 — Reader and structure | Implemented; CI verification pending | Exact source reader and sunburst | Awaiting browser and accessibility checks |
| S6 — Timeline, matrix and chord | Implemented; CI verification pending | Timeline, 14×14 matrix, circular directed graph | Awaiting browser and aggregate parity checks |
| S7 — Quality and integration | In progress | Responsive CSS and CI gates being added | Accessibility/performance/browser checks outstanding |
| S8 — Release and handoff | Not complete | — | Live deployment inspection and release acceptance outstanding |

## Known implementation qualifications

1. The current cross-reference extractor is conservative and syntactic. It records explicit section/sections/s./ss. references it recognises; it does not claim exhaustive detection of every possible reference form.
2. Whole-section text is the deterministic reader unit. Subsection/paragraph fragmenting remains disabled unless the source structure can be parsed without ambiguity.
3. The chapter chord view uses ECharts' circular graph layout with directed weighted edges. It is a chord-style chapter relationship view, not an unlabelled or directionless legal-dependency ribbon.
4. Defined-term edges are limited to 192 exact lexical occurrences of the three express section 239 definitions. No thematic or inferred edges are generated.
5. The 97 unresolved commencement records remain unresolved. No separate commencement instruments are consulted.
6. The existing accepted Lean formalisation is unchanged by this product work.
