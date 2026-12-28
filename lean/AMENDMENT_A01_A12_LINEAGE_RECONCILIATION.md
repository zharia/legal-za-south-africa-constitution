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
- Checked 207 identifier/field-leaf references extracted from the replay anchors against the corresponding module text.
- Found and corrected one stale type-name anchor: A06-08 previously named `Section110FirstSitting`, which is not a declaration in the module. The actual structure is `ProvincialLegislatureSittings`; the linked theorem `section110_first_sitting_within_14_days_under_designated_judge` is present and projects the 14-day deadline and designated-judge determination.
- All 207 extracted declaration/field-leaf references are present in the named module text. Dotted field references are validated by their leaf identifiers rather than treated as standalone declarations.
- A03-01 and A03-03 intentionally have no current operative declaration: their replay dispositions identify the former provisions as superseded by A12. Their historical status must remain visible rather than be repaired by reintroducing current-law predicates.

## Material lineage and scope issues retained

1. **A01-02 / A02-02 / A06-16 / A17-11 — section 178 lineage.** The replay points to current JSC structures and later recasts. The next semantic pass must reconstruct the exact dated membership/alternate states through the Second, Sixth and Seventeenth Amendments, rather than treat the current predicate as proof of each historical state.
2. **A01-02 / A06-18 — Schedule 2 lineage.** Current oath routing is represented, but the exact sequence of office-title, presiding-authority and fallback substitutions must be reconciled against each intervening enacted amendment.
3. **A06-11 through A06-16 — judiciary recasts.** The current declarations are not evidence that the Sixth Amendment's historical wording equals the Seventeenth Amendment's present wording. The historical state and the later replacement state must remain separate.
4. **A08-06 — scope conflict.** Its current replay anchor expressly names a court-order-dependent transition model. The constitutional amendment audit's declared scope excludes judicial decisions. The row therefore remains open for a text-only treatment based on the enacted Schedule 6A wording; no court-order proposition is accepted as an amendment-text source.
5. **A08–A10 — repealed Schedule 6A/6B history.** The historical model must preserve the distinct national/provincial and municipal schedule lineages and their repeal/renumbering sequence; no former floor-crossing rule is to be presented as current law.
6. **A12-05 — Schedule 1A map references.** The model contains the map-reference fields, but the underlying historical map instruments and geographic boundary data are not thereby independently validated.


7. **A02-03 — section 178(7) historical wording corrected.** The Second Amendment's 1998 text names the Deputy President of the Constitutional Court, not the Deputy President of the Supreme Court of Appeal. The Sixth Amendment's section 16(c) later substituted the President/Deputy President of the Constitutional Court with the President/Deputy President of the Supreme Court of Appeal. The replay now records the 1998 wording and later substitution separately. A dedicated `SecondAmendmentSection178Seven` Lean structure and projection theorems preserve the 1998 state alongside the current `JudicialServiceCommissionDeputyAlternates` structure.
8. **A02-04 — section 178(8) eligible categories corrected.** The previous model enum incorrectly included a Judge President designee and omitted the President's appointees under section 178(1)(c). The enum now represents the four categories expressly listed by subsection (8): presidential appointees, practising advocates, practising attorneys and law teachers. The same-manner and temporary-inability conditions remain separate predicates.
9. **A01-01 — exact temporal endpoint sharpened.** The replay now preserves the Act's express endpoint: the period ending when the person next elected President assumes office, rather than the looser phrase "same inter-election period."

## What this pass establishes—and what it does not

The pass establishes that the A01–A12 replay anchors are substantially resolvable to named module text, and it corrects the A06-08 stale type reference. It does **not** establish that each declaration captures every actor, modal verb, exception, cross-reference, commencement date or transitional condition in the relevant Gazette text. Nor does it independently extract or compare the 72 effects against the official PDFs.

The 24 registered official source PDFs remain SHA-256 verified under the existing source-hash workflow. That binary provenance is distinct from textual transcription verification.

## Remaining work

- Reconstruct dated historical states for all later-recast provisions, particularly ss 90, 93, 108, 157, 159, 167–178, 196, 221 and Schedule 2/3/6.
- Reconcile every express savings, transitional and consequential clause against the amendment text, not merely the permanent replacement text.
- Resolve the A08-06 court-order dependency within the text-only scope.
- Independently extract Gazette text and compare it with the replayed instructions and authored Lean payloads.
- Continue the provision-by-provision semantic audit; compilation and identifier presence are not completion criteria.


## Additional Gazette text checked — A04/A05

The official Gazette copies for the Fourth and Fifth Amendment Acts were checked against all four replay effects:

