# Formalisation workstream handoff — 28 December 2026

## Purpose and operating instruction

This is the continuation brief for the next ChatGPT work session. The task is to complete the formalisation of the entire Constitution of the Republic of South Africa, 1996—not merely improve coverage registers or list future work.

Continue directly on master. Do not create branches or pull requests. Do not stop after one small change, and do not ask the user to say “continue”. Work through the ordered constitutional tasks, verify the work, update this handoff and the progress/audit records, and then proceed to the next task.

**Controlling scope restriction:** formalise only the Constitution of the Republic of South Africa, 1996, and the provisions of its eighteen enacted constitutional amendment Acts that alter the Constitution. Do not research, retrieve, model or audit ordinary Acts, regulations, proclamations, notices, errata, other instruments, case law, commentary, policy, practice or factual compliance. Where constitutional text refers to another law or instrument, record only the reference as a bounded dependency. This restriction supersedes any older handoff notes or progress entries that describe broader legal/current-law work.

Do not claim the Constitution is fully formalised until every operative provision—including unnumbered text, schedules, transitional provisions and amendment/commencement effects—has been source-reconciled, semantically represented to an appropriate level, reviewed, and supported by successful exact-head CI. A Lean build alone is not legal completeness.

## Current execution checkpoint — 28 December 2026

- All fourteen chapter audits classify all **1,579 numbered constitutional clauses as MODELLED**. The canonical semantic inventory is **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED** across 1,700 indexed clause/text records. The 80 unassessed records are amendment/commencement annotations, one structural caption and one superseded placeholder—not operative constitutional clauses.
- The Preamble's eleven source records are MODELLED. The unnumbered operative-text register has 44 source-to-model reconciliations, three of which overlap numbered clause spans.
- Schedule 1A is MODELLED at constitutional-reference level: nine provincial groups, 52 distinct map identifiers, and the Thirteenth/Sixteenth Amendment reference substitutions. The referenced map sheets and their geometry are external and excluded.
- Schedule 3's thirteen Part A/Part B items are MODELLED: eight office/forum routes; nomination, acceptance and signature conditions; single/contested branches; majority declaration; finite lowest-candidate elimination; final-two seven-day meeting; all four Chief Justice rulemaking subjects; exact ten-delegate formula; residual allocation priority; and the Fourteenth Amendment's new-party/equal-vote tie-breaks.
- Schedules 4 and 5 are now MODELLED at exact catalogue-and-qualification level: all 48 Schedule 4 and 35 Schedule 5 functional areas are enumerated, complete, duplicate-free and bounded by the express constitutional exclusions. The scope of a concrete functional area remains an input; no external legislation or case law is used to enlarge the model.
- A source discrepancy is recorded: the pinned consolidated Markdown transcription of Schedule 3 Part B item 3 omits the qualifying-new-party democratic exception printed in section 5(a) of the Fourteenth Amendment. The model retains the enacted amendment text and does not silently rewrite the pinned source.
- Exact-head CI for the Schedule 1A, Schedule 3 and Schedule 4–5 changes is pending. The previous exact-head run compiled all 37 Lean targets and passed the fourteen chapter validators, amendment replay and source-annotation checks; it then failed only because the generated coverage report was stale. That report was corrected; the current schedule changes are being verified.
- **Next task:** complete Schedule 6 Annexures A–D at source-text level, then Schedule 7 and the lifecycle records for repealed Schedules 6A/6B. Schedule 1's remaining visual/text boundary and amendment-to-final-text concordance follow.

## Work just completed

### Chapter 5 — section 83

File: lean/SouthAfricaConstitution/Executive.lean

- Retained four distinct section 83 predicates: Head of State; head of the national executive; duty to uphold, defend and respect the Constitution; duty to promote national unity and what advances the Republic.
- Added countermodels proving that the two constitutional titles do not themselves entail either affirmative duty.
- Added independence results showing that satisfying the Constitution-respect duty does not entail the unity/advancement duty, and vice versa.
- Linked the declarations to all four clause rows in lean/CHAPTER5_CLAUSE_AUDIT.tsv and synchronized the matching Chapter 5 records in lean/CLAUSE_REMEDIATION_QUEUE.tsv.
- The provision remains PARTIAL. Do not invent a closed test for evaluative concepts such as “national unity” or “that which will advance the Republic”. Identify relevant binding Constitutional Court interpretation and distinguish legal standard from evidence-dependent application.

### Chapter 5 — section 86

File: lean/SouthAfricaConstitution/Executive.lean

- Corrected the election occasion: the ordinary election occurs at the first sitting after an Assembly election, while a vacancy election is a separate authorised occasion; the 30-day deadline applies only to vacancy elections.
- Replaced an opaque presiding-authority Boolean with separate predicates for the Chief Justice and a judge designated by the Chief Justice.
- Replaced the opaque Schedule 3 Boolean with a typed Schedule3ElectionProcess tied to the National Assembly presidential election and a valid Schedule3Rulemaking record. The imported process models nominations, signatures, written acceptance, announcement without debate, single-candidate declaration, contested secret ballot, one vote per member, majority, elimination, ties and further meetings.
- Added a malformed-process countermodel that omits the required call for nominations. Added theorem anchors and positive/negative examples for election occasion, Assembly-member eligibility, presiding authority, the 30-day deadline and Schedule 3 binding.
- Updated all three section 86 audit rows and synchronized all three remediation-queue entries.
- Section 86 remains PARTIAL because the Chief Justice's actual prescribed rules and their factual application require current-source and legal review. Exact-head CI for the typed Schedule 3 integration is pending.

### Chapter 5 — section 92

File: lean/SouthAfricaConstitution/Executive.lean

- Replaced the coarse CabinetAccountability record with distinct assignment, accountability, constitutional-conduct and reporting predicates.
- Made responsibility for assigned executive functions conditional on presidential assignment, separately for the Deputy President and Ministers.
- Proved individual and collective accountability are distinct obligations; added countermodels showing neither entails the other.
- Split reporting into reports to Parliament, full reports, regular reports and reports concerning matters under the member's control.
- Added countermodels for failure to assume assigned functions, unconstitutional conduct, incomplete/irregular/misdirected reports, and a valid no-assignment case.
- Updated all five section 92 audit rows and synchronized all five remediation-queue entries.
- Section 92 remains PARTIAL pending assessment of real assignments, conduct and report adequacy. Exact-head CI pending.

### Chapter 5 — section 90

File: lean/SouthAfricaConstitution/Executive.lean

- Tightened the succession order so a lower source cannot act while a higher source is available; the selected source must itself be available and duly designated.
- Made the Speaker's provisional role exact: continues while the Assembly has not designated another member, and must stop once it has.
- Split Schedule 2 oath commitments from the timing condition. This makes section 90(4)'s prior-oath dispensation effective rather than requiring a new oath in every Acting President term.
- Bound the waiver to the same inter-election period and made it expire when the next elected President assumes office.
- Added countermodels for skipping an available Deputy President, the Speaker continuing/stopping at the wrong time, valid prior-oath reliance, expired waiver, a new oath after the next President assumes, and unnecessary repetition within the same period.
- Updated all eight section 90 audit rows and synchronized all eight remediation-queue entries.
- Section 90 remains PARTIAL pending factual availability/designation/oath evidence and current-law review. Exact-head CI pending.

### Chapter 5 — section 89

File: lean/SouthAfricaConstitution/Executive.lean

- Removal is permitted only when an adopted National Assembly resolution, an established enumerated ground and a supporting vote of at least two thirds of all Assembly members coincide.
- The model preserves the permissive “may”: satisfying the conditions does not force removal.
- Linked PresidentialRemovalConsequences to the same removal event and ground. The loss-of-benefits and no-public-office consequences apply only to grounds (a) and (b), not inability under ground (c).
- Added valid/invalid countermodels for the threshold, resolution, ground establishment, non-exercise despite satisfied conditions, and the differentiated subsection (2) consequences.
- Updated all five section 89 audit rows and synchronized five remediation-queue rows.
- Section 89 remains PARTIAL pending factual assessment of grounds, procedural validity of a real resolution and case-specific consequences.

### Chapter 5 — section 87

File: lean/SouthAfricaConstitution/Executive.lean

- Added theorem anchors for cessation of Assembly membership, the five-day assumption deadline, oath-before-assumption and authorised administration.
- Added the Schedule 2 oath-mode proof: “So help me God” is required for oath mode, not solemn affirmation.
- Added a valid five-day assumption example and invalid countermodels for late assumption, continued Assembly membership, oath after assumption, unauthorised administrator, Acting President substituted for the elected President, and an incomplete Schedule 2 commitment.
- Updated the section 87 audit row and synchronized its remediation-queue entry.
- Section 87 remains PARTIAL pending factual timestamp evidence, any disputed day-counting convention and independent current Schedule 2 legal review.

### Chapter 5 — section 88

File: lean/SouthAfricaConstitution/Executive.lean

- Added a distinct term-lifecycle model: the term begins on assumption of office and ends exactly on vacancy or the next elected President's assumption.
- Made the vacancy-filling interval's non-counting rule explicit, and retained the maximum of two counted terms.
- Added valid and invalid models for both termination events, premature termination, the two-term maximum, and counting/excluding the partial vacancy period.
- Updated both section 88 audit rows and synchronized the corresponding remediation-queue entries.
- Section 88 remains PARTIAL pending review of complete historical term sequences, disputed vacancy dates and the factual classification of vacancy elections.

### Chapter 5 — section 85

File: lean/SouthAfricaConstitution/Executive.lean

- Split the single combined implementation exception into separate constitutional and statutory exception predicates.
- Proved the default national-legislation implementation duty when neither exception applies.
- Proved that either exception affects only that implementation duty and preserves the other four executive functions, the vesting of executive authority and the requirement that it be exercised with Cabinet.
- Added valid constitutional-exception and statutory-exception examples, plus an invalid case where implementation is omitted without either exception.
- Linked declarations to all seven section 85 audit rows and synchronized all seven remediation-queue entries.
- Section 85 remains PARTIAL: concrete applicability, full substantive content of each executive function, statutory allocations and case-law review remain open.

### Chapter 5 — section 84

File: lean/SouthAfricaConstitution/Executive.lean

- Added proof anchors that a presidential power must be entrusted by the Constitution or legislation.
- Added a theorem and invalid countermodel showing that the referendum power requires authorisation under an Act of Parliament.
- Added a theorem and invalid countermodel enforcing the distinction between section 84(2)(e) appointments and appointments made by the President as head of the national executive.
- Linked declarations to all thirteen section 84 audit rows and synchronized corresponding remediation-queue entries.
- The provision remains PARTIAL. The model does not decide the substantive legality of a particular discretionary act or exhaustively settle all boundaries between Head-of-State and national-executive capacities.

### Other recent substantive work to preserve

- Section 91: reconciled total Minister count with Assembly/outside-Assembly counts; retained the maximum of two Ministers appointed from outside the Assembly; added valid and invalid count examples.
- Section 93: reconciled total Deputy Minister count; retained the outside-Assembly cap of two; made subsection (2) accountability conditional on an outside appointment.
- Section 100(2)(b): NCOP disapproval within 180 days bars continuation even after the elapsed-day count passes 180; added ended-intervention and invalid-continuation models.
- Section 101(3)–(4): accessibility, tabling and approval obligations apply to existing subordinate instruments, and statutory tabling/approval duties only where national legislation specifies them.
- Sections 147 and 158–162 were also corrected in the immediately preceding work: section 147's section 146 conditions bind the provincial-constitution conflict route; section 158's NCOP exception no longer erases separate National Assembly/provincial legislature disqualifications; section 160's by-law vote threshold is distinguished from ordinary decisions; section 162 publication/accessibility requirements are represented.
- Progress entries and clause audit/remediation links exist for these changes. Verify the current exact head and CI rather than relying on historical runs.

## Current continuation — Chapter 13, section 216

The latest completed increment is section 216's Treasury transfer-stop lifecycle; it has passed exact-head Lean CI and all repository guards on `7813b4535ee9bddf10fa3e4b12ecedda84f37787` (run `51572304348`). The Constitution's source text is in `en/13.md`; the model is `lean/SouthAfricaConstitution/Finance.lean`, structure `TreasuryTransferStopProcedure`.

- The model distinguishes the Treasury's power from an actual stop decision; the serious/persistent material-breach trigger; immediate-enforcement permission from actual immediate enforcement; the 120-day limit; retrospective lapse absent parliamentary approval; and the process and hearing/report prerequisites for approval or renewal.
- A semantic defect was found: the prior model added an external renewal-request precondition not present in section 216(4). This has been removed. Parliamentary renewal itself is discretionary; if Parliament renews, the subsection (3) process, 120-day limit, report and provincial hearing conditions apply.
- Added a valid approved-stop/no-renewal countermodel and theorem showing renewal is discretionary, plus a theorem exposing the conditions on a granted renewal.
- Code: `47c6b72d120eec60e686acd14649e26a5e80d217`; section 216 audit: `c10f84cac3a77c279f54ecc8e405d65bad7c2d6f`; remediation queue: `4ef252042ad35965e0bf9a9580074f2d9edb470d`. The predecessor model passed exact-head Lean CI on run `51571967906` (commit `0223e2ad05e426c7a2f4fee2dc602e2a63be5239`). The current refinement, which removes the unsupported request premise, is awaiting exact-head CI.
- Run `51564097585` on the preceding head `7c0224e42018c97248f555d98f0345adc4f7cda3` compiled all 37 Lean jobs but failed the remediation-queue declaration-trace guard for Chapter 11 section 206(3). A fresh comparison of all 1,555 PARTIAL audit/queue records now finds zero declaration, gap or currency mismatches. Re-run whole-project CI on the current exact head before treating the section 216 increment as verified.
- Section 216 remains PARTIAL/HISTORICAL_SOURCE_ONLY. The model does not adjudicate the factual breach threshold, the complete joint rules/section 76 process, the contents and adequacy of an actual Auditor-General report or provincial hearing, or current-law compliance.

## Chapter 5 handoff correction

The previous task heading incorrectly described section 94 as Cabinet appointment/composition. Section 94 is the continuation of the outgoing Cabinet after an Assembly election; its existing model is `ExecutiveContinuityAfterElection`. Cabinet composition and appointment limits are section 91 and are already represented in `CabinetComposition`. Sections 87–90 also have existing source-linked models, theorem anchors and countermodels; their audits remain PARTIAL where factual, interpretive or currency questions remain. Do not repeat these tasks merely because the earlier handoff heading was stale. Inspect the current Chapter 5 audit and the Golden Path before selecting further work.

## Current canonical source unit — Chapter 1, section 3

- Section 1 is MODELLED at source-bounded textual scope; its open-textured values remain bounded interpretive inputs. Section 2 is MODELLED through `Section2SupremacyRule`; sections 4 and 5 are MODELLED through the anthem proclamation rule and Schedule 1 flag specification/geometry.
- Section 3 now has pairwise citizen-domain relations for equal entitlement and equal subjection to duties, independent proofs for both, and countermodels for unequal treatment. The common-citizenship and statutory acquisition/loss/restoration limbs remain separately represented. Its five clause rows remain PARTIAL/HISTORICAL_SOURCE_ONLY pending substantive legislation, interpretation and factual review. Exact-head whole-project CI and all repository guards passed on b79285d24eb54c858df2774b550a2b6ffdccc7d4 (run 51582555461; all 37 Lean targets built). The 108 contextual application cells remain independently unassessed; the constitutional rule is nevertheless source-modelled.
- Current section 6 work has expanded the Language Board model: subsection (a) now quantifies promotion and condition creation over all official and Khoi/Nama/San languages; subsection (b) separates promotion and ensuring respect over the open community/religious domains, preserves the named examples, and includes countermodels for omitted duties. The audit and queue are synchronized; exact-head CI and repository guards passed on `583bab4ba120a3d08f34ce4302a90f5955024208` (run `51574727263`, all 37 Lean targets). Section 6 remains PARTIAL/HISTORICAL_SOURCE_ONLY for the commencement, current-law, classification and factual gaps. Section 7(1) and 7(3) are now MODELLED at source-bounded textual scope: the universal rights/value rule and the two limitation/preservation routes are explicit. Section 7(2) remains PARTIAL; its four duties and contextual-evidence gate are formalised, while the 108 right/duty application cells remain UNASSESSED because no universal applicability or factual compliance can be inferred without a concrete context. The two MODELLED/237 PARTIAL classification, 1,700-record report and 1,548-row queue passed exact-head CI on `81ad0ef39b527cd0185c2acce0083dedef8e362e` (run `51576873244`, all 37 Lean targets). Treat the matrix as a separate application/evidence workstream, not as missing constitutional text. Section 8(1), 8(3)(a), 8(3)(b) and 8(4) are now MODELLED at source-bounded textual scope. Section 8(2) remains PARTIAL because horizontal application is contextual; section 8(3)'s lead-in remains PARTIAL as a trigger/structure clause. Exact-head whole-project Lean CI and repository guards passed on `7c6e27d9a30fdc4226ba0adfe9a36315063f78ff` (run `51577385303`, 37 Lean targets). Section 9 is now MODELLED at source-bounded textual scope across all five subsections. The evidence-bearing State/person claim paths preserve the listed-ground section 9(5) presumption and Harksen's unlisted-ground route; fairness, intersectional causation, remedies, statutory operation and factual evidence remain external. Exact-head whole-project Lean CI and repository guards passed on `bc9c998a54369a0d368dc0c681f3924f4ca02ad8` (run `51578209642`, all 37 Lean targets). Sections 10 (human dignity) and 11 (life) are already MODELLED at source-bounded scope through universal person-indexed guarantees; section 10 keeps inherent dignity, respect and protection distinct. Section 12 is now MODELLED at source-bounded textual scope across all ten audit records. The five subsection (1) protections and three subsection (2) guarantees remain distinct; section 12(1)(c) positive protection is contextual, and section 12(2)(c) depends on current statutory/ethical instruments and evidence. Exact-head CI for this classification is pending. Section 13 (slavery, servitude and forced labour) is already MODELLED at source-bounded scope. Section 14 (privacy) is now MODELLED at source-bounded textual scope across the umbrella right and all four express inclusions; the list is expressly non-exhaustive. Exact-head whole-project Lean CI and repository guards passed on `652f48dbc6581074924e3e21cdf015070eb607f1` (run `51579293953`, all 37 Lean targets). Section 15 is now MODELLED at source-bounded textual scope across all ten audit records: five freedoms, conditional public-institution observances, two legislative recognition categories and the whole-Constitution consistency rule. Exact-head CI for this classification is pending. The next canonical source unit is Chapter 2, section 16 (freedom of expression).
- Do not jump to later chapters while earlier source units remain open. After section 6, proceed into Chapter 2 in canonical order under `GOLDEN_PATH.md`.

- Chapter 2 section 36 checker scope was corrected: the parent assessment requirement applies to section 36(1), not each factor subclause. The five factor rows now explicitly include the `LimitationFactor` type and their queue entries match. Checker `470478b8dca6acb3a5b10d1317685cf89a955f7c`; audit `2e2172851e72fa3ecdb68d901e91b34668319a76`; queue `4ea82544fdc91a0daeae310206e2f2e4d090e4bb`. Exact-head CI pending.
- Section 43 now proves the sphere-to-institution allocation is a duplicate-free bijection: The initial parser rejected unique-existence notation; the theorem now uses explicit existence plus universal uniqueness, correction `2d4f03f9ae69cf58c5fbd7ab1c9c355ec08fcc90`.  each of the three spheres has exactly one named legislative institution, and each named institution is vested in exactly one sphere. Code `5372f4b9ac8b06189269efb70299b5637b520995`; audit `99a1ad28a550a519304d1168f593db6e0965eb4b`; queue `94c6f06f53d2d0b7bea0fdc03e628942abd82b00`; checker `cd9a958fa74233a2120c50a9dea031c1c83e3f0e`.

- Chapter 2 sections 37(6) and 37(8) parent clauses are now MODELLED at source-bounded textual scope; Sections 38(1) and 39(3) are also now MODELLED at source-bounded textual scope: the former integrates standing, competent-court access and appropriately tailored relief; the latter preserves only consistent extents of additional rights. Chapter 2 now 153 MODELLED / 86 PARTIAL; overall 222 MODELLED / 1,398 PARTIAL / 80 UNASSESSED. Updated audits, coverage register, queue, report, generator and checker. Report `ef460ad6fe48b6e26a5ed7654e8d120291803cdf`; generator `79cdd0d12fc488490577a1d37f9837fbd91a8bb3`; checker `35fd1349e2c44fd7b8a83e595a19510eacd6d403`. Exact-head CI pending. their child safeguards remain PARTIAL. The two parent rows were removed from the queue, coverage register/report/generator updated, Chapter 2 now 151 MODELLED / 88 PARTIAL, and overall status 220 MODELLED / 1,400 PARTIAL / 80 UNASSESSED. All historical-source-only. Exact-head CI pending.
- Section 41(4) remittal recipient is now explicitly constrained to the organs of state involved; the audit/checker use the exact declared field name rather than an unresolved dotted projection. Audit `e16ba48726072e50a1edb70fb344846b20940bef`; queue `e2d8bd4e6fb87e21c58671a612af8c4dc2739bba`; checker `e1d5968637c27234519c7c8ebe8878891d8bbd79`. Exact-head CI pending.
- Follow-up audit guards found two traceability omissions. Added the explicit `legislativeAuthorityAllocation` value to all four section 43 audit/queue rows. Simplified the section 41(4) guard to require the return-to-organs theorem and wrong-recipient countermodel; the field name remains independently listed and declaration-resolved. Audit `90eb9586f3640ab55599188c79e7b5db8f964f6b`; queue `0f4fad8c3b82e368837854a1a1dc0cc107c0d027`; Chapter 3 checker `e9af8a55fcf3a96794d2ba027d6a179aea6b1e94`. Exact-head CI pending.

- Section 46(2) now has an operational abstract formula application linked to actual Assembly membership; a compliant result must match the composition and remain within the 350–400 range. A mismatch countermodel is included. Code `e44034df96b00ab77dc6b01f2129bd4f041e95fe`; audit `c21d7dd906cbb863c430b8786ac86a04f51cc47b`; queue `57596db76cad0dc778e5fe1e0340b62c747a5f99`; checker `27559dc58a72ae37ed7d30775a19a675708a8387`. Exact-head CI pending.
- Section 46(1) now has countermodels rejecting both 349 and 401 member Assemblies, alongside the existing 350–400 bounds and separate minimum voting-age rule. Code `376cb6b237a636b662d50c0dc288ae2c455ee9c7`; audit `53bf758b7fb7383a95b6dc818b0b7471484740b2`; queue `4c0d285e6d0e455430a7f8d19f2f1293bfa1ffb8`; checker `5de2de0fa2480a1befdc6a9c370348c27b7a4781`. Coverage report aggregate corrected in `d8ee838acd2bc3d98e8716a54a112295f9825b4e`.
- Section 47(1)(e) now proves the six cumulative criminal-disqualification conditions and five-year sunset separately; a foreign-offence countermodel rejects disqualification without domestic offence equivalence. Code `180f699749ee29255521159ca9190acb9d886ba3`; audit `0ac8aac781d60aee5bc4d47df535a43bcb8028d0`; queue `064eceec151409ece2d43d75158ea601433eb84d`; checker `431237c24686c28f9a1e51f3f81085bb61ff39bc`. Section 46(1) and (2) refinements are recorded immediately above in the progress log. Chapter 2 coverage 153 MODELLED / 86 PARTIAL; aggregate numbered clauses 182 MODELLED / 1,397 PARTIAL; historical-source-only. Exact-head CI pending.
For every increment, preserve the sequence: source review → model and countermodel → clause audit → queue parity → dated progress entry and handoff update → exact-head whole-project CI and repository guards → next open source unit. Work directly on `master`; do not create branches or pull requests.

## Whole-Constitution completion programme

After Chapter 5 is substantively closed, continue through Chapters 6–14 and all schedules, with no omissions:

- Chapter 1: founding provisions and interpretive/constitutional status.
- Chapter 2: every right, limitation, duty, standing/remedy, and internal qualification; preserve separately tracked unnumbered section 22.
- Chapter 3: cooperative government principles and dispute-resolution obligations.
- Chapter 4: Parliament, legislative processes, money bills, assent, referral, publication and commencement.
- Chapter 5: national executive (current workstream).
- Chapter 6: provinces, provincial legislatures/executives, NCOP, legislative competence, conflicts and intervention.
- Chapter 7: local government, municipal powers, elections, by-laws, finance and intervention.
- Chapter 8: courts and administration of justice, judicial independence, appointments, jurisdiction and remedies.
- Chapter 9: state institutions supporting constitutional democracy, mandates, independence, appointments, accountability and reporting.
- Chapter 10: public administration, values, public service and ethics.
- Chapter 11: security services and civilian oversight.
- Chapter 12: traditional leadership and customary law.
- Chapter 13: finance, revenue, budgets, procurement, audit, fiscal relations and institutions.
- Chapter 14: general provisions, amendment machinery, transitional arrangements and consequential rules.
- Schedules 1–6B and all annexures: item-level semantics where applicable, oath texts, election procedures, transitional provisions, functional areas, map references and lifecycle/repeal status.
- Unnumbered operative text, captions/tables with legal effect, and amendment/commencement notes must be classified and dealt with—not silently dropped.

## Known coverage baseline from the last verified CI

The last verified build reported:
- 243 section records and 1,700 clause/text records; six source-heading defects explicitly recorded.
- 1,555 clause records remained PARTIAL in the remediation queue.
- Chapters 1–13 retained partial clauses; Chapter 14's 24 records were classed MODELLED, but that does not mean independent legal review or every schedule/transition is complete.
- Schedules 1 and 2 had six modelled items each; Schedule 3 had thirteen partial items; Schedules 4 and 5 had 48 and 35 partial functional areas; Schedule 6 had 28 modelled items. Schedules 6A/6B were lifecycle-only because substantive text was absent in the indexed corpus.
- Unnumbered text register had 124 classified records: 44 scope-reconciled, 78 amendment/commencement notes, one structural caption, one superseded placeholder. Classification is not equivalent to semantic formalisation.

These are historical baseline figures, not a claim that the new commits have passed. Recompute from latest exact-head CI.

## Quality gates — mandatory for every increment

- Use the pinned authoritative English constitutional text and preserve source line/provision references.
- Reconcile every relevant amendment, commencement date, transitional provision, repeal, substitution and renumbering.
- Use binding case law where it defines the operative legal test; distinguish ratio, obiter, contested interpretation and factual application.
- Model legal conditions and consequences faithfully. Do not over-constrain permissive powers, turn “may” into “must”, make duties unconditional when text qualifies them, or conflate distinct actors/procedures.
- Add positive examples and countermodels where they expose a meaningful boundary. Prove non-entailments where a tempting but invalid inference exists.
- Keep formal premises explicit. Do not use True placeholders as a substitute for substantive legal conditions.
- Distinguish a formally represented rule from an adjudicated conclusion on real-world facts.
- Update audit and remediation queue with exact declaration names, real gaps and accurate currency status.
- Build the whole Lean project and run repository guards. Record exact commit SHA and exact workflow run/conclusion.
- Do not mark a provision complete merely because Lean compiles or an audit row points to a declaration.
- Continue without asking the user to prompt another increment.

## Completion definition

The Constitution is complete only when all operative constitutional text and schedules have been covered; source and amendment history are reconciled; each provision has a legally proportionate formal model and proofs/countermodels where meaningful; unresolved interpretive/evidential issues are explicitly bounded; all audits and queues agree; independent legal review is recorded; and exact-head CI passes. Until then, report the work as partial and keep processing the next concrete task.


## 24 December 2026 — latest continuation state

- Current work remains directly on `master`; no branch or pull request was created.
- Chapter 10's section 195/196 tranche is exact-head verified by Lean run `51560149703` on code commit `9138565247e14614aef8f56c5fdeda3702b962a1`. Its 63 clause-audit records remain PARTIAL; do not confuse that verification with semantic completion.
- The subsequent section 206 increment exposed a genuine countermodel defect in `section206_oversight_powers_are_not_compulsory_exercises`: the witness claimed non-exercise while setting the discretionary investigation field to True. Corrected that field to False in `SecurityServices.lean`, commit `778dd41f3bc11137ca7d4ce16937b373b77d58b2`.
- The failed predecessor run was `51560862458` (commit `dd09423a7d0935109660452874950a00aa981352`); its sole Lean compilation failure was SecurityServices line 440, with goal `False`. The Chapter 10 PublicAdministration module built successfully in that same run.
- Progress entry added in commit `87d0b48e4395636864e2d37b6bb774ed58b07885`. Check the exact-head CI run for the latest master head before proceeding. Do not report section 206 as verified until it passes.
- Golden Path remains controlling. The last measured baseline is 1,556 PARTIAL and 80 UNASSESSED clause/text records; complete the remaining constitutional semantics in canonical order, then schedules/annexures, amendment reconciliation, interpretation and independent review. No full-formalisation claim is warranted.


## 24 December 2026 — section 207 continuation update

- Added the explicit section 207(4)(a) national-legislation prescription requirement to `PoliceCommissionerAppointment` and the clause theorem.
- Added the section 207(6) conditional power semantics: loss of confidence enables, but does not compel, proceedings; proceedings actually instituted must accord with national legislation.
- Code: `42e8a69d76d42b0ce02af332acece07baf48fe0e`; audit: `864585676e9627a735b5ff882e52d24d582c5018`; queue: `df9243f3eb0a13ec2908808727a700d18aa8c06b`; progress: `4004353f9d1b19c9a430ea0971c281cd005e6f89`. Check latest exact-head Lean run after these sequential master updates.
- Section 206's false countermodel witness was corrected in `778dd41f3bc11137ca7d4ce16937b373b77d58b2`. The previous run failed because the witness set the discretionary investigation field to True while asserting its negation. Do not call the correction verified until the corresponding exact-head run passes.


- Further section 207 proof: `e4374a8c9525a63f44dc470a8abe0e92fb541bd6` adds `section207_loss_of_confidence_does_not_compel_proceedings`, with a witness in which loss of confidence exists and proceedings are available but not instituted. Audit/queue anchors: `7c3c9c4da89017df875f71d860d0d03a70178028` / `234c9b91e5f3708f2b1c778f1de31ebe50c85475`; progress update: `8472a61dd879f5e46455f18038ca32141e1d6818`. Verify exact-head CI before claiming this proof tranche passes.


## Current canonical unit — Chapter 1, section 6

- Section 6(5) has been expanded from Boolean duty flags to typed universal duties over the amended official-language list, Khoi/Nama/San languages, commonly used community languages and religious-purpose languages. Separate proofs and countermodels preserve promotion, condition-creation and ensuring-respect as distinct acts.
- The section 6 audit and all fourteen remediation queue records are synchronized. Code, audit, checker and queue commits are recorded in `PROGRESS.md`. Exact-head CI remains pending.
- Continue the section 6 source audit across subsections (1)–(5), especially the Eighteenth Amendment's amended list and deleted sign-language limb, commencement/erratum chronology, state measures, national/provincial language-use constraints, municipal resident considerations, parity/equitable treatment and Language Board institutional obligations. Do not promote any PARTIAL row to MODELLED merely because a type or theorem exists: external current-law and evidential gaps must be genuinely bounded or resolved.


## Section 6(4) continuation

- Section 6(4) now quantifies legislative and other measures across the national government and all nine provincial governments for each official language. Parity and equitable treatment are separately universal across all official languages, including South African Sign Language.
- Countermodels show that omission for one government/language pair, or exclusion of one official language from either universal treatment duty, defeats compliance. The section 6 audit and remediation queue have been synchronized; exact-head CI is pending.


## Section 6(3) continuation

- Section 6(3)(a) now quantifies the five considerations and two-distinct-language minimum over the national government and all nine provincial governments. A countermodel demonstrates that a single province's failure defeats the universal requirement.
- Section 6(3)(b) now quantifies the resident usage and preference considerations over an abstract municipality domain. The audit checker and remediation queue have been synchronized; exact-head CI is pending.


## Section 6(3) verification result

- The corrected section 6(3) implementation passed exact-head whole-project Lean CI on `27dce60d5e74124f4308fd4c8a1dd7285ec85799` (run `51579960299`). The government-domain declaration-order and countermodel proof defects were corrected; the successful run built the project and passed the Chapter 1 guard at that code head.


## Section 6(2) continuation

- Section 6(2) now quantifies practical/positive measures and the two required ends over an abstract indigenous-language domain. A countermodel rejects omission for one language; classification and adequacy remain open legal/evidential matters.
- Audit, checker and queue are synchronized. Exact-head whole-project CI and all repository guards passed on a36c144d0503d8f9ed029773b2e46c9fd393f1f3 (run 51583348367; all 37 Lean targets built).


## Section 6(2) and coverage guard status

- The section 6(2) quantified indigenous-language model and its countermodel now have a corrected contradiction proof. The first whole-project run built all 37 Lean targets, but the overall guard failed because the coverage generator still expected Chapter 2's former 36 MODELLED/203 PARTIAL split after section 16's nine source records were closed.
- Generator, coverage report, FORMALIZATION_STATUS and GOLDEN_PATH have been reconciled to Chapter 2's 45 MODELLED/194 PARTIAL and aggregate 1,506 PARTIAL/114 MODELLED/80 UNASSESSED. See the dated progress entry for commit IDs. Exact-head CI after this reconciliation remains pending.


## Section 6(2) exact-head result

- Exact-head whole-project CI and all repository guards passed on `8f13ebecdf8d98267f0ebb66dce176d3da233440` (run `51580995184`). The corrected universal indigenous-language duty and countermodel compiled; all 37 Lean targets, fourteen chapter audit guards, amendment replay/source checks, schedule/annexure guards, canonical register and generated report passed.
- The current aggregate baseline is 1,506 PARTIAL, 114 MODELLED and 80 UNASSESSED across 1,700 clause/text records. The numbered audit split is 1,505 PARTIAL and 74 MODELLED. Chapter 2's section 16 work is now included at 45 MODELLED/194 PARTIAL.


## Current canonical unit — Chapter 2, section 8(2)

- Chapter 1's section 6 source-bounded duty model is complete; its remaining caveats are the Eighteenth Amendment commencement/source chronology and external language classification, adequacy and factual application. Chapter 2 section 7(2) is now MODELLED at source-bounded textual scope through a total 108-pair right/duty framework with contextual engagement and evidence kept explicit. Sections 8(1)–(4) and section 19(1)–(3) are now source-modelled, including the distinct participation/recruitment alternatives and the adult-citizen electoral guarantees.
- Chapter 2 section 7 is now source-modelled across subsections (1)–(3). The next earliest open operative source unit is section 8(2): horizontal application of a Bill of Rights provision to a natural or juristic person only if, and to the extent that, it is applicable, taking account of the nature of the right and the nature of the duty it imposes. Model the conditional applicability and its two mandatory interpretive factors without presuming that every right binds every private person.
- The section 7(2) audit, coverage register, remediation queue, checker and report have been updated. Exact-head CI for this increment is pending.


## Section 8(2) completion and next source unit

- Section 8(2) now has an extent-indexed model requiring both nature-of-right and nature-of-duty considerations and confining any imposed private duty to the applicable extent. A countermodel rejects an out-of-extent duty; a compliant non-applicable context demonstrates that horizontal application is not automatic. Section 8(3)'s lead-in is now a typed court-application trigger linked to the mandatory paragraph (a) response and permissive paragraph (b) power.
- Section 8(2) is MODELLED at source-bounded textual scope; specific applicability and evidential/legal facts remain external. Audit, checker, coverage register, queue and report are synchronized. Exact-head whole-project Lean CI and all repository guards passed on caea1821ecbee22fa46d33d4e1fc5bbdd0c7cd40 (run 51585967383; all 37 Lean targets built).
- The unnumbered sections 10 (human dignity), 11 (life), 13 (slavery/servitude/forced labour), 17 (assembly), 18 (association), 20 (citizenship), 22 (trade/occupation/profession) and 30/34 have source-bounded models in the canonical coverage register. Section 23 now has clause-level source-bounded models for each holder class/right and its permissive statutory routes; its exact-head verification is pending. Do not reopen it unless the build or a substantive source defect requires it. After section 23 passes all whole-project guards, the next canonical open unit is section 24, the environmental right. Preserve its two distinct entitlements, three legislative-measure aims, and justifiable economic/social development qualification; do not infer factual environmental compliance.


## Section 21 verification result

- Section 21's six right components and four clause-specific projection theorems passed exact-head whole-project CI on `6f6b364db37344555bb47d1ebf181d7fb2cd5d25` (run `51587956065`). The first report-generator check had an arithmetic expectation error (64/175 rather than the actual 60/179); generator, coverage guard, report and baseline documents were reconciled before the passing run.


## Current validation checkpoint — Chapter 2, section 23

- Section 23 now has clause-level models for fair labour practices; the three worker rights; the two employer rights; the three rights of trade unions and employers' organisations; collective bargaining for each of the three named holder classes; and the permissive legislative options in subsections (5) and (6).
- The audit classifies all fourteen source records MODELLED / HISTORICAL_SOURCE_ONLY. The canonical register and remediation queue are synchronized; the queue no longer carries the fourteen closed source-bounded rows. Chapter 2 = 74 MODELLED / 165 PARTIAL.
- Exact-head whole-project Lean CI and all repository guards passed on `dd4756c8b65f948c94f0c17c3d670baa01ad228c` (run `51606483682`): all 37 Lean targets built; the 1,943-record canonical register and generated report reproduced; the 1,476-row PARTIAL remediation queue matched the audit exactly; all 239 Chapter 2 rows validated; all amendment, source, schedule, annexure and theorem-dependency guards passed.
- Verified aggregate baseline: 1,700 records = 143 MODELLED, 1,477 PARTIAL and 80 UNASSESSED; 1,579 numbered clauses = 103 MODELLED and 1,476 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Next canonical unit: section 24.
- Following successful verification, proceed in canonical order to section 24. Keep doctrine, current labour legislation, amendment/commencement and factual application as explicit external dependencies rather than claiming those are proved by the historical-text model.


## Current source unit — Chapter 4, section 62

- Chapter 4's numbered-clause audit remains exactly 320 records; the 1,579-record global numbered-clause inventory is unchanged. Unnumbered operative text is kept in UNNUMBERED_TEXT_REGISTER.tsv. Section 48 (U016) now has universal member coverage and strict oath-before-functions timing; section 54 (U020) now has universal non-member Cabinet/Deputy Minister participation and a no-vote rule. Their dedicated register checker enforces these model anchors.
- Section 60 now uses a closed nine-province index and a total delegation function, requiring one distinct ten-member delegation for each province; this rules out duplicate-province lists that could omit a province. Code `e870536b23729044f3e1516f934559bb7f0292b9`; comment correction `f200d60147e256683d5bc4c4c821127f4df7b67c`; audit `1e7ca45125a1648e8bdf47ab28904d1958858310`; queue `b0b5a26daf5754f2c13076b691e2bb38671e73bb`; checker `a18a677636d44c01bc71ff7dade8673421cd26b6`. Exact-head CI pending.
- Section 61(3) now universally requires both permanent- and special-component participation for every represented minority party, consistently with democracy; a countermodel rejects omission of special-component participation. Code `de76eb3c5cd2ef88094d2407bda147e62ad02579`; audit `074182d6a440fb926abd326d65b0dfa7cd793e57`; queue `3798fee9e027825217c1f048ccd24c1c2d8351f7`; checker `9266864fad0d87a5565dbc680ede2dae3092092b`. Exact-head CI pending.
- Section 61(2)(b) remains recorded as omitted by the Fourteenth Amendment in the pinned historical source. Do not reconstruct it as operative text; verify current Gazette text and commencement separately.
- Next canonical source unit: section 62, permanent delegates. Preserve eligibility for provincial-legislature membership, cessation of provincial membership upon appointment, term expiry immediately before the first sitting after the next provincial election, and the 2008 omission of paragraph (b) as an amendment effect rather than a live rule.

For every increment, preserve the sequence: source review → model and countermodel → clause/source audit → queue/register parity → dated progress entry and handoff update → exact-head whole-project CI and repository guards → next open source unit.


## Additional Chapter 4 refinement — section 49(3)

- The section 190 late-result trigger and court-set-aside trigger now have independent 90-day polling clocks, each measured from its own textual event. Separate theorems and countermodels prevent one route's timely date from curing delay under the other route.
- Code `b25f601ab97cbecd70ba29dfcca17aee7c80522e`; audit `279a293d868e4f83418176a22a83b525b829f005`; queue `22969885afe0fb029d76369be8889eb94a019635`; checker `4b272f4f005ea73ee2cb7dc23622580b8c5639f9`. Exact-head CI pending.
- This refinement does not supersede the later Chapter 4 source-unit work recorded above. Continue from the current open unit (section 62), while retaining section 49(3) for exact-head verification.


- Section 49(3) countermodel proof correction: `65cd1a4071f8d3ea37453c4ea134bececc9e4e12` replaces unsuccessful `omega` steps with explicit decidable contradictions. Recheck exact-head CI; do not report the earlier runs as passing.


- Section 49(4) now proves the exact caretaker-period start day (dissolution or expiry) as well as the day-before-polling endpoint; a delayed-start countermodel is included. Code `89f5d2647b49d532ec3af654b3768bfa879fa747`; audit `40525bbb34e1be4007be17bc5d347a0a8c2bd8f5`; queue `8eb32a9844e4d5034e48581a724b813ebb66896c`; checker `e330267214dddad7a490726f2c02e7626f0c2794`. Exact-head CI pending.


- Verification result: exact-head whole-project Lean CI passed on `e330267214dddad7a490726f2c02e7626f0c2794` (run `51657150047`) after the section 49(3) and 49(4) refinements, audit/queue synchronization and Chapter 4 checker changes. Subsequent changes `2add211f5f4e8c4e3db3f19db7965571d4dbe555` and `7e97f28e9d82a5b7141ae4bdac43cfb6481b7d6c` are documentation-only.


- Section 51(3) now has separate countermodels for missing rule provision and missing selected constitutional ground; the three permitted grounds remain a closed typed list. Code `c7f5d32dcbb2b2a10014a540014830c98eb9eff0`; audit `b6898c3d58e4be3b88784b6d5a547c99f34b057e`; queue `06e5992a82ae8e88fa80587b8f296fca9f15e931`; checker `d7a43917a4ac0ca90efb321cfa679b4391bc043b`. Exact-head CI pending.


- Section 53(2) now includes a countermodel rejecting a tie left without the presiding member's deciding vote; the two-thirds deliberative-vote exception remains distinct. Code `78dd3f1a6ed02322cac9e01ce9a9b01ea0b45ca4`; audit `705baf38288c7a6ca8c4c84801f80ed518d312e3`; queue `a02244f11407137fe44e01e728284ec66a8fbab6`; checker `73bfbec5faf510859b4a91422a80a0f2369cfa6f`. Exact-head CI pending.


- Verification: section 51(3) passed exact-head whole-project CI on `d7a43917a4ac0ca90efb321cfa679b4391bc043b` (run `51657506465`); section 53(2) passed on `73bfbec5faf510859b4a91422a80a0f2369cfa6f` (run `51657835043`). Both included their audit, queue and Chapter 4 checker changes.


- Section 52(2) now has separate invalid countermodels for an unallocated Speaker-election presider and an incorrect presider for the Deputy Speaker election. Code `c4e50b2db64af668b49c8c21e1fbdec6628479fd`; audit `f0ca5708f173ca0d6947a9d4e6f9030ecb83c62b`; queue `71c9c63e898ce6bd5c909865d0a385c0141cbf15`; checker `128215515ba64ccd3a64f25077776e8a341e3ea8`. Exact-head CI pending.


- Section 52(2) presiding-authority countermodels passed exact-head CI on `128215515ba64ccd3a64f25077776e8a341e3ea8` (run `51658141901`). Section 52(1) has now been refined to model the two offices and their member eligibility separately; code `4961c609ad8d608737396a9702d4a6d94f3691c7`; audit `fc914043e8aec7e1b9bfa0b6808cf84c67784dc4`; queue `42d0af3c4f536615a8e9d4febea20c0f48882fdf`; checker `57ac7f0ec4bcc2f844497d12c88012791d479e7d`. Exact-head CI pending.


- Section 52(1) exact-head whole-project Lean CI passed on `57ac7f0ec4bcc2f844497d12c88012791d479e7d` (run `51658352706`), including the Chapter 4 checker and audit/queue parity.


- Section 58(1) now universally indexes speech freedom and all three immunity categories over Cabinet members, Deputy Ministers and Assembly members; derivative revelations are covered for each protected individual. Deputy-Minister omission countermodels are included. Code `77c079ed75add4da9bf7a6462decd40d89e179e8`; audit `e598d10c26d54d0df08d9df56115b869b39fa02f`; queue `e52c28f8c2383e2b16217c632eb90fd82afb1fca`; checker `cbc748caaa49e16478266b3d9cc0404dc265ad76`. Exact-head CI pending.


- Section 58(1)(b) now types its three primary protected-material categories separately—said in, produced before and submitted to the Assembly/committees—and applies each immunity to each category and resulting revelations. Code `d0e941864485863e3124bcd0c99ee225beaa3201`; audit `d628fb003438d92782117e811cb1aef1e52ae7a2`; queue `b11c3e965ffedda8dab6ec0be4b5ab594a41a3db`; checker `3ecd6f538cb964b9817b759a4695de3695f1da1f`. Exact-head CI pending.


- Section 58's first typed-material build failed because the new `protectedMaterial` predicate was not unfolded in the derivative-immunity countermodel proof. Corrected its simp set in `07c9597060cb94fd3f000968bf3d8e6dc7e338ff`; exact-head CI pending.


- Section 58 checker correction: the primary-immunity proof anchor is now required on clause 1.2.1, not derivative-revelation clause 1.2.2. Checker `00527c9191bac99aea299880551e1d0bd389aada`; exact-head CI pending.


- Section 58(1)(b)(ii) audit/queue rows now include the missing protected-class and universal-compliance declaration anchors required by the checker. Audit `f8c687824583d065952edb4e0c6919ba495fa795`; queue `b8b2f4d01065978a4313e50688ac93c184e9b712`; exact-head CI pending.


- Section 59(1)(a) now universally covers National Assembly and committee processes; a countermodel rejects omission of public involvement from one committee process. Code `1132da5eac40c10f52c996dc13c50630b48be0a2`; audit `2db5124c7881fa2f6733879934858ddb32b7b047`; queue `0adb20f40b702e46ff09233faba745917e1abcfd`; checker `deb3c7eecd84fdbd59f3c33a4f2792d7cf4879eb`. Exact-head CI pending; prior audit failure was caused by the separate section 58 row omission now corrected in later commits.


- Sections 58–59 passed exact-head whole-project Lean CI on `b8b2f4d01065978a4313e50688ac93c184e9b712` (run `51659901224`), including the universal section 58 beneficiaries and three material categories, section 59 universal process coverage, synchronized audit/queue and Chapter 4 checker. The prior proof/checker/audit failures are resolved in this verified head.


- Section 62(4) corrected to an iff: cessation occurs exactly when one of the five grounds is satisfied. The previous always-true grounds-list semantics was invalid for a delegate with no cessation trigger. Added explicit appointment-caused eligibility loss, a no-ground/no-cessation witness and a theorem for ground→cessation. Code `bf3ad685631160b91e958b49710010cb684eb151`; audit `8d54dbadb6f6f859aad87a5ff1cdb1273a730d79`; queue `eaab7541fe1f56c0b5d9e1bf23c95340a20d7ef8`; checker `328872c153be8cb3fba90296ad82a91e69dd7dea`. Exact-head CI pending.


- Section 62(4) now encodes only the textually supported direction: each listed qualified ground entails cessation. Removed the unsupported converse/closed-list assumption from the individual and universal models; the checker, audit and queue reflect the correction. Exact-head Lean CI passed on `0c071c6dd7c1b1ce2cefb815e07bae354a8d167d` (run `51662797860`).


- Sections 66–67: added universal quantification for Cabinet members/Deputy Ministers' attend/speak/no-vote rules; constrained each exercised NCOP attendance requirement to the constitutional actor classes and venues; added an open set for up to ten section 163 local-government representatives with part-time, designation, category-representation, necessity and non-voting conditions. Discovered and repaired the missing section 67 audit/queue row. Code `d7eeb6e39e92fefc0241394adc83842fa41ef5ac`; audit `ebcb976b7310baafdd2e1d2fb16f837ffc29aa34`; queue `1dbd88f0c8a56c781f79e641660a0dccc6a4b2b0`; checker `717dbbd0ea7dd681e4023b8757176482f5dc1c66`. Exact-head CI run `51663577184` pending.


- Section 71(1) now has a universal typed protected-person domain covering NCOP delegates and all section 66/67 actor classes. It separately models said/produced/submitted material, all three immunity categories and derivative revelations, with a local-government representative countermodel. Section 71(2) and (3) remain as permissive additional privileges and direct-charge rules. Code `48e7d4d572f6f354a2a1bf50a1c0d00387ebfd4c`; audit `2a7a2bd8352e28f5eead478d353b7bf3804e5a5e`; queue `72ed580cbebece8200a747a6f51c05fd82dc188d`; checker `a4b7d9a0dfef10ac566af49f83070db99290c85d`; exact-head CI run `51663894744` queued.


- Section 72: universalised public involvement over every NCOP/committee process, open conduct over every Council business process and public access over every sitting; added conditional reasonableness/appropriateness for access/search/refusal/removal measures. Code `649f4703ba5fdb1d7325e29f0dc09257c9d5451d`; audit `274672a2bf9c9e1dba1cc822e6822b7a7586213e`; queue `d2496f38741c84d3bef6a61070725974d4837704`; checker `d612274efa60d40fba7fced334812fc31adce5d7`. Exact-head CI pending.
- Section 67 audit-validator issue: section 67 is an unnumbered operative paragraph and therefore legitimately adds one record beyond the 320 indexed numbered clauses. The validator now separately recognises this one unnumbered source record while still requiring all 320 numbered records. Correction `36e02c1619d93c17ece7d2ae05a88d370dac9bf0`; Lean Parliament module compiled in the earlier run; exact-head verification pending.


- Section 73: added universal Bill/person model. Every Bill may be introduced in the Assembly; actual introducers and special finance-Bill introducers are constrained; NCOP introduction is limited to eligible section 76(3) Bills and NCOP members/committees; inter-House referral duties are directional and conditional. Added finance-introducer countermodel. Code `143381f3b692b93b0ba751927017314f0a6a6d50`; audit `c6bf82758dd6d81835256b559a7076aac96998b6`; queue `eb3fefd07af1dae40345001ad1ea4e75ba918b4d`; checker `0c1ac6a9c29eb16da2eccd5726f77f84500d3c34`. Exact-head CI pending.


- Section 74: NCOP approval for other amendments is now derived from six explicit subject-matter triggers; section 74(8) affected-province approval is tied to a specific-province amendment and NCOP passage; section 74(5)–(7) publication, consultation, comment-tabling and cooling-off are separately represented; section 74(9) assent referral is conditional on passage in the required Houses. Countermodels reject missing affected-province approval and a 29-day cooling-off period. Code `da94c901f278e20dd2be0b73f2236db41a89b5ae`; audit `1c133a3346c2ce885e724fdb2f596a22e1aef5f1`; queue `da2389b038b134d3373cb561414184c991a3d834`; checker `d594fd1b24ebc6278ee10e1aa5a89ea7638168bb`. Exact-head CI pending.
- Section 67's unnumbered paragraph source range is line 295, not 294; the audit/queue and validator pointer now agree (`45dc201262cd3c0c27dd2fc67036a2449b3832a8`, `3954ec49ad8be6bad3af4a35839fda54d0544080`, `c7121305f17c0bfde09836ce5394f1521cf876fd`).


- Section 74(7) now has distinct 30-day clocks for introduction (Assembly sitting) and tabling (Assembly recess); the 29-day countermodel targets the applicable clock. Corrected the proof and removed duplicate transitional trigger declarations (`01c7467a1c2cd9b06e9995e3f8f52f3347bc1c8b`).
- Section 75(2) now enforces positive total delegation, presence not exceeding total, at least one-third quorum, and votes cast not exceeding delegates present; added countermodels for insufficient quorum and excess votes. Code `2ef7c27778ba67f54d736241e727dd7849feca6a`; audit `2a086997393a1c67467f217a47d1ab3868749b41`; queue `21e8644f6a7f63b9804cd382fb493b18eb577a12`; checker `90273f1709c2b3ccbe7b3dd9bb2b583665d864e7`. Exact-head CI pending.


- Section 63(1) now models discretionary NCOP scheduling authority, not a duty; section 63(2) records that non-exercise of presidential summoning is compliant; section 63(3) universally enforces both an enumerated ground and provision in Council rules/orders. Code `30c54d999703676bd70e920856da5aad6108ea34`; audit `7cb91901f62faa501ad52df7ce1474b521f081e1`; queue `d0c2c9734223302f1c9009f5b8e4a4ae84dc4051`; checker `7bee4eb06cb03889c05fdfed86100b1cd2b6069d`. Exact-head CI pending.
- Correction to earlier progress text: section 62(4) is a one-way sufficient-condition model, not an iff. It does not infer the five grounds are exhaustive; the current Lean model and audit preserve this open-world reading.


- Removed stale section 63(1) audit/queue reference to superseded `section63_1_council_controls_sitting_calendar`; the discretion-specific anchors are authoritative. Audit `f366d3ec74153ee8de9db776fc18515022e75b11`; queue `c22d457bf4c61862ff89de16c09b6cc43265d6de`. Exact-head CI pending.


- Section 74 checker blocker: audit/queue rows 74(8) and 74(9) lacked anchors for already-present affected-province approval and assent-referral models. Restored those references. Audit `621c03a6efe9790ee178a904f19dda5dd8d8a8b1`; queue `e6f0bec05570bbbd3957fb9f7a85165ec21a6e83`; exact-head CI pending.


- Section 67 is an unnumbered standalone paragraph, not a numbered clause. Removed its extra row from the Chapter 4 numbered audit/queue (restoring the 1,579 source-span total) while retaining U027 in the unnumbered register and its universal Lean-model guard in `check-clause-coverage.py`. Audit `f3e82fb04b8f54a03116975bce4e7cab87152c35`; queue `d6604725008d4ae81d00c7a0270534a0d902cf3f`; checker `03ca5bc2511d480f42be38918edf21bfc3208b88`. Exact-head CI pending.


- Section 67's standalone paragraph is retained in the Chapter 4 audit (as required by its local checker) but excluded from the 1,579 numbered-clause aggregate. The aggregate checker now requires exactly one separate section 67 row; U027 remains in the unnumbered register and no section 67 remediation-queue row is used. Checker `51f80a7244c3b7dd1fc9da3fad67233b97e416bd`; exact-head CI pending.


- Section 64(6) now models removal as a permission distinct from its exercise; section 64(7) has an explicit no-additional-officer witness. Updated audit/queue and checker. Code `73950bf5ffeb3304ea4d0f927df9454cfd5a004e`; audit `cf3ca5bec6d3308059d7eb30edea2fbafce68258`; queue `ba9450e21e9d463b107b07bfa2152707559076f0`; checker `4b7f8a5e18bb3c35b6d77ff9d522d86ced4768fc`. Exact-head CI pending.


- The 1,579-count failure was also in `generate-clause-coverage.py`, not only the validator. The generator now excludes the exact unnumbered section 67 paragraph from the numbered index and requires it remain separately audited exactly once. Commit `66813d814ac04c2f47a4fbd3894ea4c0e54a42f5`; exact-head CI pending.


- Also corrected `generate-coverage-report.py`: retain exactly one section 67 unnumbered audit record but exclude it from Chapter 4 numbered totals. Commit `7217e5e70c93474086afe1226ee3c95beb82cb35`; exact-head CI pending.


- Section 67 guard path corrected: the workflow runs from `lean/`, so U027's module path is read relative to that directory. Commit `284f3bb50e1c8c3a750b4cb89e8392082868747c`; exact-head CI pending.


- Section 69(1)(c) now universally constrains every compulsion event to a person/institution, an underlying summons or report requirement under (a)/(b), and a basis in national legislation or Council rules/orders. Countermodels isolate missing legal basis and missing prior requirement; non-exercise remains compliant. Code `be8410fc65d13aa6efe502a8b639f7a3496f8e46`; audit `4050092dbdad8db61c7de761f63fd9b185bff504`; queue `a1569d8ec82018d8d74d6964047fcb0516213e6c`; checker `18cfe85cb42e930b1c84b28f437f3b2ef7513e1d`. Exact-head CI pending.


- Queue validation mismatch traced to section 67's unnumbered operative paragraph, which remains in Chapter 4 audit + unnumbered register but is not a numbered clause. Validator now excludes only its exact source key from the numbered queue; all other PARTIAL clauses remain mandatory. Commit `bdc9de74cbe6be8696c66759203ee6d5fdd17061`; exact-head CI pending.


- Restored section 67 to the remediation queue: it is unnumbered for the 1,579 clause count but remains a PARTIAL operative provision requiring remediation tracking. Queue `0dc0e5a63b9407ab9b8fab7e83bc70641c50c525`; exact-head CI pending.


- Section 68 now has open-domain instrument-indexed models: five separate section 68(1)(a) powers; separate Schedule 4 and section 76(3) initiation/preparation routes under (b); categorical money-Bill exclusion from both actions; and permissive authority separated from exercise. A no-exercise witness and money-Bill theorem were added. Code `a425f053be04fb2482aa22098c0bde94dbe5eb53`; audit `03c8607c64a1e049d116111df5fdb647512fbf3e`; queue `c535105fa94bbe5e2915cfa6d7318b5ecb94a207`; checker `6e0d2cd4848840777f264116cf31056ded0d7ade`. Exact-head CI pending.


- Corrected the section 67 queue treatment: the queue validator explicitly excludes this unnumbered paragraph. It remains in Chapter 4 audit and U027, but not in the numbered remediation queue. Independently recomputed queue parity: 1,397 expected, 1,397 actual, no missing/extra. Commit `65d5f1fe8b002dd31617d18bece79504cf8dd26d`; exact-head CI pending.


- Section 69 now universally covers persons (evidence and document summons), persons/institutions (report requirements), and interested persons/institutions across petitions, representations and submissions. The existing (c) compulsion guard retains the prior requirement and legal-basis alternatives. Added explicit permissive-exercise separation and a compliant no-exercise witness. Code `80a0a30c9381a83205fc619269fd56ae278b06fe`; checker `56201197d5823c5d88ffbd8896fbfcff3f810e8e`; exact-head CI pending.


- Section 69 witness proof correction: the report-target class is a disjunction (person OR institution), so the vacuous proof now uses case analysis rather than treating it as False. Code `a47a3e48298b4032655377a9fec3b072cf1c3391`; exact-head CI pending.


- Section 70 refined: six internal-control powers are permissive and separately modelled; rules-making remains permissive but any rules made must address five due-regard subjects; each committee has six rule dimensions; all provinces participate democratically; represented minority parties participate in Council and committees on section 75 matters. Code `159e3392b71bac3a6e6e4c0a98efedcb75f0321f`; audit `3cc53764cb66fbcde62c3a64eb33f76d9b681758`; queue `9be62c1b9f30fa76b94df51196be2b6a18abb59c`; checker `0e63f16bfd709c0f5cc62349906b338d01909db8`. Exact-head CI pending.


- Section 69 target-disjunction witness now explicitly eliminates both person and institution branches after case splitting. Code `ba3880e682f47b0682f3f7fd5c0cf5e752a2455a`; exact-head CI pending.


- Section 71(2) now models optional national-legislation prescription of additional privileges, with a national-legislation source condition if exercised and a non-exercise witness. Section 71(3) now universally covers each salary/allowance/benefit payable to every permanent NCOP member as a direct charge on the National Revenue Fund. Code `434123fc26c4546c73dd6e1e46a5e623f0c6a132`; audit `2cca3ff57aaf4dc759e9cb9b4c162257449d86b6`; queue `d0f2ac6e28f0bae8d7d39d552e5201aeed4a6118`; checker `c1e03f128bc5d12e55aa0803a3025d44995d585a`. Exact-head CI pending.


- Section 72(2) now has an unjustified-exclusion countermodel and a no-exclusion witness, distinguishing the conditional justification requirement from a universal duty to justify when no exclusion occurs. Code `84ce40ac385fc139e38867732908cc984e1ef8e2`; audit `fca4382706222743269b6a6f94e8fa7206276069`; queue `ca3794da4a978a9b86d38d4b1f483143657b4f09`; checker `ee942bafa0cd2529048fbf3ea3f563f1a437feca`. Exact-head CI pending.


- Exact-head whole-project Lean CI passed on `0a57ddc11fb39bf0d1e6a78f387ffcb679186eec` (run `51673742844`), covering the section 68–72 tranche and synchronized audit/queue/checker. All those rows remain PARTIAL/HISTORICAL_SOURCE_ONLY; passing CI verifies the formal build and inventory guards, not complete legal interpretation or currency.


- Section 76 mediation deadline corrected: no global ≤30-day cap; agreement must be within 30 days, while failure to agree by day 30 triggers lapse. Assembly-originated Bills under (1)(e) retain the two-thirds fallback; Council-originated Bills under (2)(e) lapse without that fallback. Added positive/negative witnesses and audit/queue/checker guards. Code `f83e7ef4efc49cf1ce2d6817f72f130e07d18694`; audit `8520d69deda5bf17646e4c2f59420121a9273232`; queue `9b25b4b24cbe1fd91c407ae1ac7e66d11c286b03`; checker `f72275ff3f350b747b97708c502c0fa1aad3b95c`. Exact-head CI pending.


- Section 76 theorem syntax correction: both deadline theorem proofs now use explicit tactic mode (`by simpa`) rather than treating tactic syntax as a term. Code `15fda291874b666e98ead6bde0f52fd2607b1449`; exact-head CI pending.


- Section 76 mediation outcomes now distinguish all three agreed versions for both originating Houses, with route-specific passage, lapse and fallback conditions. Corrected the section 76(2)(g) Assembly-amended version to be a valid route; the result of Council non-passage there remains explicitly open rather than invented. Code `a9a07bb235242bb93deaf03abec20250e80b4e4d`; audit `34f4023db04a3464c99162e01b42279432815bdc`; queue `becbd3bc742c956d1fad81e58f064a310422d623`; checker `0680a66220d116621f1250fce3ef8d4118663915`. Exact-head CI pending.


- Section 76 outcome predicate syntax: removed a surplus closing parenthesis in `Section76BillMediation.valid`; the subsequent Lean projection errors were parser fallout. Code `24589b32efcb954760edc0369af45ae3b75b5d7d`; exact-head CI pending.


- Section 76 outcome theorem proof correction: route propositions are now explicitly simplified to typed implications/conjunctions before applying passage conditions. Code `3b9088b432a8d40f69707cf7745df8fb6c62e3a5`; exact-head CI pending.


- Section 76 now has an assent-stage model: submission to the President is equivalent to completion of the applicable House passage route or the Assembly-only two-thirds fallback after failed mediation at the deadline. Added invalid premature-assent and valid fallback witnesses. Code `ce3c6a924dde6ee888bcc77dbd7bcba2974034eb`; audit `89e92dfe3d7d8baf3cffcb8bb5d315ee97e298e4`; queue `f4345a162b6e5d642b4188400f7a41e5cc5ab1f5`; checker `df22055d621dc56c67882255edcbdbc6303cb2dc`. Exact-head CI pending.


- Section 76 assent predicate corrected: replaced an undecidable `if` over a proposition with a disjunction separating agreed outcomes from the deadline/fallback case. Code `0feb321da72b7d44619422fc3f33eadac98d91c3`; exact-head CI pending.


- Section 78(1)(b) unique provincial delegation constraints now use explicit existence plus uniqueness predicates rather than unsupported `∃!` syntax. Code `ff68c759c78206fe5622502eab67ccc255423a2d`; exact-head CI pending.


- Section 78 voting countermodels now prove failure of the five-vote-per-group threshold with simplification rather than the failing `decide [..]` form. Commit `af102a9a3cf17d347b27bc26c835cb30cbdcc24e`; exact-head CI pending.


- Section 65(1) now uses nine distinct provinces, universal per-province vote-through-head obligations, and a computed supporting-province count; a four-vote countermodel fails the five-vote threshold. Code `ffc0bc461a1c4de4e860de93ee9f793ee72e3ecd`; audit `cb3ddbb98a955547f0d983488bf61f8d313d2aad`; queue `2f1509c4a9ec2022202c3f9e129c788d523a50f3`; checker `d143a58ac9db0b2d8676783d92e7cd9fc7b1c5f2`. Exact-head CI pending.


- Section 64(1) now models the three typed offices and requires three distinct Council delegates; duplicate office-holder countermodel included. Code `d557c2ac49676afa8254591149f1088f488e1932`; audit `193851680a228db847f933869b1fb2570a497434`; queue `6bc1918bcc14a4661ccda9a40c8a0861c13a82f1`; checker `a879ed87262de079a046c3dbb80d3e31dc108f27`. Exact-head CI pending.


- Sections 64–65 compile corrections: fully qualify the distinct-office constructors in the injectivity countermodel; use a Boolean provincial-vote predicate for `List.filter`. Code `ea0fca85ad7664b9b8f8b89eb43926eff444a445`; prior run `51678570073` failed, exact-head verification pending.


- Section 64(2) now caps both specified presiding terms exactly at the earlier of five years or the permanent delegate's term expiry; an outliving countermodel is rejected. Code `b3a6732e944d5a97ad6e9cb5b8b61a96542255ba`; audit `a3d055644f0976ff93e7f7bb72cd3f2709cabcd6`; queue `6e1060bab79adf731d1b9b8e3cc0a7a9cc9e5069`; checker `2a885a424516bec4f2698dfc7d7c3588dc1d744e`. Exact-head CI pending.


- Follow-up section 64/65 proof correction: explicitly instantiate implicit arguments to `Function.Injective`; supply `List.nodup_range` for the nine-province four-vote countermodel. Code `5916397c252278facbe0d82d11533385835fed8d`; prior exact-head runs failed, verification pending.


- Section 64(3) now models one-year succession as an open provincial sequence, with every successor from another province and every province represented in turn; same-province succession countermodel rejected. Code `c9db749d4487e2ee609ad507af1b65640a7cd47b`; audit `c169f949452dd74b0ec85d86a4c22292cba88291`; queue `72bab3c8e39170cad528050d013b578a07502917`; checker `2afcd29127e832fa559c4fc2634bc0899e21f77d`. Exact-head CI pending.


- Section 64 duplicate-office proof now states the constructor equality before applying injectivity; section 65's finite four-vote count is computed directly and contradicted arithmetically. Code `e054f644f18746fa84ae14850a953f3cd61900d9`; exact-head CI pending.


- Section 65 four-vote proof now uses Lean-core `decide` rather than Mathlib-only `norm_num`; the project imports Lean core. Code `2ccd07667940278d816c666a99daae818e4a59bb`; exact-head CI pending.


- Sections 64–65 exact-head whole-project Lean CI passed on `fbc7fff9f687e181301d18003046fd80e4e6cb98` (run `51679675760`): distinct offices, earlier-of term expiry, one-year provincial rotation, nine-province vote counting and checker/audit/queue all included.


- Section 65(2) now universally covers each provincial legislature/delegation pair under the uniform statutory conferral procedure; the section 76(1)/(2) enactment condition is retained and an omitted-delegation countermodel is rejected. Code `1953a56f86259b4fd31ea557a20d5442874c4ed2`; audit `b98518170097e83f07764522b90b00f0c617e5c1`; queue `74c283e12144d852597b57e81d09b41db72a9d21`; checker `a8f250c3ae65eb728ae4cfa42e55290bd65cd7e1`. Exact-head CI pending.


- Section 65(2) universal delegation procedure code passed whole-project Lean CI at code commit `1953a56f86259b4fd31ea557a20d5442874c4ed2` (run `51679902396`). Audit/queue/checker sync is under exact-head verification.


- Exact-head CI passed for section 64–65 code plus audit/queue/checkers at `65ced5ebf8abfba77fefb4f275fc117b8be5900a` (run `51680091938`). Golden Path baseline refreshed from generated coverage report: 1,700 total; 222 MODELLED, 1,398 PARTIAL, 80 UNASSESSED. Chapter 4 remains 320 PARTIAL; no completion promotion made.


- Section 3(3) now has independent countermodels proving acquisition, loss and restoration are each non-omissible subjects of national legislation. Audit/queue/checker synchronized. Code `f02b4912dd3b71204fc174b7bea7109025b82d20`; audit `d02b3fd6665275e2bee292873b5c4724947474b9`; queue `070964ccf04e9dec9a97dae6aa6e388f02212c96`; checker `55001fa9e06941449763a4d5ca6f69bfb87f8759`. Exact-head CI pending.


- Section 3(3) is now integrated into `CitizenshipFramework`: completeness requires the embedded three-part `CitizenshipLegislationDuty`, rather than an unrelated Boolean. Audit/queue/checker synchronized. Code `85616bd21ad58194164d02873aee6971e45ffb30`; audit `a138f00db17c522a3c1e5d18d307781ee935d2ff`; queue `e59a01eb053ea2e88b1fd01f4dfc7f7b1c2ef049`; checker `982997a5d2e5cb8628adaef9d76da1f77ce984d4`. Exact-head CI pending.


- Section 3(3) audit/queue schema repair: CI caught an incorrect TSV field offset that overwrote the coverage-class field. Restored `PARTIAL`, declarations, assessment, gap and historical status; queue synchronized. Audit `0b6f0f77f1c3a82111b97cf6ee300aa1e39666e2`; queue `a15053eb8829b9ef091b7aa49b969c5c28bf0204`. Previous run failed; exact-head CI pending.


- Section 3(3) audit anchor corrected to the extractor's canonical unqualified field name `nationalLegislationDuty`; audit/queue/checker synchronized. Audit `65c192f3d6985508a0182a82782cbf285315cda2`; queue `80f08feb2ec4563847986d1977bc11b833ec9d57`; checker `38f6e0d901712bbc7ea9970437a80851fd7aa68e`. Exact-head CI pending.


- Section 35(1)(d) now proves promptness, ordinary 48-hour and exceptional first-court-day branches separately, with three countermodels. Audit/queue/checker synchronized. Code `677f1922b51a74cbbbc0d7e9202a390f3570fe64`; audit `34d9a7eaab8cbc1bbdb76131163a3748c512f948`; queue `6b4d47eb6d9318f38b50fadc1ee7e45a3a349ae6`; checker `4169bd37923fb53c02cabc97fe66120ef7fae23b`. Exact-head CI pending.


- Chapter 1 audit repair: removed the parent `CitizenshipFramework.complete` conjunction from the section 3(3) clause-specific audit row; retained all exact legislative-duty declarations and omission countermodels. Audit `d26a7ec2ca0ca44e8c099e27b80a13ece0de469e`; queue `780a978388507245a4aedef5fb1ca26ffd4ae432`; exact-head CI pending.


- Section 3(1) now models one common South African citizenship status for every classified citizen; section 3(2)(a) and (b) quantify equality only over pairs who are both citizens. Added common-status countermodel and preserved separate entitlement/duty countermodels. Code `f43bb456c4885cd0217164249a4ab2af88642e10`; audit `33a3cbb5e662658e4178e964e2fc4c14454fe866`; queue `68b5e40a2cbd3e8a8a27b10dc6b4bdbcf43a13e7`; checker `372d42bbe01525cdaedfaa460ec5fc7657240d63`. Exact-head CI pending.


- Section 3(2) audit correction: removed the whole `CitizenshipFramework.complete` conjunction from the parent row, preserving the two exact equality limbs and citizen-only pairwise theorem anchors. Audit `dc676377bd52e7abfbe21e4ea2007a05dfc928fe`; queue `a9303da2929dc58a5264b1d031a79ac8c535046f`; exact-head CI pending.


- Section 3(2) checker parity: removed `CitizenshipFramework.complete` from the required parent-row declarations, retaining the guard that forbids it from appearing as a substitute for clause-specific fields. Checker `18b36572763723393184e41cde2b36e65d50e0c8`; exact-head CI pending.


- Section 3(3) checker parity: removed the broad `CitizenshipFramework.complete` conjunction from the required declaration set; the exact national-legislation duty and acquisition/loss/restoration proofs remain required. Checker `9d28510beac2a949d28c220d087b3c213e5f3427`; exact-head CI pending.


- Chapter 2 audit repair: clarified that section 35(1) parent row is a section-level catalogue summary, not clause-specific proof for every arrested-person right. Audit `6be23355864b8fd0e35f4c241ed30004cb62ca4a`; queue `18a23174eaff3c1f45ceb934c52f171dc30e2d3e`; exact-head CI pending.


- Section 3(1)–(3) exact-head CI passed on `6be23355864b8fd0e35f4c241ed30004cb62ca4a` (run `51687088479`): common citizenship status, citizen-only equality and acquisition/loss/restoration legislation duties verified.
- Section 35(1)(a)–(b): added an arrested-person silence projection and explicit prompt-notice model with separate proofs/countermodels for omission of the right notice, consequences notice and promptness. Code `59aeb99d47b05e976b6a52fdc4db868f098cd0aa`; audit `a0617da49df8325702d9f6a7761fc8ca9fb16698`; queue `a91c197287d616c0c59a491f99f9f52aa71dc96a`; checker `34a507c11c7ed84fc58aa33daf4c42d7996bc0f6`. Exact-head CI pending.


- Section 35(1)(a)–(b) code-head CI passed on `59aeb99d47b05e976b6a52fdc4db868f098cd0aa` (run `51687236808`). Audit/queue/checker synchronization was subsequently completed.
- Section 35(1)(c) now prohibits compelled confessions/admissions where usable in evidence, with a negative countermodel and a positive non-usable-statement boundary witness. Code `c9858b712d7c6ca5517ef8de690aec9ee9103e6e`; audit `ee91ba26e083ad0199a773e307d6e0df0269c793`; queue `760279076eb33639fc935978610d224568cc39f4`; checker `f9dcdaf9323756f582a6ea876fe408eca1eded68`. Exact-head CI pending.


- Section 35(1)(a)–(c) audit correction: retained explicit disclosure of wider section-level model dependencies in all three clause assessments and synchronized queue rows. Audit `66e7eaf0cfee5cbd3fd1570783aa7c8520ec3830`; queue `1d6d193b0fd34262a819dfd3927bb34b372ebd53`; exact-head CI pending.


- Section 35(1)(e) now requires one of three first-appearance outcomes for every arrested person; (f) requires release when interests of justice permit and reasonableness of every imposed condition. Added countermodels/boundary witnesses and synchronized audit, queue and checker. Code `ca3266544b4c8daf162e281108e59f33df1694f0`; audit `49c185c2f06873a36aa3e102d55f995cbf105681`; queue `2b2eb50c1b7d0d3929d24bdbe755c12bac8fa301`; checker `e40fbc47d608f726bc8d26729a2a823234f85fee`. Exact-head CI pending.


- Section 35(2)(a)–(b) now expressly covers all detained persons, including sentenced prisoners: prompt notice of detention reasons; legal-practitioner choice and consultation; prompt notice of that right. Added countermodels for delayed notice, denied choice and denied consultation. Code `041d2bd643665a54fd292ed9e7299f9f1f61740c`; audit `b044f47e524cd31d892291f8c23d4fb590e2e46c`; queue `df68144c14544692fc229af1217ce46661b8bc1c`; checker `8f62c852085074ff1f08f035c12ab3b1b940c9a5`. Exact-head CI pending.


- Section 35(2)(a)–(b) passed exact-head whole-project Lean CI on `8f62c852085074ff1f08f035c12ab3b1b940c9a5` (run `51688151527`).
- Section 35(2)(c)–(d): universal conditional State-funded counsel model with assignment/expense/prompt-notice countermodels; universal personal court challenge and release-if-unlawful model with negative countermodels. Code `7bef2bc0ab6135374ce1b10e7939b2c47d2e9bb0`; audit `7161bca7dcc00f64d0090825c367e41424664690`; queue `5e9dd992164ccda0b3758be1f29d83f11d4a1311`; checker `82b76a1dfbb417b58d0644ddf624c97fbf12e189`. Exact-head CI pending.


- Section 35(2)(e)–(f): universal dignified-conditions model including the full minimum package and State-expense qualifiers; four distinct visitor categories with communication and visit rights for each existing relationship; negative and boundary countermodels. Code `36c8324d31afa9277a9ecc3219bf9efee5e1f192`; audit `1f95fc77e074181be590890c61f48a2716c22aab`; queue `36cd7fbe0f54fde5b622ad226fb72d2f50fd42f8`; checker `ecb688c00e1f64e5ed4ec7de0517fa1e39659a03`. Exact-head CI pending.


- Section 35(2)(c),(d),(f) audit repair: added the required disclosure of continuing section-level model dependencies to each clause assessment and synchronized queue rows. Audit `926588231cd393b54739062466ea8f34b595b530`; queue `43b5cec910a8ccec743ab013fb9267c8033cb702`; exact-head CI pending.


- Section 35(2)(c)–(f) passed exact-head whole-project CI on `43b5cec910a8ccec743ab013fb9267c8033cb702` (run `51688784775`).
- Section 35(3)(a)–(b): universal accused-person charge-information model with separate notice/detail countermodels; universal adequate-time-and-facilities model with separate countermodels. Code `4a76ff3e6ce02ab2eddb67dc1e880f6b4a5fe0c4`; audit `7ed83a506b42834a1d755853f8be843cc5287368`; queue `02a4a82f0716a44ee93a1e0d3f91c42b2bd06cf1`; checker `f3930a7f54cf99c63ce6de06d27432921f6a593d`. Exact-head CI pending.


- Section 35(3)(c)–(d): every accused person receives a public trial before an ordinary court; trial must begin and conclude without unreasonable delay. Added independent countermodels for each element. Code `bae322e53646cfba896abaf6a2d57aac9eac75f6`; audit `208aeec5f2ee13257799721b7299615bb345caf9`; queue `64256282a00d51c06de7e96284555ad1d761be99`; checker `ecd64be050c2d6832fc92809ddedfb2300e335bc`. Exact-head CI pending.


- Section 62(4) semantic review: retain the one-way rule (any listed qualified ground entails cessation), not an iff. The Constitution's text does not make the five grounds exhaustive; universal model includes an unlisted-cessation witness. The earlier iff experiment is superseded. Current audit remains PARTIAL/HISTORICAL_SOURCE_ONLY pending legal/current-law review.


- Section 35(3)(e)–(f): checker now enforces the universal accused-presence entitlement and the separate practitioner-choice, representation and prompt-notice requirements, with negative countermodels for each failure. Audit/queue synchronized. Checker `5f756fbc816f82fae414fae5326d6db01be4947f`; queue `6d0a6914060186427bd09680919bcdc695e76b32`; exact-head CI pending.


- Section 35(3)(g) now has a separate person-indexed conditional model: where substantial injustice would otherwise result, State assignment, State payment and prompt notice are independent mandatory duties. Added three failure countermodels and a no-trigger boundary witness; audit/queue/checker synchronized. Code `37edbd94a2ae376402fdaab8746d23822c06f944`; audit `c07d723d15b37dbc5ee8fbd2cfb224b7238dd8d9`; queue `e462e2ed94c5dd280e832890c7dfde71001d054f`; checker `eb430f51c1c14364978846f6010ef35f0f66b696`. Exact-head CI pending.


- Section 35(3)(h): every accused person now receives three separately modelled guarantees—presumption of innocence, silence, and no compelled testimony—with an independent countermodel for each omitted guarantee. Audit `7684a1054cb8f56d443de9b1b536e5f24e4b3518`, queue and checker updated. Code `1fbbc7868975a671bdcfdc2807788cda51fc388f`; audit `4dadbd8053ed303b6908f7edb65e0841d3d80eae`; queue `733bfdc0bb59d2d199d41d5d2e7431ac1eec67da`; checker `d8f4656a25babd9d9551c92676ba318c126844a5`. Exact-head CI pending.


- Section 35(3)(g)–(h) audit repair: the parent and clause rows now explicitly retain disclosure of the wider fair-trial catalogue model alongside clause-specific models. Audit `7d3b0a5d8b926380524ceae06cbef6c813c8a0a2`; queue `7755d8f4610b471cc40bdcea2cc08ba1a51d2828`; exact-head CI pending. The prior failure was an audit-scope disclosure omission, not a Lean proof failure.


- Section 35(3)(i)–(j): universal accused-person model now separates the rights to adduce and challenge evidence; a second model prohibits compelled self-incriminating evidence. Countermodels test each obligation. Audit/queue/checker updated. Code `93ae12ea8d373c747a0321680ba7fa4fe1a6893f`; audit `84687d663a6380e999f64e2b45d0bd25e0d8b5e1`; queue `75c73edfccfe2349a061e7137977d337b9ab4d7f`; checker `dd2b50552b8c87f43ac03988accc526998138b4f`. Exact-head CI pending.


- Section 35(3)(k)–(l): universal language-or-conditional-interpretation model and non-retroactive-conviction model added, with countermodels. Audit/queue/checker updated. Code `405b1862a06fbd0238bb09c9dde6a8e0ec38ed33`; audit `551dbbc325709be6c0e0612efef436fcdc95ed1a`; queue `f034c0b9e95ec43c1fbf7c66e07bcb911fec9f6d`; checker `d3233c97daa1ad1484e5ffa556d5ead2a8c937e9`. Exact-head CI pending.


- Section 35(3)(i)–(l) audit repair: added explicit wider section-level-model disclosure and clause-specific-gap statements to all four new rows; queue synchronized. Audit `b02f117d708201c9b652ae805a1146856885944e`; queue `721251230b691f27f312026ab941bc51fe6e8b45`. Prior CI failures were audit metadata validation, not Lean proof errors.


- Section 35(3)(m)–(n): universal no-retrial rule after acquittal/conviction for the same conduct; changed-punishment rule uses explicit legal severity ordering to select the least severe prescription. Added negative countermodels and audit/queue/checker guards. Code `09c55aec1aa605ab9a3fd1910693985ddd901be6`; audit `c637983f5d8526d7c46cf10a1a24fa90d60975c6`; queue `05ba59045b488f8808b67555b7a864265732167f`; checker `a23cc84d11bf36c3502ee08f702c08adf1f5930f`. Exact-head CI pending.


- Section 35(3)(g),(m),(n) audit repair: completed the remaining explicit clause-specific-gap and broader-model scope disclosures, with queue synchronization. Audit `dbf479d1f997277764593f8e9a2d688a340cdc46`; queue `ac7810293490e9d0468179908add8ccecb49afe2`. Exact-head CI pending.


- Section 35(3)(o): every accused person now has a modelled higher-court appeal or review route; a countermodel rejects absence of both. Audit/queue/checker updated. Code `34e6b70bec06369575e18889ef009be1b07c0749`; audit `82567f3148695ca89660539ecec8068fe59fa512`; queue `136b66bfe27ab1ad667f1a031278e7f9aba9cf0e`; checker `1f61ae126e923d7965936cdbfcf1514087d77159`. Exact-head CI pending.


- Section 35(5) now has a universal person/evidence model; the Bill of Rights violation plus either unfair trial or administration-of-justice detriment triggers exclusion. Separate negative countermodels test both grounds, and a boundary witness preserves the violation requirement. Checker now guards section 35(4) and 35(5). Code `07f380037b0a63473a95306c9e0cfce07aa03d0d`; audit `06dd504550a3b252a55b5dbc8431968633a521c3`; queue `0753f0afac78c968678a956655bc75f7cc46372f`; checker `4c3745e81e14be5183962b9164a75554310008e0`. Exact-head CI pending.


- Section 35(3)(e)–(o), (4) and (5) passed exact-head whole-project Lean CI on `70e8094d0f5b03c688b444ed1050c4b1aa800fb8` (run `51693765161`). This includes universal models for trial presence, legal representation, State-funded counsel, presumption/silence, evidence rights, language, legality, double jeopardy, least-severe punishment, appeal/review, understood-language information and the two-ground exclusion rule. Audit/queue/checker are included in the verified head.


- Section 37(6)(f): universal repeated-review framework added for every detainee whose ten-day period has elapsed, preserving all associated review conditions; denial-of-review countermodel added. Audit/queue/checker updated. Code `2ef5a8c53665db4a94f90b74c2f1f5a4d3f2f0b5`; queue `c4236faaa39255a4e3dc027131d65b50d0d11e23`; checker `fde6564126d52dca1649ee02e85ebb94aad2e6f5`. Exact-head CI pending.


- Section 37(4)–(5): universal instrument-indexed emergency derogation controls now distinguish authorising Acts, consequential legislation and other action. Derogating legislation must satisfy strict necessity, applicable international law, subsection (5) and prompt Gazette publication; all in-scope instruments are prohibited from authorising indemnity, derogation from section 37 or derogation from protected extents. Added countermodels and audit/queue/checker guards. Code `7d801b28b07455f2be8872ef24a4a533271462af`; audit `6365bd391a28f43c6d4462f8a52dcd8c3f112b96`; queue `fcecf295b40b6a3a9b876abc86b8a21e9398f313`; checker `eb6bb2342579f3b7dd2178dc3a2b9c4446985f98`. Exact-head CI pending.


- Section 37(2): universal measure-indexed prospectivity and 21-day limit now cover every consequential measure, subject to a valid Assembly extension. Separate retrospective and over-21-day countermodels added; audit/queue/checker updated. Code `3d381ec3f57c87aae413013d84fdce1bdb716d2a`; audit `73742713a7f045ce5cae4f547a3897083107e7ea`; queue `120791d182d58bd2cda6ba817e49508fae9c59ae`; checker `53000708f5e8eb8a6fb3204c6272b937e83d3d0f`. Exact-head CI pending.


- Section 37(1)–(2): universal event-indexed models now constrain every actual emergency declaration and every Assembly extension; added countermodels for absence of statutory authority and a first extension without a majority. Audit/queue/checker updated. Code `24e5f964dcfb50329a49abbdf47ea5d19ae6d5c4`; audit `37440aa3c82f8255911d6ae09b148a5490fe4dc0`; queue `655eed33e07980496cdd0ec4e3a86a88fa23f859`; checker `fd89c7117fa0fc352fadf0a043d5ae2b43945f43`. Exact-head CI pending.


- Section 37(6)(a)–(h): added clause-specific projections for each safeguard, with section 37(6)(f) universal repeated-review access separately modelled. Eight audit/queue rows and Chapter 2 checker now enforce the individual anchors. Code `40b940b46250621dc12a2bfc564efe1b2b2ae2f5`; audit `b24e8a9bf2dd20f6aa2b34067c00c37e3959fb38`; queue `c668e97156c6688c06a21dc3968cf1c15d3fe0d9`; checker `660f8097ac49746879cb8ca41f22ebe92f57ad6f`. Exact-head CI pending.


- Section 37(6)(a)–(h) passed exact-head whole-project Lean CI on `660f8097ac49746879cb8ca41f22ebe92f57ad6f` (run `51695143266`), including clause-specific projections for each safeguard and universal repeated-review access under (f).


- Section 37(3): every competent court now has the modelled power to review all three listed emergency matter classes; countermodel rejects excluding extension review. Section 37(7): every same-ground re-detention after court release requires prior judicial good cause; countermodel rejects re-detention without it. Audit/queue/checker updated. Code `e4267fa355cd8817985341cbf2b567640d21c99d`; audit `27b571d61b7ac9f4856391f1ca8b8429ee49ca0b`; queue `ebf30f1798c277f3616b3d20a37305253986a905`; checker `78fd01c091fa1f37b704dc1a6b8ff1cc16596026`. Exact-head CI pending.


- Section 72(1)(b) now explicitly distinguishes permissive access/search/refusal/removal authority from actual exercise; reasonableness and appropriateness attach when a measure is taken, and a no-exercise witness is compliant. Code `cb21984fc3bf631aa847813a4dfdb6285c819576`; audit `975e4d65836e150fb41b8fa5a23557fd19ea2993`; queue `4e15c10ad3f697762e4b70007da99f732c632521`; checker `b8d6089715fe27d480f993ac6966cddf5c04fcc3`. Exact-head CI pending.


- Section 74(5)–(6): detailed public-debate and Chairperson tabling routes now derive from the same amendment category/trigger model as NCOP approval. Removed independently assignable approval/coverage Booleans. Code `e0e7b8b2a7a5ce130d98406acbd8d045e199e8cb`, `57da2f12c1f1b95567f5d49045221ecc5cfd58f6`; audit `a7afd908f7d0274b907c86ebe321660271eb05cb`; queue `3acb611329d9004257224c9bcdc6605e2ebc0ce9`; checker `8286828f22982a61c3107ed11371e86a5daf2a83`. Exact-head CI pending.


- Section 75(1) now explicitly excludes section 74/76 Bills and requires referral of an Assembly-passed eligible Bill to the NCOP before the decision route. Added wrong-route and missing-referral countermodels; updated clause audit, queue and checker. Code `a5b6e4d966533430a28dc4ce85f2652e571034e3`; audit `c907ac74fe3280ca4552bef7d4a5ec5acbd94389`; queue `443c829e529e3230be567699b79dfe04e825a600`; checker `901784c3117b2d9959cf71fe37f21b4aae51bd91`. Exact-head CI pending.


- Section 65(1) now has an explicit exceptional/ordinary decision framework. If another constitutional rule governs, that rule applies; otherwise the ordinary nine-province, delegation-head, five-vote requirements apply. Specific exceptions are not invented and must be formally integrated when identified. Code `8e093c07ac17d3b7f2a18b2d2bbe00eebe5c8468`; checker `82270ec46cb699a6e15d8606bcd20e1fd7508e49`; audit `2f5222701166105f95fa1f7156fda4736aca7806`; queue `769d936cb3cd22028701d561038b5a502179d245`. Exact-head CI pending.


- CI exposed section 65's use of propositional `if` without decidable instances (and transient proof holes in the intermediate failed head). Replaced with explicit exceptional/ordinary implications and disjoint route cases; no `sorry` or `admit` remains in the current Parliament module. Repair `a3bd605b0f534551e459fcc0bff74ac2b0fa4192`; exact-head CI pending.


- Section 65 ordinary five-vote proof projection corrected (`hOrdinary.2.2`, not an extra projection into `Nat.le`). Code `dea5a826f0564ac281e34eec4c6210fffbfd24c6`; exact-head CI pending.


- Section 66(2) now explicitly distinguishes discretionary attendance authority from its exercise; every actual requirement is constrained to a Cabinet member, Deputy Minister or national/provincial executive official at a Council or committee meeting. Includes an out-of-scope countermodel and no-exercise witness. Code `cb2233ae8a9fcc9bcff432b65c3f67ff5aadf452`; checker `9fe01dc319fc57e8af7ccdfa0f21bf1135269960`; audit `ce7afe0b8d5ac684e7dbacec2c3596f1d00e34d4`; queue `d43c88d1004930e74dbaa403c6aea369a881496c`. Exact-head CI pending.


- Section 76(1)(i) and (j) now use separate predicates: passage of the Bill referred to the Council versus passage of the original Assembly Bill. The amended-version outcome and assent route use the original-Bill fallback; the alternative-version route can use either applicable fallback. Added wrong-version countermodel and positive original-Bill fallback witness. Code `39a23ced3d3ec61e7e09032214822da525367cd1`; audit `7214d5caeba78fd3b380179769508109ac532273`; queue `9b8efb7ee0861528aed52bb42b694e14ad9eba09`; checker `2be670b8f087aed2b3f376645e0dd308503015a2`. Exact-head CI pending.


- Section 67 now models actual participation as necessity-conditioned while preserving the non-compulsory nature of the permission. It retains the ten-person cap, part-time and section 163 designation conditions, municipal-category representation and non-voting rule. Added a negative participation-without-necessity countermodel and a positive no-participation witness; created the missing queue record. Code `b7ff4c9a08d9816a68f88ecc6951300e95ad6670`; checker `f0e1eb0ba791a9f44abc22e37f9769061f88307d`; audit `f4b0587de2c83f5c07da9db5a5445497f5c1bfb1`; queue `c1c4b96a86b170c123700134dda813cf297b3121`. Exact-head CI pending; observed failure run `51699202793` was in unrelated declarations at Parliament.lean lines 7976–7977 and 8351–8352.


- Section 76 field insertion initially matched two theorem result lines and placed record-field syntax in proof blocks. Removed the stray lines; actual record literals still carry the new original-Bill fallback field. Code `27647846377980ea1ae037a5b23334442a2462cb`; exact-head CI pending.


- Section 77(2) now universally constrains every included money-Bill matter to one of the four permitted categories; added a non-permitted-matter countermodel. This is distinct from section 77(1) classification. Code `8e7d848ffbfe3581a4f5f2c4d512cb825db2f6a4`; audit `bc612eef2b7dcb236231023a2e07d33b172c1d44`; queue `ee6629a23b6a51876d58865cbbc87171a562006a`; checker `d597dc667f4ba64c804725647813fadb0a32241f`. Exact-head CI pending.


- Repaired the Chapter 4 checker after the section 66 guard was accidentally inserted into the section 67 unnumbered-row comprehension. Section 66 guard is now in the numbered audit loop; section 67 declarations are checked within its own unnumbered-row branch. Checker `bbc772d254491edff9cff9335c3cd21b1d0c7414`. CI pending; recent separate Lean blocker is an existing section 77 countermodel type mismatch (run `51699573714`).


- Section 77(2) countermodel proof now supplies an explicit proof of the included-matter predicate before applying the universal rule. Code `9a3319fed5532f0b049b4b7fbca2ebc975f2eae4`; exact-head CI pending.


- Section 73(3) now has separate countermodels for the money-Bill exclusion and the section 214 legislation exclusion from NCOP introduction, even when each is otherwise a section 76(3) Bill. Audit/queue and checker updated. Code `fab1abb3ae4b74b5532779c76f06ad1a43b1a803`; checker `421adc2b9667c769cb8909a82074973dc4635213`; audit `4a78ec1e69f026f71344655616d7c07170213cad`; queue `1b88f2bcc91621ff2cc9a80360e9dd806bbf0ade`. Exact-head CI pending.


- Section 76 audit/checker corrected: `nationalAssemblyRepassesOriginalBillWithTwoThirds` is a structure field, not a standalone declaration. Audit and queue now point to `Section76BillMediation` and its derived `alternativeVersionFallback`/outcome rules. Audit `afb7a8198cf5fc39b58ece4613b7c71c73307640`; queue `9d143765c51e1280b53d407bb29ccd0660c68d5a`; checker `2084ebe78cb01345231612ba5dc1c6849abec768`. Exact-head CI pending.


- Section 79(4) now requires actual National Assembly reconsideration before Constitutional Court referral, and only where reservations were not fully accommodated; premature-referral countermodel and audit/checker guards added. Code `804838d21d5ca8db418c7556d9cb57ff77bc74dd`, `53f6711ad3022dfd48d3c0a8d9f69bf1fcd903c1`; checker `e561b1a51ba58540004b775eade43ff3e7d551e2`. Exact-head CI pending.


- Section 73(4) now has a negative proof rejecting an otherwise eligible NCOP Bill introduced by anyone other than an NCOP member or committee. Audit/queue and checker updated. Code `d72164a569ae7a230d86afe89bc616477976f19e`; checker `e1e52b56311dca4cc23b1757613318d4357acb5a`; audit `0a71418c491fac93e92b6e14b9269ec0cc2ed931`; queue `b978bd064a333d28697b853df51c9bcb00f980d8`. Exact-head CI pending.


- Section 79 Court-referral theorem had one excess conjunction projection; corrected to apply the implication directly. Code `41a70add51a88028091a88e8aea0a68db57c73d1`; exact-head CI pending.


- Whole-project CI found a section 79 nested-projection error in `section79_constitutional_court_referral_requires_reconsideration`. Replaced it with explicit conjunction destructuring and the corresponding referral implication. Corrective commit `7ebd41fb7a0448b59e306904e3f999291cab42f1`; exact-head CI pending.


- Section 81 commencement theorem corrected to project the publication/Act-date alternative from its paired date-equality disjunction via explicit cases. Code `6ab98f094f46bc558607056fe798547d265e115a`; exact-head CI pending.


- Sections 81–82 unnumbered provisions are now included in the Chapter 4 audit/queue and checker; section 81 binds commencement to publication or the Act-determined date, with positive and negative witnesses. Code `5d25bdbbd9b2291a02825e9f919870c9b9b6dfa7`; audit `2cd65e616a98a96db5c9f4e77da55faa31963526`; queue `44e5797895003322587e35cf125c8169618d22bd`; checker `faf1e2cb60efd9ca356a1794db4f984d4bf2c055`. Exact-head CI pending.


- Section 74(4) now has an explicit theorem and countermodel for the connected-matters restriction on amendment Bills; audit, queue and checker updated. Code `c95cdd441d0962c1fde441bede0ea788fe2f0a51`; checker `612025672c243ff9f549766c55ef9b29e85cc19f`; audit `413c7c6ff9489239ae3804fda65d6632eab0de44`; queue `7e510993d8d9bd86c0e392392330aaaf7024a99e`. Exact-head CI pending.


- Section 80 now connects actual filing to the one-third membership-support threshold and 30-day deadline; added under-supported and late-filing countermodels. Code `c26c5371fda298450f05a75c075ecf14c17a55df`; checker `456a3c7233b32d516e96c3cb73c30eb33af69a95`. Exact-head CI pending.


- Corrected a Chapter 4 checker overreach: section 80(1) is the standing permission; the one-third and 30-day filing gates belong to section 80(2). The checker now applies those requirements only to clauses 2, 2.1 and 2.2. Commit `31b4455ef553586f610cd0626f9beef0291cc252`; exact-head CI pending.


- Section 74(9) now has a negative witness rejecting failure to refer a qualifying passed amendment Bill to the President for assent. The referral condition remains conditional on NCOP approval where applicable. Code `54b94bb43efc27e7da340ca835e3a3c09f3ec42d`; checker `141a619a67b33e816a47e29a3d4def23089b6c8f`; audit `11be2abebcf5aee8c022f1d399ff100ab4305641`; queue `97c6fe43dbfe373bfba9402c9cfaf4fc6c7ef4bf`. Exact-head CI pending.


- Section 80(2), (2.1) and (2.2) already model every filed application as meeting the one-third and 30-day eligibility conditions, with negative witnesses for under-supported and late applications. The audit/queue omitted the existing declarations; both inventories have now been corrected. Audit `8c19d1c83fbe062c399441fb0352d0e692bea06c`; queue `72b754cba5645ace319f6ead204a7bdbb22d1908`. Exact-head CI pending.


- Section 82 now has an explicit conclusive-evidence theorem and negative witnesses for a non-conclusive signed copy and non-Constitutional-Court custody. Audit, queue and Chapter 4 validator updated. Code `65af0a5abf15ad20f8856862ca7371bbf27887e6`; checker `cacb432117e8954415113883fd0f28bf860e2325`; audit `724341306c46a629a6603f35e9a6b6a4697ef824`; queue `1894e2049164f3cb010ae08d6bd5919d375bde76`. Exact-head Lean CI pending. Physical-instrument, publication and custody evidence remain external.


- Section 82 build exposed a duplicate `section82_signed_copy_is_conclusive_evidence` theorem; removed the duplicate and retained the existing canonical theorem. New countermodels remain. Corrective commit `7404123f5d6abb4f2605659963e496342d38163f`; exact-head CI pending.


- Global clause-coverage guard corrected: sections 67, 81 and 82 are three separately audited unnumbered operative-text records, not numbered clause spans. The checker now excludes precisely those three from the 1,579 numbered-clause count and asserts that each remains present exactly once. U032/U033 remain in the unnumbered register. Commit `9a614b9ebe87368a68fd8468c4b84b02a64c68d7`; exact-head CI pending.


- Coverage generator corrected to exclude unnumbered operative provisions 67, 81 and 82 from the 1,579 numbered-clause audit count, requiring each unnumbered span exactly once. Code `8e837558daa23eaaf189878050695ba06017477e`; exact-head CI pending.


- Section 76(3)–(6) tranche: split each section 76(3) statutory trigger; added separate section 76(4)(a)/(b) rules and a negative Chapter 13 non-financial countermodel; formalised section 42(6) route and majority/two-thirds Assembly vote thresholds under section 76(5), with countermodels; and proved the money-Bill exclusion. Updated 16 audit/queue rows and checker. Code `830a2419cdb9fd8039f425327bb2fbbaa907d988`; checker `b5f4f594333c5287b5c6c8efaa4642a1a6cfaa1e`; audit `c0c378f6e668b73c49d35ee11b2bfe328dacbcdc`; queue `8cabb7a5ec07c8a17c0654f172b725a64c1b194e`. Exact-head CI pending; external classification of Bills and vote evidence remains explicit.


## Continuation update — 25 December 2026

The latest completed code/audit increment is the Chapter 4 global numbered-versus-unnumbered coverage correction. Continue directly on `master`; do not create a branch or PR.

### Verification diagnosis

- Commit `3521383d3578cf3f4c1e1f0ba07e99545e6dd839` triggered Lean workflow [51747828097](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51747828097). All 37 Lean targets and the source, chapter-specific, amendment, schedule and unnumbered-register checks passed.
- The remaining failure was the generated coverage-report guard: it excluded section 67 but not the separately audited unnumbered operative spans in sections 81 and 82. The Chapter 4 audit's 323 rows are 320 numbered clauses plus those three unnumbered provisions.
- The report generator now excludes the exact source spans for sections 67, 81 and 82 and requires each to remain audited exactly once.
- The remediation queue is defined as numbered-clause work only. Its checker and data now exclude those same three exact unnumbered spans; the intended queue size is 1,397 PARTIAL numbered clauses. The three operative provisions remain in the Chapter 4 audit and `UNNUMBERED_TEXT_REGISTER.tsv`.

### Immediate verification task

Run exact-head Lean CI on the corrected report generator, queue guard and queue data. Diagnose and repair any further failure; do not weaken count assertions or remove source coverage. Update this handoff and `PROGRESS.md` with the run and exact commit.

### Formalisation continuation after the guard repair

Resume the Golden Path's Gate 2 in canonical source order. The current Chapter 2 audit shows section 37's parent row and section 38(1)/39(3) as MODELLED at source-bounded scope, while many child rows remain PARTIAL for traceability and wider section context. Do not bulk-promote them. Continue with the earliest PARTIAL source unit in the canonical Constitution order, strengthen the actual operative model and clause-specific proof anchors, then synchronise the audit and remediation row. Keep doctrinal, current-law and factual limitations explicit. The current source corpus, schedules, amendment replay and all unnumbered records remain subject to their separate Golden Path gates.

**No claim of full constitutional formalisation is made.**


- Section 76(5) route-specific threshold proofs corrected after the first build: extract the conditional implication before rewriting the route equality. Code `242486f174514f3cb84d64192b164a865e6d90fe`; exact-head CI pending.


- Section 76(5) closed arithmetic countermodels now use Lean core `decide` rather than unavailable `norm_num`, preserving the no-Mathlib dependency policy. Code `745916992113866f37ce4c0d05912ff011d58d92`; exact-head CI pending.


- Section 76(5) countermodels now prove invalidity by unfolding the concrete validity predicate with `simp`; `decide` could not synthesize decidability for the opaque proposition. Code `298cee7357c511059b48642779fccd4105229f40`; exact-head CI pending.


## Verification update — 25 December 2026

The coverage-report and numbered-queue corrections passed their Python guards in the full workflow. The subsequent Lean build exposed a separate Section 76 proof issue in `Parliament.lean`: two route-dependent match projections used brittle rewrites, and three negative witnesses relied on unavailable decidability. The route proofs now split on the route equality; the negative witnesses assume validity and simplify the contradiction. Section 37(1)'s new threat-causation and necessity model compiled in that run. Trigger a fresh exact-head full CI run for the combined tree before proceeding to the next source unit.


- Section 75(2)(c) now proves that a passed tied question requires the presiding delegate's deciding vote; a tied vote recorded in favour without that casting vote is rejected. Audit/queue and validator updated. Code `f9c41f226a293b7cc01d3c922db26f4483ebfba0`; checker `f8b00e87bfd0744c2cb24d00fb3492cd42b4627e`; audit `ede6daafe740a11a130757b1c8f898cd03105acb`; queue `e2a565d9f4e50360129b74cba8c56e3322f0de55`. Exact-head CI pending.


- Chapter 2 guard aligned with the new section 37(1)(b) clause-specific necessity model by adding clause path `37/1.2` to the clause-specific exception set. Checker `1d34282564560780b2524790c6bd8bccb236dcea`; exact-head CI pending.


- Section 37(1)(b) audit coverage corrected from PARTIAL to MODELLED because its necessity predicate, universal projection and countermodel are present. The evidential necessity standard remains external. Queue synchronisation `c39c1247229fe51f47b436ea1c4b978b5c629272`; exact-head CI pending.


## Current continuation — 25 December 2026

Continue on `master`, without a branch or PR. The latest source-to-model increments are:

- Chapter 4 count/report and numbered remediation queue now distinguish the three unnumbered operative spans in sections 67, 81 and 82; the intended numbered queue is 1,397 PARTIAL clauses.
- Section 35(1)(b)(i)–(ii) now has separate notice projections and omission countermodels; section 35(2)(f)(i)–(iv) has category-specific projections for each protected visitor relationship.
- Section 36(1)(a)–(e) now has a direct conditional projection for each listed factor and a reusable omission countermodel. A factor is mandatory only when it is relevant in the case; the open-ended additional-factor constructor remains.
- Section 37(1) connects the chosen threat category to the national-threat predicate and independently enforces necessity. Section 37(2)(a)–(b) now covers prospectivity and duration for both declarations and consequential measures, plus the Assembly extension rules. Section 37(3)(a)–(c) has separate court-review projections and negative witnesses for each matter class.

Run [51750136180](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51750136180) compiled all but the over-21-day declaration countermodel proof; that proof now unfolds `initialEmergencyMaximumDays` explicitly. A fresh exact-head CI run is required. Then continue in canonical Chapter 2 order with the next child rows whose audit text still relies on broad section-level model links, without promoting statuses merely because proofs compile. Keep unresolved interpretation, current-law and fact questions explicit.


- Section 75(1)(c) refined: Council rejection triggers Assembly reconsideration but not an amendment-consideration duty; that duty applies only when amendments were proposed. The Assembly must choose pass-again or discontinue, and discontinuance precludes assent through that route. Positive/negative witnesses, audit, queue and checker updated. Code `5766d577c27039c633572ec4ed8817b40efed89e`; checker `6c667df07210beadb87be5283f067a522aaa1dd7`; audit `6ad21b1542c956e28e0643529f907a9c0629230b`; queue `5de897b8ae7c5da61a8f01faafac6c3298da04b2`. Exact-head CI pending.


## Formalisation continuation — 25 December 2026

The current work has expanded clause-level proof traceability in Chapter 2 while keeping legal-currency and fact-sensitive questions open:

- Section 35(1)(b)(i)–(ii): separate silence-right and consequences-notice projections, omission witnesses and queue/audit alignment.
- Section 35(2)(f)(i)–(iv): category-specific communication and visitation projections for spouse/partner, next of kin, chosen religious counsellor and chosen medical practitioner.
- Section 36(1)(a)–(e): separate conditional projections for each listed limitation factor and a parameterised omission countermodel.
- Section 37(1)–(3): threat-category causation, independent necessity, prospective and 21-day limits for declarations and measures, and separate court-review matter classes.
- Section 37(4)–(5): direct projections and negative witnesses for strict necessity, international-law consistency, subsection (5) conformity, Gazette publication, and each of the three prohibited authorisations.
- Section 37(6)(a)–(h): each child safeguard has a direct projection and is now explicitly required by the Chapter 2 audit checker.

Continue in canonical source order. Preserve the PARTIAL statuses while doctrinal, current-law and evidential inputs remain unresolved. The latest exact-head run must pass all 37 Lean targets and every source/audit guard before the tranche is treated as verified.


## Build hygiene note — 25 December 2026

The latest failed build identified duplicated Section 75 witness/theorem declarations caused by overlapping edits. The second duplicate block has been removed; the original Section 75 countermodels and the intervening reconsideration theorem remain. Re-run exact-head CI before continuing.


## Inventory baseline update — 25 December 2026

Section 37(1)(b) is now MODELLED at source-bounded scope. The coverage ledger, generated report, README and remediation queue have been synchronised: 223 MODELLED / 1,397 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 183 MODELLED / 1,396 PARTIAL across 1,579 numbered clauses; 1,396 numbered PARTIAL items in the remediation queue. The 121 standalone unnumbered records remain 40 MODELLED, one PARTIAL and 80 UNASSESSED. Do not revert to the previous 222/1,398 or 182/1,397 totals.


## Corrected inventory baseline — 25 December 2026

Section 37(1), (1)(a) and (1)(b) are now MODELLED at source-bounded scope. Current inventory: 225 MODELLED / 1,395 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 185 MODELLED / 1,394 PARTIAL across 1,579 numbered clauses; 1,394 numbered PARTIAL items in the remediation queue. The 121 standalone unnumbered records remain 40 MODELLED, one PARTIAL and 80 UNASSESSED. Do not revert to the previous 223/1,397 or 183/1,396 totals.


## Section 38 standing proof increment — 25 December 2026

Five category-specific projections now tie each Section 38(1) standing basis to its corresponding actor-specific factual capacity: own interest; representative action for a person unable to act; group/class membership or interest; public interest; and association action in members' interests. Each has a category-specific negative witness, backed by a parameterised countermodel for an absent capacity fact. The audit and remediation rows require these anchors independently. The latest Lean build compiled these proofs; the full audit/coverage/queue run remains pending.


- Section 73(5): added negative witnesses for both required referrals—Assembly to NCOP when Council consideration is required, and NCOP to Assembly after Council passage. Checker, audit and queue updated. Code `836b83cb19cdbe4bbf16af1ff4754500409fdb9d`; checker `c189ddfe6025d9715be8de533c8668cc964a72c7`; audit `54808b7aebc777588a33621b5adb525bbe9fc6df`; queue `b29da6b976c47d507feacb33ef97ff6f0e741c09`. Exact-head CI pending.


## Current continuation — 25 December 2026

Continue directly on `master`; no branch or PR. The latest tranche has extended the source-bounded Section 37 model and reconciled the ledgers:

- Section 37(1)(a)–(b): qualifying threat and necessity are MODELLED for each actual declaration.
- Section 37(3)(a)–(c): declaration, extension and consequential legislation/action review are independently MODELLED, with universal competent-court projections and omission countermodels.
- Section 37(4)(a), (b)(i)–(iii): strict necessity, international-law consistency, subsection (5) conformity and prompt Gazette publication are independently MODELLED for every derogating consequential law.
- Section 37(5)(a)–(c): indemnity for unlawful acts, derogation from section 37 and derogation from protected non-derogable extents are independently prohibited and countermodel-tested.
- Section 37(6) and (8): the eight detention safeguards and international-conflict/IHL exception are MODELLED at source-bounded scope.

Current inventory after the ledger reconciliation: 236 MODELLED / 1,384 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 196 MODELLED / 1,383 PARTIAL across 1,579 numbered clauses; 1,383 numbered PARTIAL remediation rows. Chapter 2: 167 MODELLED / 72 PARTIAL across 239 source records. Do not revert to the earlier 225/1,395, 229/1,391 or 185/1,394 baselines.

Run 51752827685 compiled Lean but failed the audit guard because the guard expected the now-proved Section 37(3) rows to be MODELLED. That mismatch and the additional Section 37(4)–(5) classifications have now been reconciled across audit, source register, queue, report generator and generated report. Run exact-head CI now. Fix any actual Lean, source-index, generated-report reproducibility or validator defects; do not promote other PARTIAL rows merely to satisfy a guard. Continue in canonical Chapter 2 order, then the remaining constitutional chapters, and preserve HISTORICAL_SOURCE_ONLY wherever current-law reconciliation or independent legal review remains outstanding.


## Continuation note — Section 37(6) audit traceability

The latest validator requires each section 37(6)(a)–(h) audit row to name both `EmergencyDetentionSafeguards` and `EmergencyDetentionSafeguards.valid`, as well as its own direct projection theorem. Those two containing-model anchors have now been added to all eight audit rows and synchronized to the remediation queue. This is a traceability correction only: all eight child rows remain PARTIAL. Re-run exact-head CI before proceeding.


- Section 37(2)(a)–(b): promoted the two clause rows governing prospectivity and the 21-day/extension limit to MODELLED, relying on existing universal projections and countermodels for declarations and consequential measures. The broader subsection remains partial for date computation, extension-chain and defective-resolution consequences. Chapter 2 now 169 MODELLED/70 PARTIAL; global 1,700-record register 238 MODELLED/1,382 PARTIAL/80 UNASSESSED. Audit `5a26ffda5f925c230404fafb6db5727613e92cba`; queue `a61ab5d00abc19b4c234d192d78b01fae99b53f6`; checker `52e10dac5a220116b8f6b96a06c4181d891baf0a`; generator `22a20a66a7d9f091a538a5ee761d0a1f9dca640b`; report `790052a67dc480819a9d7e0c9673a777e80b6f66`; README `b255339ff81941827d7e50e83f9def43dc341901`. Exact-head CI pending.


## Current inventory and verification state — 25 December 2026

The current reconciled baseline includes the Section 37(2)(a)–(b) clause promotions recorded in the progress log:

- 238 MODELLED / 1,382 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- 198 MODELLED / 1,381 PARTIAL across 1,579 numbered clauses; 1,381 numbered PARTIAL remediation entries.
- Chapter 2: 169 MODELLED / 70 PARTIAL across 239 source records.

The Section 37(6)(a)–(h) audit rows now expose the containing `EmergencyDetentionSafeguards` structure and `.valid` predicate alongside their direct child projections; all eight remain PARTIAL. Exact-head workflow [6774](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51755357941) has now passed: all 37 Lean targets, source and chapter audits, amendment replay, module boundaries, schedule checks and generated-report reproducibility. Chapter 2 validates at 169 MODELLED / 70 PARTIAL, all HISTORICAL_SOURCE_ONLY. This is a verified milestone, not completion of the Constitution: the 70 Chapter 2 PARTIAL records and the remaining chapters still require clause-level formalisation, and current-law reconciliation, precedent integration and independent legal review remain separate gates.


- Section 73(2)(b): added an independent negative witness for the section 214 legislation trigger, complementing the money-Bill witness. Checker, audit and queue updated. Code `365fcd5beb2d8be66fa6167c1597b266e2cbe19b`; checker `9b521ac14b91e28030fad913a8bf442cabd0d302`; audit `359226c48749e0d507e71c7ec283ff0431f74c4e`; queue `b460658f1a16fc54d1848072953c742f99c637d0`. Exact-head CI pending.


- Section 73(2)(a): added a countermodel rejecting an ordinary Assembly Bill introduced by someone outside the four authorised classes. Code `aeb6c9727d98a46a2e2c3816f3382ddea15fc54f`; checker `8f259adb9798d52b9c144a1ae140d979f06ad96f`; audit `79284bdb8533862cf20affcd0799f12c420a890e`; queue `4d7b0ee2b5776491a8d68a1d0facf3278dc31f8d`. Exact-head CI pending.


## Verification milestone — 25 December 2026

Run 6774 passed on the exact head. Lean completed all 37 jobs; the Chapter 2 audit validated 239 records (169 MODELLED, 70 PARTIAL); all remaining audit/manifest/module/schedule checks passed; `COVERAGE_REPORT.md` reproduced exactly from its generator. Continue from the latest master state. Preserve the distinction between a verified source-bounded model and a complete current-law formalisation.


## Next tranche — Section 35(1)(b)

Section 35(1)(b), (b)(i) and (b)(ii) are now MODELLED at source-bounded scope. The universal notice model requires both distinct content elements and prompt communication for every arrested person, with separate omission witnesses for each element and a late-notice witness. The remaining promptness, adequacy, accessibility, proof and consequences-content questions remain external. Current baseline: 241 MODELLED / 1,379 PARTIAL / 80 UNASSESSED overall; 201 MODELLED / 1,378 PARTIAL numbered clauses; Chapter 2 172 MODELLED / 67 PARTIAL. The Chapter 2 checker, coverage generator/report and queue have been synchronized. Run exact-head CI before proceeding.


- Section 74(5)–(7): seven negative witnesses now cover missing Gazette publication, provincial views, NCOP debate, Speaker/NCOP Chairperson comment tabling, and premature Assembly votes under both sitting/recess timing rules. Updated ten audit/queue rows and checker. Code `ef1ea5aa2f3cbb05000bf2738f90b328cbc83cfd`; checker `b9c806ee26f7932327529e1989de3df97542cb50`; audit `dc39b51d46d7047c56751c8c90ee561e5f3d50a2`; queue `d1af6f14e2667c74440b84cbf2cb0c8caeca6a73`. Exact-head CI pending.


## Verification milestone — Section 35(1)(b), 25 December 2026

Exact-head workflow [6799](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51756909324) passed. All 37 Lean targets and all repository guards passed, including Chapter 2's 239-row audit, the global clause-coverage check, report reproducibility and exact remediation-queue parity.

Current inventory: 241 MODELLED / 1,379 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 201 MODELLED / 1,378 PARTIAL across 1,579 numbered clauses; 1,378 numbered PARTIAL remediation entries. Chapter 2: 172 MODELLED / 67 PARTIAL. Continue from this exact-head verified state; maintain HISTORICAL_SOURCE_ONLY classifications.


## Next tranche — Section 35(1)(a) and (c)

Section 35(1)(a) and (c) are now MODELLED at source-bounded scope. The arrested-stage silence right has a direct universal projection and an explicit theorem that no compliant model can omit it. The compelled-confession/admission rule is indexed to evidential usability, with a prohibited-case countermodel and a positive boundary witness for non-usable statements. The Chapter 2 audit, source register, remediation queue, classification guards and coverage narrative have been synchronized. Current baseline: 243 MODELLED / 1,377 PARTIAL / 80 UNASSESSED overall; 203 MODELLED / 1,376 PARTIAL numbered clauses; Chapter 2 174 MODELLED / 65 PARTIAL. Run exact-head CI.


## Audit reconciliation — 25 December 2026

The Chapter 2 audit TSV currently contains 239 rows: 174 MODELLED and 65 PARTIAL. A previous checker summary printed 172/67 despite the TSV and progress inventory recording 174/65. The checker summary is corrected; verify exact-head CI before treating the summary as validated. Do not alter substantive classifications merely to fit a stale summary. Overall recorded inventory: 243 MODELLED / 1,377 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; numbered clauses 203 MODELLED / 1,376 PARTIAL; remediation queue 1,376 entries.


## Next completed tranche — Section 35(1)(e)

Section 35(1)(e) is now MODELLED at source-bounded scope. The Lean rule applies to each person arrested for an alleged offence at their first court appearance and requires at least one of: charge, information about the reason for continued detention, or release. Separate the three outcomes in the model; the all-absent countermodel rejects omission, and a no-appearance boundary witness preserves the trigger. The audit, coverage register, remediation queue, classification guards, generator and report have been synchronized.

Outstanding interpretation/application matters remain: sufficiency of a charge, adequacy of continued-detention reasons, identification of the first-appearance event in difficult cases, procedural consequences and remedies. Current baseline: 244 MODELLED / 1,376 PARTIAL / 80 UNASSESSED across all clause/text records; numbered clauses 204 MODELLED / 1,375 PARTIAL; Chapter 2 175 MODELLED / 64 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Section 35(1)(f)

Section 35(1)(f) is MODELLED at source-bounded scope. The model has two independent requirements for every arrested person: release when the interests of justice permit, and reasonableness of every release condition imposed. Separate projection theorems and countermodels preserve both limbs. The audit, coverage register, remediation queue, classification guards, generator and report have been synchronized.

Outstanding legal inputs: interests-of-justice criteria, permissible conditions, bail procedure, evidential assessment, remedies and case-specific application. Current baseline: 245 MODELLED / 1,375 PARTIAL / 80 UNASSESSED across all clause/text records; numbered clauses 205 MODELLED / 1,374 PARTIAL; Chapter 2 176 MODELLED / 63 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Section 35(2)(a)

Section 35(2)(a) is MODELLED at source-bounded scope. Every detained person, expressly including every sentenced prisoner, must be informed of the reason for detention and informed promptly. The model separately preserves reason notice and promptness, with a countermodel for a sentenced prisoner who receives late notice. The audit, coverage register, remediation queue, classification guards, generator and report have been synchronized.

Outstanding legal/application inputs: adequacy of the reason, case-specific promptness, language and accessibility, proof, lawful exceptions and remedies. Current baseline: 246 MODELLED / 1,374 PARTIAL / 80 UNASSESSED overall; numbered clauses 206 MODELLED / 1,373 PARTIAL; Chapter 2 177 MODELLED / 62 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Section 35(2)(b)

Section 35(2)(b) is MODELLED at source-bounded scope. Every detained person, including every sentenced prisoner, must be able to choose and consult a legal practitioner and must be informed promptly of that right. Three distinct countermodels reject omission of choice, consultation or prompt notice. The audit, source register, remediation queue, classification guards, coverage generator and report have been synchronized.

Outstanding legal/application inputs: confidentiality and practical scope of consultation, access arrangements, permissible restrictions, case-specific promptness and remedies. Current baseline: 247 MODELLED / 1,373 PARTIAL / 80 UNASSESSED overall; numbered clauses 207 MODELLED / 1,372 PARTIAL; Chapter 2 178 MODELLED / 61 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Sections 35(2)(c)–(d)

Both clauses are MODELLED at source-bounded scope. Section 35(2)(c) makes State-funded legal-practitioner assignment, State expense and prompt notice conditional on substantial injustice otherwise resulting; separate negative witnesses test each duty and a positive boundary witness preserves the trigger. Section 35(2)(d) requires personal access to a court to challenge detention lawfulness and release when detention is unlawful; separate countermodels reject denial of either protection. Audit, coverage, remediation queue, guards, generator and report are synchronized.

Outstanding legal/application inputs include the substantial-injustice threshold, legal standards for detention lawfulness, assignment and court-access procedures, evidence, remedies and fact-specific application. Current baseline: 249 MODELLED / 1,371 PARTIAL / 80 UNASSESSED overall; numbered clauses 209 MODELLED / 1,370 PARTIAL; Chapter 2 180 MODELLED / 59 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Sections 35(2)(e)–(f)

Section 35(2)(e), section 35(2)(f), and the four visitor subclauses (i)–(iv) are MODELLED at source-bounded scope. The detention-conditions model covers detained persons and sentenced prisoners, requires dignity-consistent conditions and independently projects exercise, accommodation, nutrition, reading material and medical treatment (the latter four at State expense). A countermodel rejects omission of the minimum package.

The visitor model preserves spouse/partner, next of kin, chosen religious counsellor and chosen medical practitioner as four distinct relationships. For each existing protected relationship, communication and visits are required. Separate countermodels reject denial of either; a boundary witness avoids inventing a relationship or visitor.

Audit, coverage register, remediation queue, classification guards, generator and report are synchronized. Outstanding legal/application inputs include dignity and adequacy standards, resource facts, individual needs, proof of protected relationships, confidentiality, reasonable security restrictions, practical access and remedies. Current baseline: 255 MODELLED / 1,365 PARTIAL / 80 UNASSESSED overall; numbered clauses 215 MODELLED / 1,364 PARTIAL; Chapter 2 186 MODELLED / 53 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Sections 35(3)(a)–(b)

Sections 35(3)(a) and 35(3)(b) are MODELLED at source-bounded scope. Section 35(3)(a) requires charge notice with sufficient detail to answer the charge, with separate countermodels for no notice and insufficient detail. Section 35(3)(b) requires both adequate time and adequate facilities to prepare a defence, with independent countermodels for each omitted limb. Audit, coverage, remediation queue, classification guards, generator and report are synchronized.

Outstanding legal/application inputs: the sufficiency of particulars in a given charge, case complexity, disclosure, access to evidence, resources, prejudice and remedies. Current baseline: 257 MODELLED / 1,363 PARTIAL / 80 UNASSESSED overall; numbered clauses 217 MODELLED / 1,362 PARTIAL; Chapter 2 188 MODELLED / 51 PARTIAL. Run exact-head CI before proceeding.


## Next completed tranche — Sections 35(3)(c)–(e)

Sections 35(3)(c), (d) and (e) are MODELLED at source-bounded scope. Public-trial protection retains both publicness and ordinary-court requirements, with a countermodel for each. Trial without unreasonable delay is split into beginning and conclusion, with separate countermodels. Presence at trial has a direct universal projection and exclusion countermodel.

The audit, source register, remediation queue, classification guards, generator and report are synchronized. Outstanding legal/application inputs include open-justice scope, lawful closed proceedings, ordinary-court meaning, delay attribution and reasonableness, waiver and trial-in-absence rules, remedies and fact-specific application. Current baseline: 260 MODELLED / 1,360 PARTIAL / 80 UNASSESSED overall; numbered clauses 220 MODELLED / 1,359 PARTIAL; Chapter 2 191 MODELLED / 48 PARTIAL. Run exact-head CI before proceeding.


## Current handoff — 25 December 2026: section 35(3)(j)

Section 35(3)(j) is now MODELLED at source-bounded scope. `Section35AccusedSelfIncrimination` universally prevents compelling any accused person to give self-incriminating evidence. A negative countermodel rejects compulsion; a compliant boundary witness demonstrates that the clause is not modelled as a ban on all voluntary testimony. Audit, source register, remediation queue, Chapter 2 guards, global coverage guard, report generator and report are synchronized.

The previous exact-head CI run compiled all 37 Lean targets but failed because the Chapter 2 expected-class allowlist did not include already-MODELLED section 35(3)(h) and (i). The allowlist is corrected and now includes (j); exact-head CI on the current head remains pending.

Current inventory: 265 MODELLED / 1,355 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 225 MODELLED / 1,354 PARTIAL across 1,579 numbered provisions; 121 standalone unnumbered records (40 MODELLED, one PARTIAL, 80 UNASSESSED); 1,354 numbered remediation entries. Chapter 2: 196 MODELLED / 43 PARTIAL. All constitutional source-derived classifications remain HISTORICAL_SOURCE_ONLY. Next: verify exact-head CI, then continue clause-by-clause from the remaining Chapter 2 partials (section 35(1)(d) timing application and sections 35(3)(k)–(o), plus sections 35(4)–(5)), without claiming current-law completeness.


## Current handoff — 25 December 2026: section 35(3)(k)

Section 35(3)(k) is now MODELLED at source-bounded scope. The model requires every accused person to be tried in a language they understand, or, only where that is not practicable, to receive interpretation in that language. A negative countermodel rejects failure to interpret when required; a compliant boundary witness shows that a separate interpretation duty is not imposed when the trial is already in an understood, practicable language.

The section 35(3)(j) exact-head run compiled all 37 Lean targets but exposed the stale expected-class allowlist for (k). The (k) proof, audit, source register, queue, guards and report are synchronized. Exact-head CI for the current head remains pending.

Current inventory: 266 MODELLED / 1,354 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 226 MODELLED / 1,353 PARTIAL across 1,579 numbered provisions; 121 standalone unnumbered records (40 MODELLED, one PARTIAL, 80 UNASSESSED); 1,353 numbered remediation entries. Chapter 2: 197 MODELLED / 42 PARTIAL. All source-derived legal classifications remain HISTORICAL_SOURCE_ONLY.


## Verification milestone — Sections 35(3)(j)–(k), 25 December 2026

Exact-head workflow [6931](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51766454869) passed. All 37 Lean targets compiled; Chapter 2 validated 239 records (197 MODELLED, 42 PARTIAL); all source/chapter audits, global coverage checks, report reproducibility and exact remediation-queue parity passed. Queue: 1,353 numbered PARTIAL entries.

Current inventory: 266 MODELLED / 1,354 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 226 MODELLED / 1,353 PARTIAL across 1,579 numbered provisions; 121 standalone unnumbered records (40 MODELLED, one PARTIAL, 80 UNASSESSED). All constitutional source-derived classifications remain HISTORICAL_SOURCE_ONLY. Continue with remaining Chapter 2 partials; do not equate a passing build with legal completeness.


## Current handoff — Sections 35(3)(l)–(o)

Four additional fair-trial provisions are now MODELLED at source-bounded scope with explicit trigger/alternative boundary witnesses. Section 35(3)(l) distinguishes conduct that was already an offence at the time from retroactive conviction; (m) limits the double-jeopardy bar to prior acquittal/conviction; (n) applies the least-severe prescribed-punishment rule only when punishment changes; and (o) preserves the disjunctive appeal-to OR review-by higher-court route. Existing negative countermodels remain for each prohibited case.

Audit, source register, remediation queue, class/declaration guards, global count guard, report generator and report are synchronized. Source-register notes retain exact pinned-source text. Exact-head CI for this tranche is pending; previous (j)–(k) verification passed in workflow 6931.

Current inventory: 270 MODELLED / 1,350 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 230 MODELLED / 1,349 PARTIAL across 1,579 numbered provisions; 121 standalone unnumbered records (40 MODELLED, one PARTIAL, 80 UNASSESSED); 1,349 numbered PARTIAL queue entries. Chapter 2: 201 MODELLED / 38 PARTIAL. All source-derived constitutional classifications remain HISTORICAL_SOURCE_ONLY.


## Next tranche — Section 35(4) scope boundary

Added and guarded `section35_4_unrequired_information_boundary_witness` and `section35_4_unrequired_information_is_outside_the_duty`. This proves the language duty does not extend to communications outside the set of information required by section 35, without pretending to determine that set. Audit, source register and remediation trace are synchronized. The clause remains PARTIAL pending legal analysis of scope, comprehension, interpreter requirements, proof, remedies and precedent. A fresh exact-head CI run is required after repairs to malformed Python guard messages.


## Next tranche — Section 35(1)(d) timing boundaries

Added `section35_1_d_ordinary_48_hour_boundary_witness` and `section35_1_d_exceptional_endpoint_boundary_witness`, with compliance theorems. These complement the negative countermodels and preserve the independent "as soon as reasonably possible" predicate. Audit, source register, queue and guard are synchronized for parent (d) and both numbered subparagraphs. Classification remains PARTIAL pending interpretation/evidence of promptness, ordinary court calendars and case-specific timing. Exact-head CI remains the verification gate.


## Next tranche — Section 35(2) aggregate detention rights

The parent-level theorem `section35_2_every_detained_person_has_all_six_enumerated_rights` now explicitly projects each separately modelled paragraph (a)–(f) guarantee to every detained person. The parent audit row is MODELLED; the six subclauses retain their individual conditions and application gaps. Current baseline: 271 MODELLED / 1,349 PARTIAL / 80 UNASSESSED overall; 231 MODELLED / 1,348 PARTIAL numbered provisions; Chapter 2 202 MODELLED / 37 PARTIAL. Exact-head CI remains pending.


## Verification notes — section 35(1)(d) and section 35(2)

The positive timing-witness proofs were corrected from `decide` to simplification because their compliance propositions contain non-decidable Prop fields. The section 35(2) parent aggregate theorem compiled in the 37-target Lean build. The following audit failure was an expected-class allowlist omission, now corrected. Current counts: 271 MODELLED / 1,349 PARTIAL / 80 UNASSESSED overall; 231 MODELLED / 1,348 PARTIAL numbered clauses; Chapter 2 202 MODELLED / 37 PARTIAL. Exact-head CI on the corrected integrated head is pending.


## Source-register fidelity note

`CLAUSE_COVERAGE.tsv` is generated from the pinned source corpus. Its `notes` field must preserve the source excerpt, not audit commentary. The 35(1)(d) positive-boundary explanation therefore belongs in the clause audit and progress/handoff documents; exact source notes have been restored. Current exact-head verification is pending after this correction.


## Verification milestone — exact-head workflow 6985

Workflow [6985](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51771969745) passed: 37 Lean targets; 239 Chapter 2 records (202 MODELLED / 37 PARTIAL); reproducible coverage report; remediation queue 1,348 PARTIAL with exact audit parity; amendment/source manifests, chapter audits, amendment replay, module boundaries and schedules passed.

Current verified inventory: 271 MODELLED / 1,349 PARTIAL / 80 UNASSESSED overall; 231 MODELLED / 1,348 PARTIAL numbered clauses; Chapter 2 202 MODELLED / 37 PARTIAL. Keep source-derived legal classifications HISTORICAL_SOURCE_ONLY. Current-law verification, binding precedent, factual application and independent legal review remain separate gates.


## Next tranche — Section 35(3) parent fair-trial guarantee

The parent-level theorem `section35_3_every_accused_person_has_all_enumerated_fair_trial_rights` projects all 17 fair-trial catalogue entries to every accused person. The parent audit record is now MODELLED; paragraphs (a)–(o) retain their own predicates and application gaps. Current baseline: 272 MODELLED / 1,348 PARTIAL / 80 UNASSESSED overall; 232 MODELLED / 1,347 PARTIAL numbered provisions; Chapter 2 203 MODELLED / 36 PARTIAL. Exact-head CI is pending.


## Next tranche — Section 35(1)(d) and audit status

Section 35(1)(d), (d)(i) and (d)(ii) are now classified MODELLED at source-bounded textual scope. The model preserves the independent promptness condition, ordinary 48-hour limit and exceptional first-ordinary-court-day endpoint, with negative and positive witnesses. Reasonableness, calendar/court-hours evidence and case-specific timing remain external legal/factual inputs. Audit, source coverage, remediation queue, guards and coverage report have been synchronized. A traceability wording defect in the section 35(3) parent audit row was corrected. Current baseline: 275 MODELLED / 1,345 PARTIAL / 80 UNASSESSED overall; 235 MODELLED / 1,344 PARTIAL numbered clauses; Chapter 2 206 MODELLED / 33 PARTIAL. Exact-head CI is pending.


## Next tranche — Section 35(4) and (5)

Section 35(4) and (5) are now MODELLED at source-bounded scope. Subsection (4) quantifies over persons and information required by section 35, with an individual-record projection, missing-language countermodel and explicit scope boundary. Subsection (5) preserves the violation prerequisite and both independent exclusion grounds, with separate countermodels and a no-violation boundary witness; it does not imply automatic admissibility outside the trigger. Audit, coverage register, remediation queue, guards and report have been synchronized. Current baseline: 277 MODELLED / 1,343 PARTIAL / 80 UNASSESSED overall; 237 MODELLED / 1,342 PARTIAL numbered clauses; Chapter 2 208 MODELLED / 31 PARTIAL. Exact-head CI [7016](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51775030428) is pending.


## Next tranche — Section 35(1) parent guarantee

The parent section 35(1) source record is now MODELLED. The new theorem `section35_1_every_arrested_person_has_all_six_arrest_stage_rights` proves the complete six-right arrested-stage catalogue for every person arrested for allegedly committing an offence and relies on the proved six/six stage partition. Child paragraphs retain their own conditions. Section 35(4) and (5) are also promoted to MODELLED with universal rules, projections and explicit boundaries. Current baseline: 278 MODELLED / 1,342 PARTIAL / 80 UNASSESSED overall; 238 MODELLED / 1,341 PARTIAL numbered clauses; Chapter 2 209 MODELLED / 30 PARTIAL. Exact-head CI is pending; current-law and precedent review remain distinct.


## Next tranche — Section 36 proportionality framework

Section 36(1), its five enumerated factor records, and section 36(2) are now MODELLED at source-bounded scope. The model requires all statutory assessment elements, includes each listed factor when relevant, permits additional relevant factors, and avoids treating irrelevant factors as automatic hurdles. The two alternative authorisation routes and the no-authority prohibition are preserved. The new theorem `section36_1_every_relevant_enumerated_factor_is_considered` is guarded by the Chapter 2 checker. Current baseline: 285 MODELLED / 1,335 PARTIAL / 80 UNASSESSED overall; 245 MODELLED / 1,334 PARTIAL numbered clauses; Chapter 2 216 MODELLED / 23 PARTIAL. Exact-head CI [7037](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51776381133) is pending. Case-specific proportionality, evidence and precedent remain open.


## Next tranche — Section 38 standing-basis clauses

All five section 38(1)(a)–(e) subclauses are now MODELLED at source-bounded scope. Each has a category-specific required-capacity projection and negative countermodel, plus a shared positive boundary witness showing that the basis can support an approach when its own facts, an alleged infringement/threat and competent-court access are established. Real standing thresholds, jurisdiction, procedure and remedial discretion remain external. Current baseline: 290 MODELLED / 1,330 PARTIAL / 80 UNASSESSED overall; 250 MODELLED / 1,329 PARTIAL numbered clauses; Chapter 2 221 MODELLED / 18 PARTIAL. Exact-head CI [7046](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51776898427) is pending.


## Current handoff — 25 December 2026

The Preamble is the earliest source unit in Gate 2. Its Lean model now preserves the people as speaker, five acknowledgement details, the four purpose groups and their nine distinct components, the freely elected representative adoption route, supreme-law status and all seven closing invocations. See `PREAMBLE_AUDIT.md`. The closing invocation is retained as textual material, not treated as an independently enforceable duty.

The Chapter 2 audit/report baseline was stale and is now reconciled to 226 MODELLED / 13 PARTIAL. Canonical coverage: 1,700 records (295 MODELLED / 1,325 PARTIAL / 80 UNASSESSED); 1,579 numbered clauses (255 MODELLED / 1,324 PARTIAL); remediation queue 1,324 numbered PARTIAL. Three unnumbered source markers overlap audit spans and are counted once in the canonical register. All records remain HISTORICAL_SOURCE_ONLY.

**Immediate next actions:** obtain exact-head CI for the Preamble model and corrected report; fix any Lean or validator defects it exposes; then continue Gate 2 in canonical order with the earliest remaining Chapter 1 PARTIAL source clause. Do not begin later chapters while earlier source units remain semantically incomplete. Current-law reconciliation, amendment concordance, precedent integration, schedules/annexures and independent legal review remain separate open gates.


## Current handoff — 25 December 2026, after section 3

Section 3(1)–(3) is now MODELLED at source-bounded textual scope. The five section 3 audit records are covered by person-/citizen-pair-indexed predicates, with independent equality limbs and separate omission countermodels for acquisition, loss and restoration in section 3(3). The canonical source register, queue, Chapter 1 checker, report generator and report have been synchronised.

Current baseline: 300 MODELLED / 1,320 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; 260 MODELLED / 1,319 PARTIAL numbered clauses; 1,319 numbered remediation entries. Chapter 1 has 10 MODELLED / 14 PARTIAL; all classifications remain HISTORICAL_SOURCE_ONLY.

Next in source order is section 6. Do not promote its records merely because declarations exist: the Eighteenth Amendment commencement/erratum issue affects the current official-language catalogue and the former sign-language limb. Reconcile that source history first, then audit each section 6 rule and its amendment-specific proof. Exact-head CI is required for the section 3 tranche. Later chapters, schedules, current-law reconciliation, precedent integration and independent legal review remain open.


## CI correction — 25 December 2026

The first exact-head run after section 3 classification compiled Lean and passed all source/chapter/manifest/ontology/amendment checks. Its sole failure was a stale hard-coded aggregate in the coverage-report generator's final interpretation paragraph (1,347 PARTIAL / 232 MODELLED). The canonical register and report totals are 1,319 PARTIAL / 260 MODELLED. The generator has been corrected; rerun exact-head CI to establish reproducibility.


The first rerun passed the Lean build and Chapter 1 audit but stopped at the global clause-coverage guard, which still expected 277 MODELLED / 1,343 PARTIAL. Updated the guard to 300 / 1,320, matching the canonical register. Exact-head CI must be rerun.


## Verification milestone — section 3, 25 December 2026

Exact-head workflow [7086](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51788921725) passed: all 37 Lean targets, all chapter/source/manifest guards, amendment replay, module boundaries, ontology and schedule checks, global coverage validation, report reproducibility and remediation-queue parity. Chapter 1: 10 MODELLED / 14 PARTIAL; Chapter 2: 226 MODELLED / 13 PARTIAL. The queue has 1,319 numbered PARTIAL provisions. Section 3 is verified at source-bounded scope only; all records remain HISTORICAL_SOURCE_ONLY.


## Current handoff — section 6(1) amendment-aware source model

Section 6(1) now has a versioned source model: eleven historical official-language entries from the pinned Constitution, mapped in order to the amended OfficialLanguage catalogue, with South African Sign Language as the one additional entry. The Lean proofs establish historical count/distinctness, order preservation and the one-entry delta. The amendment's replacement payload and conflicting commencement evidence remain separate; no legal commencement date is asserted. The Chapter 1 audit, canonical register, queue, checker, global guard, generator and report have been updated.

Current inventory: 301 MODELLED / 1,319 PARTIAL / 80 UNASSESSED; 261 MODELLED / 1,318 PARTIAL numbered clauses; Chapter 1 11 MODELLED / 13 PARTIAL. Run exact-head CI. The next unresolved Chapter 1 source records are section 6(2) onward; retain the distinction between textual formalisation and current-law/precedent reconciliation.


Build correction: the first section 6(1) CI run found one declaration-order error (a theorem referenced a later declaration). Replaced the forward reference with `by decide`; exact-head CI is required again.


The second CI run exposed an incomplete audit-to-model link for section 6(1): its guard requires the exact amendment payload and the separate commencement-evidence structure/theorem. Added those declaration references to the source audit. No commencement date has been selected; rerun exact-head CI.


## Verification milestone — section 6(1), 25 December 2026

Exact-head workflow [7105](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51789971162) passed: all 37 Lean targets, all chapter/source/manifest/ontology/schedule guards, amendment replay, global coverage validation, report reproducibility and queue parity. Chapter 1: 11 MODELLED / 13 PARTIAL; remediation queue: 1,318 numbered PARTIAL provisions. The section 6(1) model preserves historical and amended source versions without resolving or asserting legal commencement.


## Current handoff — section 6(2)

Section 6(2) is MODELLED at source-bounded scope. The duty applies over an abstract indigenous-language domain and preserves four distinct requirements: practical measures, positive measures, elevation of status and advancement of use. Each requirement has an independent omission countermodel. The audit, canonical source register, queue, Chapter 1 guard, global coverage guard, report generator and report are synchronised.

Current inventory: 302 MODELLED / 1,318 PARTIAL / 80 UNASSESSED; 262 MODELLED / 1,317 PARTIAL numbered clauses; Chapter 1 12 MODELLED / 12 PARTIAL. Run exact-head CI. Section 6(1) remains source-version formalised while its legal commencement date remains unresolved. Next source unit is the section 6(3) government/municipal language-policy framework.


## Verification milestone — section 6(2), 25 December 2026

Exact-head workflow [7117](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51790419623) passed all 37 Lean targets and repository guards. Chapter 1: 12 MODELLED / 12 PARTIAL. Global coverage report is reproducible; queue parity is exact at 1,317 numbered PARTIAL entries. Section 6(2) is source-bounded and historical-source-only.


## Current handoff — section 6(3)

Section 6(3) is MODELLED at source-bounded scope. Its parent is represented as exactly two operative branches. Paragraph (a) universally requires all five considerations for each national/provincial government and a minimum of two distinct official languages. Paragraph (b) universally requires every municipality to consider both resident-language usage and preferences, with separate omission countermodels. The audit, source register, queue, chapter/global guards and report are synchronised.

Current inventory: 305 MODELLED / 1,315 PARTIAL / 80 UNASSESSED; 265 MODELLED / 1,314 PARTIAL numbered clauses; Chapter 1 15 MODELLED / 9 PARTIAL. Run exact-head CI. Next source unit: section 6(4), preserving its universal government/language measures and all-language parity/equitable-treatment obligations.


## Verification milestone — section 6(3), 25 December 2026

Exact-head workflow [7129](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51790903504) passed all 37 Lean targets and repository guards. Chapter 1: 15 MODELLED / nine PARTIAL. Coverage report is reproducible; queue parity is exact at 1,314 numbered PARTIAL entries.


## Current handoff — section 6(4)

Section 6(4) is MODELLED at source-bounded scope. Both legislative and other measures are required for every national/provincial-government and official-language pair; the subsection (2) duty is preserved; and parity of esteem and equitable treatment apply to every official language. Separate countermodels reject omission of each of the four substantive requirements. Audit, source register, queue, checker and report are synchronised.

Current inventory: 306 MODELLED / 1,314 PARTIAL / 80 UNASSESSED; 266 MODELLED / 1,313 PARTIAL numbered clauses; Chapter 1 16 MODELLED / 8 PARTIAL. Run exact-head CI. Remaining Chapter 1 source work includes section 6(5), especially the Eighteenth Amendment's replacement of the former sign-language limb.


## Verified repository state — 25 December 2026

The live head at the time of this audit was `3eba7c6fb42a034554375b5bc8ee49b40d63283b`. Exact-head Lean workflow [7141](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51791347367) passed all 37 targets and all repository guards. The generated coverage report reproduced exactly; the remediation queue matched the audits at 1,313 numbered PARTIAL provisions.

Correct baseline: 1,700 clause/text records = 306 MODELLED, 1,314 PARTIAL, 80 UNASSESSED. Numbered clauses = 266 MODELLED / 1,313 PARTIAL. Standalone unnumbered records = 40 MODELLED / one PARTIAL / 80 UNASSESSED. Chapter 1 = 16/8; Chapter 2 = 226/13; Chapters 3–13 = 1,292 PARTIAL; Chapter 14 = 24 MODELLED. All classifications remain HISTORICAL_SOURCE_ONLY.

**Next task: section 6(5), then continue canonical order.** Its duty model and omission witnesses already exist, but it remains PARTIAL pending the source/amendment/commencement reconciliation. Do not infer the commencement date from the proclamation signature or Gazette publication without resolving the legal effect. The full formalisation remains open: 1,313 numbered PARTIAL clauses, one PARTIAL standalone unnumbered span, amendment-to-declaration concordance, schedules/annexures, current-law reconciliation, precedent integration and independent legal review remain.


## Verified milestone — Chapter 3, 25 December 2026

Exact-head workflow [7154](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51793430541) passed all 37 Lean build targets, all fourteen chapter audits, coverage-report reproducibility and remediation-queue parity. Chapter 3's 22 numbered records are now MODELLED at source-bounded scope. Section 41(2) has three separate statutory-subject/source omission countermodels; section 41(3) has independent settlement-effort and remedy-exhaustion countermodels.

Current inventory: 1,700 records = 328 MODELLED / 1,292 PARTIAL / 80 UNASSESSED. Numbered clauses = 288 MODELLED / 1,291 PARTIAL. Standalone unnumbered = 40 MODELLED / one PARTIAL / 80 UNASSESSED. Chapter 1 16/8; Chapter 2 226/13; Chapter 3 22 MODELLED; Chapters 4–13 1,270 PARTIAL; Chapter 14 24 MODELLED. All classifications remain HISTORICAL_SOURCE_ONLY.

Next canonical-order tranche: Chapter 4 (sections 42–82), beginning with a source-to-declaration audit and clause-specific formalisation. The Constitution remains incomplete.


## Verified milestone — Chapter 4 sections 42–43, 25 December 2026

Exact-head workflow [7171](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51794658690) passed all 37 Lean targets, chapter audits, coverage-report reproducibility and remediation-queue parity. Sections 42–43 are MODELLED across 12 numbered records. The National Assembly's elected status is explicit; section 43's one-to-one sphere/institution mapping and sections 44/104/156 cross-references are proved.

Current baseline: 1,700 records = 340 MODELLED / 1,280 PARTIAL / 80 UNASSESSED; numbered = 300 MODELLED / 1,279 PARTIAL; standalone unnumbered = 40 MODELLED / one PARTIAL / 80 UNASSESSED. Chapter 4 = 12 MODELLED / 308 PARTIAL. All remain HISTORICAL_SOURCE_ONLY.

Next Chapter 4 task: section 44 and its national legislative powers, Schedule 5 intervention grounds, Schedule 4 incidental legislation and constitutional limits.


## Verified milestone — Sections 44–45, 25 December 2026

Exact-head workflow [7197](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51800583922) passed on `82aa76e27b6a017494fa8b29b77b9a979765e06d`. All 37 Lean targets, fourteen chapter audits, source/amendment/schedule/ontology/dependency/unnumbered-text guards, coverage-report reproducibility and exact remediation-queue parity passed.

Sections 42–45 are now MODELLED across 39 of Chapter 4's 320 numbered records; 281 remain PARTIAL. Section 44 covers all 17 numbered records. Section 45 covers its ten numbered records with an integrated parent/paragraph model, omission countermodels for the mandate and all child duties, and separate privilege-parity countermodels for all three named participant classes. An unused legacy section 45 aggregate that imposed an unsupported equal-membership condition has been removed.

Current baseline: 1,700 clause/text records = 367 MODELLED / 1,253 PARTIAL / 80 UNASSESSED; 1,579 numbered = 327 MODELLED / 1,252 PARTIAL; standalone unnumbered = 40 MODELLED / one PARTIAL / 80 UNASSESSED. All statuses remain HISTORICAL_SOURCE_ONLY.

Next work: section 46. Its existing model captures the 350–400 membership range, electoral-system requirements and statutory formula, but the six audit records remain PARTIAL pending stronger omission and boundary witnesses. Continue in canonical order.


## Section 46 completion and section 47 work — 25 December 2026

Section 46 is now MODELLED across all six numbered records; exact-head workflow [7215](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51801757664) passed. Its electoral requirements, 350–400 inclusive boundaries and statutory membership-formula link are represented without inventing electoral mechanics.

Section 47 is the active workstream. The Lean model now has independent ineligibility countermodels, both State-service exception witnesses, the strict twelve-month criminal threshold boundary, and explicit countermodels for candidacy conditions, rule-qualified absence and the statutory vacancy route. A composite structure keeps subsections (1)–(4) distinct. Workflow [7216](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51806006458) is pending. Keep all twelve section 47 records PARTIAL until CI passes and the clause-specific source audit supports promotion; current statutory interpretation and factual/legal classification remain external.


## Section 47 formalisation — exact-head audit gate pending

Section 47's four subsection models are now composed without collapsing their distinct legal effects. The 14 numbered source records (parent and nested clauses) are classified MODELLED at source-bounded scope. The model includes the two State-service exceptions, the full subsection (1)(e) cumulative criminal test and boundary witnesses, the (2) candidacy/legislation condition, all three (3) loss triggers and the rule-qualified absence boundary, and the (4) national-legislation vacancy route.

Workflow [7219](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51806226305) passed the Lean additions. The audit, source register, remediation queue, Chapter 4 guard, global coverage guard, generator and report have now been synchronized; the new exact-head workflow must pass before calling this milestone verified.

Expected baseline: 387 MODELLED / 1,233 PARTIAL / 80 UNASSESSED overall; 347 MODELLED / 1,232 PARTIAL numbered clauses; Chapter 4 59 MODELLED / 261 PARTIAL; 1,232 numbered PARTIAL remediation entries. All classifications remain HISTORICAL_SOURCE_ONLY. Next: section 48.


## Verified milestone — Section 47 and active section 48 proof work

Exact-head workflow [7228](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51806803622) passed on the synchronized section 47 audit head. All 37 Lean targets, fourteen chapter audits, the 320-row Chapter 4 audit, coverage-report reproducibility and exact remediation-queue parity passed. Section 47's 14 numbered records are MODELLED at source-bounded scope; all remain HISTORICAL_SOURCE_ONLY.

Section 48 is an unnumbered operative text record and remains classified MODELLED in the source register. Its Lean model now includes separate positive witnesses for the oath and affirmation alternatives, and countermodels for incomplete declarations, non-Schedule-2 form and late oath. Workflow [7229](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51806966893) must pass before these latest proofs are treated as verified.

Current baseline: 387 MODELLED / 1,233 PARTIAL / 80 UNASSESSED overall; 347 MODELLED / 1,232 PARTIAL numbered clauses; Chapter 4 59 MODELLED / 261 PARTIAL. Next numbered unit: section 49.


## Section 49 — active workstream

Section 48's unnumbered oath/affirmation passage is MODELLED and its latest proof tranche passed exact-head workflow [7233](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807092678).

Section 49 already represents the five-year term, the two independent post-term election triggers, the two repeat-election triggers and the caretaker competence period. New proofs add the four-year-term countermodel; exact 90-day positive boundary witnesses for subsections (2) and (3); omission countermodels for the presidential election call/date-setting and repeat-election duties; exact caretaker start/end boundary witness and a polling-day overrun countermodel; and a composite Section49Complete structure. Workflow [7234](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807272290) is the pending verification gate. Keep the four section 49 audit records PARTIAL until this build passes and the audit/coverage machinery is synchronized.


## Section 49 — source-bounded formalisation complete; exact-head audit gate pending

Section 49's four numbered records are now classified MODELLED. The model covers the five-year term; the two distinct subsection (2) triggers and their independent 90-day deadlines; mandatory presidential call/date/proclamation duties; proclamation timing; the separate subsection (3) repeat-election triggers and clocks; and the exact subsection (4) caretaker competence interval. Exact-boundary witnesses and countermodels test each clock and the day-before-polling rule. The composite Section49Complete keeps the four legal components distinct.

Workflow [7234](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807272290) passed all 37 Lean targets. The audit, source register, queue, Chapter 4 guard, global guard, generator and report have now been synchronized; run the exact-head CI and confirm report reproducibility and queue parity before treating the promotion as verified.

Expected baseline: 391 MODELLED / 1,229 PARTIAL / 80 UNASSESSED overall; 351 MODELLED / 1,228 PARTIAL numbered clauses; Chapter 4 63 MODELLED / 257 PARTIAL; 1,228 PARTIAL queue entries. All remain HISTORICAL_SOURCE_ONLY. Next: section 50.


## Verified milestone — Section 49; active section 50 work

Section 49's four numbered records are MODELLED at source-bounded scope. Exact-head workflow [7245](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807726855) passed all 37 Lean targets, all chapter audits, Chapter 4's 320-row audit, coverage-report reproducibility and exact queue parity (1,228 PARTIAL).

Section 50 is active. The model now includes a positive majority-after-three-years witness, a mandatory-dissolution omission countermodel, and a refined elapsed-time clock for the Acting President's 30-day vacancy trigger, with 29/30-day boundaries and an omission countermodel. A composite structure preserves the two routes separately. Workflow [7247](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807893313) is pending. Keep all six section 50 audit records PARTIAL until the build passes and the audit machinery is updated.


## Section 50 — refined temporal conditions

The initial subsection (1)/(2) source models and their integrated parent passed all 37 Lean targets in workflow [7247](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51807893313). The model has since been strengthened with a numeric years-since-election clock (exactly three years versus two years), and a countermodel proving the subsection (2) vacancy is independently necessary even where the 30-day election failure exists. The 30-day clock distinguishes day 29 from day 30 and rejects omission of the Acting President's duty.

Workflow [7250](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51808092866) is pending for the refined additions. Keep the six section 50 audit records PARTIAL until it passes and all audit/coverage artifacts are reconciled.


## Active tranche — Section 51

Section 51(1)–(3) are now MODELLED at source-bounded clause scope. Section 51(1) includes a day-14 compliant boundary witness, a day-15 countermodel, an independent missing-Chief-Justice-determination countermodel, and the Assembly's later-sitting/duration/recess allocation. Section 51(2) preserves permissive summoning and special-business purpose; section 51(3) requires both an enumerated constitutional ground and provision in Assembly rules/orders. Chapter 4 audit, global source register, remediation queue, checker and report generator have been updated.

Expected baseline: 400 MODELLED / 1,220 PARTIAL / 80 UNASSESSED overall; 336 MODELLED / 1,243 PARTIAL numbered clauses; Chapter 4 48 MODELLED / 288 PARTIAL among 320 numbered audit rows; 1,219 numbered PARTIAL queue entries. Three unnumbered operative spans are tracked separately. All remain HISTORICAL_SOURCE_ONLY.

One preceding exact-head CI failure was caused by a stale section 50 audit declaration reference; this was reconciled to the actual Lean theorem. Exact-head CI for the combined changes remains required. Next canonical unit after verification: section 52 (Rules and orders of the National Assembly).


The first combined CI attempt found a forward reference in the new section 51 helper theorem. It has been replaced with the direct proof from the structure's validity conjunction; no requirements were weakened. Rerun exact-head CI and require all 37 Lean targets, all audit guards, report reproducibility and queue parity to pass before treating section 51 as verified.


The corrected proof compiled on the second attempt; the Chapter 4 audit guard then rejected section 51's MODELLED status because its allowed-section set had not yet been extended. The guard now includes section 51. Exact-head workflow [7275](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51810776478) is pending.


The next CI run passed Lean compilation and Chapter 4 audit validation, then found the top-level semantic totals in `COVERAGE_REPORT.md` stale (397/1,223 instead of 400/1,220). Updated the table; exact-head generator reproducibility and the full suite must now pass.


## Verified milestone — Section 51

Exact-head workflow [7278](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51810966579) passed all 37 Lean targets and all repository guards. Coverage report reproducibility passed; the remediation queue has exact audit parity at 1,219 PARTIAL provisions. Chapter 4's 320 numbered clauses are 72 MODELLED / 248 PARTIAL; overall source register is 400 MODELLED / 1,220 PARTIAL / 80 UNASSESSED.

The workflow's Chapter 4 status line had a stale informational count; updated it to 72/248. No proof or validation requirement was waived. Continue with section 52.


## Active tranche — Section 52

Section 52(1), (2), (4) and (5) are MODELLED at source-bounded clause scope. Section 52(3) remains PARTIAL pending detailed formalisation of Schedule 3 Part A. The new proofs test omission of either presiding office, both officers' member eligibility, the designated-judge alternative, and the removal quorum's strict majority boundary (201/400 valid; 200/400 invalid), while keeping the quorum conditional on an adopted resolution. The permissive additional-officer power remains non-compulsory.

Current expected baseline: 404 MODELLED / 1,216 PARTIAL / 80 UNASSESSED overall; 340 MODELLED / 1,239 PARTIAL numbered; Chapter 4 76 MODELLED / 244 PARTIAL across 320 numbered audit rows; 1,215 numbered PARTIAL remediation entries. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending. Next target: section 53 (Decisions).


The first section 52 CI attempt found that `norm_num` was unavailable in the module. The two fixed arithmetic witnesses now use `simp` over their concrete definitions; the threshold conditions remain unchanged. Rerun exact-head CI.


## Verified milestone — Section 52

Exact-head workflow [7294](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51811725994) passed all 37 Lean targets, source/chapter/amendment/schedule guards, coverage-report reproducibility and queue parity. Current inventory: 404 MODELLED / 1,216 PARTIAL / 80 UNASSESSED overall; 340 MODELLED / 1,239 PARTIAL numbered; Chapter 4 76 MODELLED / 244 PARTIAL across 320 numbered clauses; 1,215 PARTIAL queue entries. Section 52(3) remains PARTIAL pending detailed Schedule 3 Part A formalisation. All remain HISTORICAL_SOURCE_ONLY.

The validation log's informational Chapter 4 count was stale (72/248); corrected it to 76/244. Continue with section 53.


## Active tranche — Section 53

All seven numbered section 53 records are now MODELLED at source-bounded scope. The model keeps Bill quorum (> half of all members), other-question quorum (at least one third), and majority of votes cast distinct, with constitutional exceptions retained. Exact boundary witnesses/countermodels cover 51/100, 34/100, 51/100 votes cast and the two-thirds deliberative-vote exception. The presiding member's deciding vote on a tie is separately tested; an actual deliberative vote is directly proved to satisfy the two-thirds exception.

Current expected baseline: 411 MODELLED / 1,209 PARTIAL / 80 UNASSESSED overall; 347 MODELLED / 1,232 PARTIAL numbered; Chapter 4 83 MODELLED / 237 PARTIAL across 320 numbered clauses; 1,208 numbered PARTIAL remediation entries. Section 52(3) remains PARTIAL pending Schedule 3 Part A detail. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI pending.


The first section 53 build rejected `by decide` for four Prop-valued validity structures. Replaced those tactics with explicit `simp` proofs unfolding the corresponding validity predicate and concrete witness. No thresholds or assumptions were changed. Rerun exact-head CI.


The first section 53 audit pass found stale identifier spellings in the source audit, not missing Lean proofs. Corrected the references and performed an identifier-set check against `Parliament.lean`; all section 53 audit declarations now resolve. Rerun exact-head CI.


Section 53 audit-register correction: the 2.1 row now records both the positive tie/deciding-vote witness and the negative no-deciding-vote countermodel/rejection theorem. The failed attempt immediately before this was an external Lean toolchain HTTP 503; the failed job was retried successfully through toolchain installation, and compilation is pending. Section 54 is an unnumbered operative text span already reconciled as U020 in UNNUMBERED_TEXT_REGISTER.tsv; do not count it as a numbered clause.


## Verified section 53 milestone

Workflow 7319 passed after retrying a transient HTTP 503 during toolchain installation. The Lean build completed (37 targets); all 320 Chapter 4 audit rows, coverage-report reproducibility and exact remediation-queue parity passed. Inventory: 411 MODELLED / 1,209 PARTIAL / 80 UNASSESSED overall; 347 MODELLED / 1,232 PARTIAL numbered; Chapter 4 83 MODELLED / 237 PARTIAL across 320 numbered rows; 1,208 PARTIAL remediation entries. All remain HISTORICAL_SOURCE_ONLY. Next target is section 55; section 54 is unnumbered source span U020 and is already model-scope reconciled.


## Active tranche — Section 55

Section 55(1) and (2), including all six subclauses/children represented in the audit, are now MODELLED at source-bounded scope. Positive witnesses cover the four permissive legislative options, non-money-Bill initiative/preparation, the oversight objects and a universal accountability/oversight instance. A money-Bill countermodel is rejected. The section 55(2) model retains open domains for national-sphere executive organs and organs of state; existing countermodels reject missing accountability and excluded oversight.

All eight section 55 audit rows are MODELLED; declaration references were checked against Parliament.lean. Expected inventory: 419 MODELLED / 1,201 PARTIAL / 80 UNASSESSED overall; 355 MODELLED / 1,224 PARTIAL numbered; Chapter 4 91 MODELLED / 229 PARTIAL across 320 rows; 1,200 PARTIAL remediation entries. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI pending. No money-Bill definition or institution classification is inferred. Next target: section 56.


Section 55 exact-head workflow 7331 passed (37 Lean targets, Chapter 4 checks, report reproducibility and queue parity). The validator's informational count was then corrected to reflect the subsequent section 56 tranche.

## Active tranche — Section 56

Section 56(1) and paragraphs (a)–(d) are now classified MODELLED. Added separate positive witnesses for oath/affirmation evidence and document production; lawful compulsion; all submission types; and a universal open-domain compliant instance. Added a countermodel showing that a lawful basis does not suffice absent the required connection to a paragraph (a) summons or paragraph (b) report. Existing open-domain coverage distinguishes persons from institutions and interested sources.

Expected inventory: 424 MODELLED / 1,196 PARTIAL / 80 UNASSESSED overall; 360 MODELLED / 1,219 PARTIAL numbered; Chapter 4 96 MODELLED / 224 PARTIAL across 320 rows; 1,195 PARTIAL remediation entries. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is running; declaration-reference parity remains to be checked.


The first section 56 workflow exposed a stale expected Chapter 4 classification in the coverage generator (91/229); the actual canonical audit is 96/224. Corrected the generator baseline, and all five section 56 audit rows now resolve every referenced Lean declaration. Rerun exact-head CI.


## Verified section 56 milestone

Workflow 7350 passed: 37 Lean targets, all Chapter 4 audit rows, reproducible coverage report and exact remediation-queue parity. Validated totals then stood at 424 MODELLED / 1,196 PARTIAL / 80 UNASSESSED overall; Chapter 4 96 MODELLED / 224 PARTIAL; 1,195 PARTIAL queue entries.

## Active tranche — Section 57

Section 57(1) and (2), including the eight parent/child audit records, are now MODELLED. Positive witnesses cover internal control, business rules with all four due-regard factors, the six committee attributes and a compliant universal party-governance instance. The open-domain guarantees and existing omission countermodels cover minority participation, proportionate financial/administrative assistance and recognition of the largest opposition leader.

Expected totals: 432 MODELLED / 1,188 PARTIAL / 80 UNASSESSED overall; 368 MODELLED / 1,211 PARTIAL numbered; Chapter 4 104 MODELLED / 216 PARTIAL across 320 audit rows; 1,187 PARTIAL queue entries. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI pending. Next target: section 58.


## Verified repository reconciliation and active tranche — Sections 58–59

The previous handoff was stale. Section 58 is already complete at source-bounded scope: all seven numbered audit records are MODELLED. Its model covers the three beneficiary classes, qualified speech freedom, primary and derivative immunity, the three immunity categories, additional privileges by national legislation, and member remuneration as a direct charge.

Section 59 is now MODELLED across all six numbered records. Section 59(1)(a) has an open-domain universal duty and positive witness across Assembly and committee processes. Section 59(1)(b) keeps open business/public sittings mandatory and separately models public/media access regulation, searches of any person, and (where appropriate) refusal of entry or removal, with each measure subject to reasonableness. Section 59(2) prohibits unjustified exclusion of the public/media from committee sittings; both justified exclusion and non-exclusion have positive witnesses, alongside an unjustified-exclusion countermodel.

Expected totals: 445 MODELLED / 1,175 PARTIAL / 80 UNASSESSED overall; 405 MODELLED / 1,174 PARTIAL numbered; Chapter 4 audit 117 MODELLED / 206 PARTIAL across 323 rows; 1,174 PARTIAL remediation entries. Exact-head workflow 7374 is running. All remain HISTORICAL_SOURCE_ONLY.

Next target: section 60. Model it from its own text, comparing but not assuming equivalence with section 56's Assembly evidence powers. Preserve the separate institutional subject, compulsion basis and procedural limits.


## Active tranche — Section 60

Section 60 is now modelled across all seven numbered records. The NCOP composition is a total assignment from the closed nine-province type to exactly one ten-member delegation per province. Each delegation has four special and six permanent delegates; the four special places are one Premier/designated-member place plus three other special delegates. Permanent appointments retain the section 61(2) dependency. Premier availability/unavailability is exhaustive: the Premier fills the special place and heads the delegation when available; when unavailable, a Premier-designated provincial-legislature member fills the special place and a Premier-designated member of that province's delegation heads it. Positive witnesses cover a complete nine-province composition and the unavailable-Premier branch; duplicate-province assignment remains an explicit countermodel.

Expected totals: 452 MODELLED / 1,168 PARTIAL / 80 UNASSESSED overall; 412 MODELLED / 1,167 PARTIAL numbered; Chapter 4 audit 124 MODELLED / 199 PARTIAL across 323 rows; numbered Chapter 4 audit 124 MODELLED / 196 PARTIAL; 1,167 PARTIAL queue entries. Exact-head workflow 7389 is running. All remain HISTORICAL_SOURCE_ONLY.

Verification notes: the section 59 refactor required updating the theorem projection to the separately represented search/refusal/removal fields. The Chapter 4 validator was then reconciled with the already-completed section 58 rows. The report generator counts numbered audit rows only, so its Chapter 4 split is 124/196; the combined audit including three unnumbered rows is 124/199.

Next target: section 61. Preserve the distinction between party allocation, permanent-delegate appointment and the section 60 composition invariants; do not infer current party shares or office-holder facts.


Section 53 remains pending exact-head CI. Lean proof tactics were corrected, but the Chapter 4 guard reported a missing-declaration failure on the section 53(1)(b) row despite the source audit and Lean declaration inventory agreeing. The guard has been upgraded to emit the exact missing names. Trigger a fresh exact-head run and resolve the reported mismatch before promoting the milestone to verified.


Section 53 now passes its audit guard in the latest exact-head run. The next failure was a source-audit binding defect in section 61(2): paragraph (b) is correctly marked omitted/PARTIAL, but the audit row omitted references to the Lean record proving the pinned source omission. Added the existing record declarations; the clause remains PARTIAL. Rerun CI.


## Current verified work and outstanding verification

Section 53's Lean model and section-specific audit guard pass. The latest workflow completed the full Lean build and Chapter 4 audit (130 MODELLED / 190 PARTIAL across 320 numbered clauses); its only failure was that the checked-in coverage report did not match the generator output. The generator, report and stale Chapter 4 summary print have now been reconciled to 458 MODELLED / 1,162 PARTIAL / 80 UNASSESSED overall and 130/190 for Chapter 4. Section 54's existing unnumbered operative model is now described in the generated coverage narrative.

Section 61(2) remains PARTIAL. Its audit row now references the existing record that paragraph (b) is absent from the pinned source; do not reconstruct it. Next exact-head CI must verify the report and this binding repair. Then continue the Schedule 3 Part A gap in section 52(3), and other Chapter 4 PARTIAL provisions. All classifications remain HISTORICAL_SOURCE_ONLY.


The report generator and report body now agree on aggregate totals. A subsequent exact-head run isolated the last mismatch to two interpretation-footer lines, which still contained the previous 1,211/368 and Chapter 4 269/67 figures. Both were corrected to 1,162/458 and 190/130 respectively. Rerun exact-head CI.


The coverage report now reproduces and Chapter 4 audit passes at 130/190. The next CI gate detected that the section 61(2) remediation-queue declaration trace had not been updated alongside the audit row. Added the same three existing paragraph-(b) omission-record declarations to the queue; status remains PARTIAL. Rerun exact-head CI.


## Verified milestone — exact-head workflow 7419

Workflow [7419](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51829809796) passed the complete Lean build (37 jobs), all source/chapter/amendment/schedule guards, coverage-report reproducibility and exact remediation-queue parity. Current inventory: 458 MODELLED / 1,162 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; Chapter 4 130 MODELLED / 190 PARTIAL across 320 numbered clauses; 1,161 PARTIAL queue entries. Section 53 is verified. Section 61(2) remains PARTIAL and paragraph (b) remains an explicit source gap. All constitutional classifications remain HISTORICAL_SOURCE_ONLY.

Next: strengthen Schedule 3 Part A's contested-election process (presiding officer's winner declaration, majority and iterative elimination/tie-break semantics, termination) and then reconcile Schedule 3 audit status and cross-references in sections 52(3), 86(2), 111(3) and 128(2).


## Active tranche — Schedule 3 Part A contested-election refinement

The model now binds a majority winner to the presiding person's declaration (A.6), proves ordinary elimination strictly decreases the candidate count (A.7), and treats the final two-candidate tie as a separate seven-day further-meeting branch that does not eliminate a candidate (A.8). The Schedule 3 audit and guard now require these declarations/theorems. Do not mark Schedule 3 complete: the iterative state machine, tally preservation across rounds and whole-process termination/result theorem remain outstanding; actual rules and meeting evidence remain external. Run exact-head CI before further promotion.


Schedule 3 Part A contested-election refinement passed exact-head workflow [7430](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51830537849). Full Lean build (37 jobs), Chapter 4 audit, schedule/annexure guards, coverage report and remediation queue all passed. A.6 now binds majority to the presiding person's declaration; A.7 ordinary elimination decreases candidate count exactly once; A.8 models the final-two tie as a separate seven-day further-meeting branch, not ordinary elimination.

Do not promote Schedule 3 to complete. It remains PARTIAL: arbitrary finite candidate-set iteration/termination/result semantics, actual Chief Justice rules and election evidence remain open; Schedule 3 Part B still lacks a global residual-allocation proof.


## Active tranche — Section 52(3)

Section 52(3) now has a positive witness and separate omission countermodels for Schedule 3 Part A's application to the Speaker and Deputy Speaker elections. The numbered clause is MODELLED at source-bounded scope; Schedule 3 remains separately PARTIAL. Audit, coverage, queue, guards and report now expect Chapter 4 131/189 and global 459/1,161/80, with 1,160 PARTIAL queue entries. Rerun exact-head CI.


Section 52(3) exact-head workflow [7443](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51831293257) passed: 37 Lean jobs, all guards, report reproducibility and remediation-queue parity. Current totals: Chapter 4 131 MODELLED / 189 PARTIAL; global 459 MODELLED / 1,161 PARTIAL / 80 UNASSESSED; 1,160 PARTIAL queue entries. Schedule 3 remains PARTIAL and section 61(2) remains PARTIAL due the pinned-source omission of paragraph (b). Continue with the next Chapter 4 gap, preserving source limitations.


## Section 53 audit trace — verified

The section 53 parent audit row now explicitly references its child quorum and presiding-vote countermodels and positive boundary proofs. Exact-head workflow [7452](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51833636456) passed all 37 Lean targets, Chapter 4 audit (320 numbered clauses: 131 MODELLED / 189 PARTIAL), all source/amendment/schedule guards, coverage-report reproducibility and queue parity (1,160 PARTIAL). Global inventory remains 459 MODELLED / 1,161 PARTIAL / 80 UNASSESSED. Continue with the next source-bounded Chapter 4 gap.


## Active tranche — Section 63

All three numbered provisions are now MODELLED at source-bounded scope. Section 63(1) preserves separate permissive Council powers for sitting times, durations and recesses, with positive and negative exercise witnesses and compliant non-exercise. Section 63(2) preserves the President's permissive extraordinary-sitting power for special business, with a positive presidential witness and non-presidential countermodel. Section 63(3) universally requires every off-seat sitting to have at least one listed ground and provision in Council rules/orders, with separate omission countermodels and a positive witness.

Expected totals: Chapter 4 134 MODELLED / 186 PARTIAL across 320 numbered clauses; global 462 MODELLED / 1,158 PARTIAL / 80 UNASSESSED across 1,700 clause/text records. Remediation queue has 1157 entries pending exact-head parity. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI pending.


Section 63's first CI attempt compiled Lean but exposed a stale expected-class set in the Chapter 4 audit guard. Added section 63 to the guard's MODELLED classification set; rerun exact-head CI.


Section 63 audit-reference correction: CI found a name mismatch between the section 63(1) positive witness in Lean and the audit register. The audit now references the actual declaration `section63_1_sitting_schedule_exercise_witness`. No model change; rerun exact-head CI.


## Active tranche — Section 64(6)–(7)

The Council's removal power is now modelled as discretionary, with compliant non-exercise, an authorised exercise witness and an unauthorised-removal countermodel. The additional-presiding-officer power now has a compliant witness and a countermodel for election without the rules/orders basis; delegate eligibility and assistance of the principal presiding officers remain explicit.

Expected totals: Chapter 4 136 MODELLED / 184 PARTIAL; global 464 MODELLED / 1,156 PARTIAL / 80 UNASSESSED; remediation queue 1155 PARTIAL entries. Section 63 awaits corrected exact-head CI; section 64(6)–(7) awaits exact-head CI. All remain HISTORICAL_SOURCE_ONLY.


The section 63(1) positive-witness name was also stale in the clause-specific guard. Corrected it to `section63_1_sitting_schedule_exercise_witness`; rerun exact-head CI.


The section 64(6)–(7) proof requirements are integrated into the existing clause-specific guards (no duplicate blocks). Section 63(1)'s stale witness name is corrected in its guard. Exact-head CI pending.


## Verified milestone — Sections 63 and 64(6)–(7)

Exact-head workflow [7486](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51835896067) passed all 37 Lean targets, Chapter 4 audit/source guards, all chapter/amendment/schedule guards, coverage-report reproducibility and queue parity. Global totals: 464 MODELLED / 1,156 PARTIAL / 80 UNASSESSED across 1,700 records; Chapter 4 numbered-clause audit: 136 MODELLED / 184 PARTIAL across 320 clauses; the audit file also contains three separately tracked unnumbered spans, all PARTIAL; 1,155 PARTIAL queue entries. Section 63(1)–(3) and 64(6)–(7) are verified at source-bounded scope. The workflow's informational Chapter 4 summary was stale (131/189); corrected to 136/184. All remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 65(1)

The ordinary NCOP decision rule now has an exact five-of-nine positive witness, alongside the four-of-nine countermodel. Each of the nine provinces casts one vote through its delegation head. The model preserves the separate constitutional-exception branch and does not apply the ordinary threshold where another constitutional rule governs.

Expected totals: Chapter 4 137 MODELLED / 183 PARTIAL across 320 numbered clauses; global 465 MODELLED / 1,155 PARTIAL / 80 UNASSESSED; remediation queue 1154. Exact-head CI pending. All remain HISTORICAL_SOURCE_ONLY.


CI follow-up: the five-of-nine witness initially left the finite list's `Nodup` fact and the computed threshold inequality unsolved. Both proof scripts have been strengthened (range nodup simplification and arithmetic normalisation). Section 65(2) now also has a positive universal witness for a uniform Act of Parliament conferral procedure. Exact-head CI remains outstanding.


Section 65(2) is now promoted to MODELLED; the class guard has been corrected to include it. The exact five-of-nine section 65(1) proof uses kernel reduction (`decide`) after CI showed `norm_num` was unavailable. Current inventory: Chapter 4 138 MODELLED / 182 PARTIAL; global 466 MODELLED / 1,154 PARTIAL / 80 UNASSESSED; 1153 PARTIAL queue entries. Latest exact-head CI pending; HISTORICAL_SOURCE_ONLY remains unchanged.


## Active tranche — Section 65(1)(a)–(b)

The ordinary NCOP voting subsection has been decomposed into two separately MODELLED operative subclauses. Paragraph (a) covers nine distinct provincial votes cast through delegation heads; paragraph (b) computes the five-vote threshold with an exact five-of-nine witness and four-of-nine countermodel.

Current inventory: Chapter 4 140 MODELLED / 180 PARTIAL; global 468 MODELLED / 1,152 PARTIAL / 80 UNASSESSED; 1151 PARTIAL remediation entries. Exact-head CI pending. All remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 66(1)

Section 66(1) is now MODELLED: every Cabinet member and Deputy Minister may attend and speak in the Council but may not vote. The formalisation includes a positive witness and independent omission countermodels for attendance and speaking, in addition to the voting countermodel.

Current inventory: Chapter 4 141 MODELLED / 179 PARTIAL; global 469 MODELLED / 1,151 PARTIAL / 80 UNASSESSED; 1150 PARTIAL queue entries. The preceding CI run built Lean and passed the semantic/source checks but found stale Chapter 4 counts in the generated report; those counts have been corrected. Exact-head CI pending. HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 66(2)

Section 66(2) is now MODELLED. The Council's discretionary power to require attendance is bounded to the four listed executive actor classes and to Council or Council-committee meetings. Positive exercise, compliant non-exercise, unnamed-actor and non-meeting witnesses are present.

Current inventory: Chapter 4 142 MODELLED / 178 PARTIAL; global 470 MODELLED / 1,150 PARTIAL / 80 UNASSESSED; 1149 PARTIAL remediation entries. Exact-head CI pending. HISTORICAL_SOURCE_ONLY.


Section 67's unnumbered operative text now has a positive necessity-qualified participation witness and a separate voting countermodel, with the audit row and guard updated. Its PARTIAL classification is intentionally retained because the record is an unnumbered source span; it is excluded from the 320 numbered-clause count.


## Active tranche — Section 68(1)(a)–(b)

The five Council consideration powers now each have an independent omission countermodel and a positive witness. The initiation/preparation model has positive witnesses for both statutory routes and separate countermodels for money-Bill initiation and preparation. Sections 68(1)(a) and (b) are now MODELLED.

Current inventory: Chapter 4 144 MODELLED / 176 PARTIAL; global 472 MODELLED / 1,148 PARTIAL / 80 UNASSESSED; 1147 PARTIAL remediation entries. Section 67's unnumbered participation text has also gained positive and negative witnesses, but remains PARTIAL under the unnumbered-span policy. Exact-head CI pending; HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 69(1)(c)

A positive lawful-compulsion witness now complements the existing universal guard and countermodels. Each compulsion must target a person or institution, enforce a summons/report requirement under section 69(1)(a) or (b), and rest on national legislation or Council rules/orders. The model preserves non-exercise.

Current inventory: Chapter 4 145 MODELLED / 175 PARTIAL across 320 numbered clauses; global 473 MODELLED / 1,147 PARTIAL / 80 UNASSESSED; remediation queue 1146. Exact-head CI pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 69(1)(a)–(d)

Section 69(1) now models the Council/committee's summons, report, compulsion and receipt powers. Interested persons and institutions are distinct target classes; report powers cover persons and institutions; receipt covers all three submission kinds. Compulsion is bounded to an existing paragraph (a)/(b) requirement and a national-legislation or Council-rules/orders basis. Positive witnesses, independent omission countermodels and permissive non-exercise are included.

Current inventory: Chapter 4 149 MODELLED / 171 PARTIAL across 320 numbered clauses; global 477 MODELLED / 1,143 PARTIAL / 80 UNASSESSED; remediation queue 1142. Exact-head CI pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 70(1)(a)

The Council's six permissive internal-control powers are represented separately from actual exercise. The model now has both a compliant non-exercise witness and a positive exercise witness exercising all six powers within authority.

Current inventory: Chapter 4 150 MODELLED / 170 PARTIAL across 320 numbered clauses; global 478 MODELLED / 1,142 PARTIAL / 80 UNASSESSED; remediation queue 1141. Exact-head CI pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 70(1)(b)

The Council's business rule-making power is permissive. If rules are made, five due-regard considerations are mandatory and separately represented. The model now includes an all-five positive witness, a compliant no-rules witness, and independent omission countermodels for representative democracy, participatory democracy, accountability, transparency and public involvement.

Current inventory: Chapter 4 151 MODELLED / 169 PARTIAL across 320 numbered clauses; global 479 MODELLED / 1,141 PARTIAL / 80 UNASSESSED; remediation queue 1140. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 70(2)(a)

The model universally quantifies over Council committees and requires rules on six attributes: establishment, composition, powers, functions, procedures and duration. It now includes a positive six-dimension witness and six independent omission countermodels.

Current inventory: Chapter 4 152 MODELLED / 168 PARTIAL across 320 numbered clauses; global 480 MODELLED / 1,140 PARTIAL / 80 UNASSESSED; remediation queue 1139. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 70(2)(b)

The model universally quantifies over provinces and requires participation in Council proceedings consistent with democracy. It now has a positive witness and separate countermodels for omission of participation and omission of democratic consistency.

Current inventory: Chapter 4 153 MODELLED / 167 PARTIAL across 320 numbered clauses; global 481 MODELLED / 1,139 PARTIAL / 80 UNASSESSED; remediation queue 1138. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 70(2)(c)

The model requires every represented minority party to participate in both Council and committee proceedings whenever a matter is decided under section 75, with democratic consistency required separately in both venues. It includes a positive witness and four independent omission countermodels.

Current inventory: Chapter 4 154 MODELLED / 166 PARTIAL across 320 numbered clauses; global 482 MODELLED / 1,138 PARTIAL / 80 UNASSESSED; remediation queue 1137. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 71(1)(a)

Freedom of speech in the Council and its committees is represented for all six protected-person classes, subject to Council rules and orders. The model has a positive witness covering all six classes and a countermodel showing that omission of the guarantee violates compliance.

Current inventory: Chapter 4 155 MODELLED / 165 PARTIAL; global 483 MODELLED / 1,137 PARTIAL / 80 UNASSESSED; remediation queue 1136. Exact-head CI pending. All classifications remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 71(1)(b)

The three forms of parliamentary material (said, produced and submitted) are separately represented. Each protected person receives the three distinct immunities: civil/criminal proceedings, arrest/imprisonment and damages. A positive witness and three independent omission countermodels guard the scope.

Current inventory: Chapter 4 156 MODELLED / 164 PARTIAL; global 484 MODELLED / 1,136 PARTIAL / 80 UNASSESSED; remediation queue 1135. Exact-head Lean formalisation and deployment workflows passed (runs 7688 and 8016). All classifications remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 71(1)(c)

The causal relation from protected parliamentary material to resulting revelation is explicit. All three immunity heads extend to the revelation: civil/criminal proceedings, arrest/imprisonment and damages. A positive witness and three independent omission countermodels guard each head, alongside the local-government beneficiary countermodel.

Current inventory: Chapter 4 157 MODELLED / 163 PARTIAL; global 485 MODELLED / 1,135 PARTIAL / 80 UNASSESSED; remediation queue 1134. Exact-head CI pending. All classifications remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Sections 71(2) and 71(3)

Section 71(2) now has a positive witness for national-legislation prescription, a valid non-prescription witness and a countermodel rejecting prescription from a non-national source. Section 71(3) retains its universal direct-charge rule and now has a positive qualifying remuneration witness plus a countermodel rejecting a qualifying payment not charged to the National Revenue Fund.

Current inventory: Chapter 4 159 MODELLED / 161 PARTIAL across 320 numbered clauses; global 487 MODELLED / 1,133 PARTIAL / 80 UNASSESSED; remediation queue 1132. The previous section 71(1)(c) exact-head Lean and deployment workflows passed (runs 7691 and 8019); exact-head CI for this increment is pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 72(2)

Section 72(2) now has three explicit states: justified exclusion (positive witness), unjustified exclusion (countermodel), and no exclusion (the conditional justification trigger is inactive). The model does not decide contextual reasonableness or factual justifiability.

Current inventory: Chapter 4 160 MODELLED / 160 PARTIAL across 320 numbered clauses; global 488 MODELLED / 1,132 PARTIAL / 80 UNASSESSED; remediation queue 1131. Section 71(2)/(3) exact-head Lean and deployment workflows passed (run 7713 and deployment 8041); exact-head CI for this increment is pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 72(1)(a)

The universal process model now covers every NCOP and committee process, with a positive witness and a committee-omission countermodel. The Doctors for Life meaningful-opportunity and enabling-measures requirements are separate, with positive and omission witnesses. The BHF information-sufficiency standard remains a distinct subject-matter-specific assessment.

Current inventory: Chapter 4 161 MODELLED / 159 PARTIAL across 320 numbered clauses; global 489 MODELLED / 1,131 PARTIAL / 80 UNASSESSED; remediation queue 1130. Exact-head CI for this increment is pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 72(1)(b)

The NCOP's public-business and sitting duties are now represented with a positive witness and independent countermodels for closed business and non-public sittings. The access powers are separated into four kinds: regulate public/media access, search a person, refuse entry and remove a person. Each exercised measure must be reasonable; refusal and removal additionally require appropriateness. Positive witnesses and independent countermodels guard every type and limit. The access power remains permissive, with a valid non-exercise witness.

The section 72(1)(a) BHF theorem traceability defect was corrected in the clause audit; the existing strict declaration guard now sees the theorem on the correct clause record.

Current inventory: Chapter 4 164 MODELLED / 156 PARTIAL across 320 numbered clauses; global 492 MODELLED / 1,128 PARTIAL / 80 UNASSESSED; remediation queue 1127. Exact-head Lean workflow 7749 (commit `2f480ea`) and deployment workflow 8077 passed. Earlier audit traceability and generated-report synchronisation failures were corrected; the final exact-head run passed. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 73(1)

Section 73(1)'s universal permission for any Bill to be introduced in the National Assembly now has a positive witness and an omission countermodel. The witness does not introduce a Bill: permission is not misrepresented as compulsory introduction. The section 73(2) introducer classes and special finance-Bill restrictions remain separate.

Current inventory: Chapter 4 165 MODELLED / 155 PARTIAL across 320 numbered clauses; global 493 MODELLED / 1,127 PARTIAL / 80 UNASSESSED; remediation queue 1,126. Exact-head CI for this increment pending. The preceding section 72(1)(b) exact-head Lean workflow 7749 and deployment 8077 passed. All statuses remain HISTORICAL_SOURCE_ONLY.


## Active tranche — Section 73(3)–(5)

Section 73(3) has a positive eligible NCOP-route witness and separate countermodels for both excluded categories. Section 73(4) has a positive NCOP-member introduction witness and an unauthorised-introducer countermodel. Section 73(5) has one positive witness discharging both referral duties and independent countermodels for omission of either referral. The audit, coverage register, remediation queue, declaration guards, generator and report have been synchronised.

Current queue: 1,120 PARTIAL entries. Global register: 499 MODELLED / 1,121 PARTIAL / 80 UNASSESSED. Chapter 4 audit: 171 MODELLED / 150 PARTIAL rows; reconcile the distinction between all audit rows and the numbered-clause summary before asserting a final count. Exact-head CI pending. All statuses remain HISTORICAL_SOURCE_ONLY.


## Count correction — exact Chapter 4 denominator

The Chapter 4 validator confirms 320 numbered clauses plus three separately audited unnumbered spans (sections 67, 81 and 82). Following section 73(3)–(5), the correct numbered-clause classification is 171 MODELLED / 149 PARTIAL. The previous generator expectation of 171/150 was one record too high on PARTIAL and has been corrected. Global source-register totals remain 499 MODELLED / 1,121 PARTIAL / 80 UNASSESSED.


## 26 December 2026 — Section 76 completed; Section 77 active continuation

- Section 75 was completed across all 14 clause records. The existing process model now enforces the unamended-Council assent route, Assembly reconsideration after rejection or amendments, consideration of proposed amendments, exclusive pass-again/discontinue outcomes, and assent after Assembly passage. Separate positive witnesses and countermodels cover each route and omission.
- The vote model now has determinate pass/reject outcomes, one-vote-per-delegate enforcement, exact one-third quorum, majority voting and presiding-delegate tie resolution in both directions. A valid 30-of-90 delegate vote from three provinces demonstrates that section 65's five-province threshold is not imported.
- Exact-head verification passed on adafd9875c6f12b85eedf60d881d6fbfd879bbb9: Lean workflow 7857 and deployment workflow 8188 both succeeded.
- Section 75's 14 clause rows, declaration guard, source register, remediation queue, global baseline and generated report are synchronised. Keep HISTORICAL_SOURCE_ONLY status.
- Next: audit and complete section 76 as a full transition system, including both directions of referral, Mediation Committee outcomes, 30-day lapse and two-thirds override, subsequent referrals, and all assent routes. Do not ask the user to prompt another increment.


## Current continuation — Chapter 5, Section 86

Section 85's five executive-function classes are exhaustively enumerated and mapped to their individual normative predicates. The validity equivalence theorem, positive witness, mandatory-function omission countermodels, residual-function source countermodel and optional-residual positive witness all passed. Exact-head workflow 8025 passed all 37 targets and repository guards on the synchronised head, including all 97 Chapter 5 audit records and exact remediation-queue parity. The seven Section 85 rows remain PARTIAL under the explicit Chapter 5 doctrinal-review policy; no promotion was made.

Section 86 is now active. Source comparison identified two missing express conditions in the previous model: the candidate category specified in subsection (1), and the Chief Justice's determination of the time and date for a vacancy election under subsection (3), distinct from the thirty-day maximum. Both predicates have been added; all six existing election witnesses/countermodels were updated; new independent countermodels reject a candidate outside the stated category and a vacancy election whose time/date was not determined by the Chief Justice. Code commit 9ae12f8b5748e3544fa74d00b7d0539d12123b50 exposed a stale Schedule 3 proof projection in workflow 8026; corrected in 4e35e1c6d6c909adad04e7c79a02497e0e6f8100. Exact-head workflow 8052 passed all 37 targets and repository guards after the Section 86 audit field-name correction; the run also validated all 97 Chapter 5 audit rows and exact remediation-queue parity. Section 86's candidate-category, Chief Justice vacancy scheduling, ordinary/vacancy distinction, Schedule 3 procedure, presiding and 30-day requirements are all represented with positive witnesses and countermodels. Section 87 now has positive witnesses for both oath and solemn affirmation; the affirmation witness leaves the oath-only “So help me God” condition false and remains valid at the five-day boundary. Exact-head workflow 8053 passed all 37 targets and guards. Its audit/queue row now includes the affirmation references (audit commit 989c58ce13c76ed3f1ed95548ee829026d710eca; queue commit 33804e509be73aee935a4237cb277a6415b30ec8). Both sections remain PARTIAL under the Chapter 5 doctrinal-review gate. Final exact-head verification of the latest synchronised documentation/audit head remains pending. Next section: 88.

Next: verify workflow 8026, update the three Section 86 audit and remediation rows with the new declarations, then run exact-head CI on the synchronised head. Keep all legal-currency classifications HISTORICAL_SOURCE_ONLY. Section 87 follows section 86.



## Section 86 audit guard correction

Workflow 8046 compiled all 37 Lean targets, then failed the Chapter 5 audit guard because two field references were qualified with the structure name instead of using the actual field identifiers. The audit and queue now use candidateIsWomanOrMan and vacancyElectionTimeAndDateDeterminedByChiefJustice. Model semantics are unchanged. Corrections: audit 2ec7ffe4585a313bb518ce8fb2e17be19dd36478; queue 3cd1ea6ea4252c894cf190742db2cf3a903acd35. Run exact-head CI on the corrected synchronised head before proceeding to section 87.


## Current continuation — Chapter 5, Section 88

Section 86 exact-head verification passed on workflow 8052, including the corrected Chapter 5 audit and remediation queue. Section 87's oath and solemn-affirmation witnesses passed workflow 8053; the oath-only closing clause is not imposed on affirmation. Section 87 audit/queue references are synchronised. Final exact-head verification of the latest documentation/audit head is pending. Next source unit: section 88 — Presidential term of office.


## Current continuation — Chapter 5, Section 88

Section 86's corrected source model and audit passed workflow 8052; Section 87's oath and solemn-affirmation witnesses passed workflow 8053. Section 88 now constrains a counted partial-vacancy period to an actual vacancy-filling election and includes a countermodel rejecting a counted interval without such an election. Workflow 8061 passed all 37 targets and guards after the stale proof projection was corrected in c051f17750359547fd7099ae42c83a237531f834. Both Section 88 audit/queue rows now include the new theorem and countermodel (audit 98b3f02de821b98a23bd87bdfa91b58edb79c3c9; queue d9d16e282b3f22b23f1c574dbf40617ca579136d). Section 88 remains PARTIAL under the Chapter 5 doctrinal-review gate. Final exact-head verification of the synchronised documentation/audit head is pending. Next source unit: section 89.


## Current continuation — Chapter 5, Section 90

Section 89 is verified on exact head by workflow 8082; Section 90 is the active source unit. The Section 90 audit identified a terminology gap in subsection (4): the previous field `previouslySwornInSameInterElectionPeriod` could be read as excluding solemn affirmation, although the constitutional text expressly says “sworn or affirmed”. It has been renamed `previouslySwornOrAffirmedInSameInterElectionPeriod` throughout the model and audit traces.

Added positive witnesses for each of the four ordered succession sources (Deputy President, President-designated Minister, Cabinet-designated Minister, and provisional Speaker), a no-trigger countermodel, a valid Schedule 2 solemn-affirmation witness with the oath-only closing clause false, and a same-period prior-affirmation witness for the subsection (4) dispensation. Lean workflow 8087 passed all 37 targets and repository guards on code commit `7f385725fa4f32fca4a0aea19929f4641139cc4b`. The eight Section 90 audit rows and eight remediation entries are synchronised (audit `c1e2aa3ca6c75db9188febb9d777bf6151b1b195`; queue `c9956b968bc75d5f028d2dfd23d86257f7c6791b`).

Workflow 8093 built all Lean targets and passed the source, Chapter 5 audit, coverage, amendment-manifest, unnumbered-source and schedule checks, then failed only at remediation-queue parity because the Section 90 queue updater had written declaration references into the summary/line-end columns. The eight queue rows have been repaired from their matching audit rows in commit `01766deae69775cc89fd4d18be4f3e60d5fc673a`; their line ranges, summaries, declaration references and evidence gaps are now correctly separated. Run exact-head CI on this corrected queue and documentation head. Section 90 remains PARTIAL under the Chapter 5 doctrinal-review gate; keep HISTORICAL_SOURCE_ONLY. If the exact-head run passes, advance to section 91 — Cabinet.


## Current continuation — Section 90 exact-head parity repair (26 December 2026)

Workflow 8099 on `e021ddf9b8693f0c7bf91891d862c00eabcbab72` built all 37 Lean targets and passed all checks through coverage/report reproducibility. It failed only because the evidence-gap text for Section 90 clause 90(1) differed between `CHAPTER5_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`. The queue field has been replaced with the exact matching audit text in commit `b34defa8b90908cd5c1ac212ea33c01df89efaab`. No model semantics or status classifications changed. Obtain exact-head CI on this correction; if it passes, close Section 90's formalisation tranche and begin Section 91. Section 91 source audit must cover Cabinet composition; appointment, assignment and dismissal; Deputy President selection from Assembly membership; unrestricted number of Assembly Ministers; maximum two outside-Assembly Ministers; leader of government business appointment; and Deputy President assistance. Do not invent a numerical cap on Ministers selected from the Assembly. Keep HISTORICAL_SOURCE_ONLY and PARTIAL until the declared gates are met.


## 26 December 2026 — Section 90 remediation trace: column-level correction

- Exact-head workflow 8105 built all 37 Lean targets and passed source, coverage, amendment, schedule, unnumbered-source, chapter-audit and report-reproducibility checks. It still failed the remediation parity guard for Section 90(1)(1), because the queue's evidence-gap field (queue column 10) did not equal the corresponding audit evidence-gap field (audit column 9).
- The earlier correction had targeted the wrong queue field; the mismatch was therefore not resolved. Corrected the precise queue field by copying the Section 90(1)(1) audit evidence-gap value verbatim, preserving the queue summary, declaration references, legal-currency status, task, evidence and OPEN status. Commit `355233e2b37a8e55ddc84abf36d534473ab2705f`.
- This is a trace-data correction only; no Lean semantics or audit classifications changed. The next push-triggered exact-head workflow must pass before Section 90 can be closed or Section 91 model code is committed.
- Section 91 source audit is prepared from `en/05.md`: Cabinet membership; presidential appointment, allocation of powers/functions and dismissal; Deputy President selection restricted to Assembly members; any number of Ministers from Assembly; maximum two Ministers from outside Assembly; appointment of a Cabinet member as leader of government business in the Assembly; and the Deputy President's duty to assist the President. These are separate constraints, not a single undifferentiated Cabinet predicate.


## 26 December 2026 — Section 91 baseline re-audit

- Re-read the complete authoritative repository source at `en/05.md` and the existing Chapter 5 implementation. The earlier handoff's statement that Section 91 had no Lean model was inaccurate: `CabinetComposition` and Section 91 theorem/witness declarations already exist in `Executive.lean`.
- Existing coverage includes Cabinet membership, Deputy President appointment, Assembly eligibility for the Deputy President, an unbounded natural-number count for Ministers selected from the Assembly, the maximum of two Ministers from outside the Assembly, leader-of-government-business appointment, presidential dismissal authority and the Deputy President's assistance duty. It also includes count reconciliation, a valid witness, a zero-Minister witness, and invalid countermodels for an unreconciled count and three outside-Assembly Ministers.
- The model still needs a targeted semantic audit: make the presidential actor explicit for appointment/selection/dismissal; distinguish assignment of powers/functions from mere appointment; ensure the Deputy President's Assembly eligibility is not accidentally imposed on Ministers; prove the “any number” rule without an artificial cap; and add explicit boundary witnesses for two versus three outside-Assembly Ministers. The source text also distinguishes the Cabinet's composition from the President's appointment and allocation powers.
- The Section 90 trace correction is committed; exact-head workflow 8111 is queued on the synchronised documentation head. No Section 91 code changes are being made until that guard passes.


## 26 December 2026 — Section 90 full parity repair

- Exact-head workflow 8113 confirmed that the prior one-row correction was insufficient: six further Section 90 evidence-gap fields (subclauses 1.2, 1.3, 1.4, 2, 3 and 4) still differed between `CHAPTER5_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`.
- Corrected all six in one deterministic pass by matching each Section 90 queue row to its audit row and copying the audit's evidence-gap field verbatim. No legal status, Lean declaration, queue task, source range or classification was changed. Commit `6a1b0b0ac827dbebbeb0f1d251e5ca50ddb4a211`.
- The same workflow built all 37 Lean targets and passed all other source, coverage, amendment, schedule and report checks; remediation parity was the sole reported failure. The next exact-head run is the gate for this repair.
- This does not complete the constitutional formalisation. CI itself reports 623 MODELLED, 997 PARTIAL and 80 UNASSESSED clause/text records, with six source-heading defects, and explicitly classifies these as source-bounded formalisation counts rather than legal-currency findings. Chapter 5 currently has 97 PARTIAL clause records; Sections 91 onward therefore remain a substantive workstream, not a documentation-only exercise.

## Current continuation — Section 92 onward (26 December 2026)

Section 90's remediation-parity repair is verified: workflow 8118 passed all 37 targets and guards. Section 91 now has a strengthened operative Section91Cabinet model in lean/SouthAfricaConstitution/Executive.lean; the legacy CabinetComposition declaration remains for compatibility.

The Section 91 model distinguishes Cabinet membership; presidential appointment; assignment of powers/functions; dismissal; Deputy President eligibility; Assembly and outside-Assembly Minister counts; leader-of-government-business membership; and the Deputy President's assistance duty. It reconciles the total Minister count, proves an arbitrary natural-number Assembly-selected count, accepts exactly two outside-Assembly Ministers, and rejects three. Workflow 8122 passed all 37 targets and guards on code commit b42354793699de7997097e8118b8496b19330959.

The eight Section 91 clause-audit rows and eight remediation rows have been updated to cite the new model and accurately state remaining evidence/doctrinal gaps (audit 9833e5930087abfdb37f2eb3e398eee8471d8d88; queue 4882d77c86efd768c5ee66f22205ece7ccd21059). Obtain exact-head CI after the audit, queue and documentation commits before treating this tranche's repository checks as closed. Do not promote Section 91 from PARTIAL / HISTORICAL_SOURCE_ONLY solely because Lean proofs compile.

Next work is Section 92, then Sections 93–102, continuing through the remaining chapters, schedules, amendment/commencement reconciliation, unassessed records and doctrinal review. Overall formalisation remains incomplete; latest verified corpus counts are 623 MODELLED, 997 PARTIAL and 80 UNASSESSED records, with six explicit source-heading defects.

## Current continuation — Section 100 record synchronisation, then Chapter 5 close-out

Section 100's existing model covers the intervention trigger, source of the executive obligation, directive contents, necessity, four permitted grounds, 14-day NCOP notice, 180-day approval/disapproval rules and regular review. Two omitted permissive competences have now been modelled separately: the NCOP's power to recommend under s 100(2)(c), and national legislation's power to regulate the process under s 100(3). The models preserve the distinction between permission and duty, with witnesses and countermodels.

Workflow 8129 passed all 37 Lean targets and guards on code commit 906804097b26c7437f4cb09fcf55c8bf28e8cd99. The 12 Section 100 audit rows and 12 remediation rows now reference the new declarations (audit 1e5f3026ced98731a89c05c19540d21f00f9a235; queue b521c6acb440645ce5f946d56d6ffbf4cfdc3aba). Exact-head CI after the audit/queue/documentation commits is required. Section 100 remains PARTIAL / HISTORICAL_SOURCE_ONLY for factual, doctrinal and current-law reasons.

Next: continue the Chapter 5 provision-by-provision review (Sections 92–102), prioritising genuine semantic omissions over adding redundant theorems. Then continue the remaining chapters, schedules, amendment/commencement reconciliation, unassessed provisions and binding-authority review. Overall constitutional formalisation is not complete.

## Current continuation — Section 94 onward (26 December 2026)

Section 93 now explicitly models the President's power to appoint Deputy Ministers and the constitutional purpose that appointed Deputy Ministers assist Cabinet members. The assistance condition applies only where appointments exist; the model does not invent a duty to appoint a positive number. It reconciles the total, permits every natural-number Assembly-selected count, accepts two outside-Assembly appointees and rejects three. Workflow 8137 passed all 37 targets and guards on code commit ff76d69a2115884ad105f525c0dce5d0464d7255.

The four Section 93 audit rows and four remediation rows cite the expanded model (audit 812aaead60c917671713ed4c0b775a4e51115dc1; queue 2e674f00c845e79c1c174f0fc9cdae49dfda97a1). Exact-head CI after record/documentation updates remains required. Section 93 remains PARTIAL / HISTORICAL_SOURCE_ONLY for factual, doctrinal and current-law reasons.

Section 92 was re-audited: its existing model already separately captures assigned-function responsibility, collective and individual accountability, constitutional conduct, and full/regular reports concerning matters under control, with positive and negative witnesses. No redundant code was added. Continue Sections 94–102, then the remaining chapters, schedules, amendment/commencement reconciliation, unassessed provisions and binding-authority review. Overall constitutional formalisation remains incomplete.

## Current continuation — Section 100 source/model trace, then Sections 94–102

Section 100(1) now explicitly requires intervention steps to be appropriate and directed to ensuring fulfilment of the failed executive obligation. The new condition is proved and has a countermodel: a provincial failure and a valid legal source do not, by themselves, validate inappropriate intervention steps. The existing intervention trigger, directive, necessity, listed grounds, NCOP notice and 180-day termination logic remain intact. The permissive recommendation and legislative-regulation powers are modelled separately.

Workflow 8144 passed all 37 Lean targets and repository guards on code commit 1862580b4e99d997030ae80e55241693cd94e58f. All 12 Section 100 audit and remediation rows were updated (audit f63ef89d68342f4665b98c07da755ca8ce451303; queue 07ac5ba6188954f87ded3a8126dafb8f9728a50e). Exact-head CI after audit/queue/documentation synchronisation is required.

Section 92 was re-audited and its existing detailed model retained without redundant additions. Section 93 has an expanded appointment/assistance model, arbitrary Assembly-selected counts and two/three boundary proofs. Continue Sections 94–102, then the remaining chapters, schedules, amendment/commencement reconciliation, unassessed provisions and binding-authority review. Overall constitutional formalisation remains incomplete.

## Current continuation — Chapter 6, Section 104 onward

Section 103(3)(b) has been strengthened after finding and closing a genuine loophole. Any transfer now requires an area-redetermining constitutional amendment, the envisaged consequence-measures Act, enactment and implementation of that Act, a transfer under its terms, and the amendment's effective date. Advance enactment and implementation remain permitted before the amendment takes effect, but no transfer can precede the amendment. Added a valid advance-Act witness and invalid countermodels for premature and out-of-Act transfers.

Workflow 8154 passed all 37 targets and guards on code commit c91048b8042368cd85e1c531d566f9eeb496c27e. The 14 Section 103 audit rows and 14 remediation rows were synchronised (audit 92496339ab329d8038cd78a42e619bd275169fff; queue bbd3b1d765c9a7838f22168857a64cb905476a34). Obtain exact-head CI after record/documentation updates.

Next review Section 104's provincial legislative competence and then proceed sequentially through Chapter 6. Overall constitutional formalisation remains incomplete; factual, doctrinal, source-currency and amendment/commencement gates remain distinct from Lean proof completion.

## Current continuation — Chapter 6, Sections 103–106

Section 103(3)(b)'s transfer gate has been corrected: any transfer requires a redetermining amendment, the envisaged consequence-measures Act, its enactment and implementation, transfer under its terms, and the amendment's effective date. Advance enactment/implementation remains permitted. Code workflow 8154 passed all 37 targets and guards on c91048b8042368cd85e1c531d566f9eeb496c27e; 14 audit and 14 queue rows were synchronised (audit 92496339ab329d8038cd78a42e619bd275169fff; queue bbd3b1d765c9a7838f22168857a64cb905476a34). Exact-head CI after those records/docs passed in workflow 8160.

Section 106(3)'s membership-loss predicate is now biconditional, not merely one-way: membership loss occurs exactly on one of the three listed grounds. Added the converse theorem and an invalid countermodel for unlisted termination. The 14 audit and 14 queue rows were updated (audit 0f59c191a4a38a721c609953f0fb1f0e3184d8e4; queue 035176a3da7eb41575d5995efd3d8fd88285348a). Code commit d45de1dd23adbb0bcd26a9364b38ae36b2afe11c exposed reversed Iff proof directions in workflow 8161; corrected in 35b989cec8d3bc54ee9aefc5c20b445899110729. Workflow 8168 is queued for the corrected code, and exact-head CI after record/documentation changes remains required.

Section 107 is now bound to the shared Schedule 2 oath-event model: functions may begin only after a completed event, with the correct legislative-member office category and a valid office-specific commitment/authority record. Code b92390167630087fec63bb47b046494bbb97ec4f; audit 8702862583f5bf0f1304417cc820409a26bf0eae; queue 74173c9a0e3f089ce497cebcde15eb3b3d9b58a2. Exact-head CI after documentation synchronisation remains pending.

Section 108 is already represented by ProvincialLegislatureElectionCycle, with four clause-level audit and queue rows covering the five-year term, Premier election call and 90-day limit, the two separate presidential repeat-election triggers/deadlines, and caretaker competence through the day before polling. Do not redo it. The next canonical target is section 109, followed by each subsequent Chapter 6 provision. Reconcile each against the exact source, test numerical and conditional boundaries, synchronise audit and queue, and verify exact-head CI before treating the increment as closed.

Section 109 is now bidirectional: the Premier route requires a resolution, strict majority of the full membership and three elapsed years; the Acting Premier route requires a Premier vacancy, expiry of 30 days and failure to elect a successor within that period. Exact-half, day-29 and day-30 witnesses are included. Code 58805118afaa01d3e5ae70c7ca4d5a485547ce84; audit f762210c430cec306d4882b93d8e659049dde81b; queue 151d80cab4b35e61511079a1828c1347434493c3. Exact-head CI after documentation synchronisation remains pending.

Sections 110–111 have been reviewed as a sitting/election/office-holder lifecycle while retaining separate clause records. Section 110 represents the 14-day first-sitting deadline, the Premier's permissive extraordinary-sitting power, and the legislature's ordinary sitting-place power. Section 111 represents Speaker/Deputy Speaker elections, presiding authorities, Schedule 3 Part A, and additional presiding officers. Its removal quorum has been strengthened to a positive full membership, attendance bounded by that membership, and strictly more than half present; an exact-half countermodel is included. Code 1de0694acc7f7f8010a68d1aba8d4b5ec370c98e; audit b722d5901c8d5c1b4e132e7801fc6cf60250aae0; queue ab5be59fe4d3964317f0d3956b93c8db4907c79a. Exact-head CI after documentation synchronisation remains pending.

Section 112 has now been strengthened: positive full membership, attendance bounded by membership, votes cast bounded by attendance, and an explicit theorem rejecting an exact-half Bill/amendment quorum. The constitutional-exception gate, majority-of-votes-cast rule, tie-breaking vote and permissive two-thirds deliberative-vote route remain distinct. Code 5ad65e130de6d33914d093a947408d729c3579b0, theorem-order correction 2cd64fb7d09ee6a4a7f46179a2b7200b391cd1a7; audit 2519d5fccd9074664c11ac5bf73e270745644316; queue 20d608cff9e5d65891efd304ab4eadf6419cccf5. Exact-head CI after documentation synchronisation remains pending.

Section 113 has now been refined: permanent delegates' attendance and speaking rights are separate for the provincial legislature and its committees; voting is prohibited in both; and the legislature's power to require attendance is separated by forum. Code 17b1e1e087c0187f8ba59fde434788df68f3608c; audit 930bbf4f614aff42e81a74e948575fa01d2b2f45; queue 362532f0bd4fef41712133a841e2ee1761ce8200. Exact-head CI after documentation synchronisation remains pending.

Sections 114–115 have now been refined. Section 114 retains separate legislative powers and mandatory accountability/oversight duties. Section 115 distinguishes summons for evidence from summons for documents, reporting requirements, actual compulsion conditioned on provincial legislation/rules authority and paragraph (a)/(b) scope, and separate receipt of petitions, representations and submissions. Initial code commit 7c37114f3f10f5c3ec8d4eaaef67762dd7c624a4 exposed two incorrect tuple projections in the conditional compulsion proofs; corrected in d9df6d4a43ad5dcaf1dbd58a971313a42eca9916. Audit 11ffe2276b7a6aa51b1a727387a597cc4410c840; queue 03a346da3e727bcd520c166637c1e1a1207a5189. Exact-head CI after the proof correction and documentation synchronisation remains pending.

Section 116 has now been refined: internal arrangements/rules are explicitly subject to and required to conform to the Constitution; the five due-regard considerations are separately represented; committee structure, minority-party participation, proportional party support and opposition-leader recognition remain distinct. Code be05b98c77d44105d8cd21b7ab53e8181f479b8a; audit f5febe50c2670300c2a518cd4c6c5a4d93b5cdd3; queue 7cd7d8c0507d8aa705e3570f78574c8a5e5e7c9d. Exact-head CI after documentation synchronisation remains pending.

Section 117 now separates immunity for things said in, produced before, and submitted to the legislature or its committees, while retaining the derivative-disclosure extension and four distinct liability protections. It also preserves rules-qualified speech, additional national-law privileges and the direct remuneration charge. Code 311a267f2ed871d0aff5410dab4787085a81931a; audit 440271e60f6e0ef033b9c1ea458a1c6f69baf2ab; queue 8b85d1e133d9af704b8033e01da92cd1bf902dc7. Exact-head CI after documentation synchronisation remains pending.

Section 118 has now been refined: the open-sittings rule covers legislature and committee sittings, including the media, subject to reasonable access/security measures and a qualified committee-exclusion exception. The enacted public-involvement duty is separated from the Doctors for Life meaningful-opportunity/enabling-measures overlay. Code c9f96379dcd718740884021556a4bd3cae8dba3d and 1bddb788b2ed399a1aaafd931d372020f1c6b6ed; second scope/exclusion refinement 24c492152ad2940a9568ba873eabb0284b1b70ed; audit 3f246b0bc7e238a35e85195e8c69a7f661dded22; queue ec35f49ac0e78d2961b024a4f5c1f3472535e3fb. Exact-head CI after documentation synchronisation remains pending.

Sections 119–120 have now been refined: Section 119's money-Bill finance-MEC restriction is conditional and has positive/negative boundary cases; Section 120 represents ancillary matter as a list constrained to the closed four-category catalogue, expressly excludes unlisted matter and retains the required provincial-Act amendment procedure. Initial code commit a44238c8e48bb702debe1db758b8d82b8d10b132 exposed an incorrect List.Subset proof application; corrected in 83ef3d5c420a6cb02706acbf7a79ec8666a7be5d. Audit 03d426e02761d09226d2db03483f3288eb7e959e; queue af102ecb7f2433899fd82551e9efd37259735493. Exact-head CI after the correction and documentation synchronisation remains pending.

Sections 121–122 have now been refined. Section 121 has explicit mandatory and permissive decision projections for reservations, reconsideration, accommodation and Constitutional Court referral. Section 122 models the invalidity/unconstitutionality application, whole/part scope, member applicants, 20% threshold, 30-day deadline and separate discretionary suspension/costs powers, with boundary witnesses. Code 75f4d35b137f1cf9cb21fd5228a7917819b074c7; audit 0a5822ebaf8f80604a2871f2ff97d29cd64f180f; queue 4991f7882b9ba01f339cb9a76088e0832a82e7d0. Exact-head CI after documentation synchronisation remains pending.

Sections 123–124 have now been refined: a passed Bill becomes a provincial Act on Premier assent/signature; prompt publication and the publication-default/Act-specified commencement alternatives are explicit; the signed copy remains conclusive evidence and must be entrusted to the Constitutional Court after publication. Code f901405c78569b308109ee87f72e814788f2ce2a; audit c08f1f18c74306b5a9328e79e505be356f89aeb3; queue c0b3ab29c95e03fd8aadc87d000a6e4a7b0a4391. Exact-head CI after documentation synchronisation remains pending.

Section 125 has now been refined: the Schedule 4/5 implementation route requires the correct functional area, excludes cases where the Constitution or an Act provides otherwise, and requires effective provincial administrative capacity. The seven subsection (2)(a)–(g) function classes are proved to form a closed catalogue. A capacity-positive witness and an invalid exception-present case supplement the existing no-capacity, 30-day and NCOP-referral boundaries. The separate out-of-schedule national-legislation assignment-by-Act route remains distinct. Code 7c72793f8a9b6929f7340ad03839693e08fc0893 and 91f048691bfce970e696b525de1d68ab83bcaac2; audit 07afbc80b31273ac81a71400ab4ea65cf1a31ff6; queue 5cf0b80505b138e1b5dc30c198126c81873fb1d6. Exact-head CI after documentation synchronisation remains pending.

Section 126's municipal assignment chain now includes negative cases for missing enabling Act and inconsistency with that Act, alongside actor, recipient, agreement and Premier-proclamation failures. Code 67e8d2aa53decf58c3667097cd12d533086f76b0; audit 27c4d215a80d4624df890220048ff654266bbd73; queue bf949d9c69f4ec4aed76a8b84385dfee465f817f. Exact-head CI after documentation synchronisation remains pending.

Sections 127–130 have been rechecked against their source: the six Premier function classes and source requirement; provincial legislature election, designated judge and Schedule 3 Part A procedure; vacancy-election timing; five-day assumption and Schedule 2 oath; term boundaries, two-term limit, vacancy-period exclusion, removal threshold/grounds and consequences. Section 131 exposed a genuine succession-order gap: each designated office-bearer must be an eligible and available Executive Council member, and fallback tiers cannot bypass an available earlier designee. The model now enforces this and supplies positive/negative witnesses. Code commits 99c4e17d705d2d68624b32d7ddf69bb93ffb3929 and b42d05b5d1dc07d1b56047e61184a0e4aabdc0c3; audit 080882464a3cdc5ffd448f4ff7c7c5924054cf00; queue 2e7186686f476b7886a6a3951614b0b935df31d0. Exact-head CI after documentation synchronisation remains pending.

Sections 132–136 have now been reviewed and strengthened. The Executive Council roster is bounded at five to ten MECs; each member must be a provincial legislator appointed by the Premier, have Premier-assigned functions and be individually accountable, while the Council remains collectively accountable. The Council continues after a provincial election until the next Premier assumes office; a provincial constitution's compliance duty remains conditional on its enactment. Section 135 now binds each commenced MEC to a valid Schedule 2 event for the correct executive office and administering authority. Section 136 ethics-code compliance and prohibitions are now enforced per MEC as well as at Council level. Negative witnesses reject an unassigned MEC, invalid oath authority and an individual paid-work breach. Code commits 8b4b0d9079305f5c09055822a27052bccba8e9e5, ab943f3b71ad8f581adc0285e97a9bca865efee7, 6d3c781d0bd2fe7f7bf235488d8025ec0d079de0 and 5d3e8d5789ead562d1b9151c09b048af105d53f7; audit 90f2445b9b04979b6f238533b223d8b361f4870d; queue fb82dbce510d797ea143392c9a4157e533cdfad0. Exact-head CI after documentation synchronisation remains pending.

Sections 137–138 now require both transfer/assignment actors to be members of the Executive Council; proclamation transfer and temporary assignment remain separate mechanisms. Section 139 now distinguishes five responsibility-assumption purposes, limits assumed responsibility to the extent necessary, separates all three notice recipients and their deadlines, models dissolution set-aside, allows budget intervention without automatic dissolution, and represents recovery-plan, national-substitution and permissive national-regulation routes. Sections 140–145 have been rechecked for Premier decisions, no-confidence votes, provincial constitution adoption/content/competence, dual Constitutional Court certification, assent, publication, commencement and custody. The Chapter 6 audit now has 288 clause rows with every Lean declaration resolving and all 288 audit declarations matching the remediation queue. Latest exact-head Lean workflow for 425630333655b1ee7c006f6209bd2457bd0eff8c was pending at the last check; do not treat the chapter as verified until exact-head CI passes.

Sections 146–150 have now been reviewed. Section 146's dual models distinguish substantive national-precedence grounds, provincial precedence only when neither subsection (2) nor (3) applies, the NCOP approval gate for national delegated legislation, and the no-precedence state when approval/deemed approval is absent. The prior overconstraint applying subsection (6) to provincial precedence was removed. Sections 147–150 separately model provincial-constitution conflicts, Schedule 4/5 and section 44(2) priority, unresolved judicial conflicts, inoperability without invalidation, and conflict-avoiding interpretation. The Chapter 6 register remains 288/288 declaration-resolvable and 288/288 audit/queue aligned. The Lean build reached all 37 targets; the workflow then failed only on a historic amendment-baseline theorem-name marker. That name is restored as an alias to the corrected conditional dissolution rule (commit edf4aae8a0ea141b232b3bb5ac23f243fe52d0cd). Exact-head CI after the alias and documentation updates remains pending.

Sections 151–164 have since been reviewed at bounded source scope. The latest Section 155–156/160 increment keeps municipal establishment responsibilities distinct, conditions assignments on all three constitutional predicates and both spheres' agreement, and separates quorum, ordinary voting and by-law thresholds. Section 161 is the unnumbered U062 source span; its constitutional permission remains permissive and subject to the national framework, while the statutory minimum and interim default under Municipal Structures Act 117 of 1998 s 28 are modelled separately. Code commit 28f55e1291b2bf1a8cbd02c28220d5fd26efc8bb passed exact-head Lean workflow 51971957684; the U062 register and documentation updates require exact-head verification.

Section 165 has now been decomposed clause by clause: the non-interference actor classes; both means and all five ends of the State assistance/protection duty; the two recipient classes for binding orders; and the Chief Justice's headship, establishment/monitoring responsibilities and all-courts scope are separately represented. An accessibility-omission countermodel guards the positive duty. Code 32d03530963b6b6bfd0177b81eb1965a9c231d5a; audit cb82ae034c808265f1670ede3a5c8c9701932b7a; queue 03b0fde9f1bfcbd96c382845bbc5d7333fc12530. Exact-head Lean verification after the audit/queue and documentation changes remains pending.

Section 166 has now been refined: the five source-enumerated court categories remain distinct, while paragraph (c)'s statutory high-court-of-appeal route requires an Act of Parliament and qualifying appellate jurisdiction; paragraph (e)'s residual court route requires establishment or recognition under an Act, with similar-status courts included but not imposed as a universal condition. Positive and negative witnesses and all six audit/queue rows are in place (code c7d18242fca93c778aec68713ecdd2a97c75ff3e; audit 256a1db25ea55eb03d50fdae3a3544a533b37849; queue 71534f49325c1394a9e46473f77526b05274a85e). Exact-head CI after the Section 165–166 documentation updates remains pending.

Sections 167–172 have since been refined and exact-head verified. Section 167 separates the four-prior-judges rule under s 174(5), proves the eight-judge boundary, and models jurisdiction, exclusivity, finality, confirmation and direct routes. Section 168 now distinguishes appeals/connected issues from statutory referrals and applies labour/competition exclusions only to the extent determined by Act. Section 169 follows the enacted Seventeenth Amendment wording for Division seats/jurisdiction while preserving and documenting the pinned source transcription discrepancy; Deputy Judges President are permissive, not mandatory. Section 170 covers all courts outside sections 167–169 and the lower-status prohibitions; Section 171 retains both national-law procedure rules; Section 172 now separates invalidity, just-and-equitable remedies, superior-court order authority, referral legislation/actual referral, interim relief/adjournment and sufficient-interest direct appeal/application. Exact-head workflow 51974983801 passed on code/audit/queue head 7c349f89e95696cbe112be0ea0eafbf47bb604ca; subsequent progress/milestone/status/handoff documentation commits need their own CI.

Section 174 has now received a further source-bounded refinement: exact three-extra-name arithmetic for the JSC's Constitutional Court nominee list, plus an explicit presidential-capacity and distinct consultation-route model for Chief Justice/Deputy Chief Justice versus SCA President/Deputy President appointments. Positive and negative witnesses and the subsection (3)/(4)(a) audit/queue links are recorded; all eight Section 174 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact-head verification of the synchronised code/audit/queue and subsequent documentation head is pending. Sections 175–178 have since been reviewed and refined. Section 175 now represents the President's senior acting-judicial appointment as a permissive authority, not a duty, with vacancy/absence and recommendation/concurrence conditions; the section 174(4) eligibility restriction applies only to an acting Deputy Chief Justice. Positive no-exercise and negative no-vacancy witnesses were added. Section 176 includes explicit remuneration non-reduction witnesses. Section 178 now has a designated justice Cabinet member alternate model and a conditional Division-specific alternate model: each Judge President/Premier alternate must be designated by the corresponding officeholder only when that alternate participates. The relevant audit/queue rows were synchronised; all remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact-head CI is pending. Section 179 has since been refined: the NDPP appointment now explicitly requires the President acting as head of the national executive; a separate positive/negative witness pair tests that capacity. The subsection (5)(d) model now demonstrates that review is discretionary and rejects omission of representations from a party the NDPP considers relevant. Audit/queue rows 179(1.1) and 179(5.4) are synchronised. All Section 179 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact-head CI is pending. Section 180 has now been refined so the residual national-legislation permission is equivalent to the subject concerning administration of justice and not being dealt with in the Constitution. A positive witness preserves unused legislative competence; a negative witness rejects its use for a matter already dealt with. The three listed examples remain permissive and non-exhaustive. The Section 180(1) audit/queue row is synchronised. The canonical Chapter 8 sequence (Sections 165–180) has been reviewed, but the clause records remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and doctrinal reconciliation. Exact-head CI is pending. Section 181 has since been strengthened with a universal model applying the common guarantees to each of the six institution types. Existing countermodels separately test effectiveness protection and interference by persons and organs of state; the Section 181(2)–(5) audit/queue rows are synchronised. Section 184's annual-information proof projection and nested validity simplification were also corrected after CI. Exact-head verification is pending. Section 182 has since been refined to include the express requirement that the Public Protector's three primary powers be regulated by national legislation. A negative witness rejects the powers' claimed availability without that regulation, while the existing no-exercise witness preserves the distinction between powers and exercise. Section 182(1), (1.1)–(1.3) audit/queue rows are synchronised. Exact-head CI is pending. Section 183's seven-year non-renewable tenure is already represented. Section 184 has since been refined so the Human Rights Commission's subsection (2) powers must be regulated by national legislation and necessary to perform its functions; separate negative witnesses test each missing condition, while the no-exercise witness remains. The Section 184(2), (2.1)–(2.4) audit/queue rows are synchronised. Exact-head CI is pending. Sections 185–187 have since been strengthened. Section 185 has negative witnesses for missing statutory regulation and functional necessity of its seven powers. Section 186 has positive and negative witnesses for both broad community representation and broad gender reflection without inventing a numerical quota. Section 187 has negative witnesses for missing statutory regulation and functional necessity, while retaining its no-exercise and missing-monitoring witnesses. The affected audit/queue rows are synchronised. Section 182 proof projections shifted by the statutory-regulation field have been repaired. Exact-head CI pending. Next continue with Section 188, the Auditor-General's audit mandate and reporting. Do not promote PARTIAL audit rows merely because declarations exist. The measured canonical inventory remains 623 MODELLED, 997 PARTIAL and 80 UNASSESSED records. Overall constitutional formalisation remains incomplete; schedules/annexures, provision-level amendment replay, current-law and doctrinal dependencies, proof-dependency audit and independent legal review remain open.

## 26 December 2026 — Continuation update: Chapter 9 Sections 184–188

Continue on `master`; no branches or pull requests.

The most recent work has refined the Chapter 9 model and synchronized its trace records:

- Section 184(3): annual Human Rights Commission information requests now require all seven constitutional rights categories, including environment; the model allows additional categories. A counterexample rejects an incomplete request.
- Section 185: the CRL Commission's primary objects and equality/non-discrimination/free-association bases are separately represented. Its seven powers are separately represented, regulated by national legislation and necessary to its objects. Possession does not require exercise in every matter.
- Section 187: the Gender Equality Commission's seven powers are separately represented and constrained by statutory regulation and necessity. Counterexamples test missing monitoring, missing regulation and missing necessity.
- Section 188(2): discretionary Auditor-General audits are expressly subject to legislation and to the constitutional funding/public-purpose gateways. A counterexample rejects an audit lacking the legislative condition.
- Section 178: the amendment-baseline theorem now follows the current exclusive principal/alternate participation invariant.
- The Section 174(3) and Section 186(1)–(2.2) remediation gap records were reconciled with the corresponding clause-audit entries after CI detected trace drift.

The latest code, audit and queue changes are documented in `lean/PROGRESS.md`. CI on commit `f9fcb64a4e06c7c2a467ce7423e81dff7877fc3c` was still running at the time of this update. Earlier builds compiled the Lean project but failed at remediation-queue validation; do not treat deployment success or Lean compilation alone as a green workflow.

### Immediate next action

1. Confirm the complete workflow for the latest documentation head.
2. Review every Section 188 clause against the source and current Lean declarations; then complete the Chapter 9 audit in canonical order through Sections 189–194, checking audit/queue parity.
3. Proceed into Chapter 10 without waiting for another prompt.
4. Re-run the global coverage inventory after a meaningful batch.

### Completion boundary

The global inventory still reports 1,700 canonical clause/text records: 623 MODELLED, 997 PARTIAL and 80 UNASSESSED. The current Chapter 8 and Chapter 9 audit rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. The entire Constitution is not yet formalised. Remaining work includes semantic completion, all source-heading and unnumbered-text reconciliation, schedules and annexures, amendment and commencement concordance, current legislation and binding authority, evidence-dependent application, and independent legal review. Never relabel a clause MODELLED merely because a Lean module compiles.

## Section 190 follow-up — 26 December 2026

A composition gap was found between the Electoral Commission's general duty to declare results within the statutory period and the separate model of that period as one that must be as short as reasonably possible. Added `ElectoralCommissionFunctions.fullCompliance` to join both predicates and link the deadline declaration to the Commission's own result-declaration duty. Added a positive witness and a counterexample for an unreasonably long statutory period. Section 190(1) and (1.3) audit/queue rows are synchronised.

The documentation-head CI passed. The code/audit/queue workflow for Section 190 was running when this entry was written; verify the exact current head before proceeding. Continue with the remaining Section 9 audit in canonical order, then Chapter 10. Do not upgrade any clause's status merely because the Lean build succeeds.

## Section 196 appointment/removal follow-up — 26 December 2026

The Public Service Commission appointment model now conditions the appointment route itself: an actual national appointment requires proportional National Assembly committee recommendation and a strict Assembly majority; an actual provincial nominee appointment requires the corresponding provincial committee recommendation and strict provincial-legislature majority. Both require positive membership denominators and prohibit vote counts above membership. Added witnesses at 201/400 and 41/80, plus counterexamples for an overcount and a missing national committee recommendation.

The commissioner-removal route now likewise bounds votes by the actual relevant legislature membership and rejects zero denominators/overcounting, while preserving the committee-finding → legislature-resolution → presidential-action stages. Section 196(8)–(8.2.2) and (11)–(12.2) audit/queue rows have been synchronized.

Section 190's integrated result-deadline proof was repaired and exact-head CI passed at commit `27797ea13dc7cd88c242689c5f86a660fea2078d`. A subsequent Section 196 CI attempt failed before building because Lean toolchain installation received HTTP 503; the failed job was re-run. Confirm that rerun and the latest exact-head workflow before considering the Section 196 changes verified.

## Section 196 proof-toolchain correction — 26 December 2026

The Section 196 CI rerun reached compilation and found four `norm_num` tactic calls in `PublicAdministration.lean`; that module imports core `Lean`, not Mathlib, so the tactic was unavailable. Replaced the four calls with core `decide` proofs for the concrete witnesses/countermodels. This does not weaken any predicate. Code commit: `0cf3d8d6034b38dc58fef4313d27aa62a92a4d38`. Exact-head CI remains pending.

### Section 196 proof correction

The initial replacement of unavailable `norm_num` accidentally dropped the opening bracket from the tactic invocation, leaving malformed tokens. CI caught this. The four concrete witness proofs are now written as explicit core `simp [definitions, witnesses]` calls. Corrected source commit: `fb42be71427bc01994472592884cdff018c4fdbc`; exact-head verification is pending.

## Chapter 11 Section 206 follow-up — 26 December 2026

Section 206(5)(a)'s provincial police-oversight route is now modelled as the constitutional alternative: a province may investigate the specified complaint or appoint a commission of inquiry. The two actual-use fields are separately tied to the corresponding permission; neither exercise is mandatory. The subsection (5)(b) recommendation duty remains mandatory. Added a witness where the investigation route exists but the commission route does not. Updated Section 206(5)/(5.1) audit and queue entries; repaired the Section 206(6) complaint-proof projection.

The corrected code build passed at commit `867f12fdcf70b470941419ad928cf1cbe4a97009`. Chapter 11's 72 audit rows currently have no remediation-gap parity mismatches. Verify CI for the latest audit/queue and documentation head, then continue sequentially through Chapter 11 Sections 207–210 before proceeding to Chapter 12.

## Chapter 11 Sections 207–210 — 26 December 2026

- Section 207: initial failure to agree on a provincial commissioner appointment now explicitly triggers ministerial mediation; eventual appointment still requires provincial executive concurrence. Added a mediated-appointment witness. Loss-of-confidence proceedings remain permissive rather than compulsory.
- Section 209: standalone intelligence services require presidential establishment under national legislation and presidential appointment of the head. Political responsibility must follow exactly one route: retained by the President or designated to a Cabinet member. Both valid routes and both invalid both/neither cases are represented.
- Section 210: statutory scope now expressly includes defence-force and police-service intelligence divisions and requires legislation to provide for coordination and civilian monitoring. Inspector appointment and the two-thirds Assembly resolution are separate required conditions; vote count is bounded by membership. Positive, below-threshold, no-resolution and overcount witnesses/counterexamples are present.
- Updated the Section 207–210 audit and remediation records (14 rows), including the Section 210 vote-overcount trace. Coverage remains PARTIAL and source status historical-only where currency, implementation, precedent and factual application have not been independently reconciled.
- A stale theorem projection after the Section 207 field rename was corrected at `6332ed5e7a3594f2ac5e95c87a7c1cb3ec9e4869`; the Section 210 overcount counterexample was added at `dcfc76a5d3b101aae71814efe65277060fd6b5f3`. Verify exact-head CI for the newest source/documentation head, then proceed to Chapter 12.

## Chapter 12 Sections 211–212 — 26 December 2026

Section 211(2) now models the conditional permission to function separately from actual operation: the permission is available to an authority observing a system of customary law and remains subject to applicable legislation and customs, including amendments/repeal. It does not force the authority to function. Added witnesses for non-operation, a non-observing authority outside the subsection's condition, and permission without actual operation.

Section 212(2) now explicitly enumerates all four subject-matter categories (institution of traditional leadership, role of traditional leaders, customary law, community customs). Added valid provincial-house and national-council witnesses and counterexamples for a provincial-only council and an establishment with no specified subject matter. Updated four Chapter 12 audit/queue rows. Legal currency remains historical-only pending source and implementing-law reconciliation.

The first build caught a proof projection that did not account for the conjunction in the revised Section 211 premise. Corrected it by applying the implication to `⟨hObserves, hFunctions⟩` at code commit `c4ccc22189c5d28e6753e1a9a4a50118ec30beab`. Exact-head CI pending. Continue with a complete review of Chapter 12 after this build; then proceed to Chapter 13 and the schedules.

### Section 212(1) permissive local-role refinement

Section 212(1) now distinguishes the constitutional permission for national legislation to provide a local traditional-leadership role from the existence of an actual statutory role. The Constitution does not require one; if legislation provides one, it must concern matters affecting local communities. Added a no-role witness and an actual-role witness, and synchronised the clause audit and remediation row. Code commit `83935ea2a20291292cdcd3ce11a6e86d2dba9840`; exact-head CI pending.

## Chapter 13 Finance follow-up — 26 December 2026

Section 215 now explicitly includes revenue-and-expenditure estimates in the budget contents predicate and has a clause-level projection theorem. Section 216's Treasury framework explicitly records the discretionary transfer-stop power for serious/persistent material breach. Section 218 annual reporting is unconditional each year, including where no guarantees were granted. Section 219 recommendation consideration is conditional on legislation being passed or implemented; its scope now explicitly includes traditional leadership council members and constitutional commission members, and FFC member removal is limited to misconduct, incapacity or incompetence. Section 226(4)'s national framework is modelled as optional, with separate requirements if it is enacted.

The corresponding Chapter 13 audit/queue updates cover Sections 215, 216, 218, 219 and 226 (17 clause records). Code through Section 226 passed exact-head CI at `032ade8e69818ac7c2734ec6b181391879242fd8`. The further Section 219 conditionality/scope changes are at `193d455bc6592f9bd725049859a7c0c0176eee38`; verify its workflow and the latest audit/queue/documentation head before marking these refinements verified. Next review should continue through Sections 220–230A and test the existing models for conditional powers, actual-action triggers and omitted clause details.

Section 219 follow-up: the initial build exposed that the new framework-scope theorem had been placed before its type declaration. It has been moved after RemunerationFrameworkScope.valid in code commit `cfd25769e337cdd79b5bac6bf4310be861a22cab`. Exact-head CI is pending; verify before treating the expanded Section 219 model as complete.

## Chapter 11 Section 198 source-to-model correction — 26 December 2026

A review against the actual Section 198(1) text found two under-represented elements in `NationalSecurityPrinciples`: the resolve is expressly that of South Africans both as individuals and as a nation, and it includes seeking a better life. Added explicit propositions for both; `NationalSecurityPrinciples.compliant` and `section198_governing_principles` now require/project them. Updated the four substantive Section 198 subclause audit and remediation entries. Code commit `467a9719e37205a25ac77724d368842183848da8`; audit/queue commits `292eb6a10322b79adcc9f7fc3cd314973bfcca5d` and `928464649d02cd1e0604396e2b39b4ad2b1ecb20`; documentation commit `e3f564b21316e4cf8f9c6ce902ac6cec0cfc6094`. Run exact-head CI for the synchronised head before accepting the proof.

The Section 210 two-thirds Inspector approval model and Section 206 alternative police-investigation routes are already represented. Section 210 remains PARTIAL pending statutory detail and current-source/legal review; do not promote its audit status merely because the arithmetic predicate compiles. Continue Chapter 11 clause-by-clause source review, then verify the chapter-wide source manifest and remediation queue before moving on.

## Chapter 11 Section 199(1) institutional cardinality follow-up — 26 December 2026

Section 199(1)'s three service classes were enumerated, but the conduct predicate only made the single lawful defence force explicit. Added direct obligations for a single police service and for intelligence services to be established in terms of the Constitution. Updated `SecurityServiceConduct.compliant`, `section199_security_service_conduct`, and the Section 199(1) audit/remediation entries. Code commit `64c5d5c1a31fa53cc0e9519cbb9e5bf0e5545942`; audit/queue commits `6945da70f76130a104148051f1a24185a774fbf5` and `d66b8ed5b50ee02e5aea8331325cd2cf657dce94`; progress documentation commit `4b9e04a2471ea165bb1d202d87a56fccc4b36404`. Verify exact-head CI before accepting this predicate change.

Section 199 cardinality refinement: the first pass added boolean propositions for one police service and one defence force. The stronger current model replaces the police boolean with explicit natural-number invariants `defenceForceCount = 1` and `policeServiceCount = 1`, while keeping the separate "only lawful military force" rule and the constitutional establishment condition for intelligence services. Code commit `bc004ce626c38366f73f409975787bc19c9f3b01`; audit/queue commits `595cd461ed17978a1df01a413c1c1ddf4caabd94` and `259b63fcc3f3af60a35423ef688b7209b232e80f`; exact-head verification pending.

## Chapter 9 Sections 189–192 continuation — 26 December 2026

Sections 189, 191 and 192 now have complete source-bounded predicates, direct theorem anchors and boundary witnesses:

- Section 189: fixed, non-renewable Auditor-General tenure bounded inclusively by five and ten years; positive endpoints and countermodels for four years, eleven years and renewable tenure. The canonical clause is unnumbered operative text, so it belongs in `UNNUMBERED_TEXT_REGISTER.tsv`, not the numbered clause audit or remediation queue. Its existing U087 record now includes the endpoint witnesses and countermodels.
- Section 191: Electoral Commission membership is at least three; national legislation must prescribe both membership number and terms. Added a three-member witness and countermodels for two members and omission of either statutory prescription.
- Section 192: broadcasting authority must be established by national legislation, independent, regulate in the public interest, ensure fairness and ensure broad diversity of views representing South African society. Added one positive witness and a separate negative countermodel for each condition. The pinned source heading incorrectly says "193. Broadcasting Authority"; the canonical coverage register records the clause as Section 192 and preserves the heading defect. Do not rewrite the pinned source snapshot to conceal it.

Code commits: Section 189 `6a136c9d571faa9d380b8fd215addc7723247f40`; Sections 191–192 `a78985792c931cbb9ce263cf6f6fb2f947b52cee`. Unnumbered-text register update: `6ca9c07f6c0e3bd304440b2e3c1a030f0b4187a8`. The temporary numbered-audit/queue rows were removed after CI correctly enforced the 84-clause audit count. Progress update `57f81a963bdef7cad53b38045687888cdefcf712`. Exact-head CI pending.

### Next canonical task

Continue Chapter 9 with Section 193 (appointments) and Section 194 (removal), checking every source clause against the existing predicates and witnesses. Do not promote them to MODELLED until their complete operative rules and proof boundaries are represented. Then complete the Chapter 9 source-heading/unnumbered audit and verify audit/queue parity before entering Chapter 10.

### Section 193(1) and (6) conditionality correction

Section 193(1)'s extra statutory qualifications are now conditional: citizenship and fitness/propriety remain baseline requirements, but an additional qualification is required only if national legislation actually prescribes one. Added a no-additional-requirement witness and a countermodel for failure to meet a prescribed requirement. Section 193(6)'s civil-society involvement is now demonstrated as permissive by valid recommendation witnesses both with and without such involvement. Updated the affected Section 193 audit/queue rows. Code commits `9d9370ab82b6879213b97676ca444db30f435e22` and `91edbd1872cf6a0fdb45d2feb8b55a25ab940619`; audit/queue commits `bdf3805f5c9cf28ccba152bded1af03b4b3b8ee8` and `8c0fdc6adc868d1bf8ae47ae8613d62e054cc1fc`; exact-head CI pending.

### Section 194 office-specific vote boundary completion

Added direct witnesses for both constitutional removal thresholds: 267/400 is valid for the Public Protector/Auditor-General two-thirds threshold; 266/400 is rejected. For a Commission member, 201/400 is valid under the majority threshold; 200/400 is rejected. Existing zero-denominator and overcount countermodels remain. Updated Section 194(2), (2.1) and (2.2) audit/queue traces. Code `5bbdf14df48e97a11526f75c3d2186016a9af675`; audit `a2f66a11f1e9d02532d344960011f1743f562159`; queue `12cfb334dbf3dba66445c8a5f60d436e71eec09a`; progress `45a142b1ca96869ec794e8277828d18f5ecfc3d1`. Exact-head CI pending.

The Chapter 9 sequential review has now reached Section 194. Before moving into Chapter 10, verify the full Chapter 9 exact-head workflow and reconcile the 84 numbered audit rows, the unnumbered-text register and the known Section 192 heading defect. Do not upgrade the Chapter 9 clauses from PARTIAL solely because the Lean predicates compile.

## Chapter 10 Section 195(4) and 196(6) conditionality follow-up — 26 December 2026

Section 195(4) now separates the constitutional permission for policy-based appointments (not precluded) from the fact that such appointments may or may not actually be made. If made in the public service, national legislation must regulate them. Added no-appointment and regulated-appointment witnesses plus a countermodel for actual unregulated appointments. The Section 195 projection theorem and audit/queue row were updated.

Section 196(6) now separates the unconditional annual report to the National Assembly from the additional provincial report, which is triggered by Commission activities in that province. Added a valid no-activity/no-report witness and a countermodel for activities without the required report. Updated Section 196(6), (6.1) and (6.2) audit/queue entries.

Code commits 7ab078d7b5173ce751057cf120ceb9c3d299de04 and 0a1602058f6278a1d84457191063f85d7ebde78c. Audit/queue commits: f196f191fcd9b5c3c8ab0c04d13bfafb96989cf2 / 323d682df71e93d3f547b6f27888c5ab443ffafd; e956b4f31073cbe0c810ef50e9cd2f208d400240 / 088ac3c60c52768ffbf19ceb7832ba2234814828. Progress commit 321223d492b41f080f96c0df20e7015659812a77. Exact-head CI pending.

## Chapter 11 Section 210 and integrated-build repair — 26 December 2026

Section 210 now has an explicit separate Assembly-resolution approval field for the civilian inspector, alongside presidential appointment. Approval requires at least two-thirds of the actual National Assembly membership; votes are bounded by membership and the denominator must be positive. Added 267/400 positive and 266/400 negative witnesses, plus a countermodel where the President appoints without Assembly approval. Audit and remediation rows for 210(1), (1.1) and (1.2) are synchronised and remain PARTIAL/HISTORICAL_SOURCE_ONLY.

The integrated CI failure was not in the Section 210 module: it compiled. CI exposed two defects in the Public Administration module: a Section 195 no-appointments witness omitted the new actual-appointments field and wrongly set policy appointments as precluded; a Section 196 safeguards theorem had a duplicated implication and malformed syntax. Both corrected in `f97a4aecb6405ac4c2f0157b4f31de3cd940f2df`. Confirm exact-head CI after the subsequent audit/queue commits before continuing.

Chapter 11 source review has covered Sections 198–210; all 72 current audit entries are PARTIAL, so the chapter is not complete. Section 207's model includes appointment, concurrence, mediation, control hierarchy, annual reporting and the permissive loss-of-confidence route, but remains partial pending current-law and statutory review. Continue with Chapter 11's source/legislation reconciliation and Chapter 12 only after the Chapter 11 gaps are resolved.

## Chapter 11 — Sections 199 and 206 safeguards, 26 December 2026

Section 199(8) now distinguishes the duty to provide oversight, its multi-party parliamentary committee form, and the requirement that the manner be determined by national legislation or parliamentary rules/orders. Its clause audit/remediation row is updated.

Section 206(6) now models the complaint subject matter (alleged misconduct or offence by a police-service member in the province) as a condition on the independent body's duty following a provincial executive complaint. Section 206(9) links actual exercise of the provincial legislature's power to require the provincial commissioner to appear to the existence of that power. Added countermodels for an out-of-scope complaint and an unauthorised appearance demand. The Section 206(6)/(9) audit and queue entries are updated.

CI first caught stale projections after the predicate expansion; corrected them in commit `eaea8135de8a7eecdf8865c5accbe1ea138f5a0c`, whose integrated Lean workflow passed. The subsequent Section 199(8) code and audit/queue changes require exact-head CI. Chapter 11's audit remains PARTIAL/HISTORICAL_SOURCE_ONLY; do not claim legal completion based on these formal proof increments.

## Chapter 12 close-out — 26 December 2026

Chapter 12 Sections 211–212 have been reviewed against the complete pinned source. Added Section 211(3) positive/negative applicability and constitutional-boundary witnesses, and a Section 212(1) countermodel for a local role outside matters affecting local communities. The existing Section 211(1)–(2) and Section 212(2) models already represented recognition, conditional customary-authority operation, court application, local role permissions, house/council authority and subject-matter limits.

All seven Chapter 12 audit records are now MODELLED at source-bounded textual scope, while legal_currency_status remains HISTORICAL_SOURCE_ONLY. The remediation queue remains OPEN for statutory implementation, current-law, factual and independent legal review. Updated the canonical coverage register and generated report: 630 MODELLED, 990 PARTIAL, 80 UNASSESSED. The validator and report generator's obsolete all-PARTIAL guard was revised to enforce agreement between audit and generated source index instead of preventing source-bounded MODELLED status.

Code: `926ec4670014027553f591fc6d15548529c8ec4d`; audit: `d87c7e3900be9991c7d0e1c590a3900b5c33092f`; queue repair: `e2b14022011e906e3f07a8fdc78cf380af5747f1`; canonical register: `ad3b737ccca22bdb0c6aa2a1924e0e7f72d02a2d`; report: `4208b2ab30d683469ebe3254ea76f2385beda40a`; validator: `6d843f6a0de21d1fe768a204f19ee3ffd16c7e8a`; report generator: `1a14e3dc8cec24755bee76569ea268bede00fa89`. The code-only build passed; integrated exact-head verification of the audit, generator and documentation chain is pending. Next canonical target: Chapter 13, Section 213.

## Finance work in progress — 26 December 2026

Sections 213/226 were strengthened so withdrawal-route requirements apply only when a withdrawal occurs. Section 214 now models consultation, Commission-recommendation and factor consideration as preconditions to enactment rather than unconditional requirements when no Act is enacted. Section 217 now requires the national legislative framework while preserving the permissive nature of preference-policy adoption. Each refinement has positive/negative boundary witnesses where appropriate.

The Chapter 12 close-out changed the aggregate canonical baseline to 630 MODELLED, 990 PARTIAL and 80 UNASSESSED; the clause validator and coverage-report generator were synchronised. The latest exact-head CI is pending. Chapter 13's audit still records 112 PARTIAL clauses; no full Chapter 13 or Constitution-wide completion is claimed. Historical-source-only remains the legal-currency status.

## Chapter 13 targeted close-out — 26 December 2026

Sections 213, 214 and 217 are now MODELLED at source-bounded textual scope across 25 clause records. The Finance model distinguishes actual withdrawal from the conditional withdrawal routes; distinguishes Section 214's required allocation-Act content from enactment-triggered consultation and factor preconditions; and requires the Section 217(3) national framework without compelling an organ of state to adopt a preference policy. Positive and negative witnesses are included.

The Chapter 13 audit and canonical coverage register agree. The Chapter 13 validator now checks audit/index parity. The coverage-report generator and aggregate validator expect 655 MODELLED, 965 PARTIAL and 80 UNASSESSED records (614 MODELLED and 965 PARTIAL numbered clauses). Exact-head integrated CI is pending. Chapter 13 remains 87 PARTIAL and the remaining chapters/schedules and current-law review remain outstanding. All records remain HISTORICAL_SOURCE_ONLY.

## Section 218 close-out — 26 December 2026

Section 218 now models national, provincial and municipal government guarantees independently. Each level has a separate compliance predicate and annual-report duty. Positive and negative proofs cover the three guarantee types, unconditional annual reporting (including a no-guarantee year), the mandatory prior-consideration condition for Financial and Fiscal Commission recommendations before the relevant national legislation, and a missing annual report. The three numbered clauses are MODELLED at source-bounded textual scope; all remain HISTORICAL_SOURCE_ONLY. The remediation queue no longer lists these completed source-model clauses as PARTIAL.

Canonical coverage: 680 MODELLED, 940 PARTIAL, 80 UNASSESSED overall; 639 MODELLED and 940 PARTIAL among 1,579 numbered clauses; 121 standalone unnumbered records comprise 41 MODELLED and 80 UNASSESSED. Chapter 13: 50 MODELLED / 62 PARTIAL. The report generator and aggregate validator now derive and enforce these counts. Current-law/statutory guarantee conditions, actual reports, evidence and independent legal review remain open.

Section 218 model commits: `ad11e9de4fc0712562173ff4603363286c5a3b54`, `d54f2ef11a8a42b0195dd627b601dad6140ebecb`; audit `467f30cc48a2fcb610892b326ed2aeeefe9a4784`; queue `9b073a172101e2553150a4af8f6a1d6f2652ed0c`. Exact-head verification of the complete documentation and generator chain is pending. Next target: Section 219.

## Chapter 13 follow-up — Sections 213, 226 and 230A (27 December 2026)

Section 213 and Section 226 Revenue Fund withdrawal restrictions now apply only when a withdrawal actually occurs; they do not compel withdrawals. Added positive/negative boundary witnesses for Section 213 and an unauthorised-withdrawal counterexample for Section 226.

The distinct MunicipalLoan structure was already present in Finance.lean; the first attempted insertion duplicated it with incompatible fields. CI exposed the mistake, and the model was consolidated into the existing structure with actual-loan, current-expenditure, future-Council-binding and legislation-enactment triggers. It now preserves the national-legislation condition, current-expenditure bridging limit, purpose-limited future-Council commitment and prior FFC consideration. Added a valid witness, a no-loan permissive witness and three counterexamples.

The four Section 230A audit and remediation rows, canonical coverage register, Chapter 13 generator, coverage report, formalisation status and golden path are synchronised. Chapter 13 is now 61 MODELLED / 51 PARTIAL; aggregate coverage is 691 MODELLED / 929 PARTIAL / 80 UNASSESSED. All remain HISTORICAL_SOURCE_ONLY. Integrated exact-head CI is pending; the preceding build compiled all 37 Lean targets but stopped at the missing Section 230A declaration guard, now addressed. Section 219 has since been reviewed against all five subsections, its seven audit records promoted to MODELLED, and a missing-category counterexample added for the broadcasting authority. The next sequential target is Section 220; 51 Chapter 13 records remain PARTIAL.


## Section 219 close-out — 27 December 2026

The seven Section 219 clause records are MODELLED at source-bounded textual scope. The model enumerates all remuneration framework categories, the independent recommendations commission, the separate legislative passage and implementation preconditions, and all four implementation actor classes. Added a negative witness for omission of the broadcasting authority. The audit, remediation queue, canonical coverage, generator and report are synchronised. Legal-currency and statutory/actual-process review remain open. Chapter 13 is 61 MODELLED / 51 PARTIAL; next target Section 220.

## Chapter 13 handoff — Sections 220–221 completed

Sections 220 and 221 have been source-reviewed and promoted to MODELLED at textual scope. Section 220 now separately encodes the FFC's remit, recipients, conditional additional recipients designated by national legislation, independence, impartiality, statutory operation and factor-consideration duty, with positive and negative witnesses. Section 221 proves the exact nine-member allocation, the two consultation/list routes and statutory participation requirements, expertise, tenure and removal-ground boundary, with positive and negative witnesses.

Three Section 220 and nine Section 221 audit/queue records, canonical coverage and the Chapter 13 report are synchronised. The subsection (1A) unnumbered lead-in remains separately modelled. Chapter 13 stands at 73 MODELLED / 39 PARTIAL; aggregate at 703 MODELLED / 917 PARTIAL / 80 UNASSESSED. All remain HISTORICAL_SOURCE_ONLY. Next target: Section 222. Integrated exact-head CI is pending.

## Section 213 handoff — withdrawal-trigger refinement (27 December 2026)

Section 213 was re-examined against the source after the coverage run exposed the mismatch. The National Revenue Fund predicate now makes the appropriation/direct-charge alternative conditional on an actual withdrawal. It no longer imposes an invented duty to withdraw or requires a withdrawal route to be selected in a no-withdrawal state. Positive witnesses cover appropriation and direct charge; negative witnesses cover an unauthorised actual withdrawal and an unreasonable statutory exclusion; a no-withdrawal witness protects the trigger. The same conditional withdrawal semantics and an unauthorised-withdrawal countermodel were added to section 226(2).

All five Section 213 audit rows now list the expanded theorem/witness inventory. The coverage generator's hard-coded aggregate was stale (680/940/80) and contradicted the synchronised chapter audits/source register (703/917/80); its expected aggregate was corrected. The preceding Lean build succeeded but the integrated workflow failed on that stale guard, so the new exact-head run remains the verification authority. All statuses remain HISTORICAL_SOURCE_ONLY. Next sequential target: Section 222.

## Section 222 handoff — FFC reporting obligations

Section 222 is a single unnumbered operative sentence. Its model now explicitly requires regular reporting to Parliament and to provincial legislatures. Added a compliant witness, a theorem projecting both obligations, and separate countermodels rejecting omission of either recipient. Updated unnumbered-source reconciliation U102 with the full theorem inventory. The record remains source-bounded and HISTORICAL_SOURCE_ONLY; actual reporting frequency and compliance remain external. Next canonical target: Section 223.

## Section 223 handoff — Reserve Bank establishment

Section 223 is now MODELLED at source-bounded textual scope. Its model separates the identity of the South African Reserve Bank, its status as the Republic's central bank and regulation by an Act of Parliament. Added a positive witness and three independent negative witnesses for omission/substitution of each element. Updated the Chapter 13 audit, remediation queue, canonical coverage register, generator and report. The legal-currency status remains HISTORICAL_SOURCE_ONLY; statutory content, amendment currency and factual compliance remain external. Chapter 13: 74 MODELLED / 38 PARTIAL. Aggregate: 704 MODELLED / 916 PARTIAL / 80 UNASSESSED. Next target: Section 224. Exact-head integrated CI pending.

## Section 224 handoff — Reserve Bank primary object

Section 224's two numbered clauses are now MODELLED at source-bounded textual scope. The primary object retains both currency-value protection and balanced/sustainable growth. The independence requirement is expressly tied to pursuit of that object, and regular consultation with the responsible Cabinet member is a separate conjunct. Added a compliant witness and five independent countermodels. Audit, queue, canonical register, generator and report are synchronised. All legal-currency statuses remain HISTORICAL_SOURCE_ONLY. Chapter 13: 76 MODELLED / 36 PARTIAL; aggregate: 706 MODELLED / 914 PARTIAL / 80 UNASSESSED. Next target: Section 225.

## Section 225 handoff — Reserve Bank powers and functions

The unnumbered Section 225 provision now explicitly models the Bank's powers and functions, the customary central-bank scope, determination by Act of Parliament, and exercise/performance subject to statutory conditions. Added a compliant witness, projection theorem and three independent countermodels. Updated unnumbered-source reconciliation U103. Legal currency and statutory/current practice remain HISTORICAL_SOURCE_ONLY. Next target: Section 226, whose numbered clause records remain PARTIAL.

## Section 226 handoff — Provincial Revenue Funds

All eight numbered Section 226 clauses are now MODELLED at source-bounded textual scope. The model distinguishes the provincial receipt rule and reasonable-exclusion condition; actual-withdrawal trigger and two routes; the direct charge for section 214(1) local-government allocations; and the optional national framework with its two conditional components. Positive witnesses cover no withdrawal, both withdrawal routes, and both framework states. Countermodels reject omitted receipts, unreasonable exclusion, unauthorised withdrawal, missing local-government direct charge and omission of either component from an enacted framework. The audit, remediation queue, canonical coverage register, generator and report are synchronised. The missing source heading remains explicitly recorded. Legal currency remains HISTORICAL_SOURCE_ONLY. Chapter 13: 84 MODELLED / 28 PARTIAL; aggregate: 714 MODELLED / 906 PARTIAL / 80 UNASSESSED. Next target: Section 227. Exact-head CI pending.

## 27 December 2026 — Current handoff

Current head: `72dce51e1a2684d42c941cbed27a310e8005cf1a` on `master`.

The s 213 and s 226 Revenue Fund models now distinguish fund-receipt/exclusion constraints from the conditional withdrawal-route rule. An actual withdrawal must use an appropriation or authorised direct charge; absence of a withdrawal is not itself a defect. Section 213 has positive/negative witnesses for both routes, no withdrawal, unauthorised withdrawal and unreasonable exclusion. Section 226 has a corresponding unauthorised-withdrawal counterexample plus its existing receipt, exclusion, direct-charge and optional-framework cases.

The integrated workflow for this head is still running. The immediately preceding failed workflow found an unterminated comment at the end of Finance.lean; that orphaned Section 228 opener has been removed. Do not report the current head as verified until its exact-head workflow completes.

Chapter 12 Sections 211–212 are now seven MODELLED clause records at source-bounded textual scope, but all remain HISTORICAL_SOURCE_ONLY. The remediation queue intentionally remains open for current-law, statutory, factual and independent legal review. The coverage validator and generator were changed to enforce audit/index consistency rather than hard-code the obsolete all-PARTIAL classification.

Next action: inspect the exact-head CI result. If green, refresh generated coverage aggregates from the canonical register and proceed to Chapter 13 Section 213 (note: Section 213 is a fiscal provision in Chapter 13; use the canonical source index for the next uncompleted clause rather than confusing its section number with the chapter number). If the aggregate baseline still fails, reconcile the expected assessment counts from the canonical register and audit inputs; do not suppress the check.

## 27 December 2026 — Section 227 close-out and current frontier

Section 227's six numbered clauses are now MODELLED at source-bounded textual scope. The Finance model covers the provincial and local equitable-share entitlements and purpose; conditional/unconditional allocation permissions; own-revenue non-deduction; no national compensation duty for under-collection; prompt and deduction-free provincial transfer subject to the Section 216 stop; and conditional self-funding of additional provincial-constitution resources. Positive/negative witnesses are linked in the audit.

The six audit records, remediation entries and canonical source-index rows are synchronised. All six remain HISTORICAL_SOURCE_ONLY, with remediation OPEN for fiscal/application evidence, statutory and current-law questions, and independent review.

Current aggregate: 720 MODELLED, 900 PARTIAL and 80 UNASSESSED across 1,700 clause/text records. Of 1,579 numbered clauses, 679 are MODELLED and 900 PARTIAL. Chapter 13 is 90 MODELLED / 22 PARTIAL. The coverage generator's expected counts, generated report, formalisation status and golden-path summary have been updated. Next sequential target: Section 228.

The Revenue Fund withdrawal correction in Sections 213 and 226 is also in Finance.lean: withdrawal-route constraints are conditional on an actual withdrawal. Exact-head integrated CI for the current documentation/coverage head is pending; do not claim verification until it passes.

## 27 December 2026 — Section 228 close-out and current frontier

Section 228's six numbered clauses are now MODELLED at source-bounded textual scope. The model separates provincial own-tax exclusions from surcharge-base exclusions; conditions surcharge eligibility on a nationally imposed base; makes actual exercise optional; separates all three prejudice restrictions; and models the mandatory national Act framework with conditional prior consideration of FFC recommendations. Positive and negative witnesses cover each boundary, including universal rejection of all enumerated prohibited categories.

The six audit rows, remediation entries and canonical source-index rows are synchronised. All six remain HISTORICAL_SOURCE_ONLY and remediation remains OPEN for the operative Act, FFC recommendations, economic evidence, current-law review and independent legal review.

Current aggregate: 726 MODELLED, 894 PARTIAL and 80 UNASSESSED across 1,700 clause/text records. Of 1,579 numbered clauses, 685 are MODELLED and 894 PARTIAL. Chapter 13 is 96 MODELLED / 16 PARTIAL. The generated coverage report and chapter generator have been updated; the exact-head integrated workflow for the latest documentation head is still required. Next sequential target: Section 229.

## 27 December 2026 — Section 229 close-out and next target

Section 229 has been formalised at source-bounded textual scope. The Finance model distinguishes property rates, municipal service-fee surcharges and the nationally authorised/locally appropriate residual-tax route; excludes all four prohibited tax categories; conditions the prejudice restriction on actual exercise; preserves the permissive national regulatory power; models overlap-triggered division with all five criteria; makes FFC recommendation consideration conditional on recommendations existing; and preserves revenue sharing as permitted but not compulsory. All fourteen numbered audit records are MODELLED / HISTORICAL_SOURCE_ONLY. Section 230 remains the next partial target (two clauses).

Chapter 13: 110 MODELLED, two PARTIAL. Aggregate canonical inventory: 740 MODELLED, 880 PARTIAL, 80 UNASSESSED. The queue has been reconciled to the 880 remaining PARTIAL records. The generated report and validator/generator guards were updated. The Revenue Fund repair to Sections 213 and 226 also remains in the Finance model. Exact-head integrated CI for the synchronised code, audit, queue, register, generator and report is pending. Current-law, statutory, factual, precedent and independent review remain open.


## 27 December 2026 — Section 230 close-out and current handoff

Current branch: `master`. No branch or pull request has been created.

Section 230(1)–(2) is MODELLED at source-bounded textual scope. The provincial-loan predicate separates actual borrowing from the permission to borrow, capital from current-expenditure borrowing, and the two cumulative current-loan bridging conditions. Enactment of enabling national legislation triggers FFC recommendation consideration only where recommendations have been made. Positive/negative witnesses and both Chapter 13 audit rows are synchronised. Section 230A remains a distinct municipal-loan provision; its audit now also explicitly identifies the conditional FFC recommendation gate.

The Chapter 13 audit records 112 MODELLED / 0 PARTIAL. The canonical coverage baseline is 742 MODELLED / 878 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses are 701 MODELLED / 878 PARTIAL. The remediation queue contains 878 rows and no Section 230 entries.

Exact-head CI for commit 874b2e9d39caa0418293ea316a5700fb58a1b9fe passed all 37 Lean targets and the source, ontology, chapter-audit, amendment, theorem-dependency, schedule, coverage and generated-report guards. The Section 230 and Section 230A work is included in this green build; no separate branch or pull request was used.

All remaining PARTIAL constitutional clauses still require semantic work, beginning with the earliest outstanding item in canonical source order. Schedule/annexure semantics, amendment provision concordance, current-law and commencement verification, external authority integration and independent review remain outstanding. Do not describe the Constitution as complete until every Golden Path gate is evidenced.

## 27 December 2026 — Section 230 close-out

Section 230 provincial borrowing is MODELLED across both numbered clauses. Borrowing remains permissive; actual loans must be for capital or current expenditure and comply with national legislation; current-expenditure loans additionally require necessity for bridging and a bridging purpose within a fiscal year. Enactment of enabling legislation requires consideration of FFC recommendations only where recommendations have been made. Section 230A uses the same conditional recommendation gate, with a theorem projecting the trigger. The Chapter 13 audit, canonical register, queue, report generator and generated report are synchronised.

Chapter 13: 112 MODELLED / 0 PARTIAL. Aggregate: 742 MODELLED / 878 PARTIAL / 80 UNASSESSED. All legal-currency statuses remain HISTORICAL_SOURCE_ONLY. Exact-head verification of the synchronised documentation head is the acceptance gate. Next canonical target: Chapter 5, Section 83.


## 27 December 2026 — Section 83 close-out and current handoff

Current branch: master. No branch or pull request has been created.

Section 83(1)(a)–(c) is MODELLED at source-bounded textual scope. Its two constitutional titles and five duties are separately represented, with a positive witness and independent omission countermodels. The detailed role is proved equivalent to the earlier PresidentialOffice abstraction, and the projection exposes all seven components. EFF v Speaker is integrated as a bounded interpretation: binding Public Protector remedial action must be obeyed where binding and issued under section 182(1)(c), read with section 181(3); the section 83(c) guideposts remain non-exhaustive and case-specific, with no general trigger test.

The four Section 83 audit rows and canonical register entries are MODELLED / HISTORICAL_SOURCE_ONLY. The four PARTIAL queue rows have been removed. Chapter 5 now has 4 MODELLED / 93 PARTIAL; aggregate coverage is 746 MODELLED / 874 PARTIAL / 80 UNASSESSED (1,700 records), with 705 MODELLED / 874 PARTIAL numbered clauses.

The Chapter 5 audit, canonical register, remediation queue, validator and report generator are synchronized. Exact-head CI for commit 874b2e9d39caa0418293ea316a5700fb58a1b9fe passed all 37 Lean targets and the source, ontology, chapter-audit, amendment, theorem-dependency, schedule, coverage and generated-report guards.

Next target: Section 84. All legal-currency statuses remain HISTORICAL_SOURCE_ONLY. Open-textured duties, actual conduct, current-law reconciliation, binding precedent beyond the targeted EFF propositions, schedules and annexures, and independent legal review remain open.


## 27 December 2026 — Section 84 close-out and current handoff

Current branch: master. All work remains directly on master; no branches or pull requests have been created.

Section 84(1) now has a distinct general-power model separate from the eleven Section 84(2) responsibility classes. Constitutional/statutory entrustment is mandatory; necessity for Head-of-State and head-of-national-executive functions is represented independently and may remain unassessed; the 11-item subsection (2) list is exhaustive for that subsection but not for the broader subsection (1) power universe. Necessity alone cannot create an unentrusted power. The listed responsibilities project into the general model, and the existing referendum and appointment-capacity conditions remain guarded.

All 13 Section 84 audit rows and canonical coverage entries are MODELLED / HISTORICAL_SOURCE_ONLY; their remediation queue entries have been removed. Chapter 5: 17 MODELLED / 80 PARTIAL. Aggregate: 759 MODELLED / 861 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 718 MODELLED / 861 PARTIAL.

The Section 84 exact-head workflow is pending. Do not claim integration success until Lean compilation, chapter audit, aggregate coverage and generated-report checks all pass.

Next target: Section 85. Open-textured necessity assessments, actual exercises of power, current-law reconciliation, precedent, schedules and annexures, and independent legal review remain open.

## 27 December 2026 — Section 230A refinement and current handoff

Current branch: master. All changes are intended for direct integration; no branches or pull requests.

The municipal-loan model now makes two previously implicit source qualifications explicit. An actual municipal loan must be for the municipality; an actual commitment binding a future Council must be made in the exercise of legislative and executive authority, must secure qualifying municipal loans or investments, and must comply with national legislation. These predicates are conditional on the corresponding action actually occurring. The provincial and municipal borrowing permissions remain permissive, not mandatory. Current-expenditure loans remain subject to the bridging-purpose and fiscal-year conditions. Enactment of enabling national legislation triggers FFC consideration only where recommendations have actually been made.

The Finance.lean model, Section 230A clause audit and Chapter 13 validator have been updated together. The first exact-head run exposed a stale theorem conclusion after expanding the future-Council conjunction; that projection has been synchronised to the new four-part predicate. Exact-head CI has not yet been observed for this new head; do not report verification until the Lean build and all repository guards pass. All related coverage remains HISTORICAL_SOURCE_ONLY. The broader Constitution-wide source, amendment, schedule, precedent and independent-review gates remain open.

## 27 December 2026 — Section 230A scope refinement

- A second semantic pass over the pinned Section 230A text identified two source-level qualifications that the earlier model did not expose as first-class predicates: the loan must be for the municipality, and a future-Council commitment is made in the exercise of the Council's legislative and executive authority.
- Refined `MunicipalLoan` to represent both predicates independently and to apply them only when the corresponding action actually occurs. This preserves the distinction between constitutional permission and actual borrowing/commitment.
- Added extraction theorems and isolated countermodels for borrowing on behalf of another entity and for a future-Council commitment that lacks the specified combined authority capacity. The existing FFC condition remains separately conditional on both enactment of enabling national legislation and recommendations having been made.
- Updated the four Section 230A audit mappings and strengthened the Chapter 13 validator so these source predicates cannot silently disappear from the audit.
- The Section 230/230A audit remains MODELLED / HISTORICAL_SOURCE_ONLY. National municipal-finance legislation, factual characterisation of a loan/commitment, FFC process evidence, amendment/commencement currency, precedent and independent legal review remain external. Exact-head CI is the next acceptance gate.

## 27 December 2026 — Chonco interpretation and current handoff

Current branch: master. Work remains directly on master; no branches or pull requests.

The Section 84(1) model distinguishes express constitutional/statutory entrustment from auxiliary powers reasonably necessary to fulfil a function assigned by the Constitution or legislation. Chonco [2009] ZACC 25 paras 29 and 31–33 supplies the narrow auxiliary-power boundary. Separate countermodels reject necessity without an assigned function and an assigned function without reasonable necessity. The two presidential-capacity assessments remain distinct and optional; subsection (2)'s eleven listed responsibilities do not exhaust subsection (1).

Chonco's bounded Section 84(2)(j) doctrine is formalised: no right to a pardon outcome, but a right to a rational, good-faith, lawful, diligent and timely decision; final responsibility remains with the President; preparatory assistance is auxiliary, recommendations are non-binding and may be bypassed. Section 84 and Section 85 functionary modes are explicitly distinguished as President-alone and collective-with-Cabinet. The case-law register, both clause-audit mappings, validators and generated coverage-report prose are synchronised. The first exact-head run compiled the Lean model and passed the case-law register guard; the Chapter 5 guard identified an omitted audit mapping for the retained necessity-without-source countermodel, which has been restored.

Section 230A's municipal-purpose and legislative/executive-authority refinements passed exact-head CI on commit 88533ac5f5a246624a53ea023c31dbe83d4cf811. The Chonco update is now on master at a new head; exact-head CI remains pending. Section 85 is the next canonical source target. Legal currency remains HISTORICAL_SOURCE_ONLY; statutory implementation, factual application, current-law and amendment/commencement reconciliation, complete precedent review and independent legal review remain open.

## 27 December 2026 — Section 85 close-out and current handoff

Sections 83–85 are now MODELLED at source-bounded textual scope. Section 85's seven clause rows have been promoted only after confirming the five exhaustive executive-function classes, the validity equivalence, the implementation exception's local scope, the optional residual function and its source condition, and positive/negative witnesses for each mandatory boundary. Chonco [2009] ZACC 25 is integrated at bounded proposition level and preserves the President-alone Section 84 versus collective Section 85 distinction.

Chapter 5: 24 MODELLED / 73 PARTIAL. Aggregate canonical inventory: 766 MODELLED / 854 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 725 MODELLED / 854 PARTIAL. The seven Section 85 remediation entries have been removed; audit, coverage register, generated report and aggregate guard have been updated together. The first run passed Lean and chapter guards but exposed a stale aggregate constant in the report generator, now synchronised. All records remain HISTORICAL_SOURCE_ONLY. Exact-head CI for this synchronised documentation head remains pending.

Next canonical target: Section 86. The Chapter 5 doctrinal-review gate remains open for Sections 86–90; current-law, amendment/commencement, schedules/annexures, applicable legislation, precedent and independent legal review remain outstanding.

## 27 December 2026 — Section 85 formalisation close-out

- Section 85's seven clause-audit rows are now MODELLED / HISTORICAL_SOURCE_ONLY. The existing Lean model exhaustively enumerates the five executive-function classes, proves validity equivalent to vesting, collective Cabinet exercise and satisfaction of every enumerated function, and preserves the local exception for national-legislation implementation.
- Positive witnesses and independent countermodels cover presidential vesting, Cabinet exercise, default implementation, the four other function classes, and the residual function's constitutional/statutory source. The residual function remains conditional rather than a sixth compulsory duty.
- Chonco [2009] ZACC 25 is linked to Sections 84 and 85: President-alone Head-of-State functions remain distinct from collective national-executive functions exercised with Cabinet. The seven remediation-queue entries have been closed, canonical clause coverage and aggregate validators synchronised.
- Chapter 5: 24 MODELLED / 73 PARTIAL. Aggregate: 766 MODELLED / 854 PARTIAL / 80 UNASSESSED; numbered clauses: 725 MODELLED / 854 PARTIAL. All legal-currency classifications remain HISTORICAL_SOURCE_ONLY.
- Next canonical target: Section 86. Exact-head CI for the fully synchronised code, audit, queue, coverage register, generated report and documentation head is pending.

## 27 December 2026 — Section 86 close-out and current handoff

Section 86 is now MODELLED at source-bounded textual scope. The model distinguishes the first-sitting election from a vacancy election; preserves National Assembly membership and the candidate category stated in the source; requires the Chief Justice or a judge designated by the Chief Justice to preside; and binds a vacancy election to the Chief Justice's determined time/date and the 30-day limit. The incorporated Schedule 3 Part A process has both single-candidate and contested presidential witnesses. The contested witness exercises the secret-ballot, one-vote and majority-declaration branch; the generic process retains nomination, candidate-eligibility, elimination, tied-lowest and final-tie constraints.

The three Section 86 audit rows are MODELLED and the three remediation entries have been removed. The two unnumbered amendment-note metadata rows in CLAUSE_COVERAGE remain UNASSESSED; only numbered clauses are promoted. The Chapter 5 validator, clause coverage register, aggregate totals and generated report have been synchronised. Chapter 5: 27 MODELLED / 70 PARTIAL. Aggregate: 769 MODELLED / 851 PARTIAL / 80 UNASSESSED; numbered clauses: 728 MODELLED / 851 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI for this synchronised documentation head is pending.

Next canonical target: Section 87. Current-law, amendment/commencement, applicable Schedule 3 rule currency, factual election validity, precedent and independent legal review remain external.

## 27 December 2026 — Sections 87–90 close-out and current handoff

Sections 87–90 are now MODELLED at source-bounded textual scope. Section 87 captures the five-day assumption and full oath/affirmation distinction. Section 88 captures term commencement/termination, the two-term limit and vacancy-period exclusion. Section 89 captures the exhaustive grounds, two-thirds threshold, permissive decision and ground-specific consequences. Section 90 captures the four succession tiers, activation conditions, provisional Speaker endpoint, Acting President authority and oath-reuse rules. Each clause has positive/negative witnesses or a direct validity theorem for its normative boundaries.

Sixteen clause-audit rows have been promoted, sixteen remediation entries removed, and the Chapter 5 validator, canonical coverage register, aggregate guard and generated report synchronised. Chapter 5: 43 MODELLED / 54 PARTIAL. Aggregate: 785 MODELLED / 835 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 744 MODELLED / 835 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI for this synchronised documentation head is pending.

Next canonical target: Section 91. Current-law, amendment/commencement, statutory implementation, factual application, precedent and independent legal review remain external.

## 27 December 2026 — Section 91 close-out and current handoff

Section 91 is MODELLED at source-bounded textual scope. Two complementary Cabinet models preserve the membership/role composition and Minister-count constraints. Appointment, assignment and dismissal remain distinct; the Deputy President must be an Assembly member and assist the President; the leader of government business must be a Cabinet member. Any natural-number count of Assembly-selected Ministers is permitted, while no more than two Ministers may be selected from outside the Assembly. Positive witnesses and countermodels guard the count partition and ceiling.

All eight Section 91 audit rows are MODELLED and the eight remediation entries have been removed. The Chapter 5 validator, canonical coverage register, generated report and aggregate guards are synchronised. Chapter 5: 51 MODELLED / 46 PARTIAL. Aggregate: 793 MODELLED / 827 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 752 MODELLED / 827 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 92. Actual appointments, assignment/dismissal decisions, amendment/commencement, current-law, precedent and independent legal review remain external.

## 27 December 2026 — Section 92 close-out and current handoff

Section 92 is MODELLED at source-bounded textual scope. Its five clause records are covered by a parent-level compliance projection, direct extraction theorems and independent countermodels. Assignment-related responsibility is conditional on assignment; collective and individual accountability are independent requirements; constitutional conduct and full, regular parliamentary reporting are separately represented. A no-assignment witness protects the conditional boundary.

Five Section 92 audit rows are MODELLED and five remediation entries have been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 56 MODELLED / 41 PARTIAL. Aggregate: 798 MODELLED / 822 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 757 MODELLED / 822 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 93. The model does not determine whether assignments or reports in a particular real-world case are lawful or adequate.

## 27 December 2026 — Section 93 close-out and current handoff

Section 93 is MODELLED at source-bounded textual scope. Its model preserves presidential appointment/dismissal powers, the assistance purpose for appointed Deputy Ministers, the exact total-count partition, an unrestricted Assembly-selected count, the ceiling of two outside-Assembly appointees, and parliamentary accountability conditional on outside-Assembly appointment. Positive witnesses and countermodels guard the numerical and conditional boundaries.

All four Section 93 audit rows are MODELLED and the four remediation entries have been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 60 MODELLED / 37 PARTIAL. Aggregate: 802 MODELLED / 818 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 761 MODELLED / 818 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 94. Actual appointment facts, the practical adequacy of assistance, the lawfulness of presidential discretion and the adequacy of accountability in a particular case remain external.

## 27 December 2026 — Section 94 close-out and current handoff

Section 94 is MODELLED at source-bounded textual scope. A generic theorem projects all four listed officeholder classes as competent when an Assembly election has occurred and the newly elected President has not yet assumed office. A positive witness covers all four categories; a no-election boundary and assumption endpoint preserve the temporal trigger; a countermodel rejects early cessation of any listed category.

The Section 94 audit row is MODELLED and its remediation entry has been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 61 MODELLED / 36 PARTIAL. Aggregate: 803 MODELLED / 817 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 762 MODELLED / 817 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 95. Event timing, factual competence and transition-specific application remain external.

## 27 December 2026 — Section 95 close-out and current handoff

Section 95 is MODELLED at source-bounded textual scope. The oath model binds the officeholder to the correct Schedule 2 office category, its full office-specific commitments, the prescribed invocation and administering authority, and prior completion before beginning functions. Positive witnesses cover a Minister's oath and the Deputy President's solemn affirmation; the existing countermodel rejects beginning functions without prior completion.

The Section 95 audit row is MODELLED and its remediation entry has been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 62 MODELLED / 35 PARTIAL. Aggregate: 804 MODELLED / 816 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 763 MODELLED / 816 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 96. Real-world oath events, Schedule 2 legal currency and evidence of timely completion remain external.

## 27 December 2026 — Section 96 close-out and current handoff

Section 96 is MODELLED at source-bounded textual scope. The subject domain covers the President, Deputy President, Ministers and Deputy Ministers. The model separately represents the national-legislation ethics-code duty, other-paid-work ban, inconsistent-conduct ban, conflict-risk ban and all four position/information × self/third-party benefit prohibitions. A positive compliant witness and independent countermodels guard each boundary.

All five Section 96 audit rows are MODELLED and the five remediation entries have been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 67 MODELLED / 30 PARTIAL. Aggregate: 809 MODELLED / 811 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 768 MODELLED / 811 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 97. The detailed content and current legal status of the national ethics code, as well as factual compliance, remain external.

## 27 December 2026 — Section 97 close-out and current handoff

Section 97 is MODELLED at source-bounded textual scope. The administration-of-legislation and statutory-power/function transfer routes are separately typed and require their matching entrustment to another Cabinet member plus presidential proclamation. A separate authority wrapper preserves the permissive modality: non-exercise is valid, and constraints apply only to an actual transfer. Positive route witnesses and countermodels for missing entrustment/proclamation are recorded.

All three Section 97 audit rows are MODELLED and the three remediation entries have been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 70 MODELLED / 27 PARTIAL. Aggregate: 812 MODELLED / 808 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 771 MODELLED / 808 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 98. The model does not identify the underlying legislation or validate a particular proclamation's legal scope, wording, publication or commencement.

## 27 December 2026 — Section 98 close-out and current handoff

Section 98 is MODELLED at source-bounded textual scope. A temporary assignment requires a source member who is absent or unable, a function belonging to that source member, and a distinct Cabinet-member recipient. Explicit member identifiers and a same-member countermodel preserve the word "another". A separate authority wrapper preserves the permissive modality: non-exercise is valid and the conditions attach only to an actual assignment.

The Section 98 audit row is MODELLED and its remediation entry has been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 71 MODELLED / 26 PARTIAL. Aggregate: 813 MODELLED / 807 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 772 MODELLED / 807 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 99. Evidence of absence/inability, source/recipient identities, and case-specific assignment validity remain external.

## 27 December 2026 — Section 99 close-out and current handoff

Section 99 is MODELLED at source-bounded textual scope. Its recipient domain is exactly the provincial Executive Council member or Municipal Council routes. An actual assignment requires an Act of Parliament basis, an agreement between the relevant Cabinet member and recipient, consistency with the enabling Act and effectiveness upon presidential proclamation. Positive witnesses cover both recipient types; countermodels reject each missing condition. A separate authority wrapper preserves valid non-exercise.

All four Section 99 audit rows are MODELLED and the four remediation entries have been removed. The Chapter 5 validator, canonical coverage register, report generator, generated report and aggregate guards are synchronised. Chapter 5: 75 MODELLED / 22 PARTIAL. Aggregate: 817 MODELLED / 803 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 776 MODELLED / 803 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

Next canonical target: Section 100. The model does not identify the enabling Act or validate a concrete agreement, party capacity or proclamation.

## 27 December 2026 — Section 100 current handoff

Section 100 is under active close-out and remains PARTIAL. The Lean model now includes an explicit permission/non-exercise wrapper, positive witnesses for all four subsection (1)(b)(ii) grounds, a missing-selected-ground countermodel, the day-14/day-15 notice boundary and an explicit directive-description projection. The pre-existing model continues to cover the obligation-source trigger, appropriate steps, necessity, 14-day notice, 180-day NCOP approval/disapproval, regular review, recommendations as a separate permissive power, and permissive national process regulation.

The Section 97 declaration-order regression has been corrected by moving the existing route-specific witnesses before their consumers. The exact-head CI result is still pending. Chapter 5 remains 75 MODELLED / 22 PARTIAL; aggregate 817 MODELLED / 803 PARTIAL / 80 UNASSESSED; numbered clauses 776 MODELLED / 803 PARTIAL. All formalisation classifications remain HISTORICAL_SOURCE_ONLY.

Next canonical target after Section 100: Section 101. Do not promote Section 100 audit rows until the model, validator, generated report and exact-head CI agree.

## 27 December 2026 — Section 100 close-out

Section 100 is now MODELLED at source-bounded textual scope across all 12 numbered audit records. The model distinguishes the permissive intervention power from a duty to intervene; the constitutional/legislative obligation source; appropriate intervention steps; both directive-description duties; the four subsection (1)(b)(ii) grounds, including the disjunctive essential-national-standards/minimum-service-standards alternatives; and the necessity limit on assumed responsibility. Subsection (2) is conditional on an intervention under subsection (1)(b): notice is due within 14 days, intervention must end on NCOP disapproval within 180 days or failure to obtain approval by the end of that period, and the NCOP must review a continuing intervention regularly. The recommendation power is distinct from the review duty, exists only during a continuing intervention, and need not be exercised. National legislation's process-regulation power remains permissive.

Positive witnesses and countermodels cover the principal source, directive, ground, necessity, notice, termination, review, recommendation and regulation boundaries. The 12 Section 100 remediation entries have been closed. Chapter 5: 87 MODELLED / 10 PARTIAL. Aggregate: 829 MODELLED / 791 PARTIAL / 80 UNASSESSED (1,700 records); numbered clauses: 788 MODELLED / 791 PARTIAL. All classifications remain HISTORICAL_SOURCE_ONLY. Exact-head CI for the synchronised model/audit/coverage/report head is pending.

Next canonical target: Section 101. Factual evidence, actual NCOP action, detailed implementing legislation, amendment/commencement currency, binding precedent and independent legal review remain external.


## 27 December 2026 — Section 101 executive-decision formalisation close-out

- Section 101's eight numbered audit records are now MODELLED at source-bounded textual scope. The model preserves the two independent, disjunctive writing triggers: a decision taken in terms of legislation, or a decision with legal consequences.
- Corrected an over-strong reading of subsection (2): countersignature is required for a written presidential decision concerning a function assigned to the countersigning Cabinet member. The model no longer imposes that requirement on an unwritten decision where neither subsection (1) writing trigger applies. A dedicated positive witness guards this boundary; the written-assigned-function countermodel continues to reject omission of the required countersignature.
- Subsection (3) applies to existing subordinate instruments; no accessibility duty is fabricated for a nonexistent instrument. Subsection (4) preserves Parliament's permissive choice to specify tabling and approval controls; once specified for an existing instrument, compliance is mandatory. Independent countermodels reject failures to table or obtain approval when the corresponding statutory requirement exists.
- Added a Section 101-specific CI audit gate. Promoted all eight audit rows, removed all eight Section 101 records from the PARTIAL-only remediation queue, synchronised the generated clause register and report, and updated aggregate guards.
- Chapter 5: 95 MODELLED / 2 PARTIAL (Sections 83–101 modelled; Sections 102(1)–(2) remain partial). Aggregate semantic inventory: 837 MODELLED / 783 PARTIAL / 80 UNASSESSED (1,700 records). Numbered clauses: 796 MODELLED / 783 PARTIAL. All classifications remain HISTORICAL_SOURCE_ONLY.
- Exact-head CI is required before treating this commit as validated. Current-law reconciliation, applicable subordinate-legislation inventory, evidence of publication/tabling/approval, binding precedent and independent legal review remain external.

Next canonical target: Section 102, including the distinct majority threshold and consequences for a motion against the Cabinet excluding the President versus a motion against the President.


## 27 December 2026 — Section 102 no-confidence formalisation close-out

- Both Section 102 numbered clauses are now MODELLED at source-bounded textual scope. The vote condition is a strict majority of the full National Assembly membership, represented as `votesFor * 2 > totalNationalAssemblyMembers`, with an independent upper bound preventing more affirmative votes than members.
- The Cabinet-only motion branch requires presidential reconstitution of the Cabinet and does not import the subsection (2) resignation consequences. The presidential motion branch requires separate resignation predicates for the President, every other Cabinet member and Deputy Ministers.
- Added independent countermodels for omission of the President's resignation, omission of other Cabinet members' resignations, omission of Deputy Ministers' resignations, votes exceeding Assembly membership and a motion with neither valid target. Existing witnesses preserve valid 51/100 examples; the exact-half countermodel preserves the strict-majority boundary.
- Added a Section 102-specific audit gate, promoted both clause rows, removed both Section 102 records from the PARTIAL-only remediation queue, synchronised the generated coverage register/report and updated aggregate guards.
- Chapter 5: 97 MODELLED / 0 PARTIAL (Sections 83–102). Aggregate semantic inventory: 839 MODELLED / 781 PARTIAL / 80 UNASSESSED (1,700 records). Numbered clauses: 798 MODELLED / 781 PARTIAL. All classifications remain HISTORICAL_SOURCE_ONLY.
- Exact-head CI is required before treating this close-out as validated. Actual Assembly membership/vote evidence, parliamentary procedure, implementation timing, current-law reconciliation, binding precedent and independent legal review remain external.

Chapter 5's numbered-clause formalisation is now closed at the stated source-bounded scope. The next workstream is Chapter 6, beginning with Section 103; its 288 numbered records remain PARTIAL.


## 27 December 2026 — Section 103 provincial foundation formalisation close-out

- Section 103's 14 numbered source records are now MODELLED at source-bounded textual scope. The nine provinces are represented as a duplicate-free ordered catalogue; the Northern Province/Limpopo amendment lineage is retained without creating a tenth province.
- Section 103(2) preserves the map-based geographical-area rule as a dependency on the Schedule 1A Notice maps; map geometry itself is not reconstructed or certified.
- Section 103(3)(a) distinguishes Parliament's permissive power to enact consequence measures from any obligation to enact them, while requiring all three consequence classes and reasonable timing when such an Act is provided.
- Section 103(3)(b) distinguishes permitted advance enactment/implementation from the strict transfer gate: transfers of provincial functions, assets, rights, obligations, duties or liabilities require an enacted and implemented measures Act, transfer under its terms, and an effective constitutional amendment. Positive witnesses and independent countermodels cover non-enactment, all six transfer categories, missing enactment, missing implementation and absent redetermination.
- Added Section 103-specific Chapter 6 validator coverage, promoted all 14 audit rows, removed them from the PARTIAL-only remediation queue, and synchronised the generated clause register/report and aggregate guards.
- Chapter 6: 14 MODELLED / 274 PARTIAL. Aggregate semantic inventory: 853 MODELLED / 767 PARTIAL / 80 UNASSESSED (1,700 records). Numbered clauses: 812 MODELLED / 767 PARTIAL. All classifications remain HISTORICAL_SOURCE_ONLY.
- Exact-head CI is required before treating this close-out as validated. Schedule 1A geometry, amendment commencement evidence, particular implementing Acts, real transfers, current-law currency, applicable legislation, precedent and independent legal review remain external.

Next canonical target: Section 104, provincial legislative authority.


## 27 December 2026 — Section 106 criminal-disqualification refinement

- Reconciled the Chapter 5 close-out against the exact audit: all 97 numbered clauses in Sections 83–102 are MODELLED. The source-heading defect for Section 95 is preserved and explicitly mapped to its canonical provision.
- Began the next Chapter 6 target, Section 106. Its existing ProvincialLegislatureMembership model represents voter qualification, paid-State-service exclusions and exceptions, incompatible legislative memberships, insolvency, court declaration, criminal disqualification, the candidacy exception, exhaustive membership-loss grounds and the national-legislation vacancy rule.
- Added a separate numeric criminal-record refinement so the strict sentence threshold is explicit: more than 12 months, no option of a fine, domestic or equivalent foreign conduct, post-commencement conviction, appeal finality, and expiry only five years after sentence completion.
- Added machine-checked witnesses at the 12/13-month boundary, pending-appeal condition, fine-option exclusion and five-year expiry boundary.
- Section 106 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending clause-level proof/validator integration and authoritative reconciliation of the cross-referenced electoral qualification, compatibility declarations, applicable national legislation and fact-dependent statuses. No current-law certification is claimed.
- Chapter 6 remains 32 MODELLED / 256 PARTIAL until the Section 106 audit is closed. Next canonical target: finish Section 106, then proceed to Section 107.


## 27 December 2026 — Section 106 provincial legislature membership close-out

- Completed the source-bounded formal model for all fourteen numbered Section 106 records: citizenship and National Assembly voter qualification; all five eligibility exclusions; the paid-State-service exceptions; incompatible offices; insolvency and court declaration; the criminal-sentence rule; the subsection (2) candidate exception; the three membership-loss grounds; and the national-legislation vacancy requirement.
- Added a numeric criminal-disqualification refinement. The model now proves the strict greater-than-12-month threshold, the no-fine-option condition, domestic/equivalent-foreign conduct, post-commencement conviction, appeal finality, and the five-year period measured after sentence completion. Positive and negative proof witnesses cover 12 versus 13 months, pending appeal, a fine option, and expiry at five years.
- Added independent countermodels showing that unsound-mind and active criminal disqualifications cannot be bypassed through the limited candidacy exception.
- Promoted all 14 Section 106 audit records to MODELLED; added clause-specific declarations to the Chapter 6 validator; removed the 14 entries from the remediation queue; and updated the generated clause register, coverage-report generator and aggregate semantic-count guard.
- Chapter 6 now stands at 46 MODELLED / 242 PARTIAL of 288 numbered records. Aggregate semantic inventory: 885 MODELLED / 735 PARTIAL / 80 UNASSESSED (1,700 records). Numbered-clause inventory: 844 MODELLED / 735 PARTIAL (1,579 clauses). All remain HISTORICAL_SOURCE_ONLY; current-law status and factual application are not certified.
- Outstanding dependencies for Section 106 include the precise current electoral qualification cross-reference, compatibility declarations and applicable national legislation, and evidence-dependent office, insolvency, court-order, sentence, appeal and party-membership facts.
- Next canonical target: Section 107, provincial legislator oath or affirmation.

- Added and proved an equivalence connecting the detailed numeric Section 106 criminal-record predicate to the criminal-disqualification condition inside ProvincialLegislatureMembership. The 12/13-month numeric refinement is now the proved interpretation of the integrated eligibility model, not a disconnected supplementary example. The clause validator and audit mapping require this bridge theorem.


## 27 December 2026 — Sections 107–109 close-out

- Section 107 is MODELLED as a precondition on beginning legislative functions, and its Schedule 2 event is linked to the correct legislative-member office category, compliant oath/affirmation invocation, administering authority and office-specific commitments.
- Section 108 is MODELLED across all four numbered records: five-year term; Premier proclamation and 90-day election deadline; distinct presidential repeat-election triggers with separate deadline anchors; and caretaker competence until the day before polling. Added exact day-90/day-91 boundary witnesses and a court-set-aside-only witness proving its clock does not depend on the Section 190 result-period trigger.
- Section 109 is MODELLED across all six numbered records: the Premier's resolution/strict-majority/three-years dissolution duty and the Acting Premier's vacancy/30-day/no-new-Premier duty. Exact-half, day-29 and day-30 counterexamples guard the thresholds.
- Chapter 6 now stands at 57 MODELLED / 231 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 855 MODELLED / 724 PARTIAL (1,579 clauses). The semantic register has 896 MODELLED / 724 PARTIAL / 80 UNASSESSED records (1,700 total).
- All three sections remain HISTORICAL_SOURCE_ONLY. The models do not determine current-law currency, calendar-counting rules, actual election or vacancy facts, the validity of individual oaths, or the evidential validity of a particular proclamation.
- Next target: Section 110 (provincial legislature sittings), followed by Sections 111–112.


## 27 December 2026 — Section 110 close-out

- Section 110 is MODELLED across all three numbered records: the first sitting must occur within 14 days after election-result declaration and be set by a judge designated by the Chief Justice; the legislature's ordinary sitting/recess powers; the Premier's permissive extraordinary-sitting power for special business; and the legislature's ordinary sitting-place power.
- Added positive and negative first-sitting boundary witnesses: day 14 is valid; day 15 is invalid.
- Chapter 6 now stands at 60 MODELLED / 228 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 858 MODELLED / 721 PARTIAL (1,579 clauses). The semantic register has 899 MODELLED / 721 PARTIAL / 80 UNASSESSED records (1,700 total).
- Section 110 remains HISTORICAL_SOURCE_ONLY. The model does not establish the judge's actual designation, the election-result declaration date, the content of special business or the exercise of permissive scheduling powers.
- Next target: Section 111 (presiding officers), with its Schedule 3 procedure dependency kept distinct; then Section 112 (quorum and voting).


## 27 December 2026 — Sections 111–112 close-out

- Section 111 is MODELLED across five numbered records. Speaker/Deputy Speaker election triggers and member eligibility are represented; the judge-designated presiding authority for the Speaker election and Speaker authority for the Deputy Speaker election remain distinct. The Schedule 3 Part A dependency is linked to the integrated Schedule3ElectionProcess model: forum binding, nomination formalities, eligibility gate and exclusive single-candidate/contested branches. Removal remains permissive by resolution, with a strict majority of the full membership present; the exact-half counterexample is retained. The power to elect other presiding officers under rules and orders is represented separately.
- Section 112 is MODELLED across seven numbered records. Bill quorum is strictly more than half of full membership; other-question quorum is at least one third; questions are decided by majority of votes cast; the presiding member's ordinary deliberative-vote restriction, equal-vote deciding vote, and two-thirds deliberative-vote exception are represented. Added 34/100 valid and 33/100 invalid one-third boundary witnesses.
- Chapter 6 now stands at 72 MODELLED / 216 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 870 MODELLED / 709 PARTIAL (1,579 clauses). The semantic register has 911 MODELLED / 709 PARTIAL / 80 UNASSESSED records (1,700 total).
- Sections 111–112 remain HISTORICAL_SOURCE_ONLY. Schedule 3 procedural compliance, actual presiding authority, membership/attendance, votes cast, constitutional exceptions and the facts of any particular sitting remain external evidence or fact inputs; this is a formal model of the pinned source, not a current-law opinion.
- Next target: Section 113 (permanent NCOP delegates' participation rights), then Sections 114–115 (provincial legislature powers and privilege).


## 27 December 2026 — Sections 113–115 close-out

- Section 113 is MODELLED: permanent NCOP delegates' attendance and speaking permissions are distinct for the legislature and committees; voting is prohibited in both forums; the legislature's power to require attendance is represented separately for each forum.
- Section 114 is MODELLED across nine numbered records: permissive Bill consideration/pass/amend/reject power, initiation/preparation of non-money legislation, mandatory executive accountability mechanisms, and oversight of provincial executive authority/implementation and provincial organs of state.
- Section 115 is MODELLED across five numbered records: summons for evidence on oath/affirmation or documents, report requirements, compulsion constrained to authority in provincial legislation or rules/orders and to the summons/report purposes, and receipt of petitions, representations and submissions.
- Chapter 6 now stands at 87 MODELLED / 201 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 885 MODELLED / 694 PARTIAL (1,579 clauses). The semantic register has 926 MODELLED / 694 PARTIAL / 80 UNASSESSED records (1,700 total).
- Sections 113–115 remain HISTORICAL_SOURCE_ONLY. The models do not decide a particular delegate's status, the design or adequacy of accountability/oversight mechanisms, the validity or relevance of a particular summons/report, the exercise of coercive powers, or whether a particular person is interested for public-input purposes.
- Next target: Section 116 (internal arrangements, business rules, committee structure, minority participation and proportional assistance), then Sections 117–118.


## 27 December 2026 — Sections 116–118 close-out

- Section 116 is MODELLED across eight numbered records: constitutional subordination of internal arrangements/rules; procedural autonomy; five separate due-regard considerations; committee establishment/composition/powers/functions/procedures/duration; democratic minority participation; proportional financial and administrative support; and recognition of the largest opposition party's leader.
- Section 117 is MODELLED across seven numbered records: freedom of speech subject to rules; immunity for members and permanent delegates; distinct civil/criminal proceedings, arrest, imprisonment and damages protections; three protected-material categories and derivative disclosures; possible additional national-law privileges; and direct Provincial Revenue Fund charges for remuneration.
- Section 118 is MODELLED across six numbered records: public-involvement facilitation; open legislative and committee sittings; reasonable public/media access and security measures; and the two-part reasonableness/open-democratic-society test for committee exclusion. The Doctors for Life meaningful-opportunity floor is recorded as a doctrinal overlay, not as enacted text.
- Chapter 6 now stands at 108 MODELLED / 180 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 906 MODELLED / 673 PARTIAL (1,579 clauses). The semantic register has 947 MODELLED / 673 PARTIAL / 80 UNASSESSED records (1,700 total).
- These sections remain HISTORICAL_SOURCE_ONLY. The models do not assess the adequacy of particular rules, committee structures, oversight mechanisms, public-participation processes, access restrictions or immunity claims.
- Next target: Sections 119–120 (provincial money Bills), then Sections 121–124 (assent, challenge, publication and custody).


## 27 December 2026 — Sections 119 and 121–124 close-out

- Section 119 is MODELLED: only the enumerated classes may introduce a provincial Bill; the finance-MEC restriction applies conditionally to money Bills, not non-money Bills; a committee cannot introduce a money Bill.
- Section 120 deliberately remains PARTIAL. Its current model connects the four money-Bill classification grounds, a closed ancillary-matter catalogue and the required provincial amendment procedure, but the clause audit correctly flags that it does not yet prove the full interpretive interaction and clause-specific conditions. I am not inflating coverage merely because a model declaration exists.
- Section 121 is MODELLED: Premier decision states for initial assent/return, reconsideration after accommodation/non-accommodation and post-Constitutional-Court finding are represented as a sequence with mandatory and permissive branches.
- Section 122 is MODELLED: invalidity application scope and grounds, member standing, 20% support threshold, 30-day filing window, interim suspension conditions and costs discretion are distinct; exact 20%/day-30, 19% and day-31 witnesses are included.
- Sections 123–124 are MODELLED: assent/signature, prompt publication and default/Act-specified commencement dates are separate; the signed copy's conclusive evidentiary status and post-publication Constitutional Court custody are represented.
- Chapter 6 now stands at 124 MODELLED / 164 PARTIAL of 288 numbered records. Aggregate numbered-clause inventory: 922 MODELLED / 657 PARTIAL (1,579 clauses). The semantic register has 963 MODELLED / 657 PARTIAL / 80 UNASSESSED records (1,700 total).
- These sections remain HISTORICAL_SOURCE_ONLY. The model does not classify disputed Bills, decide the facts of a challenge, assess judicial discretion, determine whether publication was prompt, or establish actual signed-copy authenticity/custody.
- Next target: complete Section 120's clause-specific money-Bill model; then Section 125 onward.


## 27 December 2026 — Coverage-count reconciliation

A clause-by-clause recount found that Section 114 contains eight audited records, not nine. The previous progress total was therefore one too high. The corrected, source-derived counts are 123 MODELLED / 165 PARTIAL of 288 Chapter 6 numbered records; 921 MODELLED / 658 PARTIAL of 1,579 numbered clauses overall; and 962 MODELLED / 658 PARTIAL / 80 UNASSESSED semantic records. Section 120 remains deliberately PARTIAL. The audit, coverage generator, validators and report have been synchronised to these counts; CI is the acceptance gate.


## 27 December 2026 — Section 120 clause-level close-out

- Formalised each of the four independent Section 120(1) money-Bill grounds with isolated positive witnesses and a no-ground negative witness.
- Proved that the Section 120(2) ancillary catalogue contains exactly four distinct categories; added an explicit membership theorem for each category, a compliant scope witness and a counterexample showing that other matter is forbidden.
- Proved the Section 120(3) provincial-Act amendment-procedure requirement and a negative witness for an Act omitting that procedure.
- Upgraded all eleven numbered Section 120 audit records from PARTIAL to MODELLED, with clause-specific declarations, explanations and limits. The Chapter 6 validator now requires the relevant theorem set for every clause path.
- Chapter 6 now stands at 134 MODELLED / 154 PARTIAL of 288 numbered records. Numbered-clause inventory: 932 MODELLED / 647 PARTIAL of 1,579. Semantic register: 973 MODELLED / 647 PARTIAL / 80 UNASSESSED of 1,700.
- Section 120 remains HISTORICAL_SOURCE_ONLY. Classification of a real Bill's provisions, whether a matter is legally incidental, and the detailed content/compliance of a provincial amendment procedure remain external legal determinations.
- Next target: Section 125 onward, beginning with the provincial executive and legislative accountability provisions; continue clause-by-clause and do not promote section-level placeholders to MODELLED status.


## 27 December 2026 — authoritative continuation update (supersedes earlier next-task notes)

The current master continuation has advanced beyond the older Section 85/90/120 checkpoints recorded above. Use the latest progress ledger and repository head as the source of truth.

- Latest verified Section 125 work: all fifteen numbered audit records closed at clause level; commits 34921b049389cbd70cbef6773671679a304fa4c1 and 298efe17b84ba4d73b818278cd21f70192d7a770. The coverage generator's Chapter 6 narrative includes the Section 121–124 work and must not be weakened to silence validation.
- Section 126 has four MODELLED audit records. Its model requires the correct Executive Council member and Municipal Council, an enabling Act, agreement, consistency with that Act and the Premier's proclamation as the effectiveness trigger. Commits 81d4d0648dee3a5d47c175bd3d17845f449dd4f4 and 8a54d54fdf099a051a174cc22378d12913839ef9.
- Section 126 exact-head workflow 52130567956 built all 37 Lean targets and passed source, chapter-audit and coverage validations, but failed the generated-report freshness comparison at line 116. Diagnose and correct the source/generator/report discrepancy; do not suppress the guard. The report and generator narrative were observed to contain the same Chapter 6 paragraph during subsequent inspection, so reproduce the mismatch on a fresh exact-head run before changing either source.
- Section 127 is the active Gate 2 task. Its existing model represented six subsection (2) function classes, but incorrectly used that closed enum as the universe for subsection (1) exercises. Commit c7f9d41b64ff6ada79cf429650dcbb5fa9abd70c introduces PremierFunctionAuthority, distinguishing the six enumerated functions from other source-backed constitutional/statutory functions, and adds an exhaustive catalogue theorem plus a positive witness for the broader subsection (1) scope.
- Section 127 remains PARTIAL. Complete clause-specific semantics and proof anchors for clause 1, clause 2 and each of its six subclauses; update all eight Chapter 6 audit rows, the remediation queue, canonical coverage and generated report; then run exact-head CI and repair every source/guard defect. Do not advance to Section 128 until Section 127 closes.
- Continue directly on master. Do not create branches or pull requests. Keep all legal-currency fields HISTORICAL_SOURCE_ONLY; source-bounded formalisation is not current-law certification.


## 27 December 2026 — Section 127 close-out candidate; exact-head verification pending

Section 127 has now been advanced from preliminary model to clause-level audit candidate. This update supersedes the earlier statement that Section 127 remained unmodelled, but it does not supersede the requirement for exact-head CI.

- The model now separates `PremierFunctionAuthority.enumerated` from `otherEntrustedFunction`. This preserves subsection (1)'s broad source-based authority while keeping the six subsection (2) responsibilities as a closed catalogue. Only the referendum function requires the distinct national-legislation compliance predicate.
- Each of the six subsection (2) function constructors has an explicit membership theorem; the catalogue has an exhaustive-constructor theorem. The general authority route has a positive witness and a no-source countermodel.
- All eight Section 127 audit records are marked MODELLED; the Chapter 6 validator requires proof anchors for clause 1, clause 2 and each of 2.1–2.6. Eight queue entries were removed and canonical coverage was synchronised.
- Current reported totals: Chapter 6 161 MODELLED / 127 PARTIAL; numbered corpus 959 MODELLED / 620 PARTIAL; semantic register 1,000 MODELLED / 620 PARTIAL / 80 UNASSESSED.
- CI run 52130780905 built all 37 Lean targets but failed the Chapter 6 audit guard because six membership theorem declarations were inadvertently omitted during replacement of the old Section 127 block. They have been restored in commit `b4f2940ad62439c444cbf1599c11385a8c303090`.
- Exact-head run 52131493115 was started for that correction. Subsequent audit, queue, coverage, validator, generator and report updates followed; therefore obtain a fresh workflow result for the current master head before claiming verification. The previous Section 126 run 52130567956 failed only at the generated-report freshness check; the report was corrected to match the generator narrative.
- Next source unit after Section 127 is Section 128 (Election of Premiers), but do not begin it until the current Section 127 head passes the full Lean and repository-integrity workflow. Continue directly on master; no branches or PRs.


## 27 December 2026 — Section 127 verified; Section 128 active

This entry supersedes the prior statement that Section 127 awaited verification.

- Section 127 is closed at clause level and exact-head verified by Lean workflow 52132037862 on commit `3ec28c6640ac76728fdc52d5cdf9f9d85ec533e5`. All 37 Lean targets and all repository guards passed. Chapter 6 is 161 MODELLED / 127 PARTIAL; the full numbered corpus is 959 MODELLED / 620 PARTIAL; the semantic register is 1,000 MODELLED / 620 PARTIAL / 80 UNASSESSED.
- The generated coverage report is now aligned with its generator. The generator's fixed Chapter 6 and global semantic-count assertions were also advanced to 161/127 and 1,000/620/80; the full run confirms report reproducibility and exact queue parity.
- Section 128 is now the active source unit. The existing PremierElection model already covers first-sitting versus vacancy elections, the Chief Justice's vacancy-date determination and 30-day limit, designated-judge presiding, and the full provincial Schedule 3 Part A process.
- A source-to-model omission was found in section 128(1): the express candidate class (woman or man) was not represented. Commit `e0fcc8cbe8d2076eb0c6f0480e6f02eb001e3bc4` adds a separate candidate-category predicate, a projection theorem and a negative witness; audit row 128/1 is updated in `2a0e3ba19debc19d5772cf82f1b8fcef69555f9e`.
- Section 128 remains PARTIAL. Review all three audit rows, confirm all express source conditions and boundary cases, add the Section 128 clause-specific proof requirements to the Chapter 6 validator, then promote the three rows only when complete. Reconcile the canonical coverage, remediation queue, generator/report, progress, milestones and handoff; require exact-head CI before proceeding to Section 129.
- Continue directly on master. Do not create branches or pull requests. Preserve HISTORICAL_SOURCE_ONLY currency status.


## 27 December 2026 — Section 128 close-out candidate; exact-head gate pending

- Section 127 remains closed and verified by workflow 52132037862.
- Section 128 now has a source-bounded model for every clause condition: candidate class, legislature election and membership, first-sitting/vacancy occasion, Chief Justice date determination, 30-day limit, designated judge, provincial Schedule 3 Part A forum/procedure and valid Chief Justice rules. Independent countermodels reject wrong actor, non-member candidate, out-of-occasion election, non-textual candidate class, wrong Schedule 3 forum, missing designated judge, day 31 and missing Chief Justice date.
- The Chapter 6 validator now requires the Section 128 proof set clause by clause. All three audit records are MODELLED; queue and canonical coverage are synchronised. Totals: Chapter 6 164/124; numbered corpus 962/617; semantic register 1,003/617/80 (MODELLED/PARTIAL/UNASSESSED).
- Exact-head workflow 9225 / run 52132689836 was queued on the Section 128 close-out commit. The subsequent progress-ledger update created a newer head, so obtain the newest exact-head run before claiming Section 128 verified. Fix every source, semantic, audit, generator or CI defect; do not weaken guards.
- Next unit is Section 129, but do not start until Section 128's exact current head passes the full gate. Keep all legal-currency statuses HISTORICAL_SOURCE_ONLY; continue directly on master with no branches or PRs.


## 27 December 2026 — Section 128 verified; Section 129 active

This entry supersedes the earlier Section 128 pending-CI notes.

- Section 128 passed exact-head Lean workflow 9230 / run 52132898302 on commit `8bbaf0e054acb7fa81ea8bd1c8e6ec33bf5ed23d`. All 37 Lean targets built; all Chapter 6, generated coverage, global semantic totals and remediation-queue guards passed. Chapter 6 is 164 MODELLED / 124 PARTIAL; global semantic coverage is 1,003 MODELLED / 617 PARTIAL / 80 UNASSESSED.
- Section 128 is closed at clause level. Candidate category, legislature election/membership, election occasions, Chief Justice vacancy date and 30-day limit, designated judge and provincial Schedule 3 Part A procedure are represented with positive and negative witnesses. Keep legal currency HISTORICAL_SOURCE_ONLY.
- Section 129 is the active provision. Existing model: PremierAssumptionOfOffice.valid; five-day deadline; Premier-specific Schedule 2 office category and oath/affirmation; oath must precede assumption. Existing witnesses cover valid assumption, late assumption, mismatched ministerial oath event and assumption before oath.
- Section 129 is still PARTIAL. Verify the exact source and Schedule 2 commitment composition, add per-clause proof requirements to the Chapter 6 validator, ensure the five-day exact boundary and day-six countermodel are explicit, then promote the audit row and synchronise queue, canonical coverage, generator/report and docs. Require exact-head CI before Section 130.
- Continue directly on master, without branches or PRs. Do not equate formal proof with current-law or factual certification.


## 27 December 2026 — Section 129 verified; Section 130 active

- Section 129 passed exact-head workflow 9247 / run 52133716686 on commit `af94b1eaaeff4a15442ecff702e836f0daa0accd`. All 37 Lean targets and repository guards passed, including the 288-row Chapter 6 audit, reproducible 1,943-record source register, 1,700-record semantic totals and exact remediation-queue parity.
- Section 129 is closed. It preserves the five-day assumption limit, Premier-specific Schedule 2 office category, all six executive-office commitments, Chief Justice/designated-judge administration, both oath and solemn-affirmation forms, and oath/affirmation before assumption. The inclusive day-five boundary is valid; day six, wrong office and pre-oath assumption are invalid.
- Current totals: Chapter 6 165 MODELLED / 123 PARTIAL; numbered corpus 963 MODELLED / 616 PARTIAL; semantic register 1,004 MODELLED / 616 PARTIAL / 80 UNASSESSED.
- Section 130 is active. Preliminary model: PremierTermBoundary, PremierTermLimit, PremierRemovalResolution, PremierRemovalConsequences. Strengthen subsection (4) so an actual removal is explicitly tied to an adopted subsection (3) resolution; add a valid exact two-thirds removal witness, and an inability-ground removal witness showing that the subsection (4) benefit/public-office bars do not apply to paragraph (c). Keep serious-violation and serious-misconduct bars distinct and conditional on actual removal.
- Add proof-set requirements for section 130(1), (2), (3), (3)(a)–(c) and (4). Promote all seven audit rows only after clause-specific positive/negative witnesses, queue/coverage/report reconciliation and exact-head CI.
- Continue directly on master; no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY status.


## 27 December 2026 — Section 132–138 verified; Section 139 active

This entry supersedes the earlier Section 130 pending-CI notes.

- Section 130 passed exact-head workflow 9273 / run 52135556673 on commit `717d00595598e2f98a3a141e14882f6d1d57f34f`. All 37 Lean targets and every repository guard passed, including the 288-row Chapter 6 audit, 1,943-record generated source register/report, 1,700-record semantic coverage and exact remediation-queue parity.
- Section 130 is closed. The subsection (4) consequences model now contains the actual PremierRemovalResolution rather than duplicate vote/ground/adoption fields. The two-thirds threshold, adopted resolution, three exhaustive grounds, and the different consequences for serious violation/misconduct versus inability are explicitly linked.
- Current totals: Chapter 6 172 MODELLED / 116 PARTIAL; numbered corpus 970 MODELLED / 609 PARTIAL; semantic register 1,011 MODELLED / 609 PARTIAL / 80 UNASSESSED.
- Section 131 is the active provision. Existing model: ActingPremierSuccession with absence/inability/vacancy triggers; strict first-tier Premier designee, second-tier Executive Council designee only when the first is unavailable, and Speaker only when both tiers are unavailable; the Speaker ceases when the legislature designates a successor; Acting Premier has full Premier powers; Schedule 2 oath/affirmation precedes assumption.
- Review Section 131's exact wording and provincial-law delegation, add positive and negative witnesses for both Schedule 2 oath and solemn affirmation, enforce clause-specific proof sets for 131(1), (1.1)–(1.3), (2) and (3), then close audit/queue/coverage/report and require exact-head CI before Section 132.
- Continue directly on master; no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY.


- Section 131 passed exact-head workflow 9297 / run 52137195123 on commit `08c1105835120685aaf1e699f8cd2ddc7d03a031`; all 37 Lean targets and repository guards passed. Six clauses are closed and removed from the queue.
- Chapter 6 totals: 178 MODELLED / 110 PARTIAL; numbered corpus: 976 MODELLED / 603 PARTIAL; semantic register: 1,017 MODELLED / 603 PARTIAL / 80 UNASSESSED. All classifications remain HISTORICAL_SOURCE_ONLY.
- Section 132 is active. Shared model currently enforces five-to-ten MECs excluding the Premier, distinct identities, appointment from the legislature by the Premier, and per-member assignment of powers/functions. Review exact clause coverage, add the ten-MEC upper-bound witness, and strengthen Section 133's full-and-regular-report proof/countermodel. Then enforce proof sets for Sections 132–136 and reconcile audit/queue/report before promotion.


- Section 132–138 passed exact-head workflow 9392 / run 52141081153 on commit `ddaee2102e0a64f4ead106664b136b511da74efc`. All 37 Lean targets and repository guards passed. Eighteen clauses are closed, with queue and coverage parity.
- Current totals: Chapter 6 196 MODELLED / 92 PARTIAL; numbered corpus 994 MODELLED / 585 PARTIAL; semantic register 1,035 MODELLED / 585 PARTIAL / 80 UNASSESSED. All remain HISTORICAL_SOURCE_ONLY.
- Section 139 is active. Current refinement: distinguish obligation source (Constitution/legislation), appropriate budget-intervention steps from actual approval, and numeric seven-day notice limits for each Section 139(6) recipient. Add exact boundary witnesses, keep all 36 clauses PARTIAL until exact-head proof guards pass, then reconcile audit/queue/report.
- After Section 139, continue Sections 140–150 in order. Section 146's heading is missing from the pinned English corpus; do not reconstruct it from surrounding text or model names.


## 27 December 2026 — Section 139 source-fidelity refinement active

- Verified baseline: Sections 132–138 passed exact-head Lean workflow 9392 / run 52141081153. The run built all 37 Lean targets and passed repository guards; Chapter 6 was 196 MODELLED / 92 PARTIAL, global semantic coverage 1,035 MODELLED / 585 PARTIAL / 80 UNASSESSED. These totals predate the current Section 139 work.
- Section 139 remains PARTIAL across its 36 numbered records. New work corrects subsection (3)'s 14-day dissolution clock to begin on Municipal Council receipt, requires that receipt event, and constrains set-aside to the responsible Cabinet member or Municipal Council. It also decomposes subsection (5)'s financial-crisis route into crisis + serious/persistent material breach + basic-services/financial-commitments subject matter, and keeps the admitted-inability route separate with the same subject scope.
- Added day-14/day-15 subsection (2) notice witnesses, day-180 NCOP approval witness, recovery-plan positive and negative trigger witnesses, and clause-specific audit/validator/queue traces. Section 139 is not promoted yet.
- Latest exact-head candidate at the time of this handoff: progress commit `0e1ef89f2fe9d910e6a7bc076f40ec5bd2065c9f`; Lean workflow 9423 / run 52146193761 is queued. Inspect its result, fix all compile/guard failures, then rerun on the latest documentation head.
- Next: finish Section 139's clause review (including independent notice and timing witnesses, conditional budget/recovery routes, and national substitution); promote only after every numbered row has a complete proof set and queue/report parity. Then proceed to Sections 140–145, review 147–150, and treat Section 146's absent heading in the pinned English source as an explicit source defect—not as licence to reconstruct text. Continue all remaining chapters and schedules thereafter.
- Continue directly on master, no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY; formal proof is not legal-currency certification.


### Section 139 latest continuation note

- Additional witnesses now cover both permitted subsection (3)(b) set-aside actors, absence of exceptional circumstances, the subsection (4) dissolution package, both subsection (5)(b)/(c) branches, and subsection (7) national substitution. Audit, validator and queue have been extended for the affected rows.
- Latest code/audit/validator/queue changes require a new exact-head Lean run. Section 139 remains PARTIAL; do not promote it on the basis of local theorem additions alone.


### Section 139 writtenness/purpose refinement

- The model now explicitly requires written dissolution notices under subsection (3), written intervention notices under subsection (6), a recovery plan aimed at securing basic-services/financial-commitments capacity under subsection (5)(a), and continued-functioning purposes for subsection (4) and (5)(b) measures.
- Projection theorems and negative witnesses have been added; audit, validator and queue traces have been updated. The Section 139(6) positive seven-day witness now includes writtenness and the recovery-plan aim. Await exact-head CI before any promotion.


### Section 139 explicit-purpose predicate follow-through

- Writtenness is now separate from timing for subsection (3) dissolution notices and subsection (6) intervention notices. The recovery plan's constitutional aim and the continued-functioning purpose of temporary measures under subsections (4) and (5)(b) are explicit validity conditions, each with a projection and omission countermodel.
- The seven-day positive witness was moved before all dependants; the dissolution-effect projection and day-15 notice countermodel were repaired. Audit, validator and queue parity has been refreshed. Run exact-head CI and close only after all 36 clauses pass review.


### Section 139(1)(b) purpose-specific proof coverage

- Separate witnesses now instantiate essential national standards, minimum service standards, prejudice prevention, and economic unity; an invalid countermodel rejects assumption without any listed purpose. The four audit/queue rows and clause validator have been updated. Exact-head CI pending.


### Section 139 final semantic refinement before clause close-out

- The prejudice-prevention purpose now has separate positive witnesses for harm to another municipality and to the province as a whole. The subsection (4) validator requires both non-dissolution and dissolution route witnesses.
- Workflow 9462 identified stale theorem projections after adding writtenness, recovery-plan aim and continued-functioning predicates, plus comment-placement errors caused by moving the seven-day witness ahead of its dependants. Projection theorems and comment ordering were corrected; rerun exact-head CI. Section 139 remains PARTIAL until every guard passes and the 36 rows are promoted together.


### Section 139 validator rebuild

- Lean compilation passed all 37 targets in workflow 9473; the repository audit stopped on a Python syntax error caused by malformed incremental edits to the Section 139 proof-set dictionary. Replaced the complete Section 139 validator block with a generated static map covering all 36 clause rows and 237 audit declarations. Run exact-head CI; if it passes, perform the final 36-row promotion and coverage reconciliation.


### Section 139 amendment-baseline guard updated

- Workflow 9477 compiled all 37 Lean targets and passed the clause-audit validator, but the amendment-register guard still expected the superseded collapsed recovery-trigger expression. Updated it to pin the new `Section139RecoveryPlanTrigger` disjunction and explicit dissolution receipt/clock, written notices and recovery-plan purpose predicates. Run exact-head CI again.


## 27 December 2026 — Section 139 closed; Section 140 active

- Section 139 passed exact-head Lean workflow 9483 / run 52149475051 on commit `337e65fce3ee107333442d7b41a0dde192e7b293`. All 37 Lean targets and repository guards passed, including the Section 139 clause validator, amendment baseline, source register, coverage generator and exact remediation-queue parity.
- All 36 Section 139 numbered records are now MODELLED. The model covers intervention triggers, directive/assumption routes and five purposes; written notices and 14/28/7/180-day clocks; Municipal Council receipt-based dissolution and both authorised set-aside actors; mandatory budget intervention; decomposed recovery-plan triggers, aim and national-law/necessity conditions; both recovery-plan response branches; and national substitution.
- Updated counts: Chapter 6 232 MODELLED / 56 PARTIAL; numbered corpus 1,030 MODELLED / 549 PARTIAL; semantic register 1,071 MODELLED / 549 PARTIAL / 80 UNASSESSED. Chapters 5–13 retain 502 PARTIAL numbered records.
- Section 140 is the next active unit. Continue clause-by-clause, preserve source defects explicitly, and do not change HISTORICAL_SOURCE_ONLY or imply current-law currency. Section 146 remains a missing heading in the pinned English source and must not be reconstructed from the Lean model.
- Continue directly on master, no branches or PRs.


### Section 139 final verification; Section 140 active

- Workflow 9495 / run 52150223035 passed exact-head CI after canonical coverage/report reconciliation. It built all 37 Lean targets, validated Chapter 6 at 232 MODELLED / 56 PARTIAL, reproduced all 1,943 clause-register records, validated 243 section records and 1,700 clause/text records, confirmed semantic totals 1,071/549/80, and passed exact remediation-queue parity and report reproducibility.
- Section 139 is fully closed at clause level (36/36 MODELLED). Section 140 is the active task; continue by correcting any semantic overreach before promoting its eight audit records.


### Section 140 active refinement

- Source check of `en/06.md` confirmed subsection (2) countersignature attaches to a *written* Premier decision concerning another MEC's assigned function. Corrected the model's predicate from `assigned → countersigned` to `(written ∧ assigned) → countersigned`.
- Added positive witnesses for both subsection (1) writing triggers, a countersigned assigned-function decision, and an unwritten/untriggered assigned-function boundary. The Section 140 audit, validator and all eight queue records are aligned. Exact-head CI is pending; if it passes, promote the eight clauses and advance to Section 141.


## 27 December 2026 — Section 140 closed; Section 141 active

- Section 140 passed exact-head Lean workflow 9509 (successful retry) / run 52150791080. The initial attempt failed only because the external elan installer returned HTTP 503; the retry installed the toolchain and passed all 37 Lean targets and repository guards.
- All eight Section 140 numbered records are now MODELLED. The model distinguishes the two writing triggers, requires countersignature only for written decisions concerning another MEC's assigned function, preserves the unwritten/untriggered boundary, and models subordinate-instrument public access and conditional tabling/approval duties.
- Updated counts: Chapter 6 240 MODELLED / 48 PARTIAL; numbered corpus 1,038 MODELLED / 541 PARTIAL; semantic register 1,079 MODELLED / 541 PARTIAL / 80 UNASSESSED. Chapters 5–13 retain 494 PARTIAL numbered records.
- Section 141 is the next active unit. Continue on master; preserve HISTORICAL_SOURCE_ONLY and all source defects.


### Section 141 active: separate no-confidence consequences

- Section 141's strict-majority, non-empty membership, vote bounds and exclusive target model was already present. Added a Premier-targeted minimum-majority positive witness and a countermodel rejecting mere Council reconstitution when the Premier is the target. Audit rows now distinguish the Council-only and Premier-targeted consequences; per-clause validator and queue entries are updated.
- Section 141 remains PARTIAL pending exact-head CI. Verify the Section 140 coverage close-out run 9519, then rerun on the latest Section 141 head.


## 27 December 2026 — Section 141 close-out candidate; Section 142 next

- Section 141 now has two clause-specific MODELLED audit records and matching canonical coverage rows. The remediation queue no longer contains Section 141. The Lean model distinguishes the two constitutional no-confidence targets and their consequences; both minimum-majority branches and their negative boundaries are covered.
- Expected exact-head totals: Chapter 6 242 MODELLED / 46 PARTIAL; numbered corpus 1,040 MODELLED / 539 PARTIAL; semantic register 1,081 MODELLED / 539 PARTIAL / 80 UNASSESSED; Chapters 5–13 492 PARTIAL.
- Run and verify exact-head CI before treating Section 141 as closed. Next work is Section 142, followed by Sections 143–145. The current shared provincial-constitution procedure model is only a starting point: ensure each clause's proof set, conditions and countermodels are individually traced. Then continue Sections 146–150; preserve the missing Section 146 heading defect in the pinned source rather than reconstructing it silently.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and separate source-bounded formalisation from current-law and factual/legal review.


## 27 December 2026 — Section 142 close-out candidate; Section 143 next

- Section 142(1) now explicitly distinguishes a new provincial constitution from an amendment while applying the same two-thirds-of-all-members adoption threshold to both. Exact-threshold positive witnesses cover both instrument types; below-threshold and empty-membership countermodels guard the boundary.
- Section 142 is promoted to MODELLED in the Chapter 6 audit and canonical coverage register, removed from the queue, and guarded by a dedicated per-section proof-set validator. Expected totals: Chapter 6 243/45; numbered clauses 1,041/538; semantic register 1,082/538/80.
- Exact-head CI is required before claiming Section 142 verified. Next, Section 143: separate the unconditional consistency prohibition from the conditional permission for alternative provincial structures/procedures or a traditional monarch; independently enforce section 1 values, Chapter 3, Schedules 4 and 5 competence, and other constitutional powers. Do not let one competence predicate stand in for the other.
- Continue on `master`, no branches or PRs. Keep `HISTORICAL_SOURCE_ONLY`; Section 146's missing source heading remains an explicit defect.


## 27 December 2026 — Section 143 close-out candidate; Section 144 next

- Section 143's eight clause rows are MODELLED and removed from the remediation queue. The model now separates national-Constitution consistency; the two permitted alternative-content categories; section 1 values; Chapter 3; Schedules 4/5 competence; and powers/functions conferred by other constitutional provisions.
- Positive witnesses cover both differing provincial structures/procedures and the traditional-monarch alternative. Separate negative witnesses reject inconsistency, section 1 values failure, Chapter 3 failure, Schedules 4/5 overreach and overreach beyond other constitutional powers.
- Expected totals: Chapter 6 251/37; numbered corpus 1,049/530; semantic register 1,090/530/80. Exact-head CI remains the verification gate.
- Section 144 is next. Formalise the Speaker's mandatory submission and the two distinct certification predicates: (a) passed in accordance with section 142 and (b) whole-text compliance with section 143. Preserve both as necessary; certification is not itself the later assent/publication/commencement stage under section 145.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the explicit missing Section 146 heading defect.


## 27 December 2026 — Section 144 close-out candidate; Section 145 next

- Section 144's four clause records are MODELLED and removed from the remediation queue. The model enforces the Speaker's submission duty and keeps the two Constitutional Court certifications separate and cumulative. A missing section 142 certification and a missing section 143 certification each independently prevent effect; missing Speaker submission is invalid.
- Expected totals: Chapter 6 255/33; numbered corpus 1,053/526; semantic register 1,094/526/80. Exact-head CI is required before closure is treated as verified.
- Section 145 is next. Audit Premier assent and signature, Gazette publication, commencement on publication or a later date specified by the provincial constitution/amendment, signed text as conclusive evidence, and custody with the Constitutional Court after publication. Keep those stages distinct from the Section 144 certification gate.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the missing Section 146 heading defect.


## 27 December 2026 — Section 145 close-out candidate; Section 146 next

- Section 145's three clause records are MODELLED and removed from the queue. The model separates Premier assent/signature, Gazette publication, publication-day or later specified commencement, conclusive evidentiary status, and conditional post-publication custody. It rejects missing assent, nonpublication, missing commencement, incorrect/pre-publication effective dates, non-conclusive text and failure to entrust the published instrument.
- Expected totals: Chapter 6 258/30; numbered corpus 1,056/523; semantic register 1,097/523/80. Exact-head CI remains mandatory.
- Section 146 is next, but its heading is missing from the pinned English source. Continue clause-by-clause from the source records and existing audit, preserving the missing-heading defect as a provenance issue. Do not reconstruct the absent heading from model names or assumptions.
- Continue on `master`; no branches or PRs. Keep `HISTORICAL_SOURCE_ONLY` and distinguish source-bounded formalisation from current-law and factual/legal review.


## 27 December 2026 — Section 146 close-out candidate; Section 147 next

- All 22 Section 146 numbered records are MODELLED and removed from the remediation queue. The missing heading in `en/06.md` remains explicitly recorded; no heading was inferred or inserted.
- The model now types the three national-uniformity instruments and the three protected provincial interests, keeps subsection (2)(c)'s six purposes distinct, preserves both subsection (3) routes, and explicitly requires rejection reasons to reach the referring authority. It tests Schedule 4 scope, national uniformity, no-precedence states, primary-Act exclusions, delegated-law approval, exact 30-day boundaries, no referral, wrong recipient and due regard.
- Expected totals: Chapter 6 280/8; numbered corpus 1,078/501; semantic register 1,119/501/80. Exact-head CI is required before verified closure.
- Section 147 is next. Audit its Schedule 4 provincial-constitution conflict rule and ensure it does not conflate constitutional conflicts with ordinary legislative conflicts governed by Section 146.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and all explicit source-structure defects.


## 27 December 2026 — Section 147 close-out candidate; Section 148 next

- All five Section 147 records are MODELLED and removed from the remediation queue. The model preserves four distinct routes: constitutionally required/envisaged national legislation, section 44(2) intervention against a provincial constitution, Section 146 conditions for Schedule 4 constitutional conflicts, and section 44(2) priority in Schedule 5 provincial-legislation conflicts.
- Positive and negative witnesses distinguish the routes and prevent Schedule 5 status alone from triggering section 44(2) priority or a Schedule 4 constitutional conflict from bypassing Section 146.
- Expected totals: Chapter 6 285/3; numbered corpus 1,083/496; semantic register 1,124/496/80. Exact-head CI is mandatory.
- Section 148 is next. The existing `ConflictResolutionPrinciples` model should be audited for the precise condition: the dispute must concern a conflict between national and provincial law/constitution and the court must be unable to resolve that conflict. Do not extend national precedence to unrelated unresolved disputes.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and source provenance limitations.


## 27 December 2026 — Chapter 6 clause audit complete; Section 151 next

- Sections 148–150 are now MODELLED with positive and negative proof witnesses and per-section validator enforcement. Section 148's conflict-specific unresolved-dispute trigger, Section 149's non-invalidation/temporary-inoperability rule, and Section 150's reasonable conflict-avoiding interpretation duty are separately guarded.
- Chapter 6 now stands at 288 MODELLED / 0 PARTIAL numbered records. Global semantic totals: 1,127 MODELLED / 493 PARTIAL / 80 UNASSESSED; numbered corpus: 1,086 MODELLED / 493 PARTIAL.
- Exact-head CI is mandatory before declaring Chapter 6 verified. Section 151 is the next active provision in Chapter 7. Continue sequentially through all remaining chapters, schedules and annexures; whole-constitution formalisation is not complete merely because Chapter 6 is closed.
- Keep the Section 146 missing heading as a pinned-source defect. Continue on `master`, no branches or PRs; preserve `HISTORICAL_SOURCE_ONLY`.


## 27 December 2026 — Section 151 close-out candidate; Section 152 next

- Section 151's four clause records are MODELLED. The model now has positive/negative witnesses for municipal establishment, Council authority, self-government/own initiative/higher-law constraints, and a positive witness for all sixteen higher-sphere non-interference combinations with a counterexample.
- Chapter 7 now stands at 4 MODELLED / 99 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,131 MODELLED / 489 PARTIAL / 80 UNASSESSED; numbered corpus: 1,090/489.
- Exact-head CI is required before treating Section 151 as verified. Section 152 is next: audit the municipal developmental duty, community involvement, and the three developmental-governance objects; distinguish duty and participatory process from guaranteed outcomes.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 152 close-out candidate; Section 153 next

- Section 152's seven clause records are MODELLED. The five objects are a distinct, source-ordered, duplicate-free catalogue with individual membership proofs. The striving duty is qualified independently by financial and administrative capacity; positive and negative witnesses do not turn the duty into a guaranteed outcome.
- Chapter 7 now stands at 11 MODELLED / 92 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,138 MODELLED / 482 PARTIAL / 80 UNASSESSED; numbered corpus: 1,097/482.
- Exact-head CI is mandatory before verified closure. Section 153 is next: model the administration/budgeting/planning duty, priority to basic needs, promotion of social/economic development, and participation in both national and provincial development programmes as cumulative but distinct duties.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 153 close-out candidate; Section 154 next

- Section 153's three clause records are MODELLED. The administration/budgeting/planning process, basic-needs priority, social/economic-development purpose, and participation in national and provincial development programmes are separate cumulative duties with positive/negative witnesses.
- Chapter 7 now stands at 14 MODELLED / 89 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,141 MODELLED / 479 PARTIAL / 80 UNASSESSED; numbered corpus: 1,100/479.
- Exact-head CI is required before verified closure. Section 154 is next: separate national and provincial government support duties (legislative and other measures, three capacity dimensions) from the conditional draft-legislation publication/representation procedure.
- Continue on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 154 close-out candidate; Section 155 next

- Section 154's two numbered clauses are MODELLED. Subsection (1) has a positive witness and separate countermodels for both government spheres' legislative/other measures and each of the three municipal capacity dimensions. Subsection (2) has an affected-draft positive witness, an unaffected-draft/no-publication boundary, and countermodels for absent/late publication and each omitted representation opportunity.
- The Chapter 7 validator's clause-path-only dictionary collision has been corrected: requirements are now keyed by (section, clause_path), so repeated clause labels in Sections 151–154 cannot overwrite one another. Section 154 proof-set enforcement is explicit.
- Canonical audit, remediation queue, source register and generator/checker baselines are synchronised. Current totals: Chapter 7 16 MODELLED / 87 PARTIAL; Chapter 6 288/0; numbered corpus 1,042 MODELLED / 537 PARTIAL; semantic register 1,143 MODELLED / 477 PARTIAL / 80 UNASSESSED; Chapters 5–13 retain 430 PARTIAL numbered clauses.
- Exact-head CI is required before verified closure. Section 155 is next: formalise national establishment legislation, category thresholds, the independent municipal-boundary authority, B/C powers division, equitable/sustainable service provision, provincial establishment and provincial monitoring/capacity development as distinct duties.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 155 close-out candidate; Section 156 next

- Section 155's 15 numbered records are MODELLED. Category A/B/C definitions have individual positive witnesses and invalid countermodels. The national/provincial establishment framework has a positive witness and independent omission countermodels for its ten distinct requirements.
- Section 155(3)(c) preserves the section 229 qualification and the permissive (not mandatory) character of differing B/C allocations. Section 155(7) preserves its permissive regulatory competence, Schedule 4/5 scope, effective-performance purpose, municipal executive-authority object and national section 44 qualification.
- Chapter 7 now stands at 31 MODELLED / 72 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,158 MODELLED / 462 PARTIAL / 80 UNASSESSED; numbered corpus: 1,117 MODELLED / 462 PARTIAL. Chapters 5–13 retain 415 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 156 is next: distinguish municipal competence bases, municipal by-law authority, conflict consequences, and the three cumulative conditions that trigger the national/provincial assignment duty and agreement.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 156 close-out candidate; Section 157 next

- Section 155 is verified by exact-head workflow 9702 / run 52158454437. All 37 Lean targets and all repository guards passed, including the 103-row Chapter 7 audit, reproducible coverage report, global semantic baseline and remediation-queue parity.
- Section 156's nine numbered records are MODELLED. The four competence bases are separate and individually witnessed; by-law authority is permissive; conflict validity distinguishes operative higher law from section 149 inoperability; assignment requires all three trigger conditions plus agreement of both spheres; incidental power is separately conditioned and permissive.
- Chapter 7 now stands at 40 MODELLED / 63 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,167 MODELLED / 453 PARTIAL / 80 UNASSESSED; numbered corpus: 1,126 MODELLED / 453 PARTIAL. Chapters 5–13 retain 406 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 157 is next: preserve elected and appointed member routes, generally proportional representation, voter-roll and party-list rules, the conditional ward-system/independent-boundary-authority rule, and fair representation of appointing Council parties and interests.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 157 close-out candidate; Section 158 next

- Section 155 is verified by exact-head workflow 9702 / run 52158454437; all 37 Lean targets and repository guards passed.
- Section 156's nine numbered records and twelve of Section 157's fourteen audit records have been promoted to MODELLED. Section 156 preserves four competence bases, permissive by-law authority, the section 149 conflict exception, the three conjunctive assignment triggers and both spheres' agreement, and the conditional incidental-power permission.
- Section 157 now separates person-specific voter registration from electoral-system rules. Elected-only, appointed-only and mixed Council routes are witnessed; electoral-system rules and conditional ward delimitation have positive/negative witnesses; appointed-member national-authority, representation and fair-representation conditions remain distinct. The blank subsection (4) parent and deleted paragraph (b) placeholder remain PARTIAL rather than being treated as operative text.
- Chapter 7 stands at 52 MODELLED / 51 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,179 MODELLED / 441 PARTIAL / 80 UNASSESSED; numbered corpus: 1,138 MODELLED / 441 PARTIAL. Chapters 5–13 retain 394 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 158 is next: formalise the membership eligibility baseline, remunerated municipal employment exemption, other-sphere employment disqualification, national-election/section 47 disqualifications, incompatible office exceptions, candidate exceptions and vacancy filling under national legislation.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 158 close-out candidate; Section 159 next

- Section 155 passed exact-head workflow 9702 / run 52158454437. Sections 156–157 and the current Section 158 increment are pending integrated exact-head CI.
- Section 156 has nine MODELLED records covering four competence bases, permissive by-law authority, both section 149 conflict branches, all three assignment triggers and both spheres' agreement, and the incidental-power condition.
- Section 157 has twelve MODELLED records. Person-specific voter registration is now separate from the electoral-system structure; elected-only, appointed-only and mixed Council routes are witnessed. The blank subsection (4) parent and deleted paragraph (b) placeholder remain PARTIAL.
- Section 158's eight records are MODELLED. Membership baseline and all five incompatibility classes have positive/negative or exception witnesses; subsection (2) candidacy is distinct from membership eligibility and cannot override section 47 disqualification; subsection (3) has positive, negative and no-vacancy boundary witnesses.
- Chapter 7 stands at 60 MODELLED / 43 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,187 MODELLED / 433 PARTIAL / 80 UNASSESSED; numbered corpus: 1,146 MODELLED / 433 PARTIAL. Chapters 5–13 retain 386 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 159 is next: model the maximum five-year term, election within 90 days after dissolution/expiry, and the Council's caretaker continuity only after dissolution/expiry, only until successor declaration, and not where dissolution followed a section 139 intervention.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 159 close-out candidate; Section 160 next

- Sections 156–158 passed exact-head Lean workflow 9739 / run 52159418502. All 37 Lean targets and repository guards passed, including Chapter 7 audit, reproducible report, global semantic totals and remediation-queue parity.
- Section 159's three numbered records are MODELLED. The model has five-year/day-90 inclusive boundary witnesses and six-year/day-91 countermodels. Continuity is required only after dissolution/expiry, before successor declaration, and outside the section 139 intervention exception.
- Chapter 7 now stands at 63 MODELLED / 40 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,190 MODELLED / 430 PARTIAL / 80 UNASSESSED; numbered corpus: 1,149 MODELLED / 430 PARTIAL. Chapters 5–13 retain 383 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 160 is next: formalise the Council's decision authority and chairperson election, committee/personnel permissions, four non-delegable functions, majority quorum, distinct ordinary/by-law thresholds, by-law notice/publication, criteria/by-law powers, open proceedings and participation rights.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 160 close-out candidate; Section 161 next

- Section 159 passed exact-head workflow 9751 / run 52159668674: all 37 Lean targets, 103-row Chapter 7 audit, reproducible coverage report, source/amendment guards, global semantic totals and queue parity passed.
- Section 160's 29 numbered records are MODELLED. Governance duties and permissions are separated; all four non-delegable functions are exhaustively listed; quorum, ordinary vote, subsection (2)/by-law vote, alternative rule, by-law notice/publication, criteria/by-law powers, open proceedings and participation rights have distinct proof coverage.
- Section 160 includes a valid by-law vote and separate missing-notice/missing-publication countermodels. Non-delegable budget approval remains subject to ordinary majority-of-votes-cast rules rather than automatically inheriting the by-law threshold.
- Chapter 7 stands at 92 MODELLED / 11 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,219 MODELLED / 401 PARTIAL / 80 UNASSESSED; numbered corpus: 1,178 MODELLED / 401 PARTIAL. Chapters 5–13 retain 354 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 161 is next: provincial privileges and immunities are a permission conditioned on the national legislative framework, not a duty that privileges must be provided.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 160/161 close-out candidate; Section 162 next

- Section 160's 29 numbered records are MODELLED with positive/negative witnesses for mandatory governance duties, conditional committee/personnel powers, all four non-delegable functions, quorum and voting thresholds, by-law notice/publication, criteria/by-law powers, open proceedings and participation.
- Section 161 is unnumbered text U062. It now has a positive privileges-within-framework witness, a no-provision/no-duty witness, and countermodels for provision without a national framework or outside that framework. The unnumbered register points to these proofs and the canonical coverage checker requires them; the numbered audit count is not inflated.
- Chapter 7 remains 92 MODELLED / 11 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,219 MODELLED / 401 PARTIAL / 80 UNASSESSED; numbered corpus: 1,178 MODELLED / 401 PARTIAL.
- Exact-head workflow 9767 / run 52160311771 is pending. Section 162 is next: Gazette publication as a condition of enforcement; publication by the provincial official gazette when requested by a municipality; and public accessibility. Keep these as three distinct obligations.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Section 162 close-out candidate; Section 163 next

- Section 160/161 passed exact-head workflow 9767 / run 52160311771. All 37 Lean targets and repository guards passed; Chapter 7 stood at 92 MODELLED / 11 PARTIAL and semantic totals at 1,219 MODELLED / 401 PARTIAL / 80 UNASSESSED.
- Section 160's 29 records are verified MODELLED. Section 161's unnumbered text U062 is verified through the canonical unnumbered register and proof-presence guard.
- Section 162's three numbered records are MODELLED: Gazette publication before enforcement, publication by the provincial Gazette on municipal request, and public accessibility are independent rules with separate positive/negative witnesses. The published-but-inaccessible boundary must not be collapsed into the enforcement publication rule.
- Current totals: Chapter 7 95 MODELLED / 8 PARTIAL; Chapter 6 288/0; global semantic 1,222 MODELLED / 398 PARTIAL / 80 UNASSESSED; numbered corpus 1,181 MODELLED / 398 PARTIAL.
- Exact-head CI is mandatory before verified Section 162 closure. Section 163 is next: national legislation must recognise national and provincial organisations representing municipalities and establish consultation, NCOP-representative designation and section 221(1)(c) participation procedures.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Sections 162–163 close-out candidate; Section 164 next

- Section 160/161 passed exact-head workflow 9767 / run 52160311771. All 37 Lean targets and repository guards passed.
- Section 162's three records are MODELLED: Gazette publication before enforcement, Gazette publication on municipal request, and public accessibility remain separate rules with independent positive/negative witnesses.
- Section 163's six records are MODELLED: section 76 enactment, recognition of national/provincial municipal organisations, and procedures for consultation, NCOP designation and section 221(1)(c) participation have separate proof anchors and omission countermodels.
- Chapter 7 stands at 101 MODELLED / 2 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,228 MODELLED / 392 PARTIAL / 80 UNASSESSED; numbered corpus: 1,187 MODELLED / 392 PARTIAL. Chapters 5–13 retain 345 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 164 is next: provincial-constitution priority applies only to the extent it is permitted by the national Constitution; do not model provincial constitutions as overriding the national Constitution.
- Continue directly on `master`; no branches or PRs. Preserve `HISTORICAL_SOURCE_ONLY` and the Section 146 missing-heading defect.


## 27 December 2026 — Chapter 7 complete; Chapter 8 Section 165 next

- Chapter 7's 103 source-audit records are now all MODELLED; none remain PARTIAL. Section 157(4)(b) is explicitly formalised as deleted historical text, not an operative rule. Section 161 (U062) and Section 164 (U064) are separately formalised as unnumbered provisions with proof-presence checks.
- Section 164's residual competence is bounded: national legislation may prescribe an unaddressed local-government matter; provincial legislation may do so only within the national framework; matters already dealt with in the Constitution are outside this residual permission.
- Sections 162–163 have positive/negative proofs and are awaiting integrated exact-head CI. Section 160/161 passed workflow 9767 / run 52160311771.
- Chapter 7: 103 MODELLED / 0 PARTIAL. Chapter 6 remains 288/0. Global semantic totals: 1,230 MODELLED / 390 PARTIAL / 80 UNASSESSED; numbered corpus: 1,189 MODELLED / 390 PARTIAL. Chapters 5–13 retain 343 PARTIAL numbered clauses.
- Next: Chapter 8, Section 165. Reconcile the exact source text and amendments first; formalise in constitutional order, clause by clause, with positive/negative witnesses and exact-head CI.
- Continue directly on master; no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY and all unresolved source defects.


## 27 December 2026 — Section 165 close-out candidate; Section 166 next

- Chapter 7 has 103/103 source-audit records MODELLED. Section 157(4)(b) is explicitly deleted historical text, not an operative rule. Sections 161 (U062) and 164 (U064) are unnumbered and have separate proof-presence checks.
- Sections 162–163 have positive/negative proofs. Their first integrated workflow built all 37 Lean targets and passed Chapter 1–6 checks but exposed a stale Chapter 7 expected-row count (112 instead of 103). The validator/generator cardinality is corrected; fresh exact-head CI is pending.
- Section 165's six records are MODELLED with positive and negative proofs for judicial authority, independence/impartiality, non-interference, State support/protection means and ends, binding court orders, and Chief Justice leadership/norms.
- Chapter 8 stands at 6 MODELLED / 118 PARTIAL. Global semantic totals: 1,236 MODELLED / 384 PARTIAL / 80 UNASSESSED; numbered corpus: 1,195 MODELLED / 384 PARTIAL. Chapters 5–13 retain 337 PARTIAL numbered clauses.
- Exact-head CI is mandatory before verified closure. Section 166 is next: enumerate all five court classes and preserve the high-court-of-appeal statutory/qualifying-appeal conditions.
- Continue directly on master; no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY and unresolved current-law/source defects.


## 27 December 2026 — Section 166 formalised; exact-head verification pending

- Section 166 is the current formalisation increment. The Judiciary model now proves the exact five court categories and each category's membership; statutory high court of appeal requirements (Act + qualifying appellate subject); residual court establishment/recognition as independent sufficient routes; exclusion when neither route exists; both similar-status inclusions; and that similarity is not a universal condition.
- All six Section 166 numbered records are provisionally MODELLED. Chapter 8: 12 MODELLED / 112 PARTIAL. Numbered corpus: 1,201 MODELLED / 378 PARTIAL. Semantic register: 1,242 MODELLED / 378 PARTIAL / 80 UNASSESSED.
- The Chapter 8 validator now requires clause-specific Section 166 proofs and checks declaration names before proof-set validation. The six Section 166 queue rows have been removed; canonical coverage and generated report source are synchronised.
- Exact-head CI has not yet verified this increment. Keep Section 167 as the next task only after the final documentation commit passes all 37 Lean targets, all chapter validators, amendment/source guards, generated-report reproducibility, global semantic totals and remediation-queue parity.
- All records remain HISTORICAL_SOURCE_ONLY. Current-law currency, amendment/commencement reconciliation, implementing legislation, precedent, real-world court status and independent legal review remain separate work.
- Continue directly on master; no branches or PRs.


### Section 166 CI correction

- Workflow 9835 built all 37 Lean targets and passed the Chapter 8 validator, then failed because generate-coverage-report.py still expected the pre-Section-166 aggregate (1,230/390). Updated that independent baseline to 1,242/378 in commit 10a381f702a09c89589d79836ebff78b9f14dd7a. Run the full exact-head workflow before treating Section 166 as verified.


## 27 December 2026 — Section 166 verified; Section 167 active

- Section 166 passed exact-head workflow 9844 / run 52164466473 on commit 95e7cf83e3730c2e414e4771c3ac9eb13bcd984e: all 37 Lean targets, all chapter validators, amendment/source guards, generated clause register/report, global totals and exact remediation-queue parity passed.
- Section 166 is closed at clause level: exact five court categories; separate named-category membership; statutory high-court-of-appeal Act and qualifying appellate-subject conditions; establishment and recognition as independent sufficient residual-court routes; rejection where neither exists; separate similar-status inclusions for High Court and Magistrates' Courts; and no universal similarity requirement.
- Verified totals after Section 166: Chapter 8 12 MODELLED / 112 PARTIAL; numbered corpus 1,201 MODELLED / 378 PARTIAL; semantic register 1,242 MODELLED / 378 PARTIAL / 80 UNASSESSED.
- Section 167 is now active. The existing model covers composition and minimum panel, highest-court/jurisdiction routes, exclusive jurisdiction, final constitutional decisions, invalidity-order confirmation, mandatory direct access/appeal routes and the inclusive constitutional-matter definition. Added concrete positive/negative witnesses for the constitutional and other-matter jurisdiction routes, each missing other-matter threshold, direct access and appeal, their interests-of-justice and leave conditions, mandatory rule routes, exclusivity, confirmation for each specified court source, and the three inclusive-definition examples plus a non-exhaustiveness witness.
- Section 167 has 17 numbered audit records. Keep them PARTIAL until clause-specific proof requirements and positive/negative traces are recorded, then reconcile canonical coverage, remediation queue, generator/report and global totals before exact-head CI.
- Continue directly on master; no branches or PRs. All source records remain HISTORICAL_SOURCE_ONLY; current-law and amendment/commencement verification remain separate.


## 27 December 2026 — Section 167 formalised; integrated verification pending

- Section 166 is verified and closed by workflow 9844 / run 52164466473. Section 167 now has all **20** numbered audit rows MODELLED (correction: earlier planning notes incorrectly said 17).
- The Section 167 proof set covers composition and the eight-judge minimum; the constitutional-matter route and the cumulative other-matter leave/arguability/general-public-importance/ought conditions; all six exclusive-jurisdiction categories and exclusivity; final decisions on Acts/provincial Acts/Presidential conduct; confirmation before force for each specified lower-court invalidity order; both mandatory direct routes and their separate interests-of-justice/leave conditions; and the inclusive, non-exhaustive constitutional-matter definition.
- Canonical coverage and remediation queue are reconciled. Provisional totals: Chapter 8 32 MODELLED / 92 PARTIAL; numbered corpus 1,221 MODELLED / 358 PARTIAL; semantic register 1,262 MODELLED / 358 PARTIAL / 80 UNASSESSED.
- The first integrated run built all 37 Lean targets and passed the Chapter 8 validator but found the generated coverage report stale. The exact report output has now been installed; fresh exact-head CI must pass before Section 167 is verified and Section 168 begins.
- Continue on master, no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Section 167 verified; Section 168 active

- Section 167 passed exact-head workflow 9862 / run 52165157126: all 37 Lean targets, all chapter validators, generated register/report, amendment/source guards, global semantic totals and remediation-queue parity passed. Section 167 is closed at clause level (20 records).
- Section 168 is active. The existing SCA model has been strengthened with a valid statutory-composition witness and independent countermodels for the President, Deputy President, statutory determination of the total appeal-judge complement and statutory determination of the panel for each matter. Jurisdiction witnesses cover ordinary qualifying appeals, labour/competition not excluded absent an Act determination, exclusion to the Act-defined extent, connected issues from qualifying appeals, rejection of non-qualifying sources, and a separate Act-defined referral route that need not originate in the High Court.
- All eight Section 168 audit rows are provisionally MODELLED; clause-specific validator requirements, canonical coverage and remediation queue are synchronised. Provisional totals: Chapter 8 40 MODELLED / 84 PARTIAL; numbered corpus 1,229 MODELLED / 350 PARTIAL; semantic register 1,270 MODELLED / 350 PARTIAL / 80 UNASSESSED.
- Exact-head CI remains the gate. Section 169 follows only after all 37 targets and all repository guards pass. Preserve HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Section 168 verified; Section 169 active

- Section 168 passed exact-head workflow 9875 / run 52165702377. All 37 Lean targets and all repository guards passed; generated register/report reproducible; Chapter 8 40 MODELLED / 84 PARTIAL; semantic register 1,270 MODELLED / 350 PARTIAL / 80 UNASSESSED; remediation queue exact parity at 350 PARTIAL.
- Section 168 is closed at clause level. Section 169 is active. Added High Court jurisdiction witnesses for constitutional matters, direct Constitutional Court hearing exclusion, similar-status statutory assignment exclusion, and other matters only when not assigned elsewhere. Added complete Division witness, both with and without a Deputy Judge President, and independent countermodels for statutory establishment, at least one seat, jurisdiction allocation, Judge President, Deputy Judge President permission and statutory complement of other judges.
- Section 169's 12 audit rows remain PARTIAL until clause-specific proof requirements, canonical coverage, queue, generator/report and exact-head CI are reconciled. Preserve the source discrepancy between the pinned consolidated transcription and enacted Seventeenth Amendment text; no silent source correction.


### Section 169 formalised; integrated verification pending

- All 12 Section 169 clause records are provisionally MODELLED. The High Court jurisdiction model proves the constitutional-matter route subject to both exceptions and the separate other-matter route only where no Act assigns it elsewhere. The Division model proves statutory establishment, one or more seats, statutory allocation, a Judge President, permissive Deputy Judge President appointment and statutory determination of other judges.
- Positive/negative witnesses cover each exception and statutory condition; both Division variants (with and without a Deputy Judge President) are valid. The enacted Seventeenth Amendment wording is retained and the pinned consolidated-source discrepancy remains explicitly recorded.
- Canonical coverage and queue parity are reconciled. Provisional totals: Chapter 8 52 MODELLED / 72 PARTIAL; numbered corpus 1,241 MODELLED / 338 PARTIAL; semantic register 1,282 MODELLED / 338 PARTIAL / 80 UNASSESSED.
- Workflow 9886 compiled all 37 targets and passed the Chapter 8 validator; its only failure was stale generated coverage report. The exact generated report is now installed; fresh exact-head CI is required before Section 169 closure and Section 170 start.


## 27 December 2026 — Section 169 verified; Section 170 unnumbered text active

- Section 169 passed exact-head workflow 9891 / run 52166244297: all 37 Lean targets, Chapter 8 audit, source/amendment guards, generated register/report, semantic totals and remediation-queue parity passed. Chapter 8 is 52 MODELLED / 72 PARTIAL; semantic register 1,282 MODELLED / 338 PARTIAL / 80 UNASSESSED.
- Section 169 is closed. Section 170 is unnumbered operative text and has no numbered audit row; its existing canonical text record is already MODELLED. Strengthen the proof witnesses for Act-determined subject-matter authority and the lower-than-High-Court prohibition on enquiring into legislation's constitutionality or ruling on the President's conduct. Preserve its unnumbered source status and do not fabricate clause numbering.
- Continue to Section 171 after the Section 170 text record and proof trace are reconciled. All records remain HISTORICAL_SOURCE_ONLY.


### Section 170 unnumbered text review completed

- Section 170 is unnumbered operative text and is already MODELLED in canonical coverage. Added proof references to its source-register notes.
- The model proves the Act-determined jurisdiction gate and the exclusion of courts within sections 167–169 from this residual route. It accepts a lower-status court deciding an Act-determined ordinary matter; rejects no-Act and already-covered-court cases; independently rejects lower-status-court enquiries into legislation constitutionality and rulings on presidential conduct; rejects both together; and confirms the constitutional prohibition is specifically lower-status, not universal.
- No numbered audit counts change. Section 171 is next. Preserve source order and HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Sections 170–171 verified; Section 172 active

- Exact-head workflow 9908 / run 52167375147 passed: all 37 Lean targets, Chapter 8 validator, generated coverage, 243 section records, 1,700 clause/text records, amendment/source guards, global totals and remediation queue parity. Chapter 8 remains 52 MODELLED / 72 PARTIAL; semantic register 1,282 MODELLED / 338 PARTIAL / 80 UNASSESSED.
- Sections 170 and 171 are unnumbered operative text. Their canonical source records U074/U075 are MODEL_SCOPE_RECONCILED and MODELLED with explicit proof references; no artificial clause numbers were introduced.
- Section 172 is active. Existing model represents mandatory invalidity to extent of inconsistency, discretionary just-and-equitable relief, retrospective limitation, suspension conditions, specified superior-court authority, confirmation, mandatory referral, optional interim relief/adjournment and sufficient-interest appeal/application routes. Add positive/negative witnesses for each branch and enforce clause-specific proof coverage across its ten audit records before promotion.
- Continue directly on master, no branches or PRs. Preserve HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Section 172 formalised; exact-head verification pending

- Section 172 has ten clause audit rows, all provisionally MODELLED with explicit declaration traces and clause-specific validator requirements. The model now tests mandatory invalidity to the extent of inconsistency; no mandatory remedy without inconsistency; just-and-equitable discretion; retrospective limitation; suspension with specified period/conditions; each of the three superior-court validity-order subjects; confirmation before force; optional temporary relief/adjournment; mandatory national referral; and separate sufficient-interest direct appeal/application routes.
- Canonical coverage and remediation queue are reconciled. Provisional totals: Chapter 8 62 MODELLED / 62 PARTIAL; numbered corpus 1,251 MODELLED / 328 PARTIAL; semantic register 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED.
- All 37 Lean targets and the Chapter 8 validator passed on the first integrated attempt; only the generated report was stale. COVERAGE_REPORT.md has now been regenerated from the generator output. Fresh exact-head CI is the closure gate; Section 173 follows only after all repository guards pass.
- Sections 170 and 171 remain verified unnumbered MODELLED text records U074/U075; no artificial numbered rows.


## 27 December 2026 — Section 172 verified; Section 173 unnumbered text active

- Section 172 passed exact-head workflow 9924 / run 52168021992: all 37 Lean targets, all chapter validators, generated register/report, source/amendment guards, global totals and queue parity. Chapter 8 62 MODELLED / 62 PARTIAL; semantic register 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED.
- Section 172 is closed. Section 173 is unnumbered operative text, already MODELLED in canonical coverage. Strengthen its trace for the Constitutional Court, SCA and High Court; each court's inherent powers to protect/regulate its process and develop the common law; and the interests-of-justice constraint. Do not create numbered audit rows.
- Section 174 follows after the Section 173 text record and proof references are reconciled.


## 27 December 2026 — Section 173 proof refinement; scope narrowed

- Scope is now Constitution text and enacted constitutional amendments only. The work includes constitutional schedules, annexures, amendment instructions and directly relevant commencement/savings/transitional text. It excludes ordinary Acts, subordinate instruments, unrelated Gazette notices, case law, commentary and general statutory research.
- Section 173 remains an unnumbered operative-text record U077. Its model now uses a closed three-court type and separates the power to protect/regulate each court's own process from the power to develop the common law. Each named court has a positive authority witness; each power has an independent positive and negative interests-of-justice test. No duty to exercise either power is inferred.
- The source-to-model trace and validator now require the new Section 173 declarations. The exact-head CI gate is pending; do not mark U077 complete or advance to Section 174 until it passes.
- Latest verified baseline before this increment: workflow 9924 / run 52168021992, all 37 Lean targets and repository guards passed; global semantic inventory 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED; Chapter 8 62 MODELLED / 62 PARTIAL.


## 27 December 2026 — Section 173 verified; Section 174 active

- Section 173 (U077) passed exact-head workflow 9940 / run 52168714923. All 37 Lean targets and repository guards passed. The U077 source record and validator now trace the three named courts, both inherent powers, the interests-of-justice condition, positive/negative exercise witnesses and the distinction between possession and exercise.
- Section 173 is closed at source-bounded scope. Section 174 is the next unit. Continue with the Constitution and enacted constitutional amendments only; no ordinary legislation, case law or unrelated instruments.


## 27 December 2026 — Section 174 active; amendment and Schedule 2 linkage

- Section 174's eleven numbered records are being closed at clause level. The Sixth Amendment Act 34 of 2001, section 13, substituted subsections (3) and (4); section 18 substituted Schedule 2. The amendment replay now records those exact relationships and does not attribute a later Section 174 amendment to the Seventeenth Amendment.
- The model covers candidate qualification/fitness and Constitutional Court citizenship; mandatory consideration of broad racial/gender composition; separate senior appointment routes; exact JSC list arithmetic and conditional reasoned supplementation; the continuous four-prior-judge minimum; JSC advice for other-court judges; the constitutional framework for other judicial officers; and Schedule 2 oath/affirmation before functions.
- Schedule 2 is imported explicitly into the Judiciary module because Section 174(8) names it. The new proof binds judges/acting judges to Schedule 2 item 6(1)–(2), and non-judge judicial officers to item 6(3)'s national-law route without auditing that external law.
- Eleven Section 174 audit rows are provisionally MODELLED, queue rows removed, Chapter 8 expected 73/51, global expected 1,303/317/80. CI workflow 9958 exposed an import-boundary mismatch; the boundary and theorem-dependency documentation have been updated. The current CI run is the acceptance gate; do not advance to Section 175 until it passes.


## 27 December 2026 — Section 174 verified; Section 175 active

- Section 174's eleven numbered records passed exact-head workflow 9975 / run 52170304194. All 37 Lean targets and repository guards passed. The amendment replay, Schedule 2 dependency, canonical coverage, generated report and remediation queue are reconciled.
- Section 174 is closed. Chapter 8 now stands at 73 MODELLED / 51 PARTIAL; global semantic totals are 1,303 MODELLED / 317 PARTIAL / 80 UNASSESSED.
- Section 175 is active. It is substituted by section 9 of the Seventeenth Amendment. Continue against the exact amendment text and current constitutional text; preserve the distinction between acting Deputy Chief Justice eligibility and acting Constitutional Court judge eligibility, and between the President's and justice Cabinet member's appointment routes.


## 27 December 2026 — Section 175 active; mandatory subsection (2) correction

- Section 175 is the Seventeenth Amendment's complete section 9 substitution. The exact current text is compared against the official 2013 amendment PDF.
- The model now distinguishes subsection (1)'s permissive presidential power from subsection (2)'s mandatory duty: when an acting appointment to another court is needed, the justice Cabinet member must appoint after consulting the court's senior judge. This was corrected from an erroneous permissive model. The need for an acting appointment remains a factual input, not a new constitutional condition.
- Positive/negative proof witnesses now cover vacancy/absence, recommendation, Chief Justice concurrence, the section 174(4) eligibility restriction applying only to acting Deputy Chief Justice, and the other-court mandatory appointment/consultation route.
- Both Section 175 audit rows are provisionally MODELLED; queue entries removed; Chapter 8 expected 75/49 and global totals 1,305/315/80. Workflow 9993 is pending. Do not advance to Section 176 until exact-head CI passes.


## 27 December 2026 — Section 175 verified; Section 176 active

- Section 175 passed exact-head workflow 9999 / run 52171231188. All 37 Lean targets and repository guards passed; both clauses are MODELLED.
- The model now preserves subsection (2)'s mandatory 'must appoint' wording, conditional on the factual need for an acting appointment, and requires consultation with the senior judge. Subsection (1)'s presidential power remains permissive and subject to vacancy/absence, recommendation and Chief Justice concurrence.
- Chapter 8 is 75 MODELLED / 49 PARTIAL; global semantic totals are 1,305 MODELLED / 315 PARTIAL / 80 UNASSESSED. Section 176 is next.


## 27 December 2026 — Section 176 active

Section 176 is being closed across its three numbered clauses. The model separates the Sixth Amendment's non-renewable Constitutional Court term and earlier-of-12-years/age-70 rule from the independent remuneration non-reduction guarantee. The external statutory extension and other-judge discharge references remain bounded dependencies. The audit and canonical coverage rows are provisionally MODELLED; workflow 10016 is the exact-head acceptance gate.


## 27 December 2026 — Section 176 verified; Section 177 active

- Section 176 passed exact-head workflow 10016 / run 52171769009. All 37 Lean targets and repository guards passed; all three clauses are MODELLED.
- Chapter 8 now stands at 78 MODELLED / 46 PARTIAL; global semantic totals are 1,308 MODELLED / 312 PARTIAL / 80 UNASSESSED.
- The term calculation is independent of remuneration. The Sixth Amendment substitution is the current section 176(1) wording; no later enacted amendment to section 176 is identified in the Seventeenth Amendment. Section 177 is next.


## 27 December 2026 — Section 177 active

Section 177 is provisionally modelled across all five audit records: the three alternative JSC grounds, the two-thirds vote of all National Assembly members, mandatory presidential removal after a qualifying resolution, and discretionary suspension only during a pending procedure and on JSC advice. Added positive and negative witnesses for each branch. The audit, validator, coverage and queue are updated; exact-head CI is pending.


## 27 December 2026 — Section 177 verified; Section 178 active

- Section 177 passed exact-head workflow 10037 / run 52172386233. All 37 Lean targets and repository guards passed; all five records are MODELLED.
- Chapter 8 now stands at 83 MODELLED / 41 PARTIAL; global semantic totals are 1,313 MODELLED / 307 PARTIAL / 80 UNASSESSED.
- Section 178 is active. Reconcile the Second, Sixth and Seventeenth Amendment effects separately, including JSC membership, professional appointments, Division-specific participation and the distinct alternate categories.


## 27 December 2026 — Section 178 active; JSC membership and alternate audit

- Section 178 is provisionally modelled across nineteen records. The model now has a positive complete JSC composition witness, exact membership/provincial/opposition thresholds, the professional vacancy appointment rules, member tenure, advisory and non-appointment sitting rules, majority decision, automatic deputy alternates and optional alternates.
- Corrected subsection (8)'s alternate categories: the Judge President under subsection (1)(c) is included. The five categories are President's designees, Judge President, advocates, attorneys and law teacher. The replay and audit no longer omit the (1)(c) route.
- Second, Sixth and Seventeenth Amendment lineage has been reconciled for the changing JSC seats, deputy alternate offices and specific-Division participation. Exact-head CI remains pending.


## 27 December 2026 — Section 178 verified; Section 179 active

- Section 178 passed exact-head workflow 10059 / run 52173441173. All 37 Lean targets and repository guards passed; all nineteen records are MODELLED.
- Chapter 8 now stands at 102 MODELLED / 22 PARTIAL; global semantic totals are 1,332 MODELLED / 288 PARTIAL / 80 UNASSESSED.
- The Second, Sixth and Seventeenth Amendment effects are reconciled. Subsection (8) includes five alternate categories, including the Judge President under subsection (1)(c). Section 179 is now active.


## Active work — Sections 179–180 (Constitution-only)

The remaining Chapter 8 records are Sections 179 and 180. Section 179 has been decomposed into explicit clause projections for each constitutional function and power, including the mandatory policy/directive duties and discretionary intervention/review route. Review representations are separately projected for the accused, complainant and any other person/party considered relevant. Section 180 now has a distinct threshold for matters concerning administration of justice that are not dealt with in the Constitution; its three listed subject categories are separate permissive examples, not an independent power or a duty to legislate. A negative witness excludes matters already dealt with and matters outside administration of justice. No implementing Act or other instrument is part of this work. Exact-head CI is pending.


## 27 December 2026 — Section 179 active

Section 179 is provisionally formalised across eighteen records. The model distinguishes mandatory policy/directive duties from discretionary intervention/review, requires DPP consultation and the prescribed representations when review occurs, and retains the justice Cabinet member's final responsibility. Positive and negative witnesses cover the NPA structure, DPP qualifications/jurisdictions, prosecutorial independence, NDPP appointment, review safeguards and residual legislative reservation. No enacted amendment replay effect targets section 179; external Acts remain out of scope. Exact-head CI is pending.


## 27 December 2026 — Sections 179–180 closed provisionally; Section 181 next

- Sections 179 and 180 now have clause-specific proof sets and validator enforcement. Section 179's eighteen records and Section 180's four records are provisionally MODELLED; Chapter 8 is 124 MODELLED / 0 PARTIAL.
- The Section 180 model was refined so its general residual competence gate is separate from its three permissive examples. The gate requires a matter concerning administration of justice and a matter not dealt with in the Constitution. The three examples are not cumulative conditions on every residual matter and do not compel enactment.
- Provisional global semantic totals: 1,354 MODELLED / 266 PARTIAL / 80 UNASSESSED. The exact-head run is reconciling the generated coverage report; do not call the repository baseline fully accepted until the current master workflow passes all 37 targets and repository guards.
- Scope is now expressly locked to the Constitution and the eighteen enacted constitutional amendment Acts, and only the provisions of those Acts that alter the Constitution. Separate commencement proclamations, errata, ordinary Acts, regulations, notices and all other instruments are out of scope. Where an amendment Act delegates commencement to a separate instrument, preserve that dependency as unresolved; do not retrieve or analyse the instrument.
- Section 181 is the next constitutional source unit. Continue with the text of Sections 181–210, preserving the same Constitution-only boundary.


## 27 December 2026 — Chapter 9 work advanced through Section 184

Sections 181, 182 and 184 are provisionally closed at clause level (30 records). Section 183 is already reconciled as unnumbered operative text U086. Section 181 covers the six constitutional institutions and universal guarantees; Section 182 covers the Public Protector's three powers and their scope limits; Section 184 covers the Human Rights Commission's mandatory functions, regulated/necessary powers and annual seven-category information request. Chapter 9 stands provisionally at 30 MODELLED / 54 PARTIAL. Section 185 is next. Exact-head CI remains pending.


### Immediate CI repair — Section 185 witness identifier

The Section 179 integration build advanced into Chapter 9 and found a stale identifier in the Section 185 report countermodel. Corrected the theorem to reference the defined `section185_report_outside_commission_powers` witness (commit `5a3d7bb08d0da347245e9578a78034109e26af72`). Re-run the exact-head workflow before promoting the Section 179 coverage state to verified.


### Chapter 9 close-out — 28 December 2026

- Sections 187–188 were expanded from section-level linkage into clause-specific formalisation. Section 187 now has a complete positive witness, separate countermodels for both mandatory objects and all seven enumerated powers, proofs for statutory regulation and functional necessity, and a conditional additional-powers rule. Section 188 now has a complete mandatory audit/report witness, class-specific omissions, both alternative discretionary-audit gateways, the legislative qualification, reporting/publication and conditional additional-authority submission.
- Section 190 now separately proves election management, free/fair quality, the prescribed result period, its reasonably-short condition and observance, all integrated with the Electoral Commission's declaration duty. Additional powers remain conditional on national legislation.
- Section 193 now represents the baseline citizenship/fitness requirements, conditional additional qualifications, broad race/gender considerations without inventing quotas, Auditor-General specialist due regard, the five named presidential appointment targets, proportional committee nomination, the 60% and majority thresholds, and optional civil-society involvement.
- Section 194 now has positive witnesses for all three removal grounds and office-specific vote thresholds, with countermodels for missing/mismatched committee findings, threshold failures, invalid presidential removal and suspension before proceedings begin.
- The Chapter 9 audit, proof-enforcing validator, canonical coverage register, remediation queue, coverage checker, report generator and generated report have been advanced together. Chapter 9: 84 MODELLED / 0 PARTIAL. Global semantic inventory: 1,438 MODELLED / 182 PARTIAL / 80 UNASSESSED; numbered records: 1,352 MODELLED / 227 PARTIAL.
- Sections 183, 189, 191 and 192 remain separately reconciled unnumbered provisions; the pinned source's misnumbered Broadcasting Authority heading is preserved as a source defect, not silently corrected.
- Latest exact-head CI is pending. Do not treat the new Section 187–194 proof sets as verified until Lean and all repository guards pass. Next in constitutional order: Chapter 10, Section 195.


## Verified continuation checkpoint — 28 December 2026

Sections 179 and 180 are closed at clause level. Exact-head workflow 10202 passed all 37 Lean targets and repository guards on commit `2644484d3eba6d2774cbfe4638e26eae23ddf96b`. Chapter 8 has 124 MODELLED / 0 PARTIAL; Chapter 9 has 84 MODELLED / 0 PARTIAL. The provisional semantic inventory is 1,501 MODELLED / 119 PARTIAL / 80 UNASSESSED; the numbered inventory is 1,460 MODELLED / 119 PARTIAL. The amendment replay validates 101 effects across all eighteen enacted constitutional amendment Acts, while full provision-by-provision concordance remains outstanding.

**Next task:** continue at Section 198, the national-security principles provision. Preserve the strict constitutional-text-only scope stated above. Do not mark a clause MODELLED merely because a section-level structure exists.


## Section 196 continuation checkpoint — 28 December 2026

The Section 196 commissioner model has been refined and its Lean code passed workflow 10210. The audit ledger, validator, canonical coverage, remediation queue, report generator, generated report, semantic checker and theorem dependency documentation have been advanced for all 41 records. Exact-head CI for this integrated state is pending. Section 197 is next; do not promote the new classification as verified until all repository guards pass.


## Chapter 10 close-out checkpoint — 28 December 2026

Sections 195–197 have all 63 numbered audit records classified MODELLED with clause-specific proof sets. Section 197's model was corrected to reflect only its own text; in particular, it no longer imports section 195's ability/objectivity/fairness and general non-discrimination wording. The public-service existence/function/structure, loyal policy execution, employment conditions, fair pension, political favour/prejudice prohibitions and five provincial personnel responsibilities are separately represented. Workflow 10237 completed all 37 Lean targets and the Chapter 8–10 clause validators; the stale report summary was corrected and exact-head CI is pending. Provisional global totals are 1,501 MODELLED / 119 PARTIAL / 80 UNASSESSED. Section 198 is next.


## 28 December 2026 — Sections 198–199 close-out and Section 200 next

- Fifteen Chapter 11 source records across Sections 198 and 199 now have explicit Lean projection theorems tied to each operative constitutional clause. The proof set distinguishes each Section 198 principle and each Section 199 institutional/conduct/oversight limb.
- The Chapter 11 audit validator now permits MODELLED only where the exact clause-specific proof declaration is present; it no longer holds source-text formalisation hostage to external doctrinal review. External legal sources remain prohibited.
- The canonical coverage register now classifies these fifteen records MODELLED, and the matching queue entries have been removed. Chapter 11 stands 36 MODELLED / 36 PARTIAL; global semantic inventory 1,516 MODELLED / 104 PARTIAL / 80 UNASSESSED.
- Exact-head integration CI for this update is pending. Continue directly with Section 200; do not expand into the contents of the external statutes or international instruments referenced by the Constitution.


## 28 December 2026 — Sections 200–201 close-out; Section 202 next

- Thirteen clause-specific proofs have been added for Sections 200 and 201. The Section 200 model now contains only its own disciplined-force and primary-object requirements. Section 201 preserves presidential authorisation, the closed three-purpose list, four parliamentary reporting particulars and the conditional oversight-committee notice.
- Corrected a cross-section model conflation: Section 204's civilian defence secretariat is now represented by a separate `DefenceCivilianSecretariat` structure and compliance predicate. Section 200 no longer depends on the Section 204 secretariat.
- Chapter 11 now has 28 MODELLED / 44 PARTIAL. Global semantic inventory is 1,529 MODELLED / 91 PARTIAL / 80 UNASSESSED. Audit, canonical coverage, remediation queue, validator and report generator are synchronised. Exact-head integration CI remains pending.
- Continue with Section 202. Section 204's unnumbered operative text must be reconciled as its own constitutional record; do not leave it subsumed under Section 200. No external instruments or implementing laws are in scope.


## 28 December 2026 — Sections 202–203 closed; Section 204 U091 reconciled

- Section 202's two numbered records now have dedicated proofs for presidential Commander-in-Chief status and appointment of Military Command, and for Cabinet-member directions under presidential authority.
- Section 203's six numbered records now have dedicated proofs for presidential declaration and parliamentary notification, each of the three required report particulars, the conditional extraordinary sitting within seven days, and lapse unless approved within seven days.
- Section 204 remains unnumbered operative text U091. Its source register now points to a dedicated `DefenceCivilianSecretariat` type and proof; it is no longer folded into the Section 200 mandate.
- Chapter 11: 36 MODELLED / 36 PARTIAL. Global semantic inventory: 1,537 MODELLED / 83 PARTIAL / 80 UNASSESSED. Exact-head integration CI pending; next numbered source unit Section 205.


## 28 December 2026 — Section 205 formalisation checkpoint

Section 205(1)–(3) now has explicit Lean source proofs. The model preserves the conditional local-sphere requirement; the three separate requirements governing national legislation; and the exact four-object police-service list. Added positive/negative witnesses for the structural and legislative conditions. No implementing legislation or other external instrument is in scope. Exact-head CI pending.


## 28 December 2026 — Chapter 11 complete at clause level

The 72 numbered Chapter 11 records (Sections 198–210) are now MODELLED. Section 205's model expressly preserves the conditional local-sphere qualifier and all three objects of subsection (2)'s national-legislation mandate; the four subsection (3) objects are exact and duplicate-free. Sections 207–210's existing clause-specific source proofs are now enforced by the audit validator, their audit and coverage rows are MODELLED, and their fourteen remediation entries have been removed. Section 204 remains separately classified as unnumbered operative text U091.

The canonical semantic inventory now stands at 1,573 MODELLED / 47 PARTIAL / 80 UNASSESSED; the numbered inventory stands at 1,532 MODELLED / 47 PARTIAL. Remaining numbered PARTIAL records occur only in Chapters 1, 2 and 4. Next: Section 6(5). The formalisation remains strictly limited to constitutional text and enacted constitutional amendments.


## 28 December 2026 — Section 6(5) closed; Section 37 next

All eight Section 6(5) records are MODELLED. The amendment-aware model preserves the exact Eighteenth Amendment replacement payload and proves removal of the historical separate sign-language limb, while the amended official-language catalogue includes South African Sign Language. The commencement evidence remains explicitly unresolved; no date is selected by inference. Chapter 1 now stands 24/24 MODELLED. Chapter 11 stands 72/72 MODELLED. Global semantic inventory: 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED; numbered records: 1,540 MODELLED / 39 PARTIAL. Remaining partial numbered records are confined to Section 37 and Chapter 4. Next task: Section 37.


## 28 December 2026 — Chapter 2 closed; Chapter 4 is the sole remaining partial chapter

All thirteen Section 37 records previously marked PARTIAL are now MODELLED with exact clause proof requirements. The model covers every numbered constitutional requirement in the affected subsections while leaving open-textured standards as explicit predicates and refusing to expand references to external legislation, international instruments or case law. Audit, canonical coverage, remediation queue, validator, generator, coverage checker and report have been updated together.

Chapter 2: 239 MODELLED / 0 PARTIAL. Global semantic inventory: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED. Numbered clauses: 1,553 MODELLED / 26 PARTIAL. Remaining numbered PARTIAL records are all in Chapter 4; the two explicit source-omission records in Sections 61 and 62 remain identified as source gaps rather than reconstructed text. Exact-head CI pending.


## 28 December 2026 — Section 179/180 and Schedule 7 catalogue

Section 179 is provisionally closed at all eighteen numbered audit records; Section 180 remains closed at four of four. Schedule 7 is provisionally closed at catalogue scope: eleven entries, exact Act identifiers, distinctness and exact title order. Its audit is limited to what the Constitution itself lists and its internal relationship with sections 242–243 and Schedule 6. The previously included Interpretation Act savings model was removed as out of scope.

Schedule 3 proof corrections are committed; exact-head CI remains pending. The next active source unit is the historical Schedule 6A/6B material inserted by the Eighth and Tenth constitutional amendments. The consolidated source files currently preserve only lifecycle annotations, so recover and formalise the constitutional amendment text itself, bind it to the existing historical Lean models, and preserve the separate municipal and national/provincial lineages. No ordinary Acts, regulations, proclamations, notices, case law or external legal instruments are to be researched or modelled.


## 28 December 2026 — current restart point after scope reset

All fourteen chapter audits classify 1,579 numbered clauses MODELLED; all fourteen schedule/annexure sources are MODELLED. Canonical semantic inventory remains 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records. Section 179 and Section 180 are closed. Schedule 1 now has a concrete valid flag-geometry witness for every textual ratio, colour and orientation condition.

The amendment source manifest contains only the eighteen constitutional Amendment Act PDFs. The 101 replay effects cite only their own Amendment Act and link to Lean declarations. Separate commencement instruments, other Acts, case law and external legal materials are not used. Where the Amendment Act text does not establish commencement, the date remains unresolved. Active CI has been narrowed to constitutional text, Amendment Acts, Lean source links and generated coverage checks.

**Next action:** verify the current exact-head CI. Then audit every one of the 101 amendment replay anchors against the actual imported Lean declarations and compare each replacement/deletion with the final constitutional text. Follow with a source-to-model audit of all 124 unnumbered text-register spans. Do not retrieve or formalise other legal sources.


## 28 December 2026 — canonical root boundary and amendment-anchor audit

- Section 29(2)'s text model is now in `Rights.lean`; the canonical root no longer imports `Rights.Detailed` or `Interpretation`.
- The canonical root aggregates fourteen constitutional domain modules. The dependency map has been rewritten to exclude case-law and external-law proof chains.
- The amendment validator scans only canonical root imports and checks identifier-token boundaries. All 101 replay rows have zero missing anchor tokens against the fourteen imported modules.
- Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them. No separate commencement instrument, ordinary Act or case-law source is used.
- Exact-head CI is pending. Continue with historical Schedule 6A/6B reconstruction from the Eighth and Tenth constitutional Amendment Acts, then the unnumbered text-register audit.


## 28 December 2026 — superseding restart point

This section supersedes earlier handoff entries that identify Sections 179–180 or historical Schedules 6A/6B as open. Sections 179–180 are closed; the full ten-schedule/four-annexure inventory is MODELLED. All fourteen chapter audits classify 1,579 numbered clauses as MODELLED. The amendment replay contains 101 effect records across the eighteen enacted constitutional Amendment Acts. The current global semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED; the unassessed items are non-operative annotations/caption/superseded placeholder.

The present workstream is a final constitutional-text integrity audit, not clause-by-clause expansion: (1) reconcile each of the 101 amendment effects to the corresponding payload in the Amendment Act and the final constitutional text; (2) review premises in the fourteen canonical imported modules to ensure no non-constitutional legal source is embedded as a required premise; and (3) publish the final boundary ledger, retaining the 97 unresolved commencement dates where the Amendment Act itself refers to a separate instrument. External Acts, proclamations, regulations, notices, case law, policies and administrative practice remain out of scope.

Judicial-overlay references removed from Section 231 and Section 72 audit records are not to be reintroduced. Exact-head workflow 10514 was initiated on commit `f4913f4d4106442b0339a4d9472846573aa910c1`; subsequent documentation commits require their own exact-head verification.


## 28 December 2026 — Section 72 scope correction

Section 72(1)(a) is now audited against the Constitution's express duty to facilitate public involvement in all Council and committee processes. The Doctors for Life and BHF judicial proof anchors and derived meaningful-opportunity/information-sufficiency proof requirements have been removed from the audit and validator. The explicit Section 72(1)(b) access/search limits and subsection (2) exclusion condition remain. Section 231 is likewise confined to its own constitutional text. Exact-head workflow 10522 is running; verify its result before claiming the latest head passes.


## 28 December 2026 — final verified restart/maintenance state

The Constitution's clause formalisation is complete. Exact-head workflow 10538 passed all 33 build jobs on `67305d5d69d5a3f0147ae1588a378a12796a2367`. There are 1,579 MODELLED numbered clauses, zero PARTIAL; all ten schedules and four annexures are MODELLED; eighteen constitutional Amendment Act sources and 101 effect records pass the amendment validator. No further clause expansion is queued. Future changes should be limited to correcting an identified source-text transcription error, improving a proof of an existing constitutional condition, or maintaining the validators, always within the Constitution and enacted constitutional amendments. Do not resolve the 97 commencement dates by consulting separate instruments.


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
