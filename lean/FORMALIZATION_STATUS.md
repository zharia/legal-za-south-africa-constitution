# Constitutional formalisation status

**Date:** 28 December 2026  
**Status:** complete at source-to-model level.  
**Repository:** `zharia/legal-za-south-africa-constitution`

The [Final Scope and Completion Ledger](FINAL_SCOPE_AND_COMPLETION_LEDGER.md) is the authoritative inventory, acceptance boundary and residual register. This file is a concise status entry point; it supersedes the earlier in-progress snapshots and task lists formerly recorded here.

## Completed source-to-model inventory

| Source unit | Result |
|---|---:|
| Numbered clauses, Chapters 1–14 | 1,579 MODELLED; 0 PARTIAL |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |
| Enacted constitutional Amendment Acts | 18/18 source-validated |
| Amendment effects | 101/101 linked to Lean declarations |
| Unnumbered constitutional source spans | 124/124 classified |
| Canonical section records | 243 validated |
| Canonical clause/text records | 1,700 validated |
| Semantic inventory | 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED |
| Numbered-clause remediation queue | 0 PARTIAL records |

The 80 UNASSESSED semantic records are 78 non-operative amendment/provenance annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. The 44 operative unnumbered spans have source-to-model reconciliations.

All fourteen chapter validators, schedule/annexure coverage, amendment source validation, source baseline, import-boundary checks and reproducible coverage reporting passed at the verified source-model checkpoint.

## Amendment and source integrity

- The amendment replay contains 101 ordered effects across the eighteen enacted constitutional Amendment Acts.
- Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved because the Amendment Act texts do not establish them.
- Six pinned English source-heading defects remain registered. The historical source is not silently rewritten.
- Historical amendment states and deleted/repealed constitutional text remain distinct from the later constitutional state.

## Exact-head verification

- Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed all 33 build jobs on commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`.
- After the README reconciliation, Lean workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806) succeeded on commit `905945f9631dc435058d68e8ace639ff6b147e7f`.
- The later Lean workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) also succeeded on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. The seven commits after that verified head changed only `README.md` and Markdown documentation; no Lean source, source manifest, amendment replay or validator code changed.

## Scope

The only source materials admitted to this formalisation are:

1. The Constitution of the Republic of South Africa, 1996, as represented by the pinned constitutional source corpus.
2. The enacted constitutional Amendment Acts, but only their provisions that alter the Constitution.

Ordinary Acts, subordinate legislation, regulations, proclamations, notices, errata, separate commencement instruments, case law, commentary, policies, administrative practice and factual-compliance inquiries are excluded. A reference to external law or an instrument in constitutional text remains an opaque textual dependency.

## Residuals — deliberately unresolved

1. **Commencement:** 97 dates not established by the Amendment Act texts. Do not consult separate commencement instruments.
2. **Pinned headings:** six source-heading defects remain explicit in `SOURCE_BASELINE.md`; do not silently rewrite the pinned historical source.
3. **Semantic metadata:** 80 non-operative annotation/structure/history records remain UNASSESSED. They are not unfinished operative clauses.
4. **Section 7(2) contextual application:** the 108-cell contextual matrix is not a source-to-model completion gate. Do not import judicial doctrine or invent factual applicability/discharge outcomes.

## Pinned source discrepancies

Three text-to-amendment discrepancies remain recorded in `SOURCE_BASELINE.md`: section 6's pinned language list versus the Eighteenth Amendment substitution; section 169(2)'s pinned wording versus the Seventeenth Amendment replacement; and Schedule 3 Part B item 3's omission of the qualifying-new-party democratic exception supplied by the Fourteenth Amendment. The amendment payloads are represented separately in the lineage/model. These source-snapshot defects are not missing operative constitutional provisions, and the pinned historical source is not silently altered.

## Permitted maintenance only

No further clause expansion is queued. Future changes are restricted to:

- demonstrable constitutional-source transcription corrections;
- improvements to proofs of existing constitutional conditions, without inventing obligations;
- amendment-lineage integrity; and
- maintenance of source, coverage and amendment validators.

See [WORKSTREAM_HANDOFF.md](WORKSTREAM_HANDOFF.md) and [GOLDEN_PATH.md](GOLDEN_PATH.md) before any future work.
