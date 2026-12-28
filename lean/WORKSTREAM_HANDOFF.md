# Constitutional formalisation — final handoff

**Status:** Source-to-model formalisation complete; exact-head CI verification pending.  
**Sole sources:** Constitution of the Republic of South Africa, 1996, and enacted constitutional Amendment Act provisions that amend it.

## Scope

No ordinary Acts, subordinate legislation, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy, administrative practice or external commentary may be used as model content or proof premises. References in constitutional text to external law remain opaque.

## Reconciled result

- Numbered clauses: **1,579 MODELLED / 0 PARTIAL**.
- Clause/text inventory: **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED**.
- Standalone unnumbered operative text: **41 MODELLED**.
- Chapter 2: **239 MODELLED / 0 PARTIAL**.
- Amendment lineage: **18 enacted constitutional Amendment Acts / 101 ordered effects**.
- Schedules: **10/10**; annexures: **4/4**.
- Both numbered and unnumbered PARTIAL remediation queues are empty and validated against their source registers.

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing constitutional provisions. The former detailed-rights and external research modules remain quarantined under `archive/excluded-legal-research/`.

## Final acceptance

Run and pass exact-head Lean CI on the current documentation/model head. Do not weaken proof requirements or promote a clause solely because a declaration name exists. Any failure must be traced to the relevant source, model, proof or validator and corrected directly.

After CI acceptance, further work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. Do not expand into ordinary legislation, external instruments or case law.

See [FORMALIZATION_STATUS.md](FORMALIZATION_STATUS.md), [SCOPE_AUDIT.md](SCOPE_AUDIT.md), [COVERAGE_REPORT.md](COVERAGE_REPORT.md) and [PROGRESS.md](PROGRESS.md).
