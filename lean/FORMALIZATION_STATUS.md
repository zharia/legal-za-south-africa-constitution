# Constitutional formalisation status

**Date:** 28 December 2026  
**Status:** INCOMPLETE — source-scope remediation in progress.  
**Repository:** `zharia/legal-za-south-africa-constitution`

The previous completion declaration is suspended. The coverage ledger reported zero PARTIAL numbered clauses, but a deeper inspection found that parts of the Lean model and its supporting validators rely on case-law-derived propositions and ordinary statutory/regulatory regimes. Those are outside the authorised source boundary.

## Exclusive source boundary

Only the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it may supply model content or proof premises. References to external law or instruments appearing in constitutional text remain opaque. No ordinary Acts, regulations, proclamations, separate commencement instruments, notices, errata, judgments or case law may be imported.

## Corrective changes made

- Removed the Eighteenth Amendment commencement-evidence model that incorporated dates and propositions from a separate proclamation and external index. The enacted section 6 replacement payload remains; commencement remains unresolved. Commit: `8800c6de249efb4368904fecba13a84fe7dd7478`.
- Removed the isolated Pridwin judgment-derived overlay from the active Rights module. Commit: `09103648923489a4f3d4c49d4c013dc5e005a124`.
- Replaced the obsolete Lean README with a constitutional-only scope and status guide.

## Confirmed outstanding scope breaches

1. `Rights.lean` still contains Section 9 propositions derived from judgments (including Harksen, Van Heerden, National Coalition, Mahlangu, Daniels, Pillay and King), with dependent claims later in the module.
2. `Rights/Detailed.lean` contains ordinary-statutory and regulatory models, including research-consent, data-protection and professional-registration regimes.
3. The ontology validator and mapping register require external case-law/current-law artefacts.
4. Historical research registers and audit notes still present external authorities as part of the formalisation workflow.
5. The old completion counters have not yet been regenerated after removal of out-of-scope model content. They must not be used as proof of completion.

See [SCOPE_AUDIT.md](SCOPE_AUDIT.md) for file-level findings and the acceptance gates.

## Build verification

The Lean workflow triggered by the scope-remediation commits is being checked at commit `09103648923489a4f3d4c49d4c013dc5e005a124`. Until the run completes successfully, no build-success claim is made. Even a successful build will not close the outstanding source-scope breaches listed above.

## Completion criteria

Completion requires a source-only model of the Constitution and its enacted amendments, a corresponding amendment-lineage record, complete source coverage, a validator/ontology/CI path that excludes external legal materials, and successful exact-head CI. A compiling build and zero-PARTIAL counter are insufficient if model premises derive from out-of-scope sources.
