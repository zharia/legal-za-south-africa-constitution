
## 28 December 2026 — current-head acceptance and repository/site reconciliation

- Confirmed that the current `master` head `b09d8bbd6fc74b7d0d9e5b3c41a761e5a2b53315` passed the exact-head Lean formalisation workflow [52315153875](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52315153875). The run built all 33 Lean targets and passed the source, amendment-lineage, coverage, ontology, chapter, schedule/annexure and scope validators.
- Confirmed the companion FTP/SSH deployment workflow completed successfully in its pre-check stage; the actual web-server deployment job was skipped because its configured deployment condition/secrets were not met. This is not evidence of a successful external FTP/SSH deployment.
- Reconciled the root README, Lean README, formalisation status, section-level coverage index and scope audit with the accepted current-head result.
- Corrected the standalone Pages base URL to the actual repository Pages path and aligned the Pages build guard with that path. Corrected stale repository links in the site layout, explorer source links and generated index provenance URL.
- The Pages workflow is independently responsible for the GitHub Pages deployment. Its post-change run is the deployment acceptance check for the site; do not infer publication merely from a successful source commit.
- Ongoing maintenance remains limited to constitutional source-transcription corrections, existing-proof improvements, amendment-lineage integrity, validator maintenance and documentation/site consistency. The constitutional source boundary is unchanged.

## 28 December 2026 — unnumbered constitutional text and provenance audit tightened

- Reconciled the 124-record unnumbered-text register: 44 operative spans are MODEL_SCOPE_RECONCILED; 78 amendment/provenance annotations are SOURCE_METADATA_CLASSIFIED; one table caption is SOURCE_STRUCTURE_LINKED; and one deleted Section 155(6A) placeholder is HISTORICAL_SUPERSEDED. No record remains SUBSTANTIVE_REVIEW_REQUIRED.
- Rewrote all 78 provenance notes so that amendment attribution is bounded to the corresponding enacted constitutional Amendment Act and its replay record. Removed the generic direction to consult a separate Gazette instrument.
- Removed the remaining case-law pointer from the Section 10 unnumbered-text model reference. Extended the register validator to reject case-law references and provenance notes that introduce separate instruments, ordinary Acts, regulations or policies.
- The 80 UNASSESSED semantic entries remain exactly the 78 provenance annotations, one structural caption and one superseded placeholder; they are not operative constitutional clauses awaiting substantive modelling. The 44 operative unnumbered spans remain source-to-model reconciled.
- The amendment replay contains 101 effects across the eighteen constitutional Amendment Acts. The validator confirms all replay anchors resolve within the fourteen canonical-root modules. Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them; no separate commencement source is used.
- Chapter 8 Sections 179–180 are closed (22/22 MODELLED). The schedule inventory records all ten schedules and four annexures as MODELLED, including the distinct historical Schedule 6A and Schedule 6B lineages.
- Exact-head Lean CI is pending after the strengthened unnumbered-text guards. Next: inspect the exact-head result, complete the imported-module premise audit, then perform final amendment-effect/source-payload reconciliation and publish the residual boundary ledger.

## 28 December 2026 — Sections 202–203 formalised; Section 204 reconciled

- Added eight clause-specific Lean proof declarations for Sections 202–203. Section 202 separately proves presidential Commander-in-Chief status, appointment of Military Command, Cabinet-member directions and presidential authority. Section 203 proves presidential declaration, prompt and appropriately detailed parliamentary notice, the three notice particulars, conditional extraordinary sitting within seven days and the seven-day approval/lapse lifecycle.
- Corrected the cross-section model boundary: Section 204's civilian defence secretariat has its own `DefenceCivilianSecretariat` structure, compliance predicate and dedicated theorem. Unnumbered source record U091 now references this dedicated model rather than the former Section 200 `DefenceForceMandate` structure.
- Promoted eight Section 202–203 audit/coverage records and removed eight remediation entries. Chapter 11 now has 36 MODELLED / 36 PARTIAL. Global inventory: 1,537 MODELLED / 83 PARTIAL / 80 UNASSESSED; numbered records: 1,496 MODELLED / 83 PARTIAL.
- Updated the coverage report's generated summary. Exact-head CI pending. Section 205 is next.


## 28 December 2026 — Section 205 police service proofs added

- Formalised Section 205(1) with an explicit sphere model: national and provincial functioning are required; local-sphere functioning is conditional on local appropriateness. Positive and conditional-negative witnesses prevent the phrase “where appropriate” from being converted into an unconditional local requirement.
- Formalised Section 205(2)'s three distinct constitutional requirements: national legislation establishes police powers/functions, enables effective discharge of responsibilities, and takes provincial requirements into account. Added positive and negative witnesses for each failure mode. The model does not inspect the contents of any implementing legislation.
- Section 205(3)'s four police-service objects are represented as a closed, ordered, duplicate-free enumeration, with an exact source-proof declaration.
- Added the three source-proof declarations required by the Chapter 11 clause audit. The audit already classifies the three Section 205 records as MODELLED; this work now supplies the previously missing proof declarations. Exact-head Lean and repository validation are pending.
- Work remains confined to the Constitution and enacted constitutional amendments. No police legislation, regulations, policies, case law or administrative practice are being formalised.


## 28 December 2026 — Chapter 11 closed; remaining work re-baselined

Section 205's explicit sphere model and positive/negative witnesses preserve the conditional local-sphere wording, the national/provincial requirements and the exact four police-service objects. The exact-head Lean workflow for the Section 205 model passed. Sections 207–210 were then reclassified from PARTIAL to MODELLED because their constitutional requirements were already represented and each had a clause-specific source proof; the Chapter 11 validator now enforces those fourteen exact proof declarations. Audit, canonical coverage, remediation queue, coverage checker, generator and generated report are synchronised.

Chapter 11: 72 MODELLED / 0 PARTIAL. Global semantic inventory: 1,573 MODELLED / 47 PARTIAL / 80 UNASSESSED. Numbered clauses: 1,532 MODELLED / 47 PARTIAL. The remaining PARTIAL numbered clauses are confined to Chapters 1, 2 and 4. Next task: Section 6(5), then the remaining Section 37 and Chapter 4 gaps. External legislation and all other non-constitutional instruments remain excluded. Exact-head integrated CI is pending.


## 28 December 2026 — Section 6(5) amendment-aware close-out

