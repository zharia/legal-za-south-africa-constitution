# Golden Path — constitutional formalisation maintenance

**Status:** the Constitution's source-to-model formalisation is complete. This document now governs maintenance only; it is not an open-ended clause-expansion plan.

## Sole source boundary

The source object is the Constitution of the Republic of South Africa, 1996, together with the provisions of enacted constitutional Amendment Acts that alter it. This includes the Preamble, Chapters 1–14, numbered and unnumbered operative text, Schedules 1–7, Annexures A–D, express transitional text and amendment lineage.

Exclude ordinary Acts, regulations, proclamations, notices, errata, separate commencement instruments, case law, commentary, policy, administrative practice and factual-compliance research. A constitutional reference to another law or instrument remains an opaque textual dependency. Proposed amendment Bills are not enacted amendments.

## Completed baseline

The [final scope and completion ledger](FINAL_SCOPE_AND_COMPLETION_LEDGER.md) is authoritative.

- 1,579 numbered clauses MODELLED; zero PARTIAL.
- Ten schedules and four annexures covered.
- Eighteen enacted constitutional Amendment Act sources validated.
- 101 amendment-effect records linked to Lean declarations.
- 124 unnumbered source spans classified.
- 243 canonical section records and 1,700 canonical clause/text records validated.
- Semantic inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 unassessed records are non-operative annotations, one structural caption and one superseded placeholder.
- Four commencement records are stated by Amendment Act text; 97 commencement dates remain unresolved because the Amendment Act texts do not establish them.
- Six pinned English source-heading defects remain explicitly recorded.

## Verified build position

Workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed all 33 build jobs on commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. Following the final documentation reconciliation, exact-head workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806) succeeded on commit `905945f9631dc435058d68e8ace639ff6b147e7f`.

## Permitted maintenance gates

No new constitutional clause or schedule expansion is queued. Future work must be tied to one of these demonstrable defects:

1. **Constitutional source transcription:** correct a precisely identified mismatch between a pinned constitutional source transcription and the Constitution or an enacted constitutional Amendment Act. Preserve the historical source and document the transformation.
2. **Existing proof quality:** improve or correct a proof for an already-modelled constitutional condition. The proof must not strengthen the source text or invent obligations.
3. **Amendment lineage:** reconcile an amendment's exact enacted payload, target, chronological effect and resulting constitutional text. Use only the relevant constitutional Amendment Act and constitutional text.
4. **Validator integrity:** maintain source manifests, clause/schedule coverage, amendment replay, import-boundary checks and reproducible reports. Never weaken a guard merely to obtain a green build.

## Required method

For every maintenance change:

- State the exact constitutional provision, schedule, annexure or amendment-effect record affected.
- Identify the source text and the specific defect; do not rely on a model declaration as proof of its own correctness.
- Preserve the distinction between enacted text, historical source transcription, amendment effect and unresolved source uncertainty.
- Keep external references opaque. Do not retrieve or interpret the referenced external material.
- Update the relevant audit, validator and generated report together.
- Run the complete exact-head Lean and repository validation suite.
- Update [WORKSTREAM_HANDOFF.md](WORKSTREAM_HANDOFF.md), [PROGRESS.md](PROGRESS.md), [MILESTONES.md](../MILESTONES.md) and README where relevant.

## Residuals that must remain unresolved

- Ninety-seven commencement dates not established by the Amendment Act texts. Do not consult separate commencement instruments.
- Six pinned English heading defects, which remain visible in the source baseline and generated index.
- Eighty non-operative semantic annotation/structure/history records classified UNASSESSED. They are not missing operative clauses.
- The 108-cell Section 7(2) contextual assessment matrix is not a source-to-model completion gate. Do not import case law or invent factual applicability/discharge outcomes.

## Stop condition

Do not create work merely to keep the project active. If no concrete source transcription, proof, amendment-lineage or validator defect is demonstrated, the formalisation remains complete and no further change is warranted.


## 28 December 2026 — final maintenance-document CI verification

Lean workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) completed successfully on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. A commit comparison from that verified head to the later documentation head `ea62be6bdb32c34a21f3211241006d927001aa58` shows seven subsequent commits touching only `README.md` and Markdown documentation records; no Lean source, source manifest, amendment replay or validator code changed. The final documentation head therefore contains the same Lean implementation and validation logic as the successful workflow head.