- [Fourth Amendment Act 3 of 1999, Gazette 19862](https://www.gov.za/sites/default/files/a3-99.pdf): section 1's provincial-election proclamation and 90-day rule; section 2's equal-surplus residual NCOP delegate allocation. The latter is correctly classified as a historical rule later replaced by the Ninth Amendment.
- [Fifth Amendment Act 2 of 1999, Gazette 19861](https://www.gov.za/sites/default/files/a2-99.pdf): section 1's National Assembly election proclamation and 90-day rule; section 2's removal of the full-time membership requirement for the Financial and Fiscal Commission chairperson and deputy chairperson.

The source check confirms the four replay summaries. The Fifth Amendment's change is a removal of a constitutional qualification; it must not be misread as a general prohibition on full-time service or as an appointment criterion. The Fourth Amendment's Schedule 3 rule is historical after the Ninth Amendment substitution.

## Primary Gazette text checked

- [First Amendment Act 35 of 1997, Gazette 18240](https://www.gov.za/sites/default/files/a35-97-1.pdf): sections 1–4, including the exact s 90(4) endpoint, Schedule 2 item 1 introductory wording, Schedule 6 item 22(2), and deemed commencement on 4 February 1997.
- [Second Amendment Act 65 of 1998, Gazette 19321](https://www.gov.za/sites/default/files/a65-98.pdf): sections 1–6, including s 159, the original 1998 s 178(7) office titles, the four s 178(8) member categories, s 196(4)(g), the terminology substitution and Schedule 6 item 26 transition.
- [Sixth Amendment Act 34 of 2001, Gazette 22853](https://justice.gov.za/legislation/acts/const6th-2001gg.pdf): section 16(c), which changes the s 178(7) institutional references, and section 18, which substitutes Schedule 2.

The official Gazette text has now been checked for the A01/A02 effects described above. This is a source comparison for those identified clauses, not a declaration that every effect in A01–A12 has received independent PDF text extraction or semantic closure.


## A01–A12 Gazette source review coverage — 23 December 2026

The primary Gazette text has now been reviewed against the operative-effect summaries for all 72 replay effects across A01–A12. This closes the first-pass Gazette-summary review tranche for these twelve Acts; it does not close semantic lineage or literal transcription verification.

- A01, A02, A04 and A05 were reviewed in the earlier source tranche.
- A03, A06, A07, A08, A09, A10, A11 and A12 were reviewed in the additional source tranches linked from `lean/README.md`.
- A06 contains OCR defects in the DOJ text layer; affected passages still require image-level checking before exact payload equality can be asserted.
- A11's section 100/139 periods were checked against the Gazette page image after OCR dropped the leading digits from “180 days”.
- A08's enacted Schedule 6A item 7 text is kept separate from its later judicial operational overlay.
- A12's Schedule 1A map references were checked as printed, but the external map sheets and boundary geometry remain unverified.

The TSV ledger now has a dedicated `gazette_source_review` column. Its statuses describe the level of source review, not semantic certification. All replay anchors remain marked `REFERENCE_PRESENT_NOT_SEMANTICALLY_VALIDATED`; that status is deliberately not promoted by source-text review.

The next gate is independent PDF extraction and literal comparison against the replay and authored Lean source payloads, followed by provision-level semantic review. The 1,555 PARTIAL constitutional clause records remain open.


## Follow-up: First Amendment Schedule 2 historical state

The First Amendment's Schedule 2 item 1 is now modelled as a distinct historical text state in `Executive.lean`. `FirstAmendmentSchedule2Administrator` preserves the original alternatives—the President of the Constitutional Court, or a judge designated by that President—and `FirstAmendmentSchedule2Item1` expressly includes the Acting President. The witness theorem `first_amendment_schedule2_historical_item1_covers_acting_president` proves the historical officeholder and administrator route. This is deliberately separate from the Sixth Amendment's complete replacement of Schedule 2, whose current six numbered items and Chief Justice-based administration route are represented separately. The replay's A01-02 anchor has been corrected accordingly.

This closes the previously recorded Schedule 2 historical-state gap at the level of the constitutional text changes made by the First and Sixth Amendments. It does not infer commencement from any separate instrument.


## Follow-up: Twelfth Amendment section 103(3) temporal separation

The A12-02 replay now points to the positive and negative boundary witnesses in `Provinces.lean`. The model permits the consequential Act to be enacted and implemented before the constitutional amendment takes effect, but bars transfer of provincial functions, assets, rights, obligations, duties or liabilities until the amendment takes effect. The distinction is proved by `section103_advance_implementing_act_is_permitted`, `section103_transfer_before_amendment_effect_is_invalid` and `section103_all_transfers_after_amendment_are_valid`. This closes the previously stated semantic note without inspecting the contents of the implementing Act.