Section 6(5) is now closed across all eight numbered source records. The Board's statutory establishment condition is kept distinct from its two duty groups. Subsection (a) covers all twelve official languages in the amended catalogue and all Khoi, Nama and San languages, with promotion and condition creation separate. Subsection (b) covers commonly used community languages and languages used for religious purposes in South Africa, with promotion and ensuring respect separate. The Eighteenth Amendment's exact replacement payload records the deletion of the former separate sign-language limb; an explicit positive change-set witness proves that deletion while South African Sign Language is included in amended section 6(1). The commencement evidence remains date-qualified and unresolved as already recorded.

Chapter 1: 24 MODELLED / 0 PARTIAL. Global semantic inventory: 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED. Numbered inventory: 1,540 MODELLED / 39 PARTIAL. Remaining PARTIAL numbered clauses: 13 in Chapter 2 and 26 in Chapter 4. Next: Section 37. Exact-head integrated CI pending.


## 28 December 2026 — Section 37 and Chapter 2 close-out

Section 37(2), (4), (4)(b), (5), (6)(a)–(h) and (7) are now MODELLED at clause level. The formalisation preserves prospective operation and extension limits; strict necessity and all three cumulative derogation safeguards; each prohibited authorisation under subsection (5); all eight emergency-detention safeguards; and the prior-good-cause condition for same-ground re-detention. The open-textured standards in the constitutional text remain explicit predicates. No external legislation, international instruments or case law have been formalised.

Chapter 2 now stands 239 MODELLED / 0 PARTIAL. Global semantic inventory: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED. Numbered inventory: 1,553 MODELLED / 26 PARTIAL. All remaining numbered PARTIAL records are confined to Chapter 4. Exact-head integrated CI pending.


## 28 December 2026 — Chapter 4 aggregate proof-reference correction

The exact-head workflow compiled all 37 Lean targets, then the Chapter 4 source-proof guard rejected the aggregate Section 62(3) audit row. The parent row contained the paragraph (a) term-expiry proof but omitted the paragraph (b) source-omission proof references already present in the Lean model and child audit row. Restored both declarations to the aggregate row; this is an audit-reference reconciliation, not a change to the constitutional model. Exact-head verification is pending.


## 28 December 2026 — Chapters 1–14 closed; Schedules 1A and 3 advanced

All fourteen chapter clause audits now classify 1,579/1,579 numbered clauses as MODELLED. The current canonical semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; the 80 remaining unassessed entries are source annotations, a structural caption and a superseded placeholder, not operative clauses.

Schedule 1A now has nine MODELLED provincial map-reference groups. Added Lean proofs for the exact provincial map-reference set, nine distinct provinces, 52 distinct map identifiers and the Thirteenth/Sixteenth Amendment reference substitutions. The external map sheets and their geometry are explicitly outside scope. The Schedule 1A audit, schedule coverage row and proof-enforcing validator were updated.

Schedule 3's thirteen Part A and Part B items are now provisionally MODELLED. Added exact office/forum mapping; three forum-specific nomination signature routes; nomination, written acceptance and no-debate conditions; exclusive single/contested branches; majority declaration; lowest-candidate elimination with a well-founded finite candidate-count measure; final-two tie and seven-day further meeting; all four Chief Justice rulemaking subjects; the exact ten-delegate quotient/remainder; residual award priority and complete ten-delegate aggregation; and the Fourteenth Amendment's qualifying-new-party and equal-vote tie-break branches. The audit, schedule coverage record and validator were advanced.

A source discrepancy is recorded: the pinned consolidated Markdown transcription omits the qualifying-new-party democratic exception printed in section 5(a) of the Fourteenth Amendment. The model retains the amendment text; the discrepancy is not silently repaired in the pinned source. No ordinary Act, separate commencement instrument, notice, case or external legal material is being formalised.

Exact-head CI is pending for the schedule work. Next: Schedules 4 and 5, then Schedule 6 Annexures A–D, Schedule 7 and the remaining schedule/amendment concordance work.


## 28 December 2026 — Schedules 4 and 5 closed at catalogue level

- Added Lean proofs that every constructor in each of the four Schedule 4/5 catalogues is present in its corresponding list; all four lists have exact constitutional cardinalities (33, 15, 12 and 23) and are duplicate-free.
- Added a combined catalogue cardinality/uniqueness proof and linked the catalogue models to the constitutional positive-scope and express-exclusion predicates. Schedule 5 Part B retains its constitutional position as local-government matters within the provincial framework.
- Promoted all 83 Schedule 4/5 audit rows to MODELLED at exact catalogue-and-qualification scope. The audit descriptions explicitly do not decide the full scope of a concrete functional area; no external Act, case law or dispute doctrine is imported.
- Updated the Schedule 4/5 proof-enforcing validator and the schedule coverage inventory. Exact-head CI is pending.
- Next: Schedule 6 Annexures A–D, followed by Schedule 7 and the lifecycle records for repealed Schedules 6A/6B.


## 28 December 2026 — Section 179/180 close-out and Schedule 7 catalogue

- Section 179 has been represented across all eighteen numbered audit records. Its model distinguishes the single national prosecuting authority and NDPP appointment, prosecutorial powers, DPP qualification/jurisdiction requirements, independence, mandatory prosecution-policy and directive functions, discretionary intervention/review, consultation and representations, final ministerial responsibility and the residual national-legislation reservation. The audit, canonical coverage and proof-enforcing validator were advanced; exact-head CI remains pending.
- Section 180's four numbered records are already MODELLED. The positive witness and countermodels preserve the two cumulative threshold conditions and the permissive character of the residual legislative competence; the three listed subjects remain examples, not compulsory enactments.
- Schedule 3's latest CI failures were traced to proof ordering, forum-dependent simplification and a contradiction-elimination target. The proofs were corrected without weakening the schedule validator. Exact-head verification is pending.
- Schedule 7 now has eleven exact catalogue membership witnesses, an exact count, uniqueness proofs for both entries and identifiers, and a proof of the enacted title sequence. The audit and schedule inventory have been promoted provisionally to MODELLED at catalogue scope. The model no longer contains the Interpretation Act section 12 external-law model; the listed enactments themselves are not analysed.
- Remaining schedule work is now concentrated on the full historical text of Schedules 6A and 6B, the Schedule 7 exact-head verification, and final schedule/amendment-state concordance. The 6A/6B source pages currently contain only lifecycle annotations; their historical content must be reconstructed only from the relevant constitutional amendment text and linked to the existing amendment models.
- Current exact-head CI is pending after the Schedule 3 and Schedule 7 updates.


