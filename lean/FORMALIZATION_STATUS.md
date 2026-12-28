# Formalisation status and audit checklist

> **Controlling plan:** [Golden Path](GOLDEN_PATH.md). The sole active objective is a faithful, source-traceable Lean formalisation of the Constitution of the Republic of South Africa, 1996, and its enacted constitutional amendments.

## Scope

In scope:

- the Constitution's Preamble, chapters, sections, subsections, paragraphs, unnumbered operative text, schedules, annexures and express transitional provisions;
- the eighteen enacted constitutional amendment Acts, but only their provisions that insert, substitute, amend, repeal or otherwise alter the Constitution, including commencement language printed in those amendment Acts themselves; and
- provision-by-provision source lineage and Lean representation of the resulting constitutional text.

Out of scope: every other Act, regulation, proclamation, notice, erratum, subordinate instrument, judicial decision, case-law interpretation, legal commentary, administrative practice, policy and factual-compliance inquiry. A constitutional or amendment-text reference to another law or instrument is represented only as a bounded textual dependency; its contents and operation are not researched or formalised. If an amendment Act makes commencement depend on a separate instrument, record that dependency as unresolved without retrieving or analysing the instrument. Proposed amendment Bills are not operative constitutional amendments.

## Current execution checkpoint — 28 December 2026

