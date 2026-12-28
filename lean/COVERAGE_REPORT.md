# Constitutional formalisation coverage report

**Updated:** 28 December 2026  
**Status:** VERIFIED — source-to-model formalisation complete; exact-head Lean CI passed.

## Exclusive source boundary

This report covers only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that alter it. Ordinary legislation, subordinate legislation, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy and external commentary are excluded. A reference in constitutional text to another law or instrument remains an opaque dependency; its contents are not modelled.

## Current coverage

| Inventory | Current result |
|---|---:|
| Numbered constitutional clauses | 1,579 |
| Numbered clauses MODELLED | 1,579 |
| Numbered clauses PARTIAL | 0 |
| Clause/text records MODELLED | 1,620 |
| Clause/text records PARTIAL | 0 |
| Clause/text records UNASSESSED | 80 |
| Canonical section records | 243 |
| Canonical clause/text records | 1,700 |
| Unnumbered constitutional source spans | 124 classified |
| Enacted constitutional Amendment Acts | 18 source-validated |
| Amendment effects | 101 linked to Lean declarations |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. The 41 MODELLED and 0 PARTIAL standalone unnumbered text records are separately counted above. U123 (the section 24(1) lead-in) is linked to the same source-only model and counted within its numbered MODELLED clause, not counted twice.

## Numbered clause status by chapter

| Chapter | MODELLED | PARTIAL |
|---|---:|---:|
| Chapter 1 — Founding Provisions | 24 | 0 |
| Chapter 2 — Bill of Rights | 239 | 0 |
| Chapter 3 — Co-operative Government | 22 | 0 |
| Chapter 4 — Parliament | 320 | 0 |
| Chapter 5 — The President and National Executive | 97 | 0 |
| Chapter 6 — Provinces | 288 | 0 |
| Chapter 7 — Local Government | 103 | 0 |
| Chapter 8 — Courts and Administration of Justice | 124 | 0 |
| Chapter 9 — State Institutions Supporting Constitutional Democracy | 84 | 0 |
| Chapter 10 — Public Administration | 63 | 0 |
| Chapter 11 — Security Services | 72 | 0 |
| Chapter 12 — Traditional Leaders | 7 | 0 |
| Chapter 13 — Finance | 112 | 0 |
| Chapter 14 — General Provisions | 24 | 0 |
| **Total** | **1,579** | **0** |

All 1,579 numbered constitutional clauses are MODELLED; no PARTIAL numbered clause remains. Every active model is bounded to the Constitution and the enacted constitutional amendments that alter it.

Sections 7–11 and 36–39 retain source-bounded models. Section 9 represents subsections (1)–(5) directly from the constitutional text, leaving fairness and unlisted-ground qualification as open inputs. Section 38 models the five standing categories and the Constitution's open-textured appropriate-relief power without importing judicial remedial tests.

## Amendment lineage and source residuals

- The amendment replay records 101 ordered effects across 18 enacted constitutional Amendment Acts.
- Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered.
- Three pinned text-to-amendment discrepancies remain recorded: section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; Schedule 3 Part B item 3 / Fourteenth Amendment. The enacted amendment payloads are separately represented; the historical pinned transcription is not silently rewritten.

## Source and model integrity

The active Lean module tree contains the fourteen constitutional domain modules and their root aggregation. Source manifests, amendment replay records, clause audits, schedule audits, ontology mappings and proof-dependency checks are all restricted to constitutional text and its enacted amendments. Historical research material is excluded from active model and CI inputs.

## Verification and completion gate

Source-to-model formalisation is complete: all 1,579 numbered clauses and 41 standalone unnumbered operative text spans are MODELLED, with no PARTIAL operative clause remaining. The 80 UNASSESSED records are non-operative annotations, a structural caption and a superseded placeholder.

Exact-head Lean CI passed on verification commit `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046` ([run 52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333)); all build and repository-validation steps succeeded. Current `master` is `280f328214addfd874bd010ebeaaf5ff6c3beb0b`, with only a subsequent `pages/project.md` copy change. The current-head Pages build and deployment passed ([run 52319187888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319187888)). Further work is maintenance only: demonstrable source-transcription corrections, existing-proof improvements, amendment-lineage integrity and validator maintenance.

The current 1,620 / 0 / 80 inventory is the reconciled source-to-model status; it does not authorise expansion into ordinary legislation, external instruments or case law.