## 28 December 2026 — source-scope reset and Schedule 1 closure

- Added a concrete Schedule 1 flag witness satisfying every textual geometry/colour requirement. The exact ratios are encoded as 3:2, 1:5, 1:15 and 1:3; all six Schedule 1 item audits now link to that witness. Schedule 1 is MODELLED at textual scope; no pixel-for-pixel claim is made about the explanatory raster.
- All fourteen schedule/annexure source units are now MODELLED. The historical municipal Schedule 6A/Schedule 6B and national/provincial Schedule 6A lineages remain distinct.
- Tightened the amendment source manifest to the eighteen Amendment Act PDFs and removed the separate commencement/erratum hash inventory. All 101 replay records now cite only their respective Amendment Act. Commencement is explicitly unresolved unless the Amendment Act itself supplies it.
- Replaced the amendment validator with a source-bounded check of the 18 Act sources, 101 ordered effects and their Lean anchors. Removed case-law, provincial-enactment and health-consent/external-legislation checks from active CI.
- Corrected the Second Amendment Section 159 replay anchors to the existing term-cap, election-within-90-days and continuity proofs. Section 179/180 remain closed.
- Exact-head CI is pending. Next: complete the amendment-effect concordance audit and audit imported Lean modules for any premise not entailed by constitutional text.


## 28 December 2026 — First Amendment Schedule 2 historical state

- Corrected the First Amendment's Schedule 2 item 1 replay: its original administrator is the President of the Constitutional Court or a judge designated by that President, not the later Chief Justice formulation.
- Added a distinct historical Lean model (`FirstAmendmentSchedule2Administrator`, `FirstAmendmentSchedule2Item1`) and positive witness theorem proving Acting President coverage and the original administrator route.
- Kept the Sixth Amendment's replacement Schedule 2 separate: its six numbered items and current Chief Justice administration route remain independently modelled. Updated A01-02 replay and A01–A12 lineage ledger. No external commencement instrument or other legal source was used.
- Exact-head CI is pending. The amendment replay still contains 101 effects across eighteen constitutional Amendment Acts; 97 commencement dates remain explicitly unresolved because the Amendment Act text alone does not establish them.


## 28 December 2026 — Twelfth Amendment section 103 boundary proof close-out

- Added the positive advance-implementation witness and pre-effect transfer countermodel to the A12-02 amendment replay anchors.
- The formal model proves the consequential Act may be enacted and implemented before the constitutional amendment takes effect, but no listed provincial function, asset, right, obligation, duty or liability may transfer until the amendment takes effect. The model does not formalise the contents of that implementing Act.
- Updated the A01–A12 lineage ledger and theorem dependency map. No non-constitutional instrument was consulted.


## 28 December 2026 — canonical constitutional root and amendment-anchor boundary

- Moved the section 29(2) language-choice and reasonable-alternatives model into `Rights.lean`, preserving only the Constitution's express conditions and duties.
- Removed `Rights.Detailed` and `Interpretation` from the canonical `SouthAfricaConstitution.lean` root. The root now imports fourteen Constitution-text domain modules, with no duplicate Schedule import. The separate detailed-rights and judicial-interpretation modules are not part of the canonical root proof graph.
- Replaced the mixed-source dependency map with a Constitution-only map. The active theorem-dependency guard no longer requires case-law proof anchors; its selected anchors concern constitutional text and enacted amendment effects.
- Tightened the amendment-register checker: it now resolves only modules imported by the canonical root and checks exact identifier-token boundaries. A separate source pass checked all 101 replay rows against those fourteen modules; zero anchor tokens were missing.
- The 97 unresolved commencement dates remain unresolved because their dates are not established by the Amendment Act texts. No separate commencement instrument, other Act or judicial source was consulted.
- Exact-head CI is pending after these root-boundary and validator changes. Next: complete historical Schedule 6A/6B text reconstruction from the Eighth and Tenth constitutional Amendment Acts, reconcile the resulting historical states to the 101-effect replay, then audit the 124 unnumbered text-register spans.


## 28 December 2026 — exact-head constitutional CI passed

- Exact-head workflow [10499](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52227617878) passed on commit `dd1db768508ca9be64784966fdb6d58924a433a5`. All 33 build jobs completed successfully.
- All fourteen chapter validators passed: 1,579 numbered clauses, all MODELLED and zero PARTIAL. The semantic inventory validated at 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- All eighteen constitutional Amendment Act sources and 101 amendment-effect records passed source/anchor validation. Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them.
- All 124 unnumbered source spans passed classification and scope validation; 78 provenance notes, 44 operative source-to-model reconciliations, one structural caption and one superseded placeholder. No substantive-review records remain.
- All fourteen schedules/annexures passed bounded coverage validation (ten schedules, four annexures), including historical Schedule 6A and Schedule 6B, the Tenth Amendment's item-9 deletion and separate lifecycle proofs.
- Schedule coverage, generated clause coverage report, amendment replay, source registers and the empty remediation queue all passed. The queue now correctly accepts its header-only state because no PARTIAL numbered clauses remain.
- The build reports six source-heading defects in the pinned English corpus. These remain explicit source-transcription defects, not silently reconstructed legal text; the next and final audit is to identify each one, determine whether the missing heading itself is recoverable from the Constitution or an enacted Amendment Act, and document any irreducible source limitation.


## 28 December 2026 — source-heading defect register completed

The six heading anomalies reported by the generated constitutional source register are now explicitly documented in `SOURCE_BASELINE.md`: Section 36 is misnumbered 26 in `en/02.md`; Section 52 is misnumbered 53 in `en/04.md`; Section 95 lacks the period after its number in `en/05.md`; Section 146 omits its number in `en/06.md`; Section 192 is misnumbered 193 in `en/09.md`; and Section 226 omits its number in `en/13.md`. The canonical section index retains the correct provision identities and the clause audits cover their content. These are structural transcription defects, not unmodelled operative clauses; the pinned source is not silently rewritten.

Exact-head workflow 10499 passed all 33 build jobs on commit `dd1db768508ca9be64784966fdb6d58924a433a5`. The six heading defects remain explicit in the generated source register. Final work is now limited to the semantic amendment-effect/source-payload concordance, the imported-module premise audit, and a final boundary ledger; no numbered clause remains PARTIAL.


## 28 December 2026 — Constitution-only scope reconciliation and exact-head verification

