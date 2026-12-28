# Constitutional formalisation — maintenance handoff

**Date:** 28 December 2026  
**Repository:** `zharia/legal-za-south-africa-constitution`  
**Status:** source-to-model formalisation complete.

## Governing boundary

The sole source object is the Constitution of the Republic of South Africa, 1996, together with the provisions of enacted constitutional Amendment Acts that alter it. This includes the Preamble, Chapters 1–14, numbered and unnumbered operative text, Schedules 1–7, Annexures A–D, express transitional text and amendment lineage.

Do not research, retrieve, model or audit ordinary Acts, regulations, proclamations, notices, errata, separate commencement instruments, case law, commentary, policy, administrative practice or factual compliance. A reference in constitutional text to another law or instrument remains an opaque textual dependency. Proposed amendment Bills are not enacted amendments.

Continue directly on `master`. Do not create branches or pull requests. Do not reopen completed provisions or ask the user to say “continue”.

## Verified completion baseline

The definitive inventory is in [FINAL_SCOPE_AND_COMPLETION_LEDGER.md](FINAL_SCOPE_AND_COMPLETION_LEDGER.md).

- 1,579/1,579 numbered constitutional clauses MODELLED; zero PARTIAL across all fourteen chapters.
- All ten schedules and four annexures have bounded source-to-model coverage.
- All eighteen enacted constitutional Amendment Act sources and all 101 amendment-effect records validate.
- All 124 unnumbered source spans are classified: 44 operative reconciliations, 78 amendment-provenance annotations, one structural caption and one superseded placeholder.
- All 243 canonical section records and 1,700 canonical clause/text records validate.
- Semantic inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 are non-operative annotations, a caption and a superseded placeholder—not missing operative clauses.
- All 101 amendment anchors resolve within the fourteen canonical constitutional modules.
- Four commencement records are stated by Amendment Act text; 97 dates remain unresolved where the Amendment Act text does not establish them.
- Six pinned English source-heading defects remain registered. Do not silently rewrite the pinned historical source.

## Exact-head verification

- Workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed all 33 build jobs on commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`.
- After the subsequent documentation commits, exact-head Lean workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806) completed successfully on commit `905945f9631dc435058d68e8ace639ff6b147e7f`. Its workflow job concluded successfully.

- Three pinned text-to-amendment discrepancies remain explicitly recorded: section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; and Schedule 3 Part B item 3 / Fourteenth Amendment. The amendment payloads are represented in the model; the pinned historical corpus is not silently rewritten.

## Permitted remaining work

There is no remaining PARTIAL numbered constitutional provision. Do not undertake further clause expansion. Work only when there is a demonstrable item in one of these categories:

1. **Source transcription correction:** identify the exact constitutional source span and the pinned transcription defect; preserve provenance and record an explicit correction rather than silently editing history.
2. **Existing proof improvement:** strengthen or correct a proof of a constitutional condition already represented. Do not add requirements not stated by constitutional text.
3. **Amendment-lineage integrity:** verify the exact Amendment Act payload, target provision, sequence, deletion/substitution/insertion effect and resulting constitutional state using only the Constitution and the relevant enacted constitutional Amendment Act text.
4. **Validator maintenance:** repair source, coverage, amendment, import-boundary or report validators without weakening their acceptance criteria or expanding source scope.

## Explicit residuals

- The 97 unresolved commencement dates stay unresolved. Do not consult the instruments to which the Amendment Acts may refer.
- Six pinned English heading defects remain recorded; do not silently mutate the pinned source.
- The 80 UNASSESSED semantic records are non-operative source metadata/structure/history, not unfinished operative constitutional provisions.
- The 108-cell Section 7(2) contextual matrix is not a source-to-model completion gate. Do not import judicial doctrine or invent factual outcomes.

## Restart procedure

1. Read this handoff and [FINAL_SCOPE_AND_COMPLETION_LEDGER.md](FINAL_SCOPE_AND_COMPLETION_LEDGER.md).
2. Inspect the exact repository head and current workflow result before making a change.
3. Select only a concrete, evidenced item from the four permitted maintenance categories.
4. Update the relevant audit/validator and this handoff, [PROGRESS.md](PROGRESS.md), [MILESTONES.md](../MILESTONES.md) and README as appropriate.
5. Run the exact-head validation suite. Report the commit and workflow result; never infer success from a local build or an earlier commit.

**Completion remains complete unless a specific source, proof, lineage or validator defect is demonstrated.**


## 28 December 2026 — final maintenance-document CI verification

Lean workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) completed successfully on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. A commit comparison from that verified head to the later documentation head `ea62be6bdb32c34a21f3211241006d927001aa58` shows seven subsequent commits touching only `README.md` and Markdown documentation records; no Lean source, source manifest, amendment replay or validator code changed. The final documentation head therefore contains the same Lean implementation and validation logic as the successful workflow head.
