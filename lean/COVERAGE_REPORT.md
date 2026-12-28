# Constitutional formalisation coverage report

**Updated:** 28 December 2026  
**Status:** SOURCE-TO-MODEL FORMALISATION COMPLETE — exact-head verification pending.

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

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. The 41 MODELLED and 0 PARTIAL standalone unnumbered text records are separately counted above. U123 (the section 24(1) lead-in) is linked to the same source-only model and is counted within its numbered MODELLED clause, not counted twice.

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

All 1,579 numbered constitutional clauses are now classified MODELLED. The former detailed-rights module combined constitutional provisions with ordinary statutory/regulatory material and judgment-derived overlays; it remains quarantined. The replacement models are sourced only from the Constitution and enacted constitutional amendments.

Sections 7–11 and 36–39 retain source-bounded models. Section 9 represents subsections (1)–(5) directly from the constitutional text, leaving fairness and unlisted-ground qualification as open inputs. Section 38 models the five standing categories and the Constitution's open-textured appropriate-relief power without importing judicial remedial tests.

## Amendment lineage and source residuals

- The amendment replay records 101 ordered effects across 18 enacted constitutional Amendment Acts.
- Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered.
- Three pinned text-to-amendment discrepancies remain recorded: section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; Schedule 3 Part B item 3 / Fourteenth Amendment. The enacted amendment payloads are separately represented; the historical pinned transcription is not silently rewritten.

## Scope remediation

The active Lean module tree contains fifteen constitutional modules. The former detailed-rights and interpretation modules, case-law/current-law/health-consent/commencement research registers, and external authority matrices are preserved under `archive/excluded-legal-research/`; they are not active modules, ontology mappings, proof premises or CI inputs.

A targeted named-authority/statute scan across the active Lean modules and fourteen chapter clause-audit files found no remaining named case-law authorities or named ordinary statutes/regulations. This text scan is not a substitute for the remaining clause-by-clause semantic review.

The ontology and validation path have been narrowed to constitutional source records, amendment lineage, coverage, proof dependencies and scope governance. The Section 7(2) model keeps the four constitutional duty verbs distinct while leaving their detailed criteria opaque rather than importing external tests.

## Verification and completion gate

Completion is not certified. It requires:

1. Maintain the 1,579 numbered source-to-model records and 41 standalone unnumbered text models from constitutional text and enacted constitutional amendments alone; no PARTIAL operative clause remains.
2. Completing a declaration-by-declaration review of every remaining active Lean module and proof premise.
3. Regenerating clause/provision coverage from the reconciled source audits.
4. Passing exact-head Lean CI, including source, amendment, coverage, ontology and scope validators.

A successful build or a zero-PARTIAL counter cannot substitute for source conformity. The current 1,620 / 0 / 80 inventory is the source-to-model coverage status; the 80 UNASSESSED records are non-operative metadata/structural/superseded records, not missing constitutional provisions.
