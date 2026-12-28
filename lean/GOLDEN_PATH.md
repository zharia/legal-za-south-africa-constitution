# Golden Path — complete constitutional formalisation

**Mission:** complete the faithful, source-traceable Lean 4 formalisation of the Constitution of the Republic of South Africa, 1996, including its operative amendments, schedules and annexures. This is the controlling execution plan for the repository. Work not advancing one of the gates below is out of scope.

## Governing rule

The enacted constitutional text is the canonical object. Formalisation must distinguish:

1. **Text** — the exact constitutional provisions, schedules, annexures and unnumbered operative text, including actors, powers, duties, permissions, prohibitions, conditions, exceptions, procedures, thresholds, deadlines and internal cross-references.
2. **Amendment state** — when each provision was inserted, substituted, amended, deleted, repealed or brought into force by an enacted constitutional amendment, including express savings and transitional effects.
3. **Source uncertainty** — conflicting or incomplete constitutional and amendment-source records, preserved as explicit unresolved facts rather than silently reconciled.
4. **Assumptions and dependencies** — facts or external-law matters that the Constitution itself references but that are not independently researched or formalised in this workstream.
5. **Derivation** — what follows from the foregoing textual premises, proved by Lean rather than asserted in commentary.

The active scope is limited to the Constitution and the eighteen enacted constitutional amendment Acts, and only to the provisions of those amendment Acts that alter the Constitution. All other Acts and instruments—including separate commencement proclamations, notices and errata—are excluded. A reference in constitutional or amendment text to another law or instrument is recorded only as a bounded textual dependency; its contents are not retrieved, researched or formalised. Proposed amendment Bills are not operative amendments. MODELLED means the stated source-bounded constitutional rule is represented and anchored; it does not certify legal advice, factual compliance or questions outside the constitutional text.

## Current baseline

- All fourteen chapter audits classify **1,579/1,579 numbered clauses MODELLED**.
- Canonical semantic inventory: **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED** across 1,700 clause/text records. The unassessed records are amendment/commencement notes, a structural caption and a superseded placeholder, not operative numbered clauses.
- All fourteen schedule/annexure source units are MODELLED, including Schedule 1's exact textual flag geometry and the historical Schedule 6A/6B lineages.
- Chapter 8: **124/124 MODELLED**; Sections 179–180 are closed. The other thirteen chapter audits are likewise fully modelled at numbered-clause level.
- Amendment replay: **101 effects across eighteen constitutional Amendment Acts**, each linked to its Amendment Act source. Commencement remains unresolved whenever the Amendment Act text itself does not establish it.
- The current exact-head CI is pending after the amendment-source scope reset, amendment-validator replacement, Schedule 1 witness and audit/documentation changes. The last verified baseline compiled all 37 Lean targets before the final integration edits.

The source inventory, clause audits, unnumbered register, amendment replay and their validators are the evidence for all status changes. Importing a module or passing CI does not establish semantic completeness.

## Ordered execution gates

### Gate 1 — freeze and validate the canonical source corpus

- Preserve the pinned English source snapshot and its manifest; never silently edit historical source text to resemble a later consolidation.
- Reconcile the Preamble, sections 1–243, every schedule and annexure, all suffix-bearing provisions, headings, paragraphs, tables, footnotes and unnumbered spans against authoritative constitutional source material.
- Keep known transcription/numbering defects explicit and source-bounded; do not reconstruct missing text from a Lean model.
- Maintain a single canonical provision reference for each source unit, including distinct references such as section 230A.
- **Exit condition:** every source span has a stable reference, exact source location, classification and source provenance; all source-index and generated-register checks pass.

### Gate 2 — complete semantic clause formalisation

This is the principal outstanding work and the immediate priority.

- Work through the Constitution in canonical order: Preamble; Chapters 1–14; Schedules 1–7; then their annexures and transitional material.
- For every subsection, paragraph, subparagraph, table row and operative unnumbered span, encode the complete source-bounded rule: the correct actor, normative force, subject, trigger, conditions, qualifications, exceptions, temporal limits, procedures, thresholds, consequences and cross-references.
- Replace chapter-level structural placeholders with operative predicates. A generic Boolean field or a module mapping is not enough where the source supplies a determinate rule.
- Add direct source-to-declaration links and theorem anchors for material rules. Prove non-trivial consequences and boundary cases; do not inflate proof counts with tautological restatements.
- Keep fact-dependent, evaluative and legally open elements as explicit inputs. Do not invent facts or decide open-textured standards by fiat.
- Upgrade a clause from PARTIAL only when its operative source content has been represented and the clause audit explains what remains outside the model.
- **Exit condition:** no constitutional source clause remains PARTIAL or UNASSESSED merely because it has not yet been semantically reviewed; every remaining limitation is a specific external fact, legal interpretation, source-access or current-law issue rather than an unformalised textual rule.

### Gate 3 — complete schedules, annexures and temporal provisions

- Formalise the full operative content of Schedules 1–7 and Annexures A–D, including all table entries, formulae, cross-references, exceptions and temporal effects.
- Preserve repealed schedules as historical source records; do not model them as current operative provisions.
- Reconcile every map-sheet and map-reference entry expressly incorporated into Schedule 1A against the constitutional schedule source. Do not substitute modern boundaries or introduce external map data as a new legal source.
- Complete Schedule 6's clause-level and temporal semantics, including the detailed Annexure A–D edge cases and savings effects.
- Model Schedule 7's own enumerated repeal text and its constitutional interaction with sections 242–243 and Schedule 6. Do not research the repealed Acts themselves; record only the repeal effect expressed by the Constitution.
- **Exit condition:** each schedule/annexure source unit has a reviewed model or a precise, bounded reason why its legal effect depends on unavailable external evidence; all schedule coverage and source-reference validators pass.