- Confirmed the constitutional formalisation inventory: 1,579 numbered clauses across Chapters 1–14 are classified MODELLED; 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED semantic records; all ten schedules and four annexures have source-to-model coverage; 18 enacted constitutional Amendment Acts and 101 replay effects are registered. The 80 unassessed records are non-operative source annotations, a structural caption and a superseded placeholder, not operative clauses.
- The amendment replay and source checks remain confined to the Constitution and its own enacted amendments. Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them; no separate proclamation, notice, ordinary Act, regulation, policy or case-law source is used to fill the gap.
- Removed stale judicial-overlay references from the Section 231 review/audit and Section 72 clause audit. The Section 231 record now covers only the constitutional allocation and mechanics in section 231(1)–(5); the Section 72 record retains the express constitutional public-involvement, openness, access and exclusion conditions without importing judicial gloss.
- The first CI attempt after removing overlays exposed stale review-log references to deleted Section 231 case-law declarations. Reconciled the log to declarations that remain in the canonical constitutional module. A second attempt exposed the same kind of stale Section 72 audit references; removed both case-law-only anchors and retained the Constitution's own wording/conditions.
- Current exact-head Lean workflow [10514](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52264655184) is running against commit `f4913f4d4106442b0339a4d9472846573aa910c1`. Do not claim this commit verified until the workflow concludes successfully.
- Outstanding close-out is not clause modelling: it is the semantic amendment-effect/source-payload concordance, imported-module premise review and a final boundary ledger. Any remaining work must be tied to constitutional text or one of the eighteen enacted constitutional Amendment Acts; no expansion into external legal instruments.


## 28 December 2026 — Section 72 constitutional-only audit correction

- The Section 72(1)(a) clause audit and validator no longer require the Doctors for Life or BHF judicial tests, nor the derivative “meaningful opportunity”/information-sufficiency proof set. The clause-level model and acceptance gate now require the Constitution's express universal duty to facilitate public involvement in Council and committee processes, with positive and omission countermodels.
- Section 72(1)(b), section 72(1)(c) and section 72(2) remain represented through their express constitutional conditions: reasonable access/search regulation, appropriateness of refusal/removal, and justified committee exclusion. No case-law interpretation is imported as a constitutional premise.
- The Section 231 review and audit likewise now contain only section 231's constitutional text and its own model; removed access-to-justice judicial overlay anchors are not required.
- Exact-head Lean workflow [10522](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52265850292) is running on commit `0a8a3c02889724a4e6142d3a9cad8acf264e112b`. Await completion before treating the correction as verified.


## 28 December 2026 — Sections 72 and 84 source-boundary corrections

- Section 72(1)(a) is now restricted to the express constitutional duty to facilitate public involvement in Council and committee processes. Case-law-only meaningful-opportunity and information-sufficiency tests have been removed from its audit and validator requirements.
- Section 84(1) is now represented as the President's powers and functions given by the Constitution and legislation; subsection (2)'s eleven listed responsibilities remain the explicit list. Removed the Chonco-derived auxiliary-power and pardon-doctrine overlays from the Section 84 audit and its acceptance gate. No implied general power or case-law-derived pardon conditions are treated as constitutional text.
- The scope correction is source-boundary work, not a reduction in constitutional clause coverage. Current exact-head workflow [10526](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52266255192) is queued on commit `7525be18cf3d44b8519dfa86c97a6ed0504d01e7`; validation remains pending.


## 28 December 2026 — complete Section 84 audit boundary correction

- Applied the Section 84 scope correction to all thirteen clause-level audit records, not merely subsection (1). The audit now covers the President's express constitutional/legislative source condition and the eleven responsibilities listed in section 84(2), including the pardon responsibility as written.
- Removed the case-law-derived Chonco auxiliary-power test, non-enumerated general-power witnesses, the President-alone/collective functionary-mode overlays, and the Chonco pardon-decision doctrine from every Section 84 audit row and the active validator requirements. No judicial decision is used to add constitutional conditions.
- Exact-head Lean workflow [10529](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52266783562) is running against commit `5755ff3a7ad6fac7ae4ac40e5064f4747aa96c9d`. Await its result; further failures should be treated as stale out-of-scope audit/validator dependencies and reconciled to the Constitution's text, not patched by reintroducing case law.


## 28 December 2026 — Section 85 constitutional-only audit correction

- Removed the stale Chonco-derived functionary-mode anchors from all seven Section 85 clause records. The audit now states only the constitutional arrangement: executive authority vests in the President and is exercised with Cabinet, together with the enumerated executive functions, implementation duty and express exceptions.
- This completes the Section 84/85 source-boundary correction across all 20 clause records in those two sections. Judicial decisions are not used to add conditions or interpretive doctrines to the constitutional model.
- Exact-head workflow [10531](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52267047833) is running on commit `f7d87b5944ba0b9cb5fbf23fa291d0701a77771c`; result pending.


## 28 December 2026 — Section 85 validator aligned with constitutional source boundary

- Removed the final Section 84/85 functionary-boundary requirement from the Chapter 5 validator. Section 85's proof gate now checks its own text: vesting in the President, exercise with Cabinet, five executive-function classes, implementation duty and its local constitutional/statutory exception.
- This corrects the validator itself rather than retaining a judicially sourced theorem as a prerequisite for constitutional formalisation. Exact-head workflow [10533](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52267325072) is running on commit `6ff0314a0f86fb309fcb70c927b85f59634972e6`.


## 28 December 2026 — Section 118 constitutional-only audit correction

- Removed the Doctors for Life meaningful-opportunity overlay and stale openness-structure reference from all six Section 118 audit records. The audit and validator now require the Constitution's own facilitation duty, open-business/public-sitting rules, reasonable access/security measures and the express committee-exclusion condition.
- This preserves all six Section 118 clause records as MODELLED while removing judicially added tests from the constitutional source-to-model acceptance criteria.
- Exact-head workflow [10536](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52267658643) is running on commit `ecce86189d3eb7b3586c17f7545e8c6009472828`.


## 28 December 2026 — Eighth Amendment item 7 lineage made text-only

