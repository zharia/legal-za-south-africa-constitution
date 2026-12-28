# Repository inventory and artefact map

**Snapshot date:** 22 December 2026 — post-replay documentation audit  
**Execution branch:** `master`  
**Purpose:** initial M0 inventory of the constitutional source corpus, formal model, legal/audit registers, ontology, website and verification/deployment machinery.

This is a navigational inventory, not a certification that every source, translation, legal instrument, declaration or published asset has been fully reviewed. Detailed status belongs in the linked canonical registers.

## 0. Current verified milestone

The chronological replay contains 101 ordered effects across the First through Eighteenth Amendment Acts. The three Sixth Amendment clause-model gaps A06-02/A06-03/A06-04 are now closed in the replay and guarded by explicit Lean declaration checks. The Eighteenth Amendment's section 6 changes are represented in the Lean model and replay; its commencement-date discrepancy remains unresolved and is not silently normalised.

The current formalisation baseline remains 1,700 clause/text records: 64 MODELLED, 1,556 PARTIAL and 80 UNASSESSED, with 243 section headings separately indexed. This is not a complete semantic formalisation. The 33-file English source snapshot is hash-pinned; separate source provenance and legal-instrument hash coverage remains a distinct task. See `FORMALISATION_RECON_AUDIT.md`, `AMENDMENT_REPLAY.tsv` and `AMENDMENT_COMMENCEMENT_AUDIT.md`.

## 1. Repository structure