### Gate 4 — replay the amendment history into the model

- Start from the pinned enacted source baseline and replay all eighteen enacted constitutional amendment instruments chronologically.
- For every affected provision, represent insertion, substitution, deletion, repeal, commencement, delayed commencement, savings and transitional effects.
- Reconcile the final model against the pinned constitutional text and the enacted Amendment Act text only. If commencement depends on a separate instrument, leave the date unresolved.
- Keep pending amendment Bills separate from enacted law; do not change operative models merely because a Bill proposes a change.
- Preserve any commencement condition delegated by an Amendment Act to a separate instrument as unresolved; do not retrieve or analyse that instrument.
- **Exit condition:** every amendment effect has a provision-level concordance to the affected Lean declarations and current text; no amendment is treated as operative solely from assent or a stale consolidated PDF.

### Gate 5 — resolve constitutional internal references and textual dependencies

- Reconcile every cross-reference between constitutional sections, schedules, annexures and transitional provisions. References to other laws remain bounded textual dependencies; their contents are not examined.
- Represent references to ordinary legislation or external facts only as typed, bounded dependencies where the Constitution expressly uses them; do not research or model the external law or facts.
- Keep unresolved wording, source conflicts, missing amendment records and ambiguous temporal effects explicit. Do not resolve them by importing judicial doctrine, commentary or statutory interpretation.
- **Exit condition:** every internal constitutional cross-reference used by a model resolves to the correct constitutional provision or schedule; every external reference is bounded and does not become an independent workstream; all unresolved source questions are visible.

### Gate 6 — strengthen proof quality and global consistency

- Audit axioms, imported dependencies, theorem assumptions and the Lean trusted computing base.
- Generate the declaration-level dependency graph and distinguish substantive derivations from definitional restatements.
- Extend negative consistency tests so conclusions cannot be derived when necessary premises are absent.
- Test constitutional supremacy/invalidity, institutional competence, allocation of powers, rights application/limitation, emergency powers, amendment procedures, entrenchment and intergovernmental relationships.
- Check cross-module consistency without presuming the constitutional text itself is contradiction-free.
- **Exit condition:** no sorry, admit, project axioms or unsafe escape hatches; all proof and dependency guards pass; the remaining assumptions are explicit and justified.

### Gate 7 — final audit, independent review and release

- Regenerate all coverage reports and confirm source-to-model, audit-to-queue and declaration-reference parity.
- Run the complete pinned Lean build and every repository integrity guard.
- Publish a reproducible proof-status report that distinguishes source coverage, semantic formalisation, theorem verification, amendment currency, interpretation and factual application.
- Complete a source-to-model review against the Constitution and enacted constitutional amendment texts; record any questions requiring later legal review as outside this workstream.
- Record all residual limitations explicitly. Do not claim that Lean proves legal correctness or real-world compliance.
- **Exit condition:** every preceding gate is closed or has a formally accepted, narrowly bounded external dependency; the project status and public documentation accurately reflect that position.

## Work selection rule

At any point, work on the earliest open gate in the ordered sequence. Within Gate 2, take the next uncompleted source unit in constitutional order and complete its operative semantics before opening another topic. Do not start a new research branch, broaden an inventory, refactor unrelated infrastructure, or revisit a completed proposition unless a concrete source or validation defect requires it.

A CI failure is a defect to diagnose and repair when it blocks the formalisation path. A successful CI run validates the checked artefacts; it does not itself close a legal or semantic gate.

## Explicit exclusions

The following do not constitute the project objective and must not displace the Golden Path:

- indiscriminate Gazette or case-law discovery without a provision-specific formalisation need;
- exhaustive current-law or factual-compliance research where the immediate task is to encode the constitutional text;
- new infrastructure, parallel workstreams, speculative features or unrelated website changes;
- treating a declaration, heading index, module import, audit row or successful build as proof that a clause is fully formalised;
- promoting PARTIAL or UNASSESSED records without source-bounded semantic work.

## Controlling records

- FORMALIZATION_STATUS.md — status checklist and chapter-level formalisation gates.
- PROGRESS.md — chronological record of completed work and validation.
- PROVISION_COVERAGE.md, COVERAGE_REPORT.md, CLAUSE_COVERAGE.tsv — source and semantic coverage.
- CHAPTER*_CLAUSE_AUDIT.tsv and CHAPTER*_REMEDIATION_QUEUE.tsv — clause-level model and remediation evidence.
- SCHEDULE_COVERAGE.tsv and schedule audit records — schedules and annexures.
- SOURCE_MANIFEST.tsv, AMENDMENT_REGISTER.md, AMENDMENT_COMMENCEMENT_AUDIT.md, CURRENT_LAW_SOURCE_AUDIT.md — provenance and legal currency.
- BUILD_AND_TRUST.md, THEOREM_DEPENDENCIES.md — proof integrity and trust boundary.

