# Constitutional source-scope audit

**Audit date:** 28 December 2026  
**Result:** source-to-model scope reconciled; exact-head CI verification pending.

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

The source-to-model audit is complete. The remaining gate is exact-head Lean CI, including source, amendment-lineage, coverage, ontology and scope validators. A failing validator must be repaired against the actual constitutional source/model relationship; proof requirements must not be weakened to manufacture a passing build.

After exact-head acceptance, maintenance is limited to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance.


## Final acceptance status — 28 December 2026

The source-to-model inventory is recorded as 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED, with 239 Chapter 2 rows MODELLED and both remediation queues empty. This is not yet an accepted build: the final Section 35(1)(f) proof repair is committed and exact-head Lean CI is pending. Do not describe the formalisation as fully verified until the workflow for that exact commit succeeds. The permitted scope remains the Constitution and enacted constitutional amendments only.