| Area | Location | Contents / role | Canonical control |
|---|---|---|---|
| Constitutional language corpora | `en/`, `af/`, `nr/`, `nso/`, `ss/`, `st/`, `tn/`, `ts/`, `ve/`, `xh/`, `zu/` | Eleven textual-language directories, each carrying chapter and schedule material. The English corpus is the formalisation baseline. | `lean/SOURCE_MANIFEST.tsv`; language-by-language completeness and provenance audit remains M1 work. |
| Formal model | `lean/SouthAfricaConstitution.lean`, `lean/SouthAfricaConstitution/**/*.lean` | Lean 4 model, domain modules, schedule models, detailed rights and theorem declarations. | `lean/lakefile.toml`, `lean/lean-toolchain`, `lean/PROGRESS.md`, `lean/FORMALISATION_RECON_AUDIT.md`. |
| Clause/provision inventory | `lean/PROVISION_COVERAGE.tsv`, `lean/CLAUSE_COVERAGE.tsv`, `lean/PROVISION_VARIANTS.tsv` | Section index, source-span register and suffix-bearing provision identities. | `lean/scripts/check-provision-index.sh`, `check-clause-coverage.py`, generators and CI. |
| Chapter audits | `lean/CHAPTER1_CLAUSE_AUDIT.tsv` through `CHAPTER14_CLAUSE_AUDIT.tsv` | Fourteen clause-level source-to-model audit ledgers. | Chapter-specific validators in `lean/scripts/`. |
| Schedule and annexure source inventory | `lean/SCHEDULE_COVERAGE.tsv`, `lean/SCHEDULE1_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE2_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE3_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE45_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE6_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE1A_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE6AB_CLAUSE_AUDIT.tsv`, `lean/SCHEDULE7_CLAUSE_AUDIT.tsv` | Ten schedule files and four annexures are inventoried with source line counts and model links. Schedule 1 has six MODELLED textual items but remains PARTIAL; Schedule 2 has six MODELLED oath items; Schedule 3 has thirteen PARTIAL election items; Schedules 4–5 have 83 PARTIAL functional-area entries; Schedule 6 has four MODELLED and twenty-four PARTIAL items; Schedule 1A, Schedules 6A/6B, Schedule 7 and Annexures A–D retain bounded partial/source or lifecycle audits. All fourteen schedule/annexure source files have item-level or bounded audits, while schedule-level completion and current-law checks remain open. | `lean/scripts/check-schedule-coverage.py`; CI also checks ontology mapping. |
| Unnumbered source audit | `lean/UNNUMBERED_TEXT_REGISTER.tsv` | Classifies 121 unnumbered source spans, preserving provenance notes and operative-text dispositions. | `lean/scripts/check-unnumbered-text-register.py`. |
| Amendment and temporal audit | `lean/AMENDMENT_REGISTER.md`, `lean/AMENDMENT_COMMENCEMENT_AUDIT.md`, `lean/CURRENT_LAW_SOURCE_AUDIT.md` | Enacted amendment inventory, commencement/transition review and current-law source discrepancies. | `lean/scripts/check-amendment-register.py`; M2 acceptance criteria. |
| Authority and interpretation | `lean/CASE_LAW_REGISTER.tsv`, `lean/INTERPRETATION_REGISTER.md` | Bounded case-law propositions, court/judgment status, interpretive methods and open-textured standards. | `lean/scripts/check-case-law-register.py`; M4. |
| Rights/duty methodology | `lean/SECTION7_DUTY_MATRIX.tsv`, `lean/SECTION7_DUTY_FRAMEWORK.tsv`, `lean/SECTION7_METHOD.md` | Right/duty context matrix and the four distinct section 7(2) duties. | `check-section7-matrix.py`, `check-section7-framework.py`; 108 contextual assessments remain open. |
| Proof and trust records | `lean/THEOREM_DEPENDENCIES.md`, `lean/BUILD_AND_TRUST.md` | Selected theorem/declaration dependencies, proof assumptions and reproducibility limits. | `lean/scripts/check-theorem-dependencies.py`; exhaustive dependency DAG remains M5 work. |
| Ontology | `ontology/` | Canonical conceptual ontology, stable term index and mapping register. | `lean/scripts/check-ontology.py`; M0/M3/M4/M5 ontology-impact checks. |
| Governance and progress | `AGENTS.md`, `MILESTONES.md`, `lean/PROGRESS.md`, `lean/FORMALIZATION_STATUS.md`, `lean/STATUS_VOCABULARY.md` | SOP, ordered milestone plan, working progress ledger, formalisation checklist and cross-register status semantics. | `MILESTONES.md` is the ordered project tracker; Issues are currently disabled. |
| Public website | `_config.yml`, `_configs/`, `_data/`, `_includes/`, `_layouts/`, `_source/`, `pages/`, `css/`, `download/`, `index.md` | Jekyll website, navigation/data, page content, styles and downloadable/public assets. | `.github/workflows/pages.yml` and `deploy-ftp-ssh.yml`; publication and claim alignment is M7. |
| Build and deployment | `.github/workflows/`, `lean/scripts/`, `Gemfile`, `Gemfile.lock` | Lean build/guards, Pages build and deployment workflows, source/register validators and generators. | CI workflow files and their job results. |

## 2. Source-language snapshot

The repository contains eleven textual-language directories: English, Afrikaans, isiNdebele, Sepedi, Sesotho, siSwati, Setswana, Xitsonga, Tshivenda, isiXhosa and isiZulu. The directory names are legacy ISO-style abbreviations. A directory-entry comparison confirms that all eleven language directories contain the same chapter, schedule, annexure and index filenames; the English directory alone additionally contains an `audio/` subdirectory. This is only structural parity: it does not establish that each translation is complete, authoritative, current or aligned clause-for-clause with the English baseline.