**Current execution position (27 December 2026):** Gate 1 remains subject to the recorded source defects. The sequential source pass has completed sections 1–82 at source-bounded semantic scope. Sections 77–80 are MODELLED, and the unnumbered operative provisions in sections 67, 81 and 82 are reconciled between the Chapter 4 audit and unnumbered source register. Sections 83–90 are now MODELLED at source-bounded textual scope. Section 83 preserves the two presidential titles and five duties with omission countermodels and bounded EFF v Speaker interpretation. Section 84 distinguishes express entrustment from Chonco's narrow auxiliary-power route and formalises the bounded pardon doctrine. Section 85 exhaustively enumerates the five collective executive-function classes, their conditions and the local implementation exception. Section 86 models both first-sitting and vacancy elections and both Schedule 3 single-candidate and contested processes. Section 87 models cessation of Assembly membership, the five-day assumption deadline and the full Schedule 2 oath/affirmation alternatives. Section 88 models term commencement/termination, the two-term ceiling and the vacancy-period exclusion. Section 89 models the three exhaustive removal grounds, two-thirds threshold, optional removal and ground-specific consequences. Section 90 models all four acting-President succession tiers, activation triggers, the provisional Speaker endpoint, presidential powers and same-period oath non-repetition. Their audit rows are MODELLED and their remediation entries have been removed; aggregate coverage and generated-report guards are synchronised. Section 91 is the next Gate 2 target. Sections 91–102 remain PARTIAL. Gates 3–7 remain open, including amendment/commencement reconciliation, schedules/annexures, interpretation, current-law verification and independent legal review. Section 161 remains a bounded Chapter 7 dependency, not the controlling workstream.


## 26 December 2026 — active gate checkpoint

The sequential source pass is at Section 90. Workflow 8099 built all 37 Lean targets and passed the source, coverage, amendment, schedule, chapter-audit and generated-report checks, but failed the remediation-queue parity check for the evidence-gap field of Section 90 clause 90(1). That single field has been aligned verbatim with its audit counterpart in commit `b34defa8b90908cd5c1ac212ea33c01df89efaab`. Exact-head CI on the corrected commit is the immediate blocking action. Do not start Section 91 until it passes. Then proceed in source order and keep the Cabinet model's appointment categories distinct, especially the absence of a numerical cap for Ministers selected from the Assembly and the express maximum of two from outside it.


## 26 December 2026 — Section 90 remediation trace: column-level correction

- Exact-head workflow 8105 built all 37 Lean targets and passed source, coverage, amendment, schedule, unnumbered-source, chapter-audit and report-reproducibility checks. It still failed the remediation parity guard for Section 90(1)(1), because the queue's evidence-gap field (queue column 10) did not equal the corresponding audit evidence-gap field (audit column 9).
- The earlier correction had targeted the wrong queue field; the mismatch was therefore not resolved. Corrected the precise queue field by copying the Section 90(1)(1) audit evidence-gap value verbatim, preserving the queue summary, declaration references, legal-currency status, task, evidence and OPEN status. Commit `355233e2b37a8e55ddc84abf36d534473ab2705f`.
- This is a trace-data correction only; no Lean semantics or audit classifications changed. The next push-triggered exact-head workflow must pass before Section 90 can be closed or Section 91 model code is committed.
- Section 91 source audit is prepared from `en/05.md`: Cabinet membership; presidential appointment, allocation of powers/functions and dismissal; Deputy President selection restricted to Assembly members; any number of Ministers from Assembly; maximum two Ministers from outside Assembly; appointment of a Cabinet member as leader of government business in the Assembly; and the Deputy President's duty to assist the President. These are separate constraints, not a single undifferentiated Cabinet predicate.


## 26 December 2026 — execution frontier supersedes the earlier Section 90 checkpoint

The earlier Section 90 checkpoint above is retained as historical progress, but it is no longer the active frontier. The sequential source review has since advanced through Chapter 6 and Chapter 7, and the latest substantive Chapter 7 work is Sections 155–161. Section 155 preserves separate national and provincial establishment responsibilities; Section 156 makes assignment conditional on all three constitutional predicates and requires both spheres' agreement, conditions and joint assignment; Section 160 separates quorum, ordinary voting, alternative thresholds and the by-law majority-of-all-members rule; Section 161's unnumbered source span U062 distinguishes the Constitution's permissive national-framework rule from the statutory minimum and interim default in Municipal Structures Act 117 of 1998 s 28.

The corrected Section 155–156/160 code passed all 37 Lean targets and repository guards in exact-head workflow 51971957684 on commit 28f55e1291b2bf1a8cbd02c28220d5fd26efc8bb. U062's source-register mapping and the documentation were then updated; exact-head CI for the resulting documentation head is required before declaring that synchronised head verified. The measured coverage remains 630 MODELLED, 990 PARTIAL and 80 UNASSESSED across 1,700 canonical records. The next sequential Gate 2 source target is Section 165. Gate 3 schedules/annexures, Gate 4 provision-level amendment concordance, Gate 5 doctrinal/current-law dependencies, Gate 6 proof/dependency audit and Gate 7 independent review remain open. No claim of complete constitutional formalisation is made.


## 26 December 2026 — Section 165–166 sequential checkpoint

The Section 165 source clauses have been decomposed into actor-specific non-interference, the two means and five ends of the State assistance/protection duty, two order-recipient classes, and the Chief Justice's headship and norms/standards responsibilities. The Section 166 model now preserves the five source categories while separately representing the paragraph (c) statutory high-court-of-appeal conditions and the paragraph (e) Act-established/recognised residual-court route. The accessibility omission, qualifying-appeal boundary and residual-court inclusion rules have explicit proof witnesses/countermodels. Their audit and remediation rows have been synchronised. Section 165 code 32d03530963b6b6bfd0177b81eb1965a9c231d5a compiled; Section 166 code c7d18242fca93c778aec68713ecdd2a97c75ff3e. Exact-head CI after the complete Section 165–166 audit, queue and documentation updates remains pending.

The current Gate 2 frontier has advanced through Chapter 11, Section 210. Chapter 11's 72 clause-audit entries remain PARTIAL / HISTORICAL_SOURCE_ONLY despite targeted refinements to Sections 199, 206 and 210. The measured canonical coverage remains 630 MODELLED, 990 PARTIAL and 80 UNASSESSED records. The next sequential target is Chapter 13, Section 219. The project is not complete: source-current-law reconciliation, schedules/annexures, provision-level amendment replay, interpretation dependencies, proof-dependency review and independent legal review remain open.


