> **Current scope and status (28 December 2026):** This file is an archival chronology. Its older entries include superseded exploratory notes and work outside the present constitutional workstream; they are not current tasks or authority to expand scope. The active project is complete at source-to-model level for the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it. No numbered constitutional clause remains PARTIAL. Exact-head Lean CI passed on verification commit `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([run 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)); subsequent commits changed documentation and public navigation data/workflow only; the latest Pages deployment passed on site-content commit `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([run 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)). The source-to-model formalisation remains complete. Current maintenance work remains restricted to demonstrated source transcription corrections, existing-proof improvements, amendment-lineage integrity and validator maintenance; the newly approved Constitutional Atlas is a separate public-product programme increment documented below. See the [definitive completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md) and [maintenance handoff](lean/WORKSTREAM_HANDOFF.md). Ordinary legislation, external instruments and case law are excluded.


## 28 December 2026 — Constitutional Atlas programme increment approved for planning

The next public-product workstream is the Constitutional Atlas: an integrated ECharts experience for exploring the Constitution's hierarchy, exact text, explicit relationships and enacted amendment lineage. The complete product specification, canonical data contracts, relationship semantics, UX behaviour, accessibility/performance/security requirements, CI gates, release checklist and eight-sprint programme are recorded in [docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md](docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md).

The programme is planned as eight two-week sprints (16 weeks): S1 contract and design lock; S2 canonical hierarchy and text fragments; S3 verified relationships and amendment data; S4 Atlas graph and application state; S5 section reader and structural explorer; S6 amendment timeline, chapter matrix and chord; S7 integration, accessibility, responsive behaviour and performance; S8 release, public acceptance and handoff.

**Status: COMPLETE AND DEPLOYED — all eight sprints passed deterministic data, provenance, browser, accessibility, performance and public deployment acceptance.** The specification explicitly preserves the existing constitutional scope and accepted Lean formalisation. Production relationships must be evidence-backed and limited to explicit constitutional cross-references, verified constitutional defined-term occurrences and enacted constitutional amendment effects. Existing editorial pathways remain separate and excluded from legal relationship counts. The 97 unresolved commencement dates remain unresolved. The ECharts dependency has been upgraded to 6.1.0 to use the native chord series introduced in 6.0.0.

No branch or pull request is part of this programme baseline. Delivery is planned directly on `master`, consistent with repository operating instructions. Each sprint must update the execution log in the programme document and this chronology with commit and CI evidence.


## 28 December 2026 — Constitutional Atlas implementation commenced

Implementation was completed directly on `master`. The released increment includes:

- Deterministic source-spanned bundle for all 14 chapters and 244 canonical section entries (1–243 plus 230A).
- 125 extracted explicit section-reference records with source line evidence; zero unresolved targets in this extraction pass. The three terms expressly defined in section 239 have 192 exact occurrence records with definition and occurrence evidence. The three terms expressly defined in section 239 have 192 exact occurrence records, each with definition and occurrence evidence. This is a conservative syntactic baseline, not a claim of exhaustive reference discovery.
- All 18 enacted constitutional Amendment Acts and 101 replay effects; 72 effects have a numbered section target; 97 effect-level commencement records remain unresolved. All 18 Amendment Act records include manifest SHA-256 and source-verification status.
- Six ECharts views: relationship neighbourhood graph, structural sunburst, exact-source reader, amendment chronology, chapter matrix and directed chapter chord-style graph.
- Shared section/chapter/amendment selection, query-string state, source inspector, exact evidence links and semantic section navigation.
- Deterministic generator, provenance/inventory test suite, user guide, data-model specification and implementation execution log.

The generated bundle and application are deployed. Pages run 52339695950 passed all build, deterministic data, browser, mobile, accessibility and deployment gates. The uploaded artifact was downloaded and inspected; see [the final execution log](docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md). See [the execution log](docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md).

Implementation qualification: the chapter chord view uses the native ECharts chord series in the 6.1.0 pin. The source reader deliberately uses whole-section fragments where subsection boundaries cannot be parsed deterministically. No thematic or inferred relationship edges are introduced.


## 28 December 2026 — Constitutional Atlas 1.0.0 released

**Status: COMPLETE AND DEPLOYED.** Eight sprints / sixteen-week programme completed in one implementation cycle.

- Release commit for deployed site assets: fed1b2786a1b4603a263aa4392164f8c0e029303
- Final documentation head follows on master.
- Pages build/deployment and browser acceptance: [run 52339695950](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52339695950)
- Public explorer: https://zharia.github.io/legal-za-south-africa-constitution/explore/
- Deployed artifact: 190,410 bytes; SHA-256 f2606fa4efb7912dfda730235d0a50184c23c7ec8b0d8ae1297c3fc06d8d45b7.
- Atlas bundle: 990,174 bytes; 244 sections; 125 explicit references; 192 defined-term occurrences; 18 Amendment Acts; 101 replay effects; 97 unresolved commencement records.

The build, deterministic generator, source/evidence tests, Chromium six-view journeys, keyboard path, mobile overflow, 1.5 MB bundle budget, axe-core WCAG 2.2 AA graph/reader checks and GitHub Pages deployment all passed. The deployed artifact was downloaded and inspected. The programme is closed; subsequent work is maintenance-only.


## 28 December 2026 — Main navigation scrolling defect corrected

The main menu's chapter/provision list now receives a definite viewport-constrained scrollport on desktop. On narrow/short screens, the project-navigation column and constitutional content column remain independently reachable, including the schedules and annexures. The menu heading/footer remain in place, and the page behind the open menu remains locked. Chromium regression coverage now checks desktop 1440×800 and short mobile 390×640, including access to the final chapter/appendix entries and the close control. See the maintenance entry in docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md. The Pages workflow is the acceptance gate.


## 28 December 2026 — Constitutional Atlas structure and reader redesign

Replaced the cluttered all-provision sunburst with a navigable fourteen-chapter index and provision directory. Provision selection now opens the exact section in the in-app reader, preserving `view` and `section` URL state. The reader renders source material as structured constitutional prose, nested lists and tables rather than raw Markdown, and retains exact source provenance separately. Chromium acceptance now covers deep-linked section 28, nested paragraph rendering, exact source lines and the section 37 table. See `docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md` for implementation and acceptance details.
