> **Current scope and status (28 December 2026):** This file is an archival chronology. Its older entries include superseded exploratory notes and work outside the present constitutional workstream; they are not current tasks or authority to expand scope. The active project is complete at source-to-model level for the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it. No numbered constitutional clause remains PARTIAL. Exact-head Lean CI passed on verification commit `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([run 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)); subsequent commits changed documentation and public navigation data/workflow only; the latest Pages deployment passed on site-content commit `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([run 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)). The source-to-model formalisation remains complete. Current maintenance work remains restricted to demonstrated source transcription corrections, existing-proof improvements, amendment-lineage integrity and validator maintenance; the newly approved Constitutional Atlas is a separate public-product programme increment documented below. See the [definitive completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md) and [maintenance handoff](lean/WORKSTREAM_HANDOFF.md). Ordinary legislation, external instruments and case law are excluded.


## 28 December 2026 — Constitutional Atlas programme increment approved for planning

The next public-product workstream is the Constitutional Atlas: an integrated ECharts experience for exploring the Constitution's hierarchy, exact text, explicit relationships and enacted amendment lineage. The complete product specification, canonical data contracts, relationship semantics, UX behaviour, accessibility/performance/security requirements, CI gates, release checklist and eight-sprint programme are recorded in [docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md](docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md).

The programme is planned as eight two-week sprints (16 weeks): S1 contract and design lock; S2 canonical hierarchy and text fragments; S3 verified relationships and amendment data; S4 Atlas graph and application state; S5 section reader and structural explorer; S6 amendment timeline, chapter matrix and chord; S7 integration, accessibility, responsive behaviour and performance; S8 release, public acceptance and handoff.

**Status: IMPLEMENTING — the generated data foundation, deterministic generator, provenance tests and six-view ECharts 6.1.0 application, including the native chord series, have been committed; exact-head CI and public acceptance are pending.** The specification explicitly preserves the existing constitutional scope and accepted Lean formalisation. Production relationships must be evidence-backed and limited to explicit constitutional cross-references, verified constitutional defined-term occurrences and enacted constitutional amendment effects. Existing editorial pathways remain separate and excluded from legal relationship counts. The 97 unresolved commencement dates remain unresolved. The ECharts dependency has been upgraded to 6.1.0 to use the native chord series introduced in 6.0.0.

No branch or pull request is part of this programme baseline. Delivery is planned directly on `master`, consistent with repository operating instructions. Each sprint must update the execution log in the programme document and this chronology with commit and CI evidence.


## 28 December 2026 — Constitutional Atlas implementation commenced

Implementation is underway directly on `master`. The first integrated data and application increment now includes:

- Deterministic source-spanned bundle for all 14 chapters and 244 canonical section entries (1–243 plus 230A).
- 125 extracted explicit section-reference records with source line evidence; zero unresolved targets in this extraction pass. The three terms expressly defined in section 239 have 193 exact occurrence records, each with definition and occurrence evidence. This is a conservative syntactic baseline, not a claim of exhaustive reference discovery.
- All 18 enacted constitutional Amendment Acts and 101 replay effects; 72 effects have a numbered section target; 97 effect-level commencement records remain unresolved.
- Six ECharts views: relationship neighbourhood graph, structural sunburst, exact-source reader, amendment chronology, chapter matrix and directed chapter chord-style graph.
- Shared section/chapter/amendment selection, query-string state, source inspector, exact evidence links and semantic section navigation.
- Deterministic generator, provenance/inventory test suite, user guide, data-model specification and implementation execution log.

The generated bundle and application are committed. The Pages workflow now checks deterministic regeneration, section/evidence/amendment invariants and JavaScript syntax. This milestone remains **in verification** until exact-head CI passes and the deployed application is inspected. See [the execution log](docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md).

Implementation qualification: the chapter chord view uses the native ECharts chord series in the 6.1.0 pin. The source reader deliberately uses whole-section fragments where subsection boundaries cannot be parsed deterministically. No thematic or inferred relationship edges are introduced.