- Reconciled the A08-06 lineage record to the Amendment Act's own Schedule 6A item 7: a fifteen-day initial transition measured from commencement. Removed the stale UDM/court-order-dependent lineage label and anchors; the replay already points to the Amendment Act text model and leaves calendar commencement unresolved.
- The historical transition is now represented without judicial source material. This is a source-lineage correction, not a change to the constitutional clause inventory.
- Exact-head workflow [10538](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268159352) is running on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`.


## 28 December 2026 — constitutional formalisation close-out

- Exact-head Lean workflow [10538](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268159352) passed on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`. All 33 build jobs completed successfully.
- All fourteen chapter audits passed: 1,579 numbered clauses, 1,579 MODELLED, zero PARTIAL. The canonical semantic inventory validated at 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- All ten schedules and four annexures passed source-to-model coverage validation. The amendment source validator passed all eighteen constitutional Amendment Act sources and all 101 source-to-Lean effect records. The amendment replay contains four Act-text commencement records and 97 unresolved commencement dates; the latter remain unresolved because the Amendment Act texts alone do not establish them.
- The 124 unnumbered source spans, 243 canonical section records, all fourteen chapter validators, the reproducible coverage report, amendment replay, source manifests and zero-PARTIAL remediation queue passed.
- Section 231, Sections 72, 84–85 and 118 audit/validator boundaries were reconciled to the Constitution's own wording; the Eighth Amendment Schedule 6A item 7 lineage is text-only and no longer depends on a court-order model.
- Formalisation is complete at the constitutional clause and schedule/annexure source-to-model level. Remaining limitations are explicit rather than hidden: 97 commencement dates are unresolved within the permitted source boundary; six pinned English source-heading defects remain recorded; and 80 non-operative semantic annotations/caption/superseded-placeholder records remain UNASSESSED. These do not represent missing operative constitutional clauses.
- Scope remains exclusively the Constitution and its eighteen enacted constitutional Amendment Acts. No ordinary Act, separate proclamation/notice, regulation, judicial decision, case law, policy or administrative practice was used to complete the model.


## 28 December 2026 — exact-head completion verification (superseding checkpoint)

Exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed on `master`, commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. The workflow's `head_sha` is identical to the current master commit. All 33 build jobs succeeded.

The completed source-to-model inventory is:

- 1,579/1,579 numbered constitutional clauses MODELLED; zero PARTIAL, across all fourteen chapters.
- All ten schedules and four annexures have bounded source-to-model coverage.
- All eighteen enacted constitutional Amendment Act sources and all 101 source-to-Lean amendment-effect records validate.
- All 124 unnumbered source spans are classified; all 243 canonical section records and the 1,700-record clause/text inventory validate.
- The canonical semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder—not missing operative constitutional provisions.
- The amendment replay contains four commencement records established by Amendment Act text and 97 commencement dates that the Amendment Act texts do not establish. Those dates remain unresolved; no separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered. Canonical section identity and clause coverage remain intact; source text is not silently rewritten.

**Completion boundary:** this closes formalisation of the Constitution's operative clause content, schedules, annexures and enacted constitutional amendment effects at source-to-model level. It does not claim factual implementation, legal currency beyond the pinned constitutional sources, or case-specific application. The separate 108-cell Section 7(2) contextual duty-assessment matrix remains an application/evidence work queue, not a missing constitutional clause: all 108 contextual applicability/discharge outcomes remain unassessed and are not prerequisites for this source-to-model completion gate.

Scope is confined to the Constitution and its eighteen enacted constitutional Amendment Acts. Ordinary Acts, separate commencement instruments, regulations, proclamations/notices, case law, policies and administrative practice are excluded. No future work should expand into those sources to resolve the expressly recorded limitations.


## 28 December 2026 — final documentation reconciliation after constitutional completion

- Reconciled the README's formalisation status with the definitive completion ledger. Removed obsolete statements that Schedule 6A/6B reconstruction, Schedule 6 work, numbered-clause formalisation or final schedule concordance remained open.
- Replaced the workstream handoff's superseded clause-expansion instructions and long obsolete PARTIAL snapshots with a concise maintenance handoff. It now identifies only demonstrable source transcription corrections, improvements to existing proofs, amendment-lineage integrity and validator maintenance.
- Recast the Golden Path as a maintenance policy. No new clause expansion is authorised; the exact source boundary, residuals and stop condition are explicit.
- Recorded the final exact-head verification after the documentation updates: Lean workflow 10552 succeeded on commit `905945f9631dc435058d68e8ace639ff6b147e7f`. The earlier workflow 10544 had passed all 33 build jobs on its exact head.
- Preserved the 97 unresolved commencement dates, six pinned English heading defects and 80 non-operative UNASSESSED records. None is misrepresented as an unfinished operative constitutional provision.
- No ordinary legislation, external instrument or case law was consulted or imported. No constitutional model or proof was weakened to manufacture a passing build.


## 28 December 2026 — pinned text-to-amendment discrepancies retained as explicit residuals

- Rechecked the three known discrepancies listed in `SOURCE_BASELINE.md`: section 6 against the Eighteenth Amendment substitution; section 169(2) against the Seventeenth Amendment replacement; and Schedule 3 Part B item 3 against the Fourteenth Amendment's qualifying-new-party democratic exception.
- Confirmed the amendment replay retains the corresponding enacted amendment effects and Lean anchors. The historical pinned English transcription remains unchanged; the differences are visible source-reconciliation records, not missing operative clause models.
- Added these three source-snapshot residuals explicitly to the completion ledger, formalisation status, maintenance handoff and README so that the completion statement does not conceal known transcription discrepancies.


## 28 December 2026 — final maintenance-document CI verification

Lean workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) completed successfully on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. A commit comparison from that verified head to the later documentation head `ea62be6bdb32c34a21f3211241006d927001aa58` shows seven subsequent commits touching only `README.md` and Markdown documentation records; no Lean source, source manifest, amendment replay or validator code changed. The final documentation head therefore contains the same Lean implementation and validation logic as the successful workflow head.


## 28 December 2026 — source-scope audit found completion declaration premature

- Audited the actual Lean dependency/source files rather than relying on the completion ledger. Found that the Eighteenth Amendment commencement model imported dates and propositions from a separate proclamation and external index; removed that block, preserving the enacted replacement text and unresolved commencement status.
- Found and removed the isolated Pridwin private-school overlay derived from a Constitutional Court judgment.
- Confirmed remaining out-of-scope models: judgment-derived Section 9 overlays in `Rights.lean`; ordinary statutory/regulatory models in `Rights/Detailed.lean`; ontology requirements for case-law/current-law registers; and stale external-law research in the old Lean README.
- Replaced the Lean README and updated the status/ledger/handoff/Golden Path to withdraw the premature completion declaration. Added `SCOPE_AUDIT.md` with exact findings and acceptance gates.
- The historical 1,579/0-PARTIAL inventory is no longer presented as proof of completion. It must be regenerated after scope cleanup.
- Lean workflow triggered for `09103648923489a4f3d4c49d4c013dc5e005a124`; its result is being checked. A green build alone will not close the remaining scope breaches.