## 26 December 2026 — Sections 167–172 verified; Section 174 is next

Sections 167–172 have been refined at source-bounded scope. The Section 167 model no longer imports the four-prior-judges rule from section 174(5); Section 168 distinguishes appeals, connected issues and statutory referrals; Section 169 follows the enacted Seventeenth Amendment Act text for Division seats and jurisdiction while preserving the pinned transcription discrepancy; Section 170 models all courts outside sections 167–169 and the lower-status restrictions; Section 171 keeps the two national-law requirements distinct; and Section 172 models invalidity, discretionary remedies, superior-court order authority, referral, interim relief/adjournment and direct appeal/application routes.

Exact-head workflow 51974983801 passed all 37 Lean targets and repository integrity checks on 7c349f89e95696cbe112be0ea0eafbf47bb604ca. The subsequent documentation updates require their own exact-head verification. Coverage remains 630 MODELLED, 990 PARTIAL and 80 UNASSESSED; no completion or current-law claim is made. The next Gate 2 source target is Section 174, followed by the remaining Chapter 8 provisions and later chapters/schedules under the canonical order.


## 26 December 2026 — Section 174 refinement; Section 175 next

Section 174 now represents the JSC Constitutional Court nominee-list requirement as exact arithmetic (appointments + 3), with arbitrary-count and under/over-list witnesses. A separate consultation model identifies the President acting as head of the national executive and keeps the Chief Justice/Deputy Chief Justice route (JSC plus National Assembly party leaders) distinct from the SCA leadership route (JSC consultation). Existing Section 174 conditional supplementation, qualifications/citizenship, representivity consideration, other-court JSC advice, other judicial officer fairness and oath rules remain in place.

The Section 174(3) and 174(4)(a) audit/queue rows are synchronised; all eight Section 174 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Code commit edd3ca016a38ef2dd3b129df7fe110f241b94382; audit 516007959842a5978c2ac8db6cfbf36befc00a37; queue d7ce81db2fbb05413a003d80597dbd3c0eaa4323. Exact-head verification is pending. Sections 175–178 have been reviewed and refined. Section 175's acting senior-court appointment is modelled as a permissive presidential power with vacancy/absence and recommendation/concurrence conditions, not a duty; Section 174(4) eligibility applies only to an acting Deputy Chief Justice. Section 176 includes explicit remuneration non-reduction witnesses. Section 178 models the justice Cabinet member's designated alternate and conditional Judge President/Premier alternates for Division-specific matters. Audit/queue links are synchronised; exact-head CI is pending. Section 179 has been refined with explicit NDPP appointment capacity (President acting as head of the national executive), a positive/negative appointment witness pair, and a discretionary review witness plus a countermodel for omitting representations from a relevant party. Audit/queue links are synchronised; exact-head CI is pending. Section 180 now expresses residual legislative competence as conditional on the matter concerning administration of justice and not being dealt with in the Constitution, while separating legislative permission from enactment. Positive and negative witnesses and the audit/queue update are in place. The Chapter 8 Sections 165–180 sequence has been reviewed, but records remain PARTIAL / HISTORICAL_SOURCE_ONLY and are not legally complete. Exact-head CI is pending. Section 181 now quantifies the common independence, protection, non-interference and accountability guarantees over all six institutions, with a universal theorem and consistency witness. Existing negative witnesses remain; audit/queue rows are synchronised. Section 184 proof repairs are recorded. Exact-head CI is pending. Section 182 now expressly requires national-legislation regulation of the Public Protector's three primary powers, with a negative witness for missing regulation and a positive no-exercise witness. Audit/queue rows are synchronised; exact-head CI is pending. Section 183's seven-year non-renewable tenure is represented. Section 184 now models the statutory-regulation and functional-necessity qualifications on the Human Rights Commission's powers, with separate negative witnesses and updated audit/queue rows. Exact-head CI pending. Sections 185–187 now have explicit boundary witnesses for statutory regulation, functional necessity and the CRL Commission's broad community/gender composition requirements. No numerical quota was invented. Audit/queue links are synchronised; Section 182 proof projections have been repaired after its new statutory-regulation field. Exact-head CI pending. Proceed in canonical order to Chapter 5, Section 83. Chapter 11's targeted refinements are recorded in PROGRESS.md; all Chapter 11 audit classifications remain PARTIAL pending fuller semantic and legal review.

## 27 December 2026 — Chonco interpretive close-out

Section 84(1) now models both express constitutional/statutory entrustment and the narrow auxiliary-power route recognised in Chonco [2009] ZACC 25: an assigned constitutional/statutory function and reasonable necessity to fulfil it. Separate countermodels reject necessity without assignment and assignment without reasonable necessity. The Head-of-State and head-of-national-executive dimensions remain distinct.

