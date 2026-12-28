# Constitutional formalisation status

**Date:** 28 December 2026  
**Status:** SOURCE-TO-MODEL FORMALISATION COMPLETE — exact-head CI PASSED.  
**Repository:** `zharia/legal-za-south-africa-constitution`

## Exclusive source boundary

Only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that amend it supply model content or proof premises. A reference within the constitutional text to another law or instrument remains an opaque textual dependency. No ordinary Acts, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy, administrative practice or external commentary may be imported.

## Current source-to-model inventory

| Inventory | Status |
|---|---:|
| Numbered constitutional clauses | 1,579 |
| Numbered clauses MODELLED | 1,579 |
| Numbered clauses PARTIAL | 0 |
| Clause/text records MODELLED | 1,620 |
| Clause/text records PARTIAL | 0 |
| Clause/text records UNASSESSED | 80 |
| Canonical section records | 243 |
| Canonical clause/text records | 1,700 |
| Standalone unnumbered operative text spans | 41 MODELLED |
| Chapter 2 audit rows | 239 MODELLED / 0 PARTIAL |
| Enacted constitutional Amendment Acts | 18 source-validated |
| Amendment effects | 101 linked to Lean declarations |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing constitutional provisions. U123, the Section 24(1) lead-in, is linked to the same source-only model and counted within its numbered clause.

## Bill of Rights completion

The former detailed-rights module and its ordinary-law, external-instrument and judgment-derived overlays remain quarantined under `archive/excluded-legal-research/`. The active `SouthAfricaConstitution/Rights.lean` models the Bill of Rights from constitutional text only. All 239 Chapter 2 audit rows are MODELLED, including the formerly partial rows in sections 12–35. The clause review log, clause coverage register, generated report and exact-parity remediation queues have been reconciled.

The active model preserves express holders, enumerated rights, conditions, exceptions and qualifications. Open-textured meaning and fact-specific application remain explicit inputs; no external legal test is invented to close a gap.

## Amendment lineage and source residuals

- The amendment replay records 101 ordered effects across 18 enacted constitutional Amendment Acts.
- Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered.
- Three pinned text-to-amendment discrepancies remain recorded: section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; Schedule 3 Part B item 3 / Fourteenth Amendment. Enacted amendment payloads are represented separately; historical pinned transcription is not silently rewritten.

## Accepted verification

Exact-head Lean workflow [52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286) passed on verification commit `20d5960ed3297771e915520ebeaaf5ff6c3beb0b`. All Lean build and repository-validation steps succeeded. Subsequent repository commits changed documentation and public navigation data/workflow only; the Lean inputs, source manifests, audit data and validators remained unchanged. The latest public-site build and deployment passed on site-content commit `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([Pages workflow 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)).

After acceptance, work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. No expansion into ordinary legislation, external instruments or case law is permitted.

See [PROGRESS.md](PROGRESS.md), [SCOPE_AUDIT.md](SCOPE_AUDIT.md) and [COVERAGE_REPORT.md](COVERAGE_REPORT.md).