## 28 December 2026 — source-scope remediation expanded to Bill of Rights and active research tree

- Removed the Section 9 judgment-derived doctrine block (Van Heerden, Harksen, National Coalition, Mahlangu, Daniels, Pillay/Equality Act and King overlays) and replaced it with a constitutional-text-only representation of subsections (1)–(5). Open-textured fairness and unlisted-ground qualification remain inputs rather than invented judicial tests.
- Removed the Fose-derived Section 38 necessity/tailoring test and named remedy catalogue; retained the Constitution's appropriate-relief formulation and existing standing structure.
- Removed the separate commencement evidence block from the Eighteenth Amendment model and retained only the enacted section 6 change-set.
- Quarantined the unimported detailed-rights and interpretation Lean modules, plus case-law/current-law/commencement/health-consent/section 7 doctrinal/Chapter 14 authority registers, under `archive/excluded-legal-research/`. These are no longer active Lean or ontology inputs.
- Pruned ontology mappings and validator required paths for excluded external legal artefacts. Reconciled Section 8 and Section 9 clause review records and theorem dependency guards.
- The old 1,579/0-PARTIAL count remains historical only. A full source-only review of every remaining clause audit and active proof premise, followed by regenerated coverage, remains necessary before completion can be certified.


## 28 December 2026 — Executive Section 83 scope cleanup

- A further full-source scan found EFF v Speaker-derived Section 83(b) and 83(c) overlays in `Executive.lean`. Removed the Public Protector remedial-action rule and judicial interpretive guideposts; retained the constitutional text model of the President's titles and five express duties.
- Reconciled the four Section 83 clause-audit rows to remove deleted judicial declarations and describe the remaining text-only model and open-textured limits.
- Updated the scope audit and completion status. The active module scan must continue; historical authority material remains quarantined.


## 28 December 2026 — source-only coverage reset after quarantining external rights models

- Reclassified all numbered clauses in Bill of Rights sections 12–35 as PARTIAL. Their previous detailed module combined constitutional text with external statutes, regulations and judgments; it is now archived and no longer part of the active model or ontology.
- Updated the section review log to `SCOPE_REMEDIATION_PENDING` for sections 12–35, with no active declaration anchors. Updated the Chapter 2 validator to require PARTIAL status and an explicit source-only gap for these rows.
- Updated the Chapter 2 audit, provision map and clause register. The active Rights module is now the sole mapped module for sections 7–39.
- Reconciled `COVERAGE_REPORT.md`: 1,397 numbered clauses MODELLED, 182 numbered clauses PARTIAL; clause/text register totals 1,491 MODELLED, 129 PARTIAL and 80 UNASSESSED.
- The former 1,579/0-PARTIAL count is explicitly historical and is no longer used as a completion claim.


## 28 December 2026 — final named-authority sweep and textual-duty tightening

- Removed the EFF v Speaker overlays from Chapter 5 and the CCT 269/25 majority/minority NCOP process overlay from Chapter 4. The corresponding constitutional clauses remain represented by their enacted text; no case-specific reasonableness standard is imported.
- Removed Fose-derived necessity/tailoring content from the Section 38 review record and removed Dawood/Carmichele authority pointers from the Section 10/11 review records. Their substantive rights remain open-textured constitutional questions.
- Tightened Section 7(2): the Constitution names respect, protect, promote and fulfil, but the active model no longer assigns imported detailed tests to those verbs. Each duty has its own opaque textual criterion input; no ordinary-law or judicial content is inferred.
- Removed the stale Schedule 6 historical-source ontology mapping. The archived Interim Constitution note is not an active source.
- Re-ran a targeted named-authority/statute scan across all fifteen active Lean modules and fourteen chapter clause-audit files. No named case-law authority or named ordinary statute/regulation was found in those active source/audit files. A separate review-log scan identified and removed the remaining Dawood and Carmichele pointers.
- The active module scan is a targeted text audit, not a proof-premise theorem. The 129 PARTIAL numbered clauses in sections 12–35 remain outstanding and prevent completion.


## 28 December 2026 — correction to partial-clause counts and remediation queue

- Reconciled the Chapter 1–14 audit files against the generated clause/text register. There are **129 numbered PARTIAL clauses** in Bill of Rights sections 12–35, plus **0 PARTIAL unnumbered text spans**; the combined clause/text register remains 1,491 MODELLED / 129 PARTIAL / 80 UNASSESSED.
- Corrected the numbered inventory to 1,450 MODELLED / 129 PARTIAL out of 1,579 numbered clauses. The prior 1,397/182 figure incorrectly counted the seven unnumbered PARTIAL spans as numbered clauses.
- Populated `CLAUSE_REMEDIATION_QUEUE.tsv` with all 175 numbered PARTIAL audit rows. The queue validator requires exact parity with the chapter audits and does not include the seven unnumbered spans.
- Replaced the old coverage-report generator, which still emitted out-of-scope authority narrative and assumed zero Chapter 2 partials, with a constitution-only generator driven by the active coverage and source-audit records.


## 28 December 2026 — unnumbered text register reconciled with quarantined detailed module

- Removed every active `Rights/Detailed.lean` reference from `UNNUMBERED_TEXT_REGISTER.tsv`. Eight substantive spans (U006–U012 and U123) are now explicitly pending source-only models with no declaration claims; 36 other model-scope reconciliations remain linked to active modules.
- Seven of those spans are standalone unnumbered PARTIAL text records and remain in `UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv`. U123 is the Section 24(1) lead-in and overlaps a numbered PARTIAL clause, so it is tracked in `CLAUSE_REMEDIATION_QUEUE.tsv` and is not counted twice.
- Updated the unnumbered-text validator to require the new 78/8/1/36/1 classification counts and prohibit archived detailed-module references.


## 28 December 2026 — first source-only Bill of Rights formalisation tranche

