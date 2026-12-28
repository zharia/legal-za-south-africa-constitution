# Constitutional source-scope audit

**Audit date:** 28 December 2026  
**Result:** Constitution-only source-to-model scope reconciled; exact-head CI passed.

## Controlling boundary

Only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that alter it may supply model content or proof premises. References to external law or instruments in constitutional text remain opaque textual dependencies. No ordinary legislation, separate commencement instrument, regulation, proclamation, notice, erratum, judgment, case-law doctrine, policy, administrative practice or external commentary may be imported.

## Active model and quarantine

- The active Lean model tree contains the constitutional modules and their source-linked proofs.
- The former detailed-rights and interpretation modules, case-law/current-law/health-consent/commencement research registers, and external-authority matrices are preserved under `archive/excluded-legal-research/`; they are not active imports, proof premises, ontology mappings or CI inputs.
- The active Rights module contains source-only models for the Bill of Rights. Its clause audit and section review log are reconciled to the active declarations.
- The Section 7(2) model preserves the four constitutional duty verbs distinctly and leaves their detailed criteria opaque rather than importing external tests.
- A targeted named-authority/statute scan across active Lean modules and chapter clause-audit files found no remaining named case-law authorities or named ordinary statutes/regulations in the active model.

## Coverage status

The reconciled inventory is **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED**. All 1,579 numbered clauses and all 41 standalone unnumbered operative text spans are MODELLED. The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder.

Chapter 2 has 239 MODELLED / 0 PARTIAL audit rows. The clause review log, chapter audits, generated clause coverage, coverage report and both remediation queues have exact parity. U123, the Section 24(1) lead-in, is represented within its numbered clause and is not counted twice.

## Amendment lineage and source residuals

- 18 enacted constitutional Amendment Acts and 101 ordered amendment effects are registered and linked to Lean declarations.
- Four commencement records are established by Amendment Act text; 97 dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects and three pinned text-to-amendment discrepancies remain explicitly recorded. They are not silently corrected or used to invent constitutional content.

## Acceptance

The source-to-model audit is complete. Exact-head Lean workflow [52315153875](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52315153875) passed on current master commit `b09d8bbd6fc74b7d0d9e5b3c41a761e5a2b53315`, including source, amendment-lineage, coverage, ontology, chapter, schedule/annexure and scope validators. No acceptance gate remains open.

Maintenance is limited to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity, validator maintenance and documentation consistency.


## Final acceptance status — 28 December 2026

The source-to-model inventory is recorded as 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED, with 239 Chapter 2 rows MODELLED and both remediation queues empty. This is not yet an accepted build: the final Section 35(1)(f) proof repair is committed and exact-head Lean CI is pending. Do not describe the formalisation as fully verified until the workflow for that exact commit succeeds. The permitted scope remains the Constitution and enacted constitutional amendments only.


## Final acceptance — 28 December 2026

The Constitution-only source-to-model formalisation is complete: 1,579/1,579 numbered clauses and 41 standalone unnumbered operative text spans are MODELLED; all 239 Chapter 2 records are MODELLED; all 18 enacted constitutional Amendment Act sources and 101 amendment effects are validated. The 80 UNASSESSED entries are non-operative annotations, a structural caption and a superseded placeholder. Both remediation queues are empty.

Exact-head Lean CI passed on commit `1c1b3267b1a4f6ed95bbea946c78791f69a34d5b` (run 52314885258), including all 33 Lean targets and source, amendment-lineage, coverage, ontology, chapter, schedule and scope validators. This closes the formalisation acceptance gate. Future work is limited to source-transcription corrections, proof improvements, amendment-lineage integrity and validator maintenance; no expansion beyond the Constitution and its enacted amendments is permitted.