The English corpus is pinned by `lean/SOURCE_MANIFEST.tsv` to baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`, with 33 source-file Git object identities verified by CI. The repository's current language set reflects the pre-South-African-Sign-Language textual corpus; no twelfth textual-language directory is represented in this inventory. M1 must determine the provenance, completeness and legally relevant status of each available language corpus, without assuming that a signed language has a directly equivalent written text corpus.

## 3. Formalisation and audit snapshot

As recorded in the canonical generated clause register on this date:

- 243 section-heading records remain **UNASSESSED**.
- 1,700 clause/text records comprise 1,556 **PARTIAL**, 64 **MODELLED** and 80 **UNASSESSED** records.
- The fourteen numbered chapter audits contain 1,579 rows: 1,555 **PARTIAL** and 24 **MODELLED**.
- Of the 121 unnumbered spans, 40 are **MODELLED** and one **PARTIAL** through explicit source-to-model reconciliation; the remaining 80 are **UNASSESSED** metadata, structural or superseded-source records.
- The section 7(2) matrix has 108 right/duty pairs; contextual legal assessment and factual discharge assessment remain outstanding.
- The source baseline remains historical English text, not a complete consolidated statement of current law.

These counts are a dated snapshot. Recompute them from the canonical registers before using them in a public claim or changing a milestone status.

## 4. Ontology mapping snapshot

The canonical ontology currently defines 30 entity concepts and 22 relationships. `ontology/TERMS.tsv` is the machine-readable entity index. `ontology/MAPPING_REGISTER.tsv` contains 68 mappings: 50 register/document mappings and 18 declaration-linked mappings, including the section 160 voting, legislative-criteria, by-law, open-proceedings and participation models. It records repository registers, audits, documentation, foundational modules and selected clause-level declarations. Its validator requires mappings for every Lean source module and the principal canonical registers.

The mappings remain incomplete rather than exhaustive. The section 160 mapping is an initial clause-level declaration mapping; further material predicates, structures, legal propositions and theorems must be progressively mapped as their semantic work is completed. Do not mark a concept as fully implemented merely because its containing module has a mapping.

## 5. Verification and publication

- Lean CI builds the constitutional model and runs source-baseline, provision, amendment, chapter-audit, section 7(2), theorem-dependency, ontology and generated-report guards.
- The Jekyll/Pages and FTP/SSH deployment workflows are separate from Lean verification.
- A successful Lean build establishes compilation and declared guard success; it does not establish legal currency, doctrinal completeness or semantic coverage.
- A successful website deployment does not certify the correctness or completeness of the public legal content.
- GitHub Issues are disabled in this repository (API response HTTP 410). Until enabled, the milestone plan and canonical registers are the actionable work queue.

## 6. Outstanding inventory work

1. Complete language-by-language source provenance and completeness review, including translation alignment and source-date evidence.
2. Inventory all generated website artefacts and reconcile their public legal claims with the formalisation status.
3. Verify that every source, model, audit, authority, build and publication artefact has an appropriate ontology mapping where it expresses a reusable domain concept.
4. Continue reconciling status statements across `README.md`, `lean/README.md`, `FORMALIZATION_STATUS.md`, `PROGRESS.md` and generated reports; this audit updates the principal summaries, while generated coverage reports must be regenerated by their prescribed scripts.
5. Keep this inventory current when repository structure, canonical registers, workflows or publication architecture materially changes.


## Constitutional Atlas implementation artefacts — 28 December 2026

- `docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md` — approved eight-sprint programme and product specification.
- `docs/CONSTITUTIONAL_ATLAS_USER_GUIDE.md` — public interaction and limitation guide.
- `docs/CONSTITUTIONAL_ATLAS_DATA_MODEL.md` — generated bundle schema and relationship evidence semantics.
- `docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md` — implementation progress and verification record.
- `scripts/build-constitutional-atlas.py` — deterministic source/register-to-bundle generator.
- `scripts/test-constitutional-atlas.py` — inventory, source-span, evidence, amendment and aggregate tests.
- `pages/assets/data/atlas/atlas-bundle.json` — generated Atlas data.
- `pages/assets/js/constitution-atlas.js` and `pages/assets/css/constitutional-atlas.css` — six-view public application.

- `scripts/test-constitutional-atlas-browser.js` — Chromium journeys across all six views, search/deep links, relationship toggles, mobile layout and WCAG checks.

- `docs/CONSTITUTIONAL_ATLAS_RELEASE_NOTES.md` — released 1.0.0 feature inventory, source limitations and acceptance evidence.