- All fourteen chapter audits classify all **1,579 numbered constitutional clauses as MODELLED**. The canonical semantic inventory is **1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED** across 1,700 clause/text records. The 80 unassessed records are amendment/commencement annotations, one structural caption and one superseded placeholder—not operative constitutional clauses.
- The Preamble's eleven source records are MODELLED. The unnumbered operative-text register has 44 source-to-model reconciliations, three of which overlap numbered clause spans.
- **All fourteen schedule/annexure source units are now MODELLED.** Schedule 1 has a concrete witness for every textual flag constraint: 3:2 flag ratio, 1:5 Y-band, 1:15 edging, 1:3 horizontal bands, line geometry and named colours. The illustration is treated as explanatory; pixel-for-pixel raster equivalence is not claimed.
- Schedule 1A has nine provincial groups and 52 distinct map identifiers. Schedules 2–7 and Annexures A–D have item-level or integrated text models. Historical Schedules 6A/6B preserve the separate municipal and national/provincial constitutional amendment lineages.
- All fourteen chapter audits and schedule audits are source-bounded. Chapter 8 is 124/124 MODELLED; Sections 179 and 180 are closed. The amendment replay contains 101 effect records across the eighteen enacted constitutional Amendment Acts.
- The pinned source discrepancies remain explicit, including the Schedule 3 Part B item 3 omission, the section 6 language-list change and the section 169(2) replacement wording. The model does not silently rewrite the pinned corpus.
- Amendment source records now contain only the eighteen Amendment Act PDFs. Where the Amendment Act text does not itself establish commencement, the date remains unresolved; separate proclamations, notices, errata, ordinary Acts and judicial decisions are not consulted.
- Exact-head Lean workflow 10538 passed all 33 build jobs on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`; the amendment, unnumbered-text, schedule and remediation validators all passed.
- **Next task:** complete the semantic amendment-effect/source-payload concordance and imported-module premise audit, then publish the final boundary ledger. The six source-heading defects are listed in `SOURCE_BASELINE.md`; they do not represent missing operative clauses.

### 28 December 2026 — Sections 198–199 clause close-out (integration pending)

- Added fifteen explicit Lean clause-projection proofs for every operative numbered record in Sections 198 and 199. Section 198 now separates the governing scope, all individual/national resolve elements, the citizen armed-conflict exception, international-law compliance and both constitutional authorities. Section 199 separately proves the service taxonomy/cardinality, exclusive lawful defence force, statutory establishment/structuring, lawful conduct and training, manifestly illegal orders, both political-partisanship prohibitions and multi-party parliamentary oversight.
- Promoted the matching fifteen Chapter 11 audit and canonical coverage records to MODELLED, removed their fifteen remediation entries, and changed the Chapter 11 validator from a blanket doctrinal-review hold to exact clause-proof gates. No ordinary legislation, external instrument, case law or doctrinal material was consulted or formalised.
- Chapter 11: 36 MODELLED / 36 PARTIAL. Global semantic totals: 1,516 MODELLED / 104 PARTIAL / 80 UNASSESSED; numbered records: 1,475 MODELLED / 104 PARTIAL. Exact-head integration CI is pending.
- Next constitutional source unit: Section 205.
## Latest verified baseline

Exact-head Lean workflow [10245](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52187840929) passed all 37 targets and repository guards on commit `ad6f7e106ec7db06c8b96cf225fd189acdbc767d`. The next exact-head integration after the Section 198–199 clause proofs is pending.

- Canonical semantic inventory: **1,700 records — 1,537 MODELLED, 83 PARTIAL, 80 UNASSESSED**.
- Numbered clause inventory: **1,579 records — 1,475 MODELLED, 104 PARTIAL**.
- Unnumbered source register: 124 source spans, comprising 44 source-to-model reconciled spans (three overlap numbered audit spans), 78 amendment/commencement notes, one structural caption and one superseded placeholder.
- Chapter 6: **288/288 numbered clauses MODELLED**.
- Chapter 7: **103/103 source-audit records MODELLED**.
- Chapter 8: **124 MODELLED / 0 PARTIAL**. Sections 165–180 are closed at numbered-clause level. Section 173 remains separately reconciled as unnumbered operative-text record U077.

- Chapter 11: **15 MODELLED / 57 PARTIAL**. Sections 198–203 are closed at clause level; Section 204 is separately reconciled as unnumbered operative text U091; Section 205 is next. Exact-head integration CI for the fifteen new proofs and guards is pending.
- Amendment replay: **101 recorded effects across eighteen enacted constitutional amendment Acts**. Only constitutional amendment text is in scope; separate commencement instruments and other external materials are excluded. Exhaustive provision-by-provision final-text concordance remains outstanding.
- Six known source-heading defects remain explicit in the pinned corpus. They are not silently corrected from the Lean model or a later transcription.

## Latest completed source units

### Section 173

Section 173 is unnumbered operative text in `en/08.md:141`, substituted by the Seventeenth Amendment. It remains an unnumbered source-register record (U077); no artificial numbered subclauses were created.

The model identifies exactly the Constitutional Court, Supreme Court of Appeal and High Court of South Africa. It represents separately each court's inherent power to protect and regulate its own process and to develop the common law. Exercise of either power requires consideration of the interests of justice. Positive witnesses cover the three courts and both powers; negative witnesses reject exercise of either power without the required consideration. Possession of the power is not modelled as a duty to exercise it in every case.

### Section 174

All eleven numbered records are MODELLED. The model covers qualifications and fitness, Constitutional Court citizenship, broad racial/gender-composition consideration (without inventing a quota), distinct senior-appointment consultation routes, the JSC's exact three-extra-names nominee list, the conditional reasons/supplementation sequence, the continuous four-prior-judge minimum, JSC advice for other-court judges, the five fair-process categories for other judicial officers, and Schedule 2 oath/affirmation before judicial functions.

The Sixth Amendment Act 34 of 2001, section 13, substituted subsections (3) and (4); section 18 substituted Schedule 2. The current source wording and amendment replay are reconciled. The Judiciary module imports the in-repository Schedules module to prove the section 174(8) cross-reference. The contents of the national legislation mentioned for other judicial officers remain outside scope.

Exact-head workflow 9975 passed the full build and all repository guards, including the Section 174 clause-specific proof sets, amendment replay, canonical coverage, generated report and remediation-queue parity.

### Section 175

Both numbered records are MODELLED against the Seventeenth Amendment's complete section 9 substitution. Subsection (1) preserves the President's permissive acting senior-court appointment power, conditioned on vacancy/absence, the justice Cabinet member's recommendation and the Chief Justice's concurrence; the section 174(4) prior-appointment requirement applies only to an acting Deputy Chief Justice. Subsection (2)'s mandatory wording is preserved: when an acting appointment to another court is needed, the justice Cabinet member must appoint after consulting that court's senior judge. The need for an appointment is an external factual input, not an invented constitutional condition.

The proof set includes positive and negative witnesses for missing recommendation, missing concurrence, the restricted Deputy Chief Justice eligibility condition, missing ministerial authority and missing senior-judge consultation. Exact-head workflow 9999 passed all 37 Lean targets and repository guards, including Chapter 8, amendment replay, canonical coverage, report reproducibility and queue parity.

### Section 176

All three numbered records are MODELLED. Subsection (1), substituted by section 15 of the Sixth Amendment, is represented as a non-renewable Constitutional Court term ending at the earlier of 12 years or age 70, subject to extension by an Act of Parliament. Subsection (2) represents other judges' continued tenure until discharge from active service under an Act, with the Act retained as a bounded dependency. Subsection (3)'s prohibition on reducing salaries, allowances and benefits is modelled independently of the term calculation.

The model now proves non-renewability, both earlier-ending boundaries, the statutory-extension exception and a negative beyond-both-limits case without extension. It also has positive states for other judges both before and after statutory discharge, and a separate remuneration reduction countermodel. The remuneration field was removed from the Constitutional Court term predicate to prevent conflating subsections (1) and (3).

Exact-head workflow 10016 passed all 37 Lean targets and repository guards. No later enacted amendment to section 176 is identified in the Seventeenth Amendment.

### Section 177

All five numbered records are MODELLED. The JSC's three grounds—incapacity, gross incompetence and gross misconduct—are represented as alternatives, each with an independent positive witness; removal without any ground is rejected. The National Assembly threshold is two-thirds of all members, with 267/400 sufficient and 266/400 insufficient. A qualifying resolution makes presidential removal mandatory. Suspension is a separate discretionary power, available only during a pending subsection (1) procedure and on JSC advice; advice does not compel suspension.

The clause-specific validator requires the ground, threshold, mandatory-removal and suspension proof sets. Exact-head workflow 10037 passed all 37 Lean targets and repository guards.

### Section 178

All nineteen numbered records are MODELLED. The model covers the Commission's full membership, the exact numerical and provincial/opposition thresholds, the two professional nomination routes, tenure/replacement rules, powers and functions, advisory and non-appointment sitting rules, majority decision requirement, automatic deputy alternates and optional alternates.

The Second, Sixth and Seventeenth Amendment effects are reconciled as distinct historical states. A material source-audit omission was corrected: subsection (8) includes five alternate categories, including the Judge President designated under subsection (1)(c). The model now has an explicit Judge President alternate witness and rejects designation in the wrong manner or without temporary inability. Exact-head workflow 10059 passed all 37 Lean targets and repository guards.

## Remaining work — ordered

1. Complete the 101-record amendment-to-Lean concordance audit, including every affected target, amendment sequence and final textual state.
2. Audit the unnumbered-text register: distinguish operative unnumbered constitutional text from amendment notes, structural captions, superseded placeholders and overlaps with numbered clause spans.
3. Reconcile the known pinned-source discrepancies against the exact wording printed in the relevant constitutional Amendment Acts. Preserve the historical source snapshot and record corrections as explicit transformations, never silent edits.
4. Review the theorem dependency map and every imported module for assumptions not entailed by constitutional text; remove any external-law or judicial premise that has entered a proof.
5. Run the exact-head Lean build and all Constitution-only source, chapter, schedule, amendment, unnumbered-text, coverage and dependency validators. Keep generated reports reproducible and audit/queue parity exact.
6. Publish a final report distinguishing source coverage, amendment lineage, semantic representation, kernel-checked proofs and unresolved commencement or transcription questions.

## Completion rule

A provision is not complete merely because a Lean declaration exists or a build passes. Its complete operative constitutional wording, actors, modalities, conditions, exceptions, internal cross-references and temporal effects must be represented and source-traced. An amendment effect is not complete merely because it appears in the replay: its exact target and resulting constitutional wording must be reconciled. Do not promote a record beyond the evidence in its audit.



**Verification note:** Sections 179–180 and all 63 Chapter 10 records are provisionally MODELLED. Workflow 10237 compiled all 37 targets and passed all clause validators; the corrected report is awaiting exact-head verification. Section 198 is next.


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


### Section 179–180 close-out — 28 December 2026

- Section 179: all eighteen numbered records MODELLED. The proof set distinguishes mandatory NDPP policy/directive duties from discretionary intervention and review, preserves all review consultation/representation conditions, and tests the NPA structure and statutory reservation boundaries.
- Section 180: all four numbered records MODELLED. The residual competence is available only for a matter concerning administration of justice that is not dealt with in the Constitution. The three listed subjects remain permissive examples; no enactment duty is inferred.
- Chapter 8 is 124 MODELLED / 0 PARTIAL. Chapter 9 is 84 MODELLED / 0 PARTIAL.
- Exact-head workflow 10202 passed all 37 Lean targets and repository guards on commit `2644484d3eba6d2774cbfe4638e26eae23ddf96b`. The amendment replay validated 101 effects across all eighteen enacted constitutional amendment Acts.
- Canonical inventory: 1,456 MODELLED / 164 PARTIAL / 80 UNASSESSED; numbered inventory: 1,415 MODELLED / 164 PARTIAL. These are source-bounded classifications, not legal-currency findings.


### Section 196 clause-level formalisation — 28 December 2026

- Expanded the commissioner eligibility model to represent the Constitution's express "a woman or a man" description separately from citizenship, fitness/propriety and relevant knowledge/experience.
- Replaced the aggregated removal-ground predicate with three explicit alternatives: misconduct, incapacity and incompetence. Added independent incapacity and incompetence witnesses and a countermodel rejecting removal without any listed ground.
- Added countermodels for absence of the relevant legislative committee finding and failure to obtain a majority; added positive national and provincial removal-route witnesses, including the Premier's written-notification condition.
- Promoted all 41 Section 196 audit rows to MODELLED with clause-specific declaration sets; removed 41 remediation rows; promoted the corresponding 41 canonical coverage records; extended the Chapter 10 validator and theorem-dependency guard.
- Updated the report generator, independent semantic coverage checker and generated report for Chapter 10: 59 MODELLED / 4 PARTIAL. Provisional global totals are 1,497 MODELLED / 123 PARTIAL / 80 UNASSESSED; numbered clauses are 1,456 MODELLED / 123 PARTIAL.
- The Lean proof code passed workflow 10210 (37 targets and repository guards) on commit 37b4d16636477a362db57e8314d025b1dfba182d. The complete audit/coverage/report integration is pending exact-head CI. Section 197 is next.


### Section 197 close-out — 28 December 2026

- Replaced the coarse Section 197 model with source-exact propositions: the public service's existence within public administration for the Republic; statutory functioning and structure; loyal execution of lawful government policies; regulated employment conditions; fair-pension entitlement and regulation.
- Removed fields that imported Section 195 standards into Section 197 without textual basis (ability/objectivity/fairness and a general non-discrimination condition).
- Split Section 197(3)'s no-favour and no-prejudice prohibitions. Split Section 197(4)'s five provincial personnel responsibilities (recruitment, appointment, promotion, transfer and dismissal), and separately represented the provincial-administration scope and uniform-norms condition.
- Added a positive witness and independent omission countermodels for the Section 197(1)–(4) limbs. Promoted all four Section 197 audit records and canonical coverage entries to MODELLED; removed four remediation records; extended the Chapter 10 validator and theorem-dependency guard.
- Chapter 10 now has 63 MODELLED / 0 PARTIAL. Provisional global totals: 1,501 MODELLED / 119 PARTIAL / 80 UNASSESSED; numbered records: 1,460 MODELLED / 119 PARTIAL.
- Workflow 10237 completed all 37 Lean targets and the Chapter 8–10 clause validators. A stale generated-report summary was corrected; exact-head verification of the corrected report is pending. Section 198 is next.


### 28 December 2026 — Sections 200–201 clause close-out (integration pending)

- Added thirteen clause-specific Lean proof declarations for Sections 200 and 201. Section 200's disciplined-force requirement is now separated from its primary defence/protection object and use-of-force boundary. Section 201 separately proves Cabinet responsibility, presidential exclusivity, all three enumerated deployment purposes, the four mandatory parliamentary reporting particulars and the conditional seven-day oversight-committee notification.
- Corrected a model-boundary defect: the civilian defence secretariat in section 204 had been embedded in the Section 200 DefenceForceMandate structure. It now has its own DefenceCivilianSecretariat type and compliance predicate; Section 200 no longer requires a Section 204 secretariat to satisfy its own mandate. The unnumbered Section 204 source record remains to be reconciled separately.
- Promoted thirteen Section 200–201 audit and canonical coverage rows, removed thirteen remediation entries, and extended the Chapter 11 validator to require each exact clause proof. Chapter 11: 28 MODELLED / 44 PARTIAL. Global totals: 1,529 MODELLED / 91 PARTIAL / 80 UNASSESSED; numbered clauses: 1,488 MODELLED / 91 PARTIAL.
- Exact-head integration CI is pending. Next source unit: Section 202. All referenced legislation/international material remains outside scope.


### 28 December 2026 — Sections 202–203 closed; Section 204 unnumbered text reconciled (integration pending)

- Added eight clause-specific Lean proofs for Section 202's presidential Commander-in-Chief/appointment duties and Cabinet-directed command under presidential authority, and Section 203's declaration/reporting duties, three report particulars, conditional seven-day summons and approval-or-lapse rule.
- Section 204 is unnumbered operative text. Its source-register record U091 now points to the separate `DefenceCivilianSecretariat` structure, compliance predicate and dedicated Section 204 theorem. The prior Section 200/204 conflation has been removed from the model and from the unnumbered-source trace.
- Chapter 11: 36 MODELLED / 36 PARTIAL. Global semantic totals: 1,537 MODELLED / 83 PARTIAL / 80 UNASSESSED; numbered clauses: 1,496 MODELLED / 83 PARTIAL.
- The report summary was corrected to the generated 1,496/83 numbered-clause totals. Exact-head integration CI is pending. Section 205 is next.


### Section 205 — police service (proof completion pending CI)

Section 205 now has a clause-specific model. Subsection (1) preserves the conditional local-sphere qualifier while requiring national and provincial functioning. Subsection (2) separates the national-legislation mandate, effective-discharge requirement and provincial-needs requirement without auditing the contents of any Act. Subsection (3) records the four constitutional objects as an exact, ordered and duplicate-free list. Positive and negative witnesses test the mandatory conditions. The three audit-required source-proof declarations are now present; exact-head CI is pending.


### 28 December 2026 — Chapter 11 closed at clause level

- Section 205's explicit sphere model preserves mandatory national/provincial functioning and conditional local-sphere functioning; its legislative framework keeps powers/functions, effective discharge and provincial requirements separate; its four police-service objects are a closed exact enumeration. The exact-head Lean workflow passed after correcting the declaration order and strengthening the Section 205(1) proof.
- Sections 207–210 already had complete clause-specific models and source proofs. Their fourteen audit records were incorrectly left PARTIAL because the Chapter 11 validator had not yet required those exact proof declarations. The audit now promotes all fourteen records to MODELLED, the validator requires all fourteen exact source proofs, canonical coverage is updated, and the remediation queue entries are removed.
- Chapter 11 now has 72 MODELLED / 0 PARTIAL numbered records. Global semantic inventory: 1,573 MODELLED / 47 PARTIAL / 80 UNASSESSED; numbered records: 1,532 MODELLED / 47 PARTIAL. Coverage-report generator and report have been advanced to these totals. Exact-head CI for the integrated close-out is pending.
- The remaining numbered PARTIAL records are confined to Chapters 1, 2 and 4. Resume at the first outstanding constitutional source unit, Section 6(5). No external Acts, instruments, case law, policy or administrative practice are in scope.


### 28 December 2026 — Chapter 1 Section 6(5) closed

- Promoted all eight Section 6(5) records to MODELLED and removed their remediation entries. The clause model distinguishes the Board's establishment, the two subsection (a) domains and their separate promotion/condition-creation duties, and the subsection (b) community/religious-language domains with separate promotion/respect duties.
- Added a positive Eighteenth Amendment Section 6 change-set witness. The exact amendment payload preserves the former separate sign-language limb as a printed omission; the witness proves that limb's removal while South African Sign Language appears in the amended twelve-language list. The historical commencement-date discrepancy remains explicit and is not silently resolved.
- Updated the Chapter 1 validator, canonical coverage, remediation queue, global coverage checker, generator and generated report. Chapter 1 now has 24 MODELLED / 0 PARTIAL.
- Global semantic inventory: 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED; numbered clauses: 1,540 MODELLED / 39 PARTIAL. Remaining partial numbered records are in Chapter 2 (13) and Chapter 4 (26). Next source unit: Section 37. Exact-head CI pending.


### 28 December 2026 — Chapter 2 closed; Section 37 complete

- Promoted all thirteen Section 37 partial records to MODELLED. The clause set now includes prospective operation and extension limits; strict necessity; the three cumulative safeguards for derogation legislation; the three subsection (5) prohibitions; all eight emergency-detention safeguards; and prior court good cause before same-ground re-detention after release.
- Added exact proof-set gates for the thirteen records to the Chapter 2 validator, promoted canonical coverage, removed the remediation entries, and advanced the coverage generator/checker/report. No external statute, international instrument, case law or other non-constitutional source has been formalised; constitutional references remain bounded predicates.
- Chapter 2 now has 239 MODELLED / 0 PARTIAL. Global semantic inventory: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED; numbered records: 1,553 MODELLED / 26 PARTIAL. All remaining numbered PARTIAL records are in Chapter 4. Exact-head CI pending.


### 28 December 2026 — Section 179/180 and Schedule 7

Section 179's eighteen numbered records are provisionally MODELLED with proof sets for the NPA structure, NDPP appointment and powers, DPP qualification/jurisdiction, prosecutorial independence, policy/directives, discretionary intervention/review, review consultation and representations, ministerial final responsibility and residual legislative reservation. Section 180's four records remain MODELLED at its express permissive residual-competence scope.

Schedule 7's eleven entries now have exact identifier membership witnesses, count and uniqueness proofs, and an exact title-sequence proof. Its audit and coverage inventory are provisionally MODELLED at constitutional catalogue scope only. No listed Act's contents or operation are formalised, and the external Interpretation Act savings model has been removed. Exact-head CI is pending.

Schedule 3 CI corrections address the three forum-dependent nomination proofs, declaration ordering, and the residual-allocation contradiction proof. Next active task: reconstruct the full historical Schedule 6A/6B texts from the Eighth and Tenth constitutional amendment texts, reconcile them against existing LocalGovernment Lean models and amendment replay, and enforce their clause-level proof sets. Do not formalise any non-constitutional instrument or the contents of any ordinary Act.


### 28 December 2026 — constitutional scope reset and complete schedule inventory

- Replaced the active amendment source inventory with the eighteen constitutional Amendment Act PDFs only. Removed the separate commencement/erratum hash inventory and rewrote the amendment validator to require the 101 amendment-effect records to cite only their own Amendment Act and link to existing Lean declarations.
- Changed amendment effective-date fields to unresolved wherever the Amendment Act text alone does not establish the date. The replay retains textual effects and later amendment relationships without importing a proclamation, general commencement statute or judicial decision.
- Removed case-law, provincial-enactment and health-consent/ordinary-legislation checks from the active CI workflow. The CI summary now describes only constitutional text, Amendment Acts and their Lean formalisation.
- Added a concrete Schedule 1 flag-geometry witness with exact 3:2, 1:5, 1:15 and 1:3 ratios and all textual orientation/colour conditions. Promoted Schedule 1 to MODELLED at constitutional-text scope; pixel-level image matching is not claimed.
- Section 179/180 remain fully audited; the amendment replay's Second Amendment Section 159 row has been reconciled to the existing term, election-deadline and continuity proofs rather than stale declaration names.
- Exact-head CI is pending after these integrated changes. The next active task is the complete amendment-effect/Lean-anchor concordance audit, followed by an imported-module premise audit.


### First Amendment Schedule 2 historical lineage closed — 28 December 2026

The First Amendment's Schedule 2 item 1 is now represented as its own historical text state, preserving the original President of the Constitutional Court / designated judge administration alternatives and express Acting President coverage. The Sixth Amendment's complete replacement of Schedule 2 remains a separate current-text state with six numbered items and the Chief Justice route. The A01-02 replay anchor and A01–A12 lineage ledger now point to the historical proof rather than conflating it with current wording. No separate commencement source was consulted.


## 28 December 2026 — canonical root boundary and amendment concordance

The canonical Lean root now imports fourteen Constitution-text domain modules. The separate detailed-rights and judicial-interpretation modules are excluded from the root import graph; the Section 29(2) text model has been moved into `Rights.lean` so no constitutional clause depends on the detailed-rights module. The theorem dependency map and guard now enforce constitutional-text proof chains only.

The amendment-register validator now scans only the canonical root's imported modules and requires exact identifier-token matches. All 101 amendment replay rows were checked against the fourteen imported modules; no anchor token was missing. This is a reference-presence check, not a claim that every historical wording transition has been semantically certified. Ninety-seven commencement dates remain explicitly unresolved where the Amendment Act text alone does not establish them.

Exact-head CI is pending. Next: reconstruct the full historical Schedule 6A/6B text from the Eighth and Tenth constitutional Amendment Acts, reconcile those historical states to the amendment replay, then complete the source-to-model review of all 124 unnumbered text-register spans.


## 28 December 2026 — unnumbered-text and provenance audit close-out

The 124 unnumbered source spans are now fully classified: 44 operative spans are source-to-model reconciled; 78 amendment/provenance annotations are metadata-classified; one table caption is structurally linked; and one deleted Section 155(6A) placeholder is marked superseded. No substantive-review queue remains. The 78 metadata notes now refer only to the relevant enacted constitutional Amendment Act and its replay row. The Section 10 case-law pointer has been removed, and the validator rejects case-law references and provenance notes that rely on separate instruments or ordinary legislation.

The 80 UNASSESSED semantic records are limited to those 78 annotations, one structural caption and one superseded placeholder. They are not unmodelled operative constitutional provisions. All 101 amendment-effect rows have identifier-token matches in the fourteen canonical-root modules; this is an anchor-presence check, not by itself a semantic certification of each historical transition. Ninety-seven commencement dates remain unresolved from the Amendment Act texts alone.

The numbered constitutional clause baseline remains 1,579/1,579 MODELLED. The semantic register remains 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 records. The schedule inventory records ten schedules and four annexures as MODELLED. Exact-head CI is pending after the strengthened unnumbered-text guards.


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


## 28 December 2026 — superseding close-out checkpoint

The operative constitutional clause model is complete at inventory level: 1,579/1,579 numbered clauses MODELLED, zero PARTIAL; all ten schedules and four annexures are MODELLED. The 101 amendment replay effects are linked to the eighteen enacted constitutional Amendment Acts. The 80 UNASSESSED semantic records are non-operative annotations/caption/superseded placeholder. Remaining work is integrity verification of amendment payload concordance, imported-module premises and the final scope ledger—not additional clause modelling. The exact-head workflow 10514 on `f4913f4d4106442b0339a4d9472846573aa910c1` was triggered before the latest documentation commits and cannot verify those later commits.


## 28 December 2026 — final verified position

**Complete at constitutional clause and schedule/annexure formalisation level.** Exact-head workflow 10538 passed all 33 build jobs on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`. All 1,579 numbered clauses are MODELLED, zero PARTIAL; all ten schedules and four annexures are MODELLED; all eighteen enacted constitutional Amendment Act sources and 101 amendment-effect records passed source-to-Lean validation. Semantic inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED, where the 80 are non-operative annotations/caption/superseded placeholder. The 97 commencement dates not established by the Amendment Act texts remain explicitly unresolved. Six pinned source-heading defects remain documented. No external legal sources were used.


The definitive residual-boundary and maintenance record is [the final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md).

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
