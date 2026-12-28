# Constitutional source-scope audit

**Audit date:** 28 December 2026  
**Repository:** `zharia/legal-za-south-africa-constitution`  
**Result:** scope non-conformance found; formalisation completion is suspended pending remediation.

## Controlling boundary

The only admissible source content is:

1. The Constitution of the Republic of South Africa, 1996, including its Preamble, chapters, operative and unnumbered text, schedules, annexures and transitional provisions.
2. The provisions of enacted constitutional Amendment Acts that alter that Constitution.

No ordinary legislation, separate commencement instrument, regulation, proclamation, notice, erratum, court judgment, case-law doctrine, policy, administrative practice or external legal commentary may supply a model premise or an acceptance criterion. If the Constitution or an amending Act refers to external law, that reference is retained as an opaque textual dependency only.

## Findings

The previous completion ledger's statement that external law and case law were excluded did not accurately describe all repository content.

| Location | Finding | Treatment required |
|---|---|---|
| `lean/SouthAfricaConstitution.lean` | The Eighteenth Amendment section 6 model included dated evidence and a legal dispute derived from a separate commencement instrument and an external index. | Removed in commit `8800c6de249efb4368904fecba13a84fe7dd7478`; the amendment's enacted replacement text remains, and commencement is left unresolved. |
| `lean/SouthAfricaConstitution/Rights.lean` | The Bill of Rights module included an independent-school duty overlay derived from a Constitutional Court judgment. | Removed in commit `09103648923489a4f3d4c49d4c013dc5e005a124`. |
| `lean/SouthAfricaConstitution/Rights.lean` | Other judgment-derived Section 9 tests remain, including Harksen, Van Heerden, National Coalition, Mahlangu, Daniels, Pillay and King overlays. These are not constitutional text and cannot remain in the constitutional model. | Outstanding: isolate/remove the judgment-derived code and all dependent model claims; retain only what can be derived from constitutional text itself. |
| `lean/SouthAfricaConstitution/Rights/Detailed.lean` | Contains models derived from ordinary statutes and subordinate research instruments, including health-consent, data-protection and professional-registration regimes. | Outstanding: remove from the active constitutional model and its validation/mapping path. Preserve constitutional wording as text; do not formalise the external regimes. |
| `lean/scripts/check-ontology.py` and ontology mappings | The ontology validator requires out-of-scope registers and mappings, including case-law and current-law audit artefacts. | Outstanding: narrow the ontology and validator to constitutional concepts, source records, amendment lineage, coverage and proof dependencies only. |
| `lean/README.md` | Contains obsolete partial-schedule and current-law claims, plus detailed external-statute, proclamation and case-law research. | Replaced with the current constitutional-only scope/status guide. |
| Historical research registers | Case-law, current-law and external authority records remain in the repository. | They must be clearly excluded from the active formalisation and must not be CI inputs, ontology requirements, model premises or completion gates. |

## Verification status

The source-scope cleanup changes were made directly on `master`. The Lean workflow triggered for commit `09103648923489a4f3d4c49d4c013dc5e005a124` is being checked. A successful build would verify only the changes made so far; it would not close the outstanding Section 9 and detailed-rights scope breaches.

## Remaining acceptance gates

Completion cannot be declared until all of the following are true:

1. Every active Lean declaration is traceable to the Constitution or an enacted constitutional Amendment Act provision.
2. Judgment-derived propositions and external statutory/regulatory regimes are absent from the active Lean dependency graph.
3. The ontology, CI workflow, validators, README and coverage ledgers no longer require or rely on external legal materials.
4. All numbered constitutional clauses, unnumbered operative text, schedules and annexures have source-to-model coverage that does not rely on out-of-scope premises.
5. Amendment lineage and unresolved commencement states remain faithful to the enacted amendment text; no separate commencement instrument is consulted.
6. The exact-head CI workflow passes without weakening or bypassing any proof or source guard.

## Stop rule

Do not relabel the repository complete merely because it compiles or because historical coverage counters show zero PARTIAL records. Scope purity is a prerequisite to completion. If a constitutional condition cannot be established from the constitutional text and enacted amendment text alone, retain it as an opaque dependency or an explicit unresolved item.
