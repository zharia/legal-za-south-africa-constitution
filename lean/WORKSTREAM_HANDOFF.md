# Formalisation workstream handoff — 23 December 2026

## Purpose and operating instruction

This is the continuation brief for the next ChatGPT work session. The task is to complete the formalisation of the entire Constitution of the Republic of South Africa, 1996—not merely improve coverage registers or list future work.

Continue directly on master. Do not create branches or pull requests. Do not stop after one small change, and do not ask the user to say “continue”. Work through the ordered tasks, verify the work, update this handoff and the progress/audit records, and then proceed to the next task.

Do not claim the Constitution is fully formalised until every operative provision—including unnumbered text, schedules, transitional provisions and amendment/commencement effects—has been source-reconciled, semantically represented to an appropriate level, reviewed, and supported by successful exact-head CI. A Lean build alone is not legal completeness.

## Repository and current baseline

- Repository: zharia/legal-za-south-africa-constitution
- Branch: master
- Latest substantive code commit in this continuation: 8c64eb63f4223be368d85d90d3fa77f1a8cac26d (section 84).
- Latest audit commit in this continuation: 30a0acf97cefe50a99f76bcef435ca694eb4d644.
- Latest remediation-queue commit in this continuation: 51161db427058e7d384395c3640be68d30bee24c.
- Prior known verified baseline: 1ed3b266e0cbc3a3d709841ba795314b21e23ff8; Lean workflow 51413110160 and deploy workflow 51413111527 both completed successfully.
- The new section 83/84 commits are newer than that verified baseline. Their exact-head Lean CI is not yet verified. First inspect current master, then check the workflow run for the latest commit. Fix all build/guard failures before treating the new work as verified.
- No claim of full constitutional formalisation is warranted.

## Work just completed

### Chapter 5 — section 83

File: lean/SouthAfricaConstitution/Executive.lean

- Retained four distinct section 83 predicates: Head of State; head of the national executive; duty to uphold, defend and respect the Constitution; duty to promote national unity and what advances the Republic.
- Added countermodels proving that the two constitutional titles do not themselves entail either affirmative duty.
- Added independence results showing that satisfying the Constitution-respect duty does not entail the unity/advancement duty, and vice versa.
- Linked the declarations to all four clause rows in lean/CHAPTER5_CLAUSE_AUDIT.tsv and synchronized the matching Chapter 5 records in lean/CLAUSE_REMEDIATION_QUEUE.tsv.
- The provision remains PARTIAL. Do not invent a closed test for evaluative concepts such as “national unity” or “that which will advance the Republic”. Identify relevant binding Constitutional Court interpretation and distinguish legal standard from evidence-dependent application.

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

### Task 1: Complete a substantive section 85 audit and strengthen its Lean model

Relevant files:
- Source: en/05.md, section 85.
- Model: lean/SouthAfricaConstitution/Executive.lean, declarations ExecutiveFunction, section85ExecutiveFunctions, NationalExecutiveAuthority, NationalExecutiveAuthority.valid, and theorem section85_authority_is_vested_in_president.
- Audit: lean/CHAPTER5_CLAUSE_AUDIT.tsv, section 85 rows.
- Queue: lean/CLAUSE_REMEDIATION_QUEUE.tsv, chapter 5 / section 85.

Required work:
1. Read the complete current source text for section 85 and all existing model declarations and theorem dependencies.
2. Check every subsection and each of the five section 85(2) function classes against the model. Do not assume that a list of five constructors alone fully formalises the allocation of executive authority.
3. Explicitly model and prove: executive authority is vested in the President; it is exercised together with Cabinet; national legislation is implemented by the President unless the Constitution or an Act provides otherwise; policy development/implementation, departmental coordination, preparation/initiation of legislation and other constitutional/statutory executive functions are represented distinctly.
4. Add positive and negative countermodels for the “unless the Constitution or an Act provides otherwise” exception. Prove that the exception disapplies only the default implementation duty and does not silently erase the other listed functions or the vesting/exercise-with-Cabinet requirements.
5. Add direct theorem anchors for every operative subsection/clause, including the five listed executive functions. Avoid tautological proofs that merely restate a definition without exposing the constitutional consequence.
6. Check cross-references and relevant statutory/constitutional allocation before making claims about actual executive competence. Preserve unresolved questions rather than fabricating legal answers.
7. Update every section 85 audit row, synchronize matching remediation-queue rows, add a dated progress entry and update this handoff with actual commits and exact-head CI result.
8. Run and inspect exact-head Lean CI. Fix failures before moving on.

## Ordered continuation after section 85

Proceed sequentially through the remaining Chapter 5 provisions:

1. Section 86 — election of President: candidate must be a National Assembly member; election by Assembly; presiding officer; Schedule 3 Part A procedure; vacancy election deadline. Check timing, vacancy and election procedure as separate predicates.
2. Section 87 — assumption of office: five-day requirement, prescribed oath/affirmation, timing and relation to election.
3. Section 88 — term of office: two-term cap, partial term on filling a vacancy, correct counting of terms.
4. Section 89 — removal: grounds, supporting vote threshold, procedural distinction between removal and no-confidence, and consequences.
5. Section 90 — Acting President: succession order, eligibility, time limits and oath/non-repetition rules.
6. Sections 92–99 — accountability, Deputy Ministers, Cabinet appointment/removal and functions, Cabinet meetings/decisions, assignment/delegation and transfer of functions. Audit each subsection; do not conflate appointment, assignment, delegation and transfer.
7. Section 102 — no confidence: distinguish Cabinet-excluding-President and President motions, absolute majority, distinct legal consequences, and procedural scope.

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
