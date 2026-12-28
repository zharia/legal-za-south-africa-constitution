# Constitutional Atlas — Implementation and Release Log

**Programme:** Constitutional Atlas, eight sprints / sixteen weeks  
**Implementation:** 28 December 2026  
**Release:** 1.0.0 — deployed  
**Delivery branch:** master  
**Scope:** Constitution of the Republic of South Africa, 1996, and enacted constitutional Amendment Acts only.

## Final status

<badge>Complete and deployed</badge>

All eight programme sprints are complete. The public six-view Atlas is deployed; the generated data is deterministic; source/evidence invariants pass; Chromium journeys pass; graph and reader views pass axe-core WCAG 2.2 AA checks; keyboard navigation and mobile overflow checks pass.

## Delivered product

1. **Relationships:** chapter and section neighbourhood graph with three distinct layers: explicit section references (solid blue), exact section 239 defined-term occurrences (dotted cyan), and enacted amendment effects (gold). Defined-term and amendment-effect layers have independent visibility controls.
2. **Structure:** fourteen-chapter / 244-entry sunburst.
3. **Read the text:** complete pinned English source span, exact line range, Git blob SHA and repository link.
4. **Amendments:** Gazette chronology for eighteen enacted constitutional Amendment Acts, with all 101 replay effects and primary-source provenance.
5. **Chapter matrix:** fourteen-by-fourteen directional counts of explicit textual references; matrix cells open the underlying source evidence.
6. **Chapter chord:** native Apache ECharts chord series with directional cross-chapter textual-reference counts.

Shared selection updates the inspector and URL state. Search spans canonical section numbers, titles and exact pinned source text. The inspector exposes the complete indexed relationship inventory without truncation. A semantic section index supports keyboard and non-chart navigation.

## Verified data inventory

| Measure | Verified count |
|---|---:|
| Chapters | 14 |
| Canonical section entries | 244 (1–243 plus 230A) |
| Non-empty source-spanned section records | 244 |
| Explicit textual-reference records | 125 |
| Express section 239 defined terms | 3 |
| Exact defined-term occurrences | 192 |
| Enacted constitutional Amendment Acts | 18 |
| Amendment replay effects | 101 |
| Effects with numbered section target | 72 |
| Unresolved effect-level commencement records | 97 |
| Unresolved textual-reference targets | 0 |
| Uncompressed bundle size | 990,174 bytes |

## Source integrity

- Source spans are resolved by canonical title in section-number order, not by stale line hints. This resolves repeated-title collisions and the earlier section 53/65 span collision.
- All 244 section records have non-empty text, exact line ranges, pinned Git blob SHA and coverage mapping.
- Textual-reference edges carry exact source line evidence.
- Defined-term occurrences carry both definition-line evidence from section 239 and exact occurrence line/character-span evidence.
- All eighteen Amendment Act records carry primary-source URL, source-manifest SHA-256, source verification status and commencement classification.
- The 97 unresolved commencement records remain unresolved. No date was inferred and no separate commencement instrument was consulted.

## Automated acceptance

**GitHub Pages workflow:** [Run 52339695950](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52339695950)

The exact run completed successfully, including:

- Jekyll build and rendered-site checks.
- Canonical explorer inventory regression (14 chapters; 244 unique entries).
- Deterministic Atlas bundle regeneration and full source/evidence/amendment tests.
- JavaScript syntax validation.
- Chromium journeys across all six views.
- Search, source reader, URL state, relationship-layer toggles and keyboard section selection.
- Native chord-series verification.
- Mobile horizontal-overflow check.
- 1.5 MB uncompressed bundle ceiling.
- axe-core WCAG 2.2 AA checks on graph and reader views.
- GitHub Pages artifact upload and deployment.

### Deployed artifact inspection

The actual uploaded GitHub Pages artifact was downloaded and inspected after deployment:

- Artifact: github-pages
- Size: 190,410 bytes
- SHA-256: f2606fa4efb7912dfda730235d0a50184c23c7ec8b0d8ae1297c3fc06d8d45b7
- Contains the rendered explore page, ECharts 6.1.0 loader, Atlas JavaScript/CSS and generated bundle.
- Confirmed six view controls, both relationship toggles, native chord series and the expected data inventory.
- Bundle: 990,174 bytes uncompressed.

## Release links

- Public explorer: https://zharia.github.io/legal-za-south-africa-constitution/explore/
- Repository: https://github.com/zharia/legal-za-south-africa-constitution
- Product specification: docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md
- User guide: docs/CONSTITUTIONAL_ATLAS_USER_GUIDE.md
- Data model: docs/CONSTITUTIONAL_ATLAS_DATA_MODEL.md
- Release notes: docs/CONSTITUTIONAL_ATLAS_RELEASE_NOTES.md

## Known limitations — intentional and documented

1. The pinned English corpus is a historical source snapshot, not an authoritative consolidated statement of current law.
2. Reference extraction is conservative and syntactic; 125 is the number recognised by the supported rule set, not a claim of exhaustive discovery of every possible citation form.
3. Defined-term links are exact lexical occurrences, not an interpretation of contextual meaning.
4. The reader uses whole-section fragments where subsection boundaries cannot be resolved deterministically.
5. Amendment-effect descriptions are replay records, not verbatim quotations; each links to its primary enacted source and retains its manifest hash.
6. Ninety-seven effect-level commencement records remain unresolved from the in-scope sources.

The accepted Lean formalisation was not modified. No ordinary legislation, separate commencement instruments, regulations, judgments, case law, commentary, policy or inferred legal relationships were introduced.

## Maintenance

The implementation increment is closed. Future changes are maintenance-only: source refresh, evidence-backed extraction improvements, defect corrections, accessibility/performance regression and documentation updates. Any change to relationship semantics or schema requires an explicit versioned decision and regenerated evidence.
