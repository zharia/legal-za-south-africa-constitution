# Constitutional formalisation — scope remediation handoff

**Status:** incomplete; do not declare completion.  
**Sole source:** Constitution of the Republic of South Africa, 1996, and enacted constitutional Amendment Act provisions that alter it.

## Non-negotiable boundary

No ordinary Acts, subordinate legislation, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy, administrative practice or external commentary may be used as model content, proof premises, ontology requirements or completion criteria. References in constitutional text to external law remain opaque.

## Findings

Read [SCOPE_AUDIT.md](SCOPE_AUDIT.md). The earlier completion ledger was not scope-conformant. External legal models remain in the Rights module and detailed-rights file; ontology/CI requirements also include case-law and current-law artefacts.

## Changes already made

- Removed the separate-instrument commencement evidence block from `SouthAfricaConstitution.lean`; the Eighteenth Amendment's enacted text remains, and commencement is unresolved.
- Removed the isolated Pridwin case-law overlay from `Rights.lean`.
- Replaced `lean/README.md` with the current source boundary and remediation status.

## Next required work

1. Remove all judgment-derived propositions from the active Lean dependency graph, including the remaining Section 9 overlays and dependent claims.
2. Remove all ordinary-statutory and regulatory models from the active model, including the material in `Rights/Detailed.lean`. Retain only the constitutional text's own conditions; do not substitute an external regime.
3. Narrow the ontology and its validator so they require only constitutional concepts, source records, amendment lineage, coverage and proof dependencies.
4. Remove external case-law/current-law artefacts from CI acceptance requirements and active documentation. Historical files, if retained, must be clearly quarantined and must not be imported or treated as active evidence.
5. Regenerate chapter, clause, schedule, unnumbered-text and amendment coverage after the removals. Reclassify any affected clause honestly; do not preserve MODELLED status merely because a declaration once existed.
6. Run exact-head Lean CI and verify the source-scope guard as well as the build.

Continue directly on `master`; do not create branches or pull requests. Never weaken proof or source guards to obtain a green build. Do not consult external instruments to resolve commencement.


## Current coverage reset

Sections 12–35 of the Bill of Rights have been rebuilt as active source-only models and reconciled to the clause audit. The former detailed module and external research registers remain archived. Current coverage is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED; numbered clauses are 1,579 MODELLED / 0 PARTIAL, and 41 standalone unnumbered operative spans are MODELLED. The only remaining acceptance gate is exact-head CI; thereafter work is restricted to source transcription corrections, proof improvements, amendment-lineage integrity and validator maintenance.


The remediation work is tracked explicitly in `CLAUSE_REMEDIATION_QUEUE.tsv` (129 numbered clauses) and `UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv` (0 remaining partial unnumbered text spans). Their exact-parity validators are part of the active CI workflow; no PARTIAL clause or text span may disappear from the queue without a source-traceable completion record.


The unnumbered-text register now records eight substantive spans requiring source-only model work (U006–U012 and U123). Seven are standalone unnumbered PARTIAL text records and have their own queue; U123 is the Section 24(1) lead-in and overlaps a numbered PARTIAL clause, so it is tracked in the numbered queue and not double-counted in coverage.