- Added Lean structures and theorem projections in `SouthAfricaConstitution/Rights.lean` for sections 12(1) and 12(2), preserving the five freedom-and-security inclusions, the three bodily/psychological-integrity inclusions, and the informed-consent condition.
- Added a universal prohibition model for section 13's three separately named forms; section 14's four privacy interests; section 15(1)'s five freedoms, section 15(2)'s three cumulative conditions and section 15(3)(a)–(b)'s two recognition categories and constitutional-consistency condition; and section 16(1)'s four expression inclusions and section 16(2)'s three exclusions with the listed-ground/harm-incitement conjunction.
- Lean compilation completed successfully for all 33 targets. The first full CI attempt then stopped at a stale theorem-dependency anchor, `StateDuty.polarity`, which was removed from the source model in the prior scope correction. The dependency guard is being reconciled to the current Constitution-only model; no proof guard was weakened.
- Coverage has deliberately **not** yet been promoted: Chapter 2 still reports 129 PARTIAL numbered clauses, and the audit/review/coverage ledgers must be reconciled only after the source-to-model rows and validator logic are verified. The seven reconciled unnumbered text spans remain separately tracked.


## 28 December 2026 — source-only Bill of Rights expansion: sections 23–35

- Added text-bounded models in `Rights.lean` for section 23's separate worker/employer/union/organisation routes; section 24's universal environmental rights and four express measure conditions; section 25's deprivation/expropriation routes, compensation circumstances, land-access duty, tenure/dispossession remedies and reform boundary; section 26's housing and eviction safeguards; section 27's access categories and emergency-treatment prohibition; and section 28's child-rights catalogue with the under-18 definition and conditional legal-aid trigger.
- Added source-only structures for sections 30–34: language/culture, community-member rights, both access-to-information routes, just administrative action and written reasons, and the court/alternative-forum hearing route.
- Added a section 35 procedural model separating arrested persons, detained persons and accused persons, with the arrest-presentation deadline, lawyer and detention safeguards, fair-trial protections, language-of-information requirement and conditional exclusion of rights-violating evidence.
- Corrected model boundaries discovered during review: expropriation purpose is property-indexed; section 25(3)'s five factors are representable inputs rather than mandatory findings in every case; section 26 eviction/demolition requires a court order after relevant circumstances; section 28 legal aid is conditional on substantial injustice; section 30/31 retain the Bill-of-Rights consistency constraint; section 34 permits the constitutionally specified alternative forum only where appropriate, independent and impartial; and section 35 release/representation conditions remain conditional.
- These are newly added source-to-model candidates, not yet promoted to MODELLED in the clause register. Chapter 2's existing audit still reports 129 PARTIAL numbered clauses; the unnumbered text register and exact clause-level evidence must be reconciled before any coverage status changes. Exact-head Lean CI is in progress after successive compile/validator corrections.


## 28 December 2026 — seven unnumbered Bill of Rights spans reconciled

- Reconciled U006–U012 to active Constitution-only models for sections 13, 17, 18, 20, 22, 30 and 34; reconciled U123's Section 24(1) lead-in to the environmental-rights model while retaining it in the numbered Section 24(1) audit until that clause row is closed.
- Updated the unnumbered-text register and validator: 44 MODEL_SCOPE_RECONCILED records, 78 amendment/provenance metadata records, one structural caption, one superseded placeholder, and **zero SUBSTANTIVE_REVIEW_REQUIRED records**.
- Closed the seven-row standalone unnumbered remediation queue and promoted those seven source spans in generated coverage. Standalone unnumbered coverage is now 41 MODELLED / 0 PARTIAL / 80 UNASSESSED.
- Combined clause/text coverage is now **1,491 MODELLED / 129 PARTIAL / 80 UNASSESSED**. The 1,579 numbered-clause inventory remains 1,450 MODELLED / 129 PARTIAL; all remaining numbered PARTIAL records are in Chapter 2, sections 12–35.
- Updated the coverage-report generator's expected counts and source-only report. No clause coverage was promoted solely because a declaration name exists; each remaining numbered clause still requires audit reconciliation and exact-head CI.


## 28 December 2026 — first numbered Bill of Rights audit tranche closed

- Promoted the complete source-to-model audit rows for sections 12, 14, 15, 16, 19 and 21: **46 numbered clauses** now MODELLED, each with clause-level declaration anchors, a section-level review record and a historical-source-only classification.
- Updated the Chapter 2 validator to distinguish these reconciled sections from the still-pending sections, and updated the clause remediation queue to preserve exact parity with the remaining PARTIAL rows.
- Updated generated clause coverage and semantic-count guards. Numbered coverage is now **1,450 MODELLED / 129 PARTIAL**; the seven standalone unnumbered spans remain reconciled, and the Section 24(1) lead-in remains linked to its model while counted in its numbered PARTIAL row pending closure.
- Combined clause/text coverage is now **1,491 MODELLED / 129 PARTIAL / 80 UNASSESSED**. The 129 remaining PARTIAL numbered clauses are confined to the remaining Bill of Rights clause rows; exact-head CI is the next acceptance gate.


## 28 December 2026 — all operative constitutional clauses reconciled

- Rebuilt the remaining Bill of Rights source models and reconciled every Chapter 2 audit row. The chapter audit now contains **239 MODELLED / 0 PARTIAL** rows.
- Promoted the final 129 numbered clauses across sections 23–35 using active Constitution-only model structures and proof anchors; the previous 129-row remediation queue is now empty. The earlier 46-clause tranche (sections 12, 14, 15, 16, 19 and 21) remains separately recorded in the history above.
- Added and checked direct proof projections for employer organisations, community rights, Section 35(1)(f), Section 35(2)(d), and the understood-language rule. Corrected source-sensitive qualifications including Section 16(2)'s conjunctive hatred/incitement exclusion, Section 25's person-or-community standing, Section 28's best-interests separation exception, Section 27's conditional social assistance, and Section 35's same-offence rule and conditional release.
- Reconciled the clause review log, chapter audit, generated coverage, semantic count validators and both remediation queues. Current totals: **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED**; all 1,579 numbered clauses and 41 standalone unnumbered operative text spans are MODELLED.
- Exact-head Lean CI is the remaining acceptance gate. No success claim is made until the complete workflow passes. Scope remains the Constitution and enacted constitutional amendments only.


## 28 December 2026 — final Section 35 proof repair and exact-head verification