The pardon doctrine is bounded to the Court's holdings on no entitlement to a pardon outcome, a right to a rational/lawful/good-faith/diligent/timely decision, President-only final responsibility, and auxiliary/non-binding/bypassable preparatory advice. The Section 84/85 President-alone versus collective-Cabinet distinction is explicit. The Section 84/85 audit and case-law register now link these propositions. Section 85 remains the next canonical target; its seven rows remain PARTIAL pending exact-head close-out and doctrinal review. Gates for amendment/commencement reconciliation, schedules/annexures, current law, precedent coverage and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–91 are now MODELLED at source-bounded textual scope. Sections 87–90 cover presidential assumption, term, removal and acting-presidency; Section 91 covers Cabinet composition, presidential appointment/assignment/dismissal, Deputy President eligibility and assistance, the leader-of-government-business membership condition, and the separate numerical treatment of Ministers selected from within and outside the Assembly. Chapter 5 stands at 51 MODELLED / 46 PARTIAL. The next canonical target is Section 92. All classifications remain HISTORICAL_SOURCE_ONLY; amendment/commencement reconciliation, implementing legislation, current-law analysis, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–92 are now MODELLED at source-bounded textual scope. Section 91 formalises Cabinet composition and Minister selection; Section 92 separately formalises conditional responsibility for assigned functions, collective and individual parliamentary accountability, constitutional conduct and full/regular reporting. Chapter 5 stands at 56 MODELLED / 41 PARTIAL. The next canonical target is Section 93. Amendment/commencement reconciliation, implementing legislation, current-law analysis, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–93 are now MODELLED at source-bounded textual scope. Section 92 captures conditional responsibility for assigned functions, collective and individual parliamentary accountability, constitutional conduct and full/regular reporting. Section 93 captures Deputy Minister appointment/dismissal, the assistance purpose, separate numerical treatment of Assembly and outside-Assembly appointees, and conditional accountability for outside appointees. Chapter 5 stands at 60 MODELLED / 37 PARTIAL. The next canonical target is Section 94. Amendment/commencement reconciliation, implementing legislation, current-law analysis, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–94 are now MODELLED at source-bounded textual scope. Section 94 completes the post-election continuity rule for the Cabinet, Deputy President, Ministers and Deputy Ministers, ending when the next elected President assumes office. Chapter 5 stands at 61 MODELLED / 36 PARTIAL. The next canonical target is Section 95. Amendment/commencement reconciliation, implementing legislation, current-law analysis, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–95 are now MODELLED at source-bounded textual scope. Section 95 links the Deputy President, Ministers and Deputy Ministers to the correct Schedule 2 office-specific oath/affirmation commitments and requires completion before functions begin. Both oath and solemn-affirmation forms have positive witnesses. Chapter 5 stands at 62 MODELLED / 35 PARTIAL. The next canonical target is Section 96. Schedule 2 current-law and commencement reconciliation, factual event evidence, applicable legislation, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–96 are now MODELLED at source-bounded textual scope. Section 96 distinguishes the statutory ethics-code requirement, paid-work prohibition, inconsistent-conduct prohibition, conflict-risk prohibition, and all four uses of office/information to enrich oneself or improperly benefit another person. Its subject domain is explicit. Chapter 5 stands at 67 MODELLED / 30 PARTIAL. The next canonical target is Section 97. Detailed ethics-code content, applicable legislation, current-law status, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–97 are now MODELLED at source-bounded textual scope. Section 97 formalises the two distinct presidential transfer routes and preserves the permissive nature of the power: non-exercise remains valid, while an actual transfer requires the appropriate source entrustment, Cabinet-member recipient and presidential proclamation. Chapter 5 stands at 70 MODELLED / 27 PARTIAL. The next canonical target is Section 98. Applicable legislation, proclamation facts, current-law analysis, binding precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–98 are now MODELLED at source-bounded textual scope. Section 98 explicitly requires source/recipient distinction, the source member's absence or inability, and a Cabinet-member recipient; it also preserves the permissive nature of the power by allowing non-exercise. Chapter 5 stands at 71 MODELLED / 26 PARTIAL. The next canonical target is Section 99. Factual absence/inability, actual identity and assignment validity, current-law analysis, precedent and independent legal review remain open.

## 27 December 2026 — Chapter 5 sequential formalisation position

Sections 83–99 are now MODELLED at source-bounded textual scope. Section 99 preserves both inter-sphere recipient classes and all conditions on an actual assignment: Act basis, agreement, statutory consistency and presidential proclamation. The permissive nature of the power is preserved by a valid non-exercise route. Chapter 5 stands at 75 MODELLED / 22 PARTIAL. The next canonical target is Section 100. Enabling legislation, party capacity, proclamation facts, current-law analysis, precedent and independent legal review remain open.

## 27 December 2026 — Section 100 in-progress position

Section 100 remains PARTIAL pending a complete clause-by-clause close-out. Its current Lean model already represents the source-bound provincial executive failure, the constitutional/legislative obligation source, appropriate intervention steps, directive description, the four enumerated assumption grounds and necessity, the conditional 14-day NCOP notice, the 180-day approval/disapproval termination rules, regular NCOP review, the separate permissive recommendation power, and permissive national process regulation. This pass adds an explicit intervention-authority wrapper (non-exercise remains valid), positive witnesses for each of the four subsection (1)(b) grounds, a countermodel for an unsatisfied selected ground, the inclusive day-14 notice boundary and a day-15 countermodel, and an explicit directive-description projection. The model remains HISTORICAL_SOURCE_ONLY; the evidence for an actual provincial failure, the existence/content of the obligation, the appropriateness/necessity of steps, real notice and NCOP decisions, enabling legislation and current-law/precedent analysis remain external.

Do not promote the Section 100 audit rows until the clause-level validator, generated coverage report and exact-head Lean CI agree. Section 101 follows once Section 100 is closed.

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


## 27 December 2026 — Section 104 provincial legislative authority formalisation

