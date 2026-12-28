# Constitutional formalisation status

**Date:** 28 December 2026  
**Status:** INCOMPLETE — source-scope remediation and final audit in progress.  
**Repository:** `zharia/legal-za-south-africa-constitution`

The previous completion declaration is withdrawn. The active-source sweep has now removed the identified EFF v Speaker and CCT 269/25 overlays, the remaining Section 10/11 authority pointers, and the external detailed-rights modules. Section 7(2) duty content is represented as an opaque textual criterion rather than an imported test. A source-scope audit found that parts of the earlier Lean implementation and its supporting registers relied on case-law doctrine, ordinary statutes and separate instruments. Those materials have been removed from the active model and validation path where identified; a complete source-only audit and regenerated coverage are still required.

## Exclusive source boundary

Only the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it may supply model content or proof premises. References to external law or instruments in constitutional text remain opaque. No ordinary Acts, regulations, proclamations, separate commencement instruments, notices, errata, judgments or case law may be imported.

## Corrective model changes

- Removed the separate commencement-evidence block from the Eighteenth Amendment section 6 model; the enacted replacement payload remains, and commencement is unresolved.
- Removed the Pridwin case-law overlay from Section 8.
- Replaced judgment-derived Section 9 doctrine with a text-only model of subsections (1)–(5); unlisted-ground qualification and unfairness remain open inputs.
- Replaced the Fose-derived Section 38 remedy test with the Constitution's own open-textured appropriate-relief formulation.
- Removed EFF v Speaker-derived Section 83 remedial-action and interpretive-guidepost overlays; reconciled the Chapter 5 Section 83 audit to the text-only model.
- Moved the unimported detailed-rights and interpretation Lean modules, together with case-law/current-law/health-consent/commencement research registers, into `archive/excluded-legal-research/`.
- Removed those artefacts from the active ontology mapping and validator required-path set.
- Reconciled Section 8/9 review records, Chapter 2 Section 9 clause rows and theorem dependency checks.

See [SCOPE_AUDIT.md](SCOPE_AUDIT.md) for exact file-level findings and remaining gates.

## Coverage status

The previous 1,579/0-PARTIAL inventory is historical only. The current reconciled clause/text register contains 1,491 MODELLED, 129 PARTIAL and 80 UNASSESSED records. Of the 1,579 numbered clauses, 1,450 are MODELLED and 129 are PARTIAL; no standalone unnumbered text span remains PARTIAL; the U123 Section 24(1) lead-in is reconciled to the source-only model but remains counted within its numbered clause's PARTIAL audit until that row is formally reconciled; all PARTIAL numbered clauses are in Bill of Rights sections 12–35, whose former detailed module has been quarantined. These clauses must be rebuilt from constitutional text and enacted amendments only.

## Build verification

Earlier exact-head runs demonstrated successful Lean compilation but failed subsequent validators due stale review records and dependent Section 9 structures. The latest workflow is being checked on the current remediation head. A passing build will not restore completion while the 129 PARTIAL numbered clauses remain. No passing CI claim is made until the full workflow succeeds.

## Completion criteria

Completion requires every active declaration and proof premise to trace exclusively to the Constitution or an enacted constitutional Amendment Act; no external legal model in the active dependency graph; constitution-only ontology and CI; complete and honest source coverage; amendment lineage with unresolved commencement left unresolved; and successful exact-head CI.


The remediation work is tracked explicitly in `CLAUSE_REMEDIATION_QUEUE.tsv` (129 numbered clauses) and `UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv` (0 remaining partial unnumbered text spans). Their exact-parity validators are part of the active CI workflow; no PARTIAL clause or text span may disappear from the queue without a source-traceable completion record.


## Current implementation tranche

Source-only Lean model candidates have now been added for Bill of Rights sections 12–16 and 23–35 in `SouthAfricaConstitution/Rights.lean`. Their existence does not itself change the audit classifications: the Chapter 2 audit remains at 129 numbered PARTIAL clauses until each clause row is reconciled against the source, model and proof, the seven unnumbered PARTIAL spans are separately resolved, generated coverage is refreshed, and exact-head CI passes. The active work remains confined to the Constitution and enacted constitutional amendments.