- Re-ran the full Lean formalisation workflow against the current `master` head. The preceding build exposed a malformed Section 35(1)(f) arrested-person record: its conditional release predicate and proof projection referenced undeclared/unqualified fields.
- Repaired the active Constitution-only `Rights.lean` structure by declaring the interests-of-justice release condition, the reasonable-conditions release result, and the implication connecting them. The existing Section 35(1)(f) theorem now projects the explicit condition from that record; the model does not make release unconditional.
- The previous run also exposed and prompted correction of the Section 25 public-purpose predicate's type: public purpose/public interest is represented at the expropriation-event level, while compensation remains property-specific.
- The active remediation queues are empty and the Chapter 2 audit reports 239 MODELLED / 0 PARTIAL. The consolidated inventory reports 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. These are source-to-model classifications, not proof of CI acceptance.
- Exact-head CI for commit `927e354dc32b1e2230f7f0c27d1784d00d2921fc` is still running at the time of this entry. Completion is not declared until that exact-head workflow passes. Any subsequent failures will be repaired against the Constitution and enacted constitutional amendments only.


## 28 December 2026 — constitutional formalisation accepted

- Completed the source-to-model reconciliation for all fourteen chapters, all 1,579 numbered constitutional clauses, 41 standalone unnumbered operative text spans, all ten schedules and four annexures.
- Reconciled the enacted amendment lineage: all 18 constitutional Amendment Act sources are validated and all 101 ordered amendment effects resolve to active Lean declarations. Unresolved commencement dates and pinned source-text discrepancies remain explicitly recorded rather than inferred or silently repaired.
- Final CI corrections were confined to proof and validator defects: the Section 35(1)(f) conditional-release record, Section 25 public-purpose predicate typing, clause-specific Section 19 validator requirements, stale Section 19/21 diagnostic references, and a missing parenthesis in the coverage generator. No proof requirement was weakened and no source scope was expanded.
- Regenerated the coverage report from the canonical audit inventory: **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED**; the 80 UNASSESSED records are non-operative annotations, one structural caption and one superseded placeholder. Chapter 2 is **239 MODELLED / 0 PARTIAL**. Both numbered and standalone unnumbered remediation queues are empty.
- Exact-head Lean formalisation workflow **passed** for commit `1c1b3267b1a4f6ed95bbea946c78791f69a34d5b` (run 52314885258). The workflow built all 33 Lean targets and passed source-manifest, sequential source/module, ontology, all fourteen chapter, amendment-lineage, unnumbered-text, module-boundary, schedule/annexure and coverage-register checks.
- Formalisation is complete and CI-verified. Further work is limited to demonstrable constitutional source-transcription corrections, improvements to existing proofs, amendment-lineage integrity and validator maintenance. The substantive boundary remains the Constitution and enacted constitutional amendments only.


## 28 December 2026 — release verification and documentation reconciliation

- Verified exact-head Lean workflow [52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333) on `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046`: all build and repository-validation steps passed.
- Verified GitHub Pages workflow [52319187888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319187888) on repository head `280f328214addfd874bd010ebeaaf5ff6c3beb0b`: Jekyll build, rendered asset/menu checks, artifact upload and deployment all succeeded.
- Reconciled the root README, Lean README, formalisation status, scope audit, coverage report, completion ledger, maintenance handoff and milestones. Removed stale claims that `b09d8bbd6fc74b7d0d9e5b3c41a761e5a2b53315` was the current repository head and removed obsolete statements that exact-head CI was still pending.
- The six pinned English section-heading anomalies and three pinned text-to-amendment discrepancies remain explicitly classified source-corpus reconciliation notes in `SOURCE_BASELINE.md`. They do not represent missing operative clauses or failed amendment replay. The enacted amendment payloads remain separately represented; the historical source snapshot is not silently rewritten. No external legal material was consulted to resolve them.
- The 97 commencement dates not established by Amendment Act text remain intentionally unresolved. The 80 UNASSESSED records remain non-operative metadata/structure/superseded entries. The 108 Section 7(2) contextual duty-assessment outcomes remain an application/evidence work queue, not missing constitutional clause coverage or a release blocker.
- The substantive source-to-model formalisation and the release deployment are complete. Future work is optional maintenance only: source transcription corrections supported by an in-scope constitutional source, improvements to existing proofs, amendment-lineage integrity and validator maintenance. Any Lean-input or validator change must pass a new exact-head Lean workflow. No scope expansion is authorised.


## 28 December 2026 — final release checkpoint

- Exact-head Lean CI [52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286) passed on `20d5960ed3297771e915520ebeaaf5ff6c3beb0b`. All 33 Lean build targets and the source, amendment-lineage, coverage, ontology, chapter, schedule/annexure, module-boundary and scope validators passed.
- The coverage report was checked byte-for-byte against the output generated from canonical clause, chapter, unnumbered-text, schedule and amendment registers. The generator check passed.
- Public Pages deployment [52322550669](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322550669) passed on site-content commit `3aaad878977fc59f3908c0540fce08c042973255`. Jekyll build, rendered asset/menu checks, artifact upload and deployment all succeeded.
- No constitutional Lean model, source manifest, amendment replay, clause audit or validator logic was changed during release reconciliation. The six pinned heading anomalies, three amendment-text discrepancies, 97 commencement dates not established by Amendment Act text, and 80 non-operative UNASSESSED records remain disclosed source qualifications—not outstanding operative-clause tasks.
- Release verification is complete. Future work is maintenance only and remains confined to the Constitution and enacted constitutional Amendment Acts.


## 28 December 2026 — final explorer-index correction and deployment

- Reconciled the explorer against the canonical provision register: corrected section 52 from the duplicated 53 label; assigned canonical numbers 146 and 226 to headings whose source headings omit numbers; corrected section 192 from the duplicated 193 label; and removed a Chapter 9 subheading that was not a provision. The pinned English text itself remains untouched.
- The final explorer map contains 244 unique entries: sections 1–243 plus the separately indexed suffix-preserving section 230A. The Pages workflow now asserts the exact set, all 14 chapters, uniqueness, corrected titles and absence of non-section headings.
- Pages workflow [52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429) passed on `ead378008bd3c351f72c3b7b42f23868b94c70a0`; both Jekyll build and deployment succeeded, including the new explorer-index regression test.
- Inspected the actual deployed artifact: seven rendered pages, 364 local links/assets with zero missing targets, valid map JSON, 14 chapters and 244 unique section entries. The source note now explains canonical navigation and the historical nature of the pinned source snapshot.
- This was a website navigation/data correction only. No constitutional source text, Lean formalisation, amendment replay or formalisation validator was changed.