- Expanded `ProvincialLegislatureGeneralPowers` so Section 104(1)(b)'s four jurisdictional routes are represented independently: Schedule 4 matters; Schedule 5 matters; matters outside those schedules expressly assigned by national legislation; and matters for which the Constitution envisages provincial legislation. The model no longer leaves these four operative categories implicit inside a generic legislative-authority label.
- Added extraction theorems for each route and a combined theorem proving that a valid model preserves all four without collapsing their distinct predicates.
- Added explicit extraction for the provincial legislature's municipal legislative-power assignment and for the two separate Section 104(5) recommendation grounds. Existing coverage preserves provincial-constitution conditionality, the two-thirds province-name request threshold and vote ceiling, and the Schedule 4 incidental/necessary classification.
- Promoted all 12 Section 104 clause-audit rows to MODELLED at source-bounded textual scope, strengthened their operative assessments and limitations, removed the corresponding 12 open remediation rows, and extended the Chapter 6 validator to enforce the Section 104 model's required declarations.
- Chapter 6 now has 26 MODELLED / 262 PARTIAL numbered clauses if the exact-head checks pass. All remain HISTORICAL_SOURCE_ONLY; this is not current-law certification.
- Outstanding dependencies include the authoritative Schedule 4/5 classification, provincial constitutions and national assignment instruments, municipal delegation instruments, implementing legislation, binding precedent, factual application and independent legal review. The generated coverage report and aggregate guards still require regeneration/synchronisation after this close-out.

Next canonical target: Section 105, composition and election of provincial legislatures.

- The first Section 104 validator run correctly rejected a too-global declaration requirement applied to every clause row. The validator now checks the declarations appropriate to each exact clause path, and subsection (1)(a)'s provincial-constitution power has its own extraction theorem.

- The source-to-register generator was synchronised with the Section 104 audit promotion: all twelve Section 104 source spans are now MODELLED in CLAUSE_COVERAGE.tsv. Aggregate semantic counts are 865 MODELLED / 755 PARTIAL / 80 UNASSESSED (1,700 records); the chapter audit totals are 824 MODELLED / 755 PARTIAL across 1,579 numbered clauses. The coverage-report generator now includes both Chapter 6 classes and the Section 104 narrative.


## 27 December 2026 — Section 105 provincial legislature composition and election

- Strengthened `ProvincialLegislatureElection` to distinguish the fact of members being elected under the system from the system's express characteristics: national prescription, the province's segment of the common voters roll, minimum voting age 18, and general proportionality.
- Section 105(2) separately represents the 30–80 membership interval, the permission for provincial membership numbers to differ, and the requirement that each number be determined by a formula prescribed by national legislation.
- Added extraction theorems, compliant witnesses at both 30 and 80 members, countermodels for 29 and 81 members, and a countermodel for a voting-age threshold below 18.
- Promoted all six Section 105 clause-audit rows to MODELLED, removed the six corresponding remediation entries, extended the Chapter 6 validator with clause-specific declaration requirements, and updated the generated source register and coverage report.
- Chapter 6 now stands at 32 MODELLED / 256 PARTIAL. Aggregate semantic inventory: 871 MODELLED / 749 PARTIAL / 80 UNASSESSED (1,700 records). Numbered-clause audit inventory: 830 MODELLED / 749 PARTIAL (1,579 clauses). All classifications remain HISTORICAL_SOURCE_ONLY.
- National electoral-system and membership-formula legislation, actual electoral administration, common-roll evidence, current-law verification, precedent and independent legal review remain external.

Next canonical target: Section 106, provincial legislature membership and eligibility.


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


### Section 187–188 close-out (provisional pending CI)

- Added a complete positive Section 187 witness for both mandatory gender-equality objects and all seven enumerated powers. Added separate countermodels for omission of either object and each power; preserved the non-compulsory exercise rule, statutory-regulation and functional-necessity conditions, and conditional additional powers.
- Added a complete Section 188 mandatory audit/report witness and countermodels for omission of the national/provincial, municipal and other statutorily required classes. Formalised both alternative discretionary-audit gateways, their statutory qualification, the audit-and-report requirement, public reporting and conditional submission to prescribed authorities.
- Promoted all 12 numbered records in Sections 187–188 to MODELLED in the Chapter 9 audit and canonical clause coverage; removed their 12 remediation rows. The Chapter 9 validator now requires the clause-specific proof declarations.
- Chapter 9 is provisionally 53 MODELLED / 31 PARTIAL. The global semantic inventory is 1,407 MODELLED / 213 PARTIAL / 80 UNASSESSED; numbered clause records are 1,321 MODELLED / 258 PARTIAL. These totals are source-classification counts, not a claim of legal currency.
- Reconciled a generator defect: standalone unnumbered records must derive semantic status from the unnumbered source register, while overlapping numbered spans retain their clause-audit status. The report generator now computes the same effective totals as the independent coverage checker.
- Exact-head Lean and repository-guard validation is pending. Next source unit: Section 189, then the remaining Chapter 9 provisions in constitutional order.


### Chapter 9 close-out — 28 December 2026

- Sections 187–188 were expanded from section-level linkage into clause-specific formalisation. Section 187 now has a complete positive witness, separate countermodels for both mandatory objects and all seven enumerated powers, proofs for statutory regulation and functional necessity, and a conditional additional-powers rule. Section 188 now has a complete mandatory audit/report witness, class-specific omissions, both alternative discretionary-audit gateways, the legislative qualification, reporting/publication and conditional additional-authority submission.
- Section 190 now separately proves election management, free/fair quality, the prescribed result period, its reasonably-short condition and observance, all integrated with the Electoral Commission's declaration duty. Additional powers remain conditional on national legislation.
- Section 193 now represents the baseline citizenship/fitness requirements, conditional additional qualifications, broad race/gender considerations without inventing quotas, Auditor-General specialist due regard, the five named presidential appointment targets, proportional committee nomination, the 60% and majority thresholds, and optional civil-society involvement.
- Section 194 now has positive witnesses for all three removal grounds and office-specific vote thresholds, with countermodels for missing/mismatched committee findings, threshold failures, invalid presidential removal and suspension before proceedings begin.
- The Chapter 9 audit, proof-enforcing validator, canonical coverage register, remediation queue, coverage checker, report generator and generated report have been advanced together. Chapter 9: 84 MODELLED / 0 PARTIAL. Global semantic inventory: 1,438 MODELLED / 182 PARTIAL / 80 UNASSESSED; numbered records: 1,352 MODELLED / 227 PARTIAL.
- Sections 183, 189, 191 and 192 remain separately reconciled unnumbered provisions; the pinned source's misnumbered Broadcasting Authority heading is preserved as a source defect, not silently corrected.
- Latest exact-head CI is pending. Do not treat the new Section 187–194 proof sets as verified until Lean and all repository guards pass. Next in constitutional order: Chapter 10, Section 195.


