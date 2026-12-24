# Formalisation workstream handoff — 23 December 2026

## Purpose and operating instruction

This is the continuation brief for the next ChatGPT work session. The task is to complete the formalisation of the entire Constitution of the Republic of South Africa, 1996—not merely improve coverage registers or list future work.

Continue directly on master. Do not create branches or pull requests. Do not stop after one small change, and do not ask the user to say “continue”. Work through the ordered tasks, verify the work, update this handoff and the progress/audit records, and then proceed to the next task.

Do not claim the Constitution is fully formalised until every operative provision—including unnumbered text, schedules, transitional provisions and amendment/commencement effects—has been source-reconciled, semantically represented to an appropriate level, reviewed, and supported by successful exact-head CI. A Lean build alone is not legal completeness.

## Repository and current baseline

- Repository: zharia/legal-za-south-africa-constitution
- Branch: master
- Latest substantive code commit: 1b371baed58e30509f3ea07df9257f8a39b8f7fb (section 92).
- Latest audit commit: 14b866ce03bc5e0c1ad7b22aa842e49086ee9235.
- Latest remediation-queue commit: 472e185d4df5712a001d7d219e5851f5637fb110.
- Latest progress-documentation commit: 630fbafda5ce2c3ed990b96326c974ddf88448dc.
- Latest handoff commit: 811ca7d5ebda0404049edfa0aa543fdc883d1d9e.
- Handoff and README links: handoff created at 713c41f47d6f2a93c7996899db04594cead67c3e; README linked at e3a31049caf9f177d3bbc7241e652e4a443e2088; handoff advanced at 033d84f661998ef5779f962796cd949df25dfed2.
- Section 85 exact-head Lean CI passed: workflow 51416188470 on code commit 5b1c5ccd1c0ac1fad2eafb06c1bdbe0657db9a0b; deploy workflow 51416189790 also passed.
- Section 86 core-model Lean workflow 51416574626 passed on code commit f7894e0fd01a719f81e7d324e0903822f8f44e99. The later typed Schedule 3 integration is newer: exact-head Lean workflow 51417663960 and deployment workflow 51417670923 were queued at the time this handoff was updated. Check both; fix any failure.
- A preceding section 84 build failed before proof-script correction (51415564144); the corrected code was included in the later successful section 85 run.
- No claim of full constitutional formalisation is warranted.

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


## Current source unit — Chapter 4, section 46

- Sections 42–44 have separate models for the two Houses, their legislative powers, Schedule 5 intervention grounds, Schedule 4 incidental legislation and constitutional constraints. Their procedures and competence applications remain subject to cross-reference and legal review. Section 42(5) was corrected to model the permissive authority to summon rather than requiring an actual sitting; a separate exercise record and non-exercise countermodel prove that the power does not compel a summons. Code `126d4cc02b3f5c78fef3ab85cbfba564b4ef8d3a`; audit `5a67a0c83b01d6868988c92d6e5a52a7207099f2`; queue `a3eba0b0b5d4fbccf6cf5188eb6736547ef095d0`; checker `fc9b28dd42e1afdf2efcf4607c2d5fd9621e0b4e`. Section 42(6) has additionally been tightened so the Cape Town default and the alternative Act-determined seat are mutually exclusive; an alternative requires both section 76(1) and section 76(5). A conflicting dual-seat countermodel is rejected. The first Lean run caught the old Cape Town constructor; its theorem now also requires proof that no alternative seat has been determined. Correction `9023c4ce62fd84dc3ffc991549be62e6cc09546e`; re-verification pending. Code `4fdc65aa77c859fcb4733d58212672a71c0a4390`; audit `dd04d85473068f69c3bba825f46faef9d3689f3c`; queue `b670e3e5629f5617f4fa6ab9b1944550e400b5db`; checker `eb8da187d6391f203d05189095bf7bce71dce7ac`.
- Section 45's joint rules committee, legislative-process procedures, referred-Bill committees, annual constitutional review and business-regulation requirements are represented. Subsection (2) now has extensional privilege/immunity parity for each privilege and each named participant class, with a countermodel for withholding an NCOP delegate's privilege.
- Section 45(2) code `c7eb3342f721b7023c6152f3732ff7c646400448`; Global semantic-coverage guard correction `13fcfca61830833d52774a5d0c215372b00556d6`; audit `836750503bc16683629ada331da378c340dfb35f`; queue `ec15ef2720daa241de449868633e1867134c0b28`; checker `74d3befec580671c96d2c3da40cff6621d19d67a`. Exact-head CI pending.
- Section 49(2) now uses separate dissolution and term-expiry 90-day polling clocks, with two wrong-clock countermodels; code `5887fe12bb5e2a9985a134c4ee8e38e9036b1172`; proof repair `7062ecadcdf5f5a318d967da51dfe8f46d9b3994`; audit anchor repair `ea8701c8cc2768df632aff4ddde37ca21396dd87`; queue `d9d64c6ca20cc2dae93c41e74405e7bc9afeb403`, audit `14d3954063c9a9cabe3b326bb28957192c11491a`, queue `76ac3b647f7412ae28207476e32768920431c09f`, checker `dfd4cbb5d4be64703faa450b16fcc84d4848f6c7`. Chapter 2 queue drift on sections 35(4), 35(5) and 36(2) was repaired in `d2a0a78122f02adabf05b5e14aac909f1374864e`. Section 51(1) now has a day-15 countermodel for the mandatory 14-day first-sitting limit; code `891e24bc0041f5d245e3d9f651d1c853283e9dc0`, audit `5884d65a024639f53cc3cc0f5231f53d68cbe1cf`, queue `2ce3cdd3bc1ae169820d1e9cf9357cd6c40d2319`, checker `d4979ad01e3fce2a4c4674239a3033441a5028c0`. Section 49(2) exact-head Lean CI passed at `2432b7048ac21c4389ba1a0ed081ab000875be2b` (run `51635634503`); section 51(1) exact-head Lean CI passed at `e48c0bfd0b0a4990ddc13420a52da6bbed66ab14` (run `51635933351`). Section 54 also now has a non-member voting countermodel, recorded in unnumbered register U020; code `1fe50a1b5163ced14fd1b49c04dadac7c86a787e`, register `1960314de988865f99af944772aac924d176b507`. Section 53, Decisions, now has below-threshold countermodels for Bill quorums, ordinary-question quorums and majority-of-votes-cast, and section 53(2) now measures the question's required two-thirds support rather than actual votes cast; ordinary deliberative votes are expressly prohibited outside that exception. Code `f95e4e8e23e0f3f83beb73c5c14fa55d5225d364`, refinement `1b3c7d616c367908128c2cf9b4ba08d16da762f2`, audit `653134b176d34a47036eba842c392d9d5101617d`, queue `cecff7a190613ccddbd44a6c2b64f12ab7b47ea7`, checker `ef58f806c70eeef756441fefe5f151e24b30303e`. Scope correction `bee1e7a455cafd712305da513aa3dd11a5432c80`. Exact-head CI pending; inspect each quorum and voting rule separately, particularly the distinction between members present, votes cast, and the presiding member's casting/deliberative vote. Preserve the 350–400 member interval, electoral-system constraints, proportionality's qualified "in general" modality, and the mandatory national-legislation formula for determining membership. Then continue sections 47 onward without skipping partial rows.

