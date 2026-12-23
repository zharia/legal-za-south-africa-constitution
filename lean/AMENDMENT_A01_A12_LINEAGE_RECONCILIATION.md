# A01–A12 amendment-to-declaration lineage reconciliation

**Audit date:** 23 December 2026  
**Branch:** `master`  
**Scope:** amendment effects A01–A12 in `AMENDMENT_REPLAY.tsv`; source-to-replay-to-Lean reference integrity only. This is not a declaration-by-declaration semantic certification or a Gazette text extraction comparison.

## Coverage

The replay contains **72 non-empty effects** across A01–A12:

| Amendment | Effects |
|---|---:|
| A01 | 3 |
| A02 | 7 |
| A03 | 3 |
| A04 | 2 |
| A05 | 2 |
| A06 | 20 |
| A07 | 10 |
| A08 | 7 |
| A09 | 3 |
| A10 | 6 |
| A11 | 4 |
| A12 | 5 |
| **Total** | **72** |

The machine-readable review is `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.tsv`. It retains each replay ID, target, disposition and existing Lean anchor, with a separate reference-presence result and scope/lineage note.

## Checks performed

- Read all 72 A01–A12 effect rows from the current replay.
- Retrieved the nine referenced Lean modules: Executive, Schedules, LocalGovernment, Judiciary, Parliament, Provinces, Finance, PublicAdministration and Chapter9.
- Checked 74 identifier/field-leaf references extracted from the replay anchors against the corresponding module text.
- Found and corrected one stale type-name anchor: A06-08 previously named `Section110FirstSitting`, which is not a declaration in the module. The actual structure is `ProvincialLegislatureSittings`; the linked theorem `section110_first_sitting_within_14_days_under_designated_judge` is present and projects the 14-day deadline and designated-judge determination.
- The dotted references in A02-05, A02-06 and A12-05 resolve to fields whose leaf identifiers are present in the named modules. They are not missing declarations merely because the full dotted path is not a standalone declaration.
- A03-01 and A03-03 intentionally have no current operative declaration: their replay dispositions identify the former provisions as superseded by A12. Their historical status must remain visible rather than be repaired by reintroducing current-law predicates.

## Material lineage and scope issues retained

1. **A01-02 / A02-02 / A06-16 / A17-11 — section 178 lineage.** The replay points to current JSC structures and later recasts. The next semantic pass must reconstruct the exact dated membership/alternate states through the Second, Sixth and Seventeenth Amendments, rather than treat the current predicate as proof of each historical state.
2. **A01-02 / A06-18 — Schedule 2 lineage.** Current oath routing is represented, but the exact sequence of office-title, presiding-authority and fallback substitutions must be reconciled against each intervening enacted amendment.
3. **A06-11 through A06-16 — judiciary recasts.** The current declarations are not evidence that the Sixth Amendment's historical wording equals the Seventeenth Amendment's present wording. The historical state and the later replacement state must remain separate.
4. **A08-06 — scope conflict.** Its current replay anchor expressly names a court-order-dependent transition model. The constitutional amendment audit's declared scope excludes judicial decisions. The row therefore remains open for a text-only treatment based on the enacted Schedule 6A wording; no court-order proposition is accepted as an amendment-text source.
5. **A08–A10 — repealed Schedule 6A/6B history.** The historical model must preserve the distinct national/provincial and municipal schedule lineages and their repeal/renumbering sequence; no former floor-crossing rule is to be presented as current law.
6. **A12-05 — Schedule 1A map references.** The model contains the map-reference fields, but the underlying historical map instruments and geographic boundary data are not thereby independently validated.

## What this pass establishes—and what it does not

The pass establishes that the A01–A12 replay anchors are substantially resolvable to named module text, and it corrects the A06-08 stale type reference. It does **not** establish that each declaration captures every actor, modal verb, exception, cross-reference, commencement date or transitional condition in the relevant Gazette text. Nor does it independently extract or compare the 72 effects against the official PDFs.

The 24 registered official source PDFs remain SHA-256 verified under the existing source-hash workflow. That binary provenance is distinct from textual transcription verification.

## Remaining work

- Reconstruct dated historical states for all later-recast provisions, particularly ss 90, 93, 108, 157, 159, 167–178, 196, 221 and Schedule 2/3/6.
- Reconcile every express savings, transitional and consequential clause against the amendment text, not merely the permanent replacement text.
- Resolve the A08-06 court-order dependency within the text-only scope.
- Independently extract Gazette text and compare it with the replayed instructions and authored Lean payloads.
- Continue the provision-by-provision semantic audit; compilation and identifier presence are not completion criteria.
