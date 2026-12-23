# Formalisation workstream handoff — 23 December 2026

## Purpose and operating instruction

This is the continuation brief for the next ChatGPT work session. The task is to complete the formalisation of the entire Constitution of the Republic of South Africa, 1996—not merely improve coverage registers or list future work.

Continue directly on master. Do not create branches or pull requests. Do not stop after one small change, and do not ask the user to say “continue”. Work through the ordered tasks, verify the work, update this handoff and the progress/audit records, and then proceed to the next task.

Do not claim the Constitution is fully formalised until every operative provision—including unnumbered text, schedules, transitional provisions and amendment/commencement effects—has been source-reconciled, semantically represented to an appropriate level, reviewed, and supported by successful exact-head CI. A Lean build alone is not legal completeness.

## Repository and current baseline

- Repository: zharia/legal-za-south-africa-constitution
- Branch: master
- Latest substantive code commit: 023bc6f5eddac32fd863dee754478ab93f8bdc33 (section 89; also includes corrected section 86/87/88 code).
- Latest audit commit: dadcd9da84a018087da535e26c787c5ed1b39ef3.
- Latest remediation-queue commit: 2278e1e0d63978d2e595d909bcfc3369322fb8a2.
- Latest progress-documentation commit: 61ea31a9debf76ec4805d70cd226e24a3ce8e171.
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

## Mandatory next task — start here

### Task 1: Complete section 90 — Acting President

Relevant files:
- Source: en/05.md, section 90.
- Model: lean/SouthAfricaConstitution/Executive.lean, ActingPresidentSource, actingPresidentOrder, ActingPresidentSuccession, ActingPresidentAuthority, and section90_* theorem anchors.
- Schedule 2: Schedule2PresidentOath and its officeholder binding for President/Acting President.
- Audit: lean/CHAPTER5_CLAUSE_AUDIT.tsv, section 90 rows.
- Queue: lean/CLAUSE_REMEDIATION_QUEUE.tsv, chapter 5 / section 90.

Required work:
1. Read all of section 90 and inspect the complete existing succession, authority, oath and repeat-oath models and their dependent proofs.
2. Verify the three triggers independently: President absent from the Republic; otherwise unable to fulfil presidential duties; vacancy in the office.
3. Verify the exact succession order: Deputy President; Minister designated by President; Minister designated by other Cabinet members; Speaker provisionally until the National Assembly designates another of its members. Ensure lower-priority sources cannot displace an available higher-priority source, and ensure the Speaker's authority ends on designation.
4. Verify subsection (2): an Acting President has the responsibilities, powers and functions of the President. Check whether the model distinguishes authority from eligibility/selection to act.
5. Verify subsection (3): the Schedule 2 oath/affirmation must be taken before assuming presidential responsibilities, powers and functions, and the officeholder must be Acting President.
6. Verify subsection (4): a person who has already sworn/affirmed as Acting President need not repeat the procedure for subsequent acting terms during the period ending when the next elected President assumes office. Do not extend this dispensation beyond that period or to a different person.
7. Add positive and negative countermodels for each trigger, each succession transition, premature/late oath, wrong oath officeholder, and repeated oath inside/outside the permitted period.
8. Update every section 90 audit row, synchronize matching queue rows, add a dated progress entry and update this handoff.
9. Run whole-project Lean CI and repository guards on the exact resulting head; fix failures before proceeding to section 92 (section 91 and 93 already have prior substantive models but still require any outstanding review).

## Ordered continuation after section 89

Proceed sequentially through the remaining Chapter 5 provisions:

1. Section 87 — assumption of office: five-day requirement, prescribed oath/affirmation, timing and relation to election.
2. Section 88 — term of office: two-term cap, partial term on filling a vacancy, correct counting of terms.
3. Section 89 — removal: grounds, supporting vote threshold, procedural distinction between removal and no-confidence, and consequences.
4. Section 90 — Acting President: succession order, eligibility, time limits and oath/non-repetition rules.
2. Sections 92–99 — accountability, Deputy Ministers, Cabinet appointment/removal and functions, Cabinet meetings/decisions, assignment/delegation and transfer of functions. Audit each subsection; do not conflate appointment, assignment, delegation and transfer.
3. Section 102 — no confidence: distinguish Cabinet-excluding-President and President motions, absolute majority, distinct legal consequences, and procedural scope.

For each section: read source → inspect current Lean model → identify missing/incorrect semantics → implement definitions/theorems/countermodels → update clause audit → synchronize queue → update lean/PROGRESS.md and this handoff → exact-head CI → continue.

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