For every increment, preserve the sequence: source review → model and countermodel → clause/source audit → queue/register parity → dated progress entry and handoff update → exact-head whole-project CI and repository guards → next open source unit.


## Latest continuation — section 55 and next source unit

- Section 55(2) now universally quantifies over all national-sphere executive organs for accountability and all organs of state for oversight, with countermodels for omissions. Code `03d4c929ae1e68547edca69f9833288f9fa4a666`; audit `3010bbce2d9e2a16a71de90757b3e3df22ab414d`; queue `fe7235fa99a81fa1f0e78a29d23c36797143fbb6`; checker `9d74b288d318ae0618c460714bcbbd305644c7ed`. Exact-head CI pending.
- Section 53's latest checker scope correction is `bee1e7a455cafd712305da513aa3dd11a5432c80`; exact-head CI pending.
- Next canonical source unit: section 56, evidence or information before the National Assembly. Check the scope of Assembly/committee powers, mandatory versus permissive verbs, national-legislation/rules condition on compulsion, and the interested-person/institution petition route.


## Latest continuation — section 56

- Section 56 now uses open person/institution domains for its four distinct powers; compulsion requires both a legal basis and a connection to a summons/report under paragraphs (a) or (b). Interested persons and institutions retain the three submission channels. Code `4b439c7d02ab37963d85f526675014f962f9d9e8` and `7fb2336431da7964916e7b04144273e96c7efb47`; audit `a1a7ba84fae7a6e60aaccfce85b7ce412c637a91`; queue `cf6681bd281ce1f8d0087f83e3e514f0b44a01fc`; checker `bb8e0f7112baa4d15dcaa75773acd0bc826ac19c`. Exact-head CI pending.
- Verified exact-head passes: section 53 checker correction `bee1e7a455cafd712305da513aa3dd11a5432c80` (run `51636864691`); section 55 universal duties `9d74b288d318ae0618c460714bcbbd305644c7ed` (run `51637203315`).
- Next canonical source unit: section 57, National Assembly internal arrangements, proceedings and procedures. Preserve the permissive self-governance powers separately from mandatory rules concerning committee structure, minority participation, proportional party assistance and recognition of the Leader of the Opposition.


## Latest continuation — section 57

- Section 57(2)(b)–(d) now has open-domain party guarantees and countermodels for omitted minority committee participation, missing proportionate assistance, and failure to recognise the largest opposition leader. Code `ed8758403ae012143b9eb3962d73f56cff84d34e`; audit `e6e536325eb4d845b8c13fafe790109892b11a88`; queue `7e1d0bf620abe4fb861b75639207da8b9605aee2`; checker `c05b1d5556bd06566d6e67ecf76f218aa266e7ca`. Exact-head CI pending.
- Section 56 universal power/compulsion tranche is awaiting exact-head CI at checker commit `bb8e0f7112baa4d15dcaa75773acd0bc826ac19c`.
- Next canonical source unit: section 58, privilege. Separate speech freedom subject to rules, immunity for speech/material submitted or produced, derivative disclosure protection, legislative power to prescribe further privileges, and direct-charge remuneration.


## Latest continuation — section 58

- Section 58(1)(b) now represents the causal extension of parliamentary immunity over an open material domain: not only protected statements/productions/submissions, but every item revealed as a result. The civil/criminal, arrest/imprisonment and damages categories remain distinct. Code `6b71e0c809653e1520df147d85cc2bde34eddc03`; audit `39fa01c686ac04c370ccfaae7fb31f351fd36352`; queue `5653140b49a7c8de99e0618ed93c86258c4c5faf`; checker `65fb6e9dc6bb14ba2b5c8ccdc7c731e46669dae0`. Exact-head CI pending.
- Verified exact-head passes: section 56 `c718e78b936bfd02056136f23f82a1e0f5762b33` (run `51637825983`); section 57 `c05b1d5556bd06566d6e67ecf76f218aa266e7ca` (run `51638132274`).
- Next canonical source unit: section 59, public access and involvement in the National Assembly. Preserve mandatory public involvement/open-business duties, the two reasonable-measures powers, and the stricter reasonable-and-justifiable test for excluding the public/media from committee sittings.