## Verified baseline — 28 December 2026

Exact-head workflow 10202 passed all 37 Lean targets and repository guards on commit `2644484d3eba6d2774cbfe4638e26eae23ddf96b`. Chapters 8 and 9 are closed at numbered-clause level (124/124 and 84/84 MODELLED respectively). The canonical semantic inventory is 1,456 MODELLED / 164 PARTIAL / 80 UNASSESSED. The next unfinished numbered unit is Section 196. The amendment replay validates 101 recorded effects across all eighteen enacted constitutional amendment Acts; full provision-by-provision concordance remains open.


## Section 196 model refinement — 28 December 2026

The commissioner model now represents the constitutional "a woman or a man" eligibility description, the three alternative removal grounds as separate predicates, the relevant legislative committee finding, strict-majority removal resolutions, and the separate national Assembly and provincial Premier-notification routes to mandatory presidential removal. Positive and negative witnesses cover the newly separated conditions. The Lean proof code passed workflow 10210; the 41-row audit/coverage/queue/report integration is the current exact-head acceptance task. Section 197 is next.


## Chapter 10 close-out — 28 December 2026

Sections 195, 196 and 197 now have 63/63 numbered records MODELLED. Section 197's model was rewritten to match the constitutional text exactly, removing imported criteria not stated in that section and splitting the political-neutrality and provincial-responsibility limbs. The current provisional semantic inventory is 1,501 MODELLED / 119 PARTIAL / 80 UNASSESSED. Workflow 10237 compiled all 37 targets and passed the Chapter 8–10 clause validators; a stale report summary was corrected and exact-head verification is pending. Section 198 is next.


## Current execution checkpoint — 28 December 2026

- All fourteen chapter audits classify all **1,579 numbered constitutional clauses as MODELLED**. The current semantic inventory is **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED** across 1,700 indexed clause/text records. The 80 unassessed records are 78 amendment/commencement provenance annotations, one structural caption and one superseded placeholder; they are not operative constitutional rules.
- The Preamble's eleven source records are MODELLED. The unnumbered operative-text register has 44 source-to-model reconciliations (three overlap numbered clause spans), plus the source metadata, structural and superseded classifications.
- Schedule 1A has been advanced to MODELLED at constitutional-reference level: nine provinces, 52 distinct map identifiers, the Thirteenth Amendment substitutions for Eastern Cape/KwaZulu-Natal and Sixteenth Amendment reference substitutions for Gauteng/North West. The referenced map sheets and their geometry are excluded as external documents.
- Schedule 3's thirteen Part A/Part B items have been advanced to MODELLED. Proofs cover all eight office/forum routes; nomination, acceptance and signature conditions; the single/contested election branches; majority declaration; lowest-candidate elimination and its well-founded finite measure; the final-two seven-day meeting; the Chief Justice's four rulemaking subjects; the exact ten-delegate quotient/remainder; residual-seat priority; and the Fourteenth Amendment's distinct new-party and equal-vote tie-breaks.
- A source discrepancy is now explicit: the pinned consolidated Markdown transcription of Schedule 3 Part B item 3 omits the qualifying-new-party democratic exception printed in section 5(a) of the Fourteenth Amendment. The model retains the enacted amendment text and records the transcription discrepancy; it does not silently rewrite the pinned source.
- Exact-head CI for the Schedule 1A and Schedule 3 changes is pending. The previous exact-head run compiled all 37 Lean targets and passed every Chapter 1–14 clause validator, amendment replay and source-annotation validation; it then failed only because the generated coverage report was stale. The report was corrected and the new schedule work is being verified.
- **Next task:** complete Schedules 4 and 5 at exact catalogue-and-qualification level, without importing external statutory scope or dispute doctrine. Then proceed through Schedule 6 Annexures A–D, Schedule 7, Schedule 1's remaining visual/text boundary, and amendment-to-final-text concordance.



## Current execution checkpoint — 28 December 2026

- All fourteen chapter audits classify all **1,579 numbered constitutional clauses as MODELLED**. The canonical semantic inventory is **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED** across 1,700 indexed clause/text records. The 80 unassessed records are amendment/commencement annotations, one structural caption and one superseded placeholder—not operative constitutional clauses.
- The Preamble's eleven source records are MODELLED. The unnumbered operative-text register has 44 source-to-model reconciliations, three of which overlap numbered clause spans.
- Schedule 1A is MODELLED at constitutional-reference level: nine provincial groups, 52 distinct map identifiers, and the Thirteenth/Sixteenth Amendment reference substitutions. The referenced map sheets and their geometry are external and excluded.
- Schedule 3's thirteen Part A/Part B items are MODELLED: eight office/forum routes; nomination, acceptance and signature conditions; single/contested branches; majority declaration; finite lowest-candidate elimination; final-two seven-day meeting; all four Chief Justice rulemaking subjects; exact ten-delegate formula; residual allocation priority; and the Fourteenth Amendment's new-party/equal-vote tie-breaks.
- Schedules 4 and 5 are now MODELLED at exact catalogue-and-qualification level: all 48 Schedule 4 and 35 Schedule 5 functional areas are enumerated, complete, duplicate-free and bounded by the express constitutional exclusions. The scope of a concrete functional area remains an input; no external legislation or case law is used to enlarge the model.
- A source discrepancy is recorded: the pinned consolidated Markdown transcription of Schedule 3 Part B item 3 omits the qualifying-new-party democratic exception printed in section 5(a) of the Fourteenth Amendment. The model retains the enacted amendment text and does not silently rewrite the pinned source.
- Exact-head CI for the Schedule 1A, Schedule 3 and Schedule 4–5 changes is pending. The previous exact-head run compiled all 37 Lean targets and passed the fourteen chapter validators, amendment replay and source-annotation checks; it then failed only because the generated coverage report was stale. That report was corrected; the current schedule changes are being verified.
- **Next task:** complete Schedule 6 Annexures A–D at source-text level, then Schedule 7 and the lifecycle records for repealed Schedules 6A/6B. Schedule 1's remaining visual/text boundary and amendment-to-final-text concordance follow.



