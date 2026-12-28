# Final constitutional formalisation and scope ledger

**Status:** complete at source-to-model level, verified by exact-head CI.

**Repository:** `zharia/legal-za-south-africa-constitution`

**Verified master commit:** `9392909cd963240d6163d4382d39e13a0a1bbd0e`

**Verification:** [Lean workflow 10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497), successful; 33 build jobs; workflow head SHA matches the verified master commit.

## Completed inventory

| Constitutional source unit | Verified result |
|---|---:|
| Numbered clauses, Chapters 1–14 | 1,579 MODELLED; 0 PARTIAL |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |
| Constitutional Amendment Acts | 18/18 source-validated |
| Amendment effects | 101/101 linked to Lean declarations |
| Unnumbered source spans | 124/124 classified |
| Canonical section records | 243 validated |
| Canonical clause/text records | 1,700 validated |
| Semantic inventory | 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED |
| Remediation queue | 0 PARTIAL numbered provisions; exact audit parity |

All fourteen chapter validators, the amendment source validator, schedule/annexure checks, source baseline, import-boundary checks and reproducible coverage report passed.

## Explicit residuals—not missing operative clauses

1. **Commencement:** 97 amendment commencement dates are not established by the relevant Amendment Act texts. Four commencement records are stated by Amendment Act text. The unresolved dates must remain unresolved within this source boundary; do not consult separate proclamations or commencement notices.
2. **Pinned English headings:** six source-heading defects remain recorded in `SOURCE_BASELINE.md`. The canonical section index and clause content are covered; the pinned source is not silently altered.
3. **Semantic annotations:** the 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not operative clauses awaiting formalisation.
3. **Pinned text-to-amendment discrepancies:** three differences remain explicitly recorded in `SOURCE_BASELINE.md`: the pinned section 6 language list predates the Eighteenth Amendment's substituted list; the pinned section 169(2) wording differs from the Seventeenth Amendment's replacement payload; and the pinned Schedule 3 Part B item 3 transcription omits the qualifying-new-party democratic exception in the Fourteenth Amendment's substituted text. The enacted amendment payloads are separately represented in the amendment lineage/model; the historical pinned transcription is not silently rewritten. These are source-transcription reconciliation notes, not missing operative clause models.

4. **Section 7(2) contextual assessment:** a separate 108-cell matrix records possible right/duty/context assessment pairs. All contextual applicability and discharge outcomes remain unassessed because no bounded factual case is supplied. This is not a missing source-to-model clause: the constitutional general duty and its right-specific nature are represented separately. Do not invent factual findings or import case law to close this queue as part of this workstream.

## Source boundary

The only sources admitted for this completion are:

- The Constitution of the Republic of South Africa, 1996, as represented by the pinned constitutional source corpus.
- The eighteen enacted Acts amending the Constitution, used to model constitutional textual changes and amendment lineage.

The following are excluded: ordinary Acts, subordinate legislation, regulations, separate commencement proclamations/notices, case law, policies, administrative practice and external explanatory materials. An external instrument named in constitutional text remains an opaque reference; its contents are not imported.

## Completion meaning

“Complete” means every numbered operative constitutional clause is represented as MODELLED; every schedule and annexure source unit has bounded coverage; constitutional amendment effects are linked to the model; unnumbered constitutional text is classified; and the full validation suite passes at the exact repository head.

It does **not** mean that every factual application, contextual duty-discharge question, commencement date left to a separate instrument, or question of current legal currency has been determined. Those are expressly outside this constitutional-text formalisation gate.

## Maintenance rule

No further clause expansion is queued. Future work is limited to an identified constitutional-source transcription correction, an improvement to a proof of an existing constitutional condition, amendment-lineage integrity, or maintenance of the source/coverage validators. Preserve the source boundary and the explicit unresolved states above.


## 28 December 2026 — documentation reconciliation verification record

The README, maintenance handoff, Golden Path, progress ledger and milestone history were reconciled after the source-to-model completion checkpoint. These edits change documentation only; they do not alter Lean declarations, source manifests, amendment effects or validator logic. The last recorded exact-head Lean workflow before this documentation-only pass is workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806), successful on commit `905945f9631dc435058d68e8ace639ff6b147e7f`. The source-model verification remains workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497), which passed all 33 build jobs on `9392909cd963240d6163d4382d39e13a0a1bbd0e`. The subsequent documentation commits do not claim a new Lean verification until a workflow is observed on their exact head.


## 28 December 2026 — final maintenance-document CI verification

Lean workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) completed successfully on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. A commit comparison from that verified head to the later documentation head `ea62be6bdb32c34a21f3211241006d927001aa58` shows seven subsequent commits touching only `README.md` and Markdown documentation records; no Lean source, source manifest, amendment replay or validator code changed. The final documentation head therefore contains the same Lean implementation and validation logic as the successful workflow head.
