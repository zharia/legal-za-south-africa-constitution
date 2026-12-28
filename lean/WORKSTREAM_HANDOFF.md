# Constitutional formalisation — final handoff

**Status:** Source-to-model formalisation complete; Lean CI and current-head Pages deployment verified.  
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

The formalisation acceptance gate is closed. Exact-head Lean CI passed on `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([run 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)); subsequent commits changed documentation and public navigation data/workflow only. The public-site build and deployment passed on site-content commit `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([run 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)). Do not reopen completed clause coverage or weaken proof requirements. Any future change to Lean sources, source manifests, audits or validators must trigger and pass Lean CI before acceptance.

After CI acceptance, further work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. Do not expand into ordinary legislation, external instruments or case law.

See [FORMALIZATION_STATUS.md](FORMALIZATION_STATUS.md), [SCOPE_AUDIT.md](SCOPE_AUDIT.md), [COVERAGE_REPORT.md](COVERAGE_REPORT.md) and [PROGRESS.md](PROGRESS.md).