## Current execution position — 28 December 2026

- Section 179: 18/18 numbered records provisionally MODELLED; exact-head CI pending.
- Section 180: 4/4 numbered records MODELLED.
- Schedule 7: 11/11 entries provisionally MODELLED at exact constitutional catalogue scope; no listed Act's contents are modelled.
- Schedule 3: proof corrections committed after CI exposed forward-reference and dependent-proof defects; exact-head verification pending.
- Schedule 6 Annexures A–D: integrated text models are present and audited. Schedule 6: 28 numbered items are represented, with the audit retaining the two identified PARTIAL items rather than claiming complete coverage.
- Schedule 6A and 6B: lifecycle lineage is recorded, but the consolidated Markdown contains no substantive historical text. Recover only the schedule text printed in the Eighth and Tenth constitutional amendment Acts, then reconcile against the existing historical Lean models and the constitutional amendment replay.

**Next task:** complete the historical Schedule 6A/6B source-to-model concordance and proof-enforcing audit. After that, reconcile Schedule 7, all schedule histories and amendment effects against the current consolidated constitutional text. Keep the entire workstream limited to the Constitution and its enacted constitutional amendments.


## Final acceptance sequence

1. Verify all 101 amendment replay rows against the exact Amendment Act text and the corresponding Lean declarations.
2. Audit every unnumbered source record and all source-to-model overlaps.
3. Review imported Lean modules for premises not supported by constitutional text; no judicial, ordinary-legislation or separate-instrument premise may be used.
4. Pass exact-head CI with reproducible generated coverage and no unproven placeholders.
5. Publish the final source-to-model concordance and a precise list of unresolved text/commencement boundaries.


## 28 December 2026 — Constitution-only root and amendment concordance

The canonical root now imports fourteen Constitution-text modules. The detailed-rights and judicial-interpretation modules are no longer imported by the root; Section 29(2)'s constitutional text model has been moved into `Rights.lean`. The active dependency map and guard now concern constitutional text and enacted constitutional amendments only.

The amendment-register validator now scans only canonical root imports and uses identifier-token boundary checks. All 101 replay rows have been checked against the fourteen root modules with zero missing anchor tokens. Ninety-seven commencement dates remain unresolved where the Amendment Act text does not establish them. Exact-head CI is pending.

Next work is confined to reconstructing historical Schedule 6A/6B text from the Eighth and Tenth constitutional Amendment Acts, reconciling the historical states with the amendment replay, and completing the 124-span unnumbered-text audit.


## 28 December 2026 — final audit position

- Numbered clauses: 1,579/1,579 MODELLED across Chapters 1–14.
- Semantic inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 records. The 80 unassessed entries are 78 amendment/provenance annotations, one table caption and one superseded placeholder; they are not operative clauses awaiting formalisation.
- Unnumbered text: all 124 records classified (44 operative source-to-model reconciliations, 78 metadata annotations, one structural caption, one superseded placeholder).
- Schedules: all ten schedules and four annexures have MODELLED source-to-model records. Historical Schedule 6A (national/provincial) and Schedule 6B (municipal) remain distinct and their Eighth/Tenth/Fourteenth/Fifteenth Amendment lineage is represented.
- Amendment replay: 18 constitutional Amendment Acts, 101 effect records. All anchor identifiers resolve in the canonical root's fourteen imported modules. Ninety-seven commencement dates remain unresolved because the Amendment Act texts alone do not establish them.
- Scope remains Constitution and enacted constitutional amendments only. Separate commencement instruments, ordinary Acts, regulations, case law, policies and administrative practice are not used to complete the formalisation.
- Current gate: exact-head Lean CI after the provenance-register guard changes, followed by imported-module premise review and final source-payload reconciliation.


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


## 28 December 2026 — final constitutional integrity audit

The fourteen chapter models and fourteen schedule/annexure units are complete at source-to-model inventory level. Continue only with the 101-row amendment-effect/source-payload concordance, a premise audit across the fourteen modules imported by the canonical root, and a final scope/boundary ledger. Do not use non-constitutional sources to resolve the 97 commencement dates left open by the Amendment Act texts. Current scope exclusions are absolute: ordinary Acts, subordinate instruments, case law, policies and administrative practice.


## 28 December 2026 — formalisation complete

The constitutional formalisation acceptance gate passed at exact head: workflow 10538, all 33 build jobs successful, commit `67305d5d69d5a3f0147ae1588a378a12796a2367`. All 1,579 numbered clauses, ten schedules and four annexures are MODELLED; all eighteen Amendment Act sources and 101 amendment effects pass validation. No PARTIAL numbered clauses remain. The 80 UNASSESSED semantic records are non-operative source annotations/caption/superseded placeholder. The 97 commencement dates not established by Amendment Act text remain unresolved by design. This is a completed source-bounded formalisation, not a certification of legal currency or factual implementation.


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
