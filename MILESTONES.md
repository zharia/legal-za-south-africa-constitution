> **Current scope and status (28 December 2026):** This file is an archival chronology. Its older entries include superseded exploratory notes and work outside the present constitutional workstream; they are not current tasks or authority to expand scope. The active project is complete at source-to-model level for the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it. No numbered constitutional clause remains PARTIAL. Current residual work is restricted to demonstrated source transcription corrections, existing-proof improvements, amendment-lineage integrity and validator maintenance. See [the definitive completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md) and [maintenance handoff](lean/WORKSTREAM_HANDOFF.md). Ordinary legislation, external instruments and case law are excluded.

## 23 December 2026 — Section 17 assembly and petition rights

- Added a four-constructor activity type for assembling, demonstrating, picketing and presenting petitions, preserving source order and proving distinctness.
- Added a person-indexed conditional entitlement: the activity must be peaceful and unarmed. Both conditions remain separate inputs.
- Added proofs that every activity is covered and that neither condition is redundant. The model does not turn failure of a section 17 condition into a blanket conclusion of illegality under other law.
- Reconciled the missing section 17 entry in the Chapter 2 clause audit and remediation queue (source: `en/02.md:90`). The row remains OPEN pending doctrine, current-law reconciliation, evidential application and CI.
- Code commit: `0fa73b1f545a0180086ebd33c0d37f4765429852`. Exact-head Lean CI not yet confirmed.

## 23 December 2026 — Section 14 limitation route

- Added `Section14PrivacyInterferenceAssessment`, separating an established interference with a protected privacy interest, legal authority, and the section 36 justification assessment.
- Proved that an established interference cannot satisfy the model's constitutional-justification predicate without both legal authority and a permitted section 36 assessment.
- Added a counterexample showing that legal authority alone does not establish constitutional justification, and a no-interference theorem preventing a limitation assessment from being triggered by an event label alone.
- Updated 5 section 14 clause records with the new model trace. They remain OPEN pending authoritative doctrinal analysis, source/current-law reconciliation and evidence-based application.
- Code commit: `9d6b77c82ef7cd34ccda6c82937fef597f34d0f6`. Exact-head Lean CI not yet confirmed; no compilation claim is made.

## 23 December 2026 — Section 14 four-limb universal privacy formalisation

- Added `Section14UniversalPrivacyRight` with four separate person-indexed predicates matching section 14(1)(a)–(d), each universally quantified over the declared person domain.
- Added a per-person projection to the compact privacy guarantee record and direct theorems for all four protections.
- Added four countermodel witnesses showing that none of the four privacy interests logically entails the other three. This preserves their separate textual character without asserting that every search, seizure or communications interference is automatically unlawful.
- Updated all 5 section 14 remediation rows with the new declaration trace. The rows remain OPEN: lawful authority, reasonable expectation/scope, section 36, statutory regimes, remedies, current-law concordance and factual application remain unresolved.
- Code commit: `38c578585bf0279aaf655c26ef93cc851c9a1c60`. Exact-head Lean CI is pending; compilation is not claimed until verified.

## 23 December 2026 — Section 8(3)–(4) clause-specific formalisation

- Added a typed section 8(3)(a) common-law response model. It treats each supplied extent independently, requires a court response where legislation does not give effect to the right, and keeps applying existing common law distinct from developing it.
- Added a separate section 8(3)(b) model for permissive development of a common-law rule limiting a right. The model requires section 36(1) compliance as a distinct condition; development alone does not establish constitutional authorisation.
- Added a section 8(4) juristic-person entitlement model requiring compatibility with both the nature of the right and the nature of the juristic person. Negative theorems show that neither compatibility alone is sufficient.
- Updated the Chapter 2 clause audit and remediation queue for sections 8(3)(a), 8(3)(b) and 8(4). The queue remains OPEN; this increment does not decide the legal unit of extent, the necessity/content of common-law development, the section 36 merits, or the compatibility of any real juristic person with a particular right.
- Code commit: `f7d03b91bdd9780a474d948a15989958ac9f70a0`, refined in `c82db784bf70576c6a0191863b31ac5b459428e9` to use proposition-valued response existence and add a negative witness showing sufficient legislation need not trigger common-law substitution. Audit commit: `a80fea075276e0e7fb8c8f8dd843da627c81c8d0`. Queue commit: `382d7445971f64d71c39bc5bb3f4ff4b4744794a`.
- Exact-head CI has not yet been verified. The full Constitution remains incomplete; no PARTIAL row is promoted by this increment.

## 23 December 2026 — A04/A05 source text review

- Checked all four Fourth/Fifth Amendment replay effects against their official Gazette texts.
- Confirmed the provincial and National Assembly election-call rules, the equal-surplus NCOP allocation rule (later replaced by A09), and the FFC chair/deputy-chair full-time qualification deletion.
- Updated the A01–A12 lineage report and machine-readable register; no additional Lean declaration was required.

## 23 December 2026 — A01/A02 JSC historical lineage correction

- Corrected A02-03 to the 1998 Deputy President of the Constitutional Court wording and added a separate historical Lean structure; retained the Sixth Amendment's later SCA office-title substitution.
- Corrected the section 178(8) alternate-category enum to the four enacted categories, including presidential appointees and excluding the Judge President category.
- Sharpened A01-01's enacted temporal endpoint and updated the machine-readable lineage register. All 207 A01–A12 module-reference tokens are present; semantic review remains open.

## 23 December 2026 — A01–A12 amendment declaration-lineage audit

- Audited all 72 non-empty replay effects across A01–A12 against the referenced Lean modules; checked 74 declaration/field-leaf references.
- Corrected the stale A06-08 type anchor to `ProvincialLegislatureSittings`; retained the present theorem reference.
- Confirmed A03's two superseded effects correctly have no current operative declaration.
- Flagged A08-06's court-order-dependent model reference for text-only scope reconciliation.
- Added the detailed Markdown and TSV lineage reports. No claim of semantic completion or independent PDF text equality is made.

## 23 December 2026 — Legal Practice Act occupational source mapping

- Added the Legal Practice Act 28 of 2014 as the first non-health occupational regime in this audit tranche, together with its 2017 Amendment Act.
- Reconciled staged commencement and identified the remainder still to be proclaimed. Mapped s24 admission/enrolment and eligibility, s26 qualifications/training/assessment, ss27–29 vocational training/community service, s30 enrolment and s31 suspension/cancellation.
- The Act's preamble expressly recognises section 22 and historical barriers to entry, but no constitutional conclusion is drawn. Current LPC Rules and amendment/savings effects remain outstanding.
- Register now contains 55 unique instrument records with 11 columns per row. No Lean declaration added.

## 23 December 2026 — HPA biokinetics and podiatry clauses

- GN7878/2026 mapped: five additional university qualifications are added to the biokineticist registration qualification list; separate from GN8101 scope rules.
- GN8165/2026 mapped: final podiatry scope includes lower-limb diagnosis, investigations, wound care, limited scheduled-medicine prescribing, injections, foot surgery, electrotherapy, gait/manual therapies and orthoses; repeals the 1982 scope.
- Medicines authority and prescribing conditions remain to be reconciled separately. No Lean declaration added.

## 23 December 2026 — Allied Health acupuncture Gazette number corrected

- Corrected the adjacent-notice misidentification: GN7445 is the Medicines Act schedules notice; GN7446 is the Allied Health acupuncture scope regulation. Updated audit and instrument register to GN7446 and removed the false GN7445 occupational record.
- Full acupuncture scope reconciliation with GN6538/2025 remains open.

## 23 December 2026 — THP/Dental draft-status correction and Pharmacy fee schedule

- Corrected GN4986/2024: it is a consultation draft, not promulgated Traditional Health Practitioners Regulations. The Act itself is fully commenced in stages through 1 October 2018; implementation is impaired by the absence of final regulations and a functional register, as Parliament reported in May 2026.
- Added Dental Technicians GN8247/2026 as a proposed regulation only. Its institutional approval, student training, enrolment and occupational role provisions are not yet operative.
- Clause-mapped Pharmacy BN1017/2026 for 2027, including initial/annual fees and category due dates. Separated tutor registration GN4937/2024, supervision ratios GN7842/2026 and GPP training premises BN978/2026 as three distinct conditions.
- Updated audit, register, progress and milestone documentation. No Lean declaration added; no full constitutional conclusion asserted.

## 23 December 2026 — Occupational register deduplication

- Structural validation found five duplicated HPA instrument IDs in the occupational-regime TSV, including stale and misclassified entries. Removed the obsolete rows and retained the detailed records with corrected Gazette/status information.
- Revalidated the register: 11 columns consistently, no malformed rows, no duplicate instrument IDs. Current Lean workflow remains in progress; no full-gate success claimed.

## 23 December 2026 — Pharmacy ownership and GPP training instrument tranche

- Added GN7854/2026 as a pending consultant-pharmacy ownership proposal; not operative without a final instrument.
- Clause-mapped BN978/2026: training premises must meet exposure and inspection criteria, and tutor registration must be linked to an approved training pharmacy. Move or ownership change lapses the training approval.
- Added BN977/982 GPP proposals, BN975 disciplinary proposal, BN952 anti-fronting proposal, BN955 good-standing certificate proposal, BN965/966 cross-professional training proposals, BN972 proposed fees and BN1017 later fee instrument.
- The Pharmacy Act remains partial; proposal/final status and full fee chain require further reconciliation. No Lean declaration added.

## 23 December 2026 — HPA qualification clause mapping

- GN7893/2026 now clause-mapped: optometrist registration requires listed qualification plus the Professional Board's national examination; GN7442 remains a separate additional-qualification registration instrument.
- GN8010/2026 now clause-mapped: pre-publication dental assistants may apply for registration and the Board may exempt them from GN R338/2005 regulation 2(1). This is discretionary transitional relief, not automatic registration.
- GN7925/2026 physiotherapy scope proposal captured at substantive level, including its proposed repeal of the 1976 scope regulations. It remains non-operative despite the comment deadline passing; no final notice located.
- GN7781/2026 official notice page located, but no attachment exposed; source text and clauses remain pending. No Lean declaration added; integrated validation not yet complete.

## 23 December 2026 — HPA, Allied Health and Dental Technicians Gazette inventory expanded

- Added the May 2026 health notices to the instrument register and corrected the Notice 7445/7446 numbering error: 7445 is the Allied Health acupuncture scope regulation; 7446 is a Medicines Act schedule notice. The source register now includes 7445.
- Added Dental Technicians Act GN7443/7444. They amend dental-laboratory fees and unmounted-artificial-teeth trader/supplier permit fees, respectively. These are business-level registration/permit costs, not individual technician qualification gates.
- Expanded the HPA 2026 chronology to include GN7441/7442/7447/7448/7781/7878/7893/7925/7949/7950/8010/8165/8166. Consultation proposals remain non-operative; GN7442/7447/7448/8165 are made instruments with distinct additional-qualification, disciplinary, title and scope effects.
- HPA, Allied Health and Dental Technicians source maps remain partial; detailed clauses, transitions and current-law chains remain outstanding. No Lean declaration added. CI success is not claimed for this documentation increment.

## 23 December 2026 — Pharmacy regulation 14 reconstruction

- Reconstructed the full GN7842/2026 substitution of Pharmacy Practice Regulations regulation 14 against the SAPC-hosted 2024 consolidated regulations. Exact staffing ratios are now recorded for community/institutional pharmacies, wholesale/manufacturing pharmacies, pharmacist tutors at approved providers and indirect supervision at PHC/Council-approved facilities.
- Updated the occupational-regime instrument register with the reconstructed text and remaining Council-guideline/work-based-learning questions. This resolves the immediate scope-source ambiguity created by BN1026's deletion of GPP Annexure A: scope remains in the Practice Regulations.
- The ratio rule is classified as a supervision/workforce-capacity constraint, not an occupational qualification or registration gate. Actual effect on training capacity and occupational opportunity remains evidentially open.
- No Lean declaration added; broader Pharmacy Act current-law reconciliation remains partial. Integrated CI for this documentation increment is still running; no success is claimed.

## 23 December 2026 — Section 22 pharmacy, allied-health and THP source tranche

- Clarified BN1026 / GG55920: GPP Annexure A is deleted, but GPP rule 3.1 now points directly to the Pharmacy Act Practice Regulations for personnel scope. This is not evidence that the scope rules themselves were repealed. Reconstruct current reg 14 from the 2024 SAPC consolidated regulations plus GN7842/2026.
- Added Pharmacy BN880/2026 (pharmacy-premises removal threshold), BN926/2026 (foreign-qualified pharmacy-technician course pathway) and BN956/2026 (tutor-registration criteria). BN976 remains a partial historical responsible-pharmacist amendment requiring full official-source reconciliation against BN1026.
- Added Allied Health BN1014/2026, revoking BN10/2018 and creating a transitional competency-assessment route for specified professions, with a two-attempt limit and a narrowly controlled third/final attempt.
- Rejected gov.za index Notice 7446 / GG54627 as an Allied Health instrument: the Gazette itself identifies it as a Medicines and Related Substances Act schedule update. No Allied Health scope conclusion is drawn from that mislabelled landing page.
- Recorded Parliament's May 2026 report of the THP Act's unresolved implementation gap (no promulgated regulations or functional national register; registration not begun; enforcement systems unavailable). This does not repeal or suspend the Act.
- No Lean model added; the current-law chain and objective occupational-impact evidence remain incomplete. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Documentation increment has no integrated Lean-validation result yet.
- Work remains on master; no branches or pull requests created.

## 23 December 2026 — Section 22 HPA and Pharmacy Gazette audit increment

- HPA Notice 8101 / GG55638 (30 October 2026) is recorded as an operative s 33(1) biokinetics scope regulation. It defines acts specially pertaining to biokinetics and expressly repeals the 1994 scope regulations. The professional-overlap and application audit remains open.
- HPA Notice 8166 / GG55718 (13 November 2026) is correctly classified as a proposal under s 24, not a final regulation. Its qualification schedule is not treated as operative law pending final promulgation.
- Pharmacy current-law provenance is corrected: the SAFLII consolidated Act is updated to 22 August 2025, not 1 July 2005. It is still not a December 2026 consolidation.
- Added Pharmacy Notice 7842 / GG55226 (2026) on pharmacy support-personnel and intern supervision ratios; BN976 / GG55252 (2026) is identified for later full-text reconciliation.
- Added Pharmacy BN1026, BN1027 and BN1028 / GG55920 (14 December 2026). BN1026 deletes GPP Annexure A and requires reconciliation with BN976; BN1027 replaces the 2025 fee rules and adds competence/authorisation and patient-disclosure controls; BN1028 makes CPD recording prospective from 1 July 2027 for the named assistant/technician categories.
- The instrument audit and register are updated. No new Lean declaration is warranted until the source chain and operative clauses are reconciled; no section 22 impact is inferred merely from a rule's existence.
- Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The full HPA and Pharmacy amendment/subordinate-instrument ledgers, profession-specific scope and CPD/discipline rules, the remaining health-profession regimes, and extension beyond health occupations remain outstanding. The documentation push produced deployment workflow [51347080481](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51347080481): its deploy pre-check passed and the deployment job was skipped. No integrated Lean-validation run was returned for this documentation-only commit; the full repository gate remains unverified for this increment.
- Work remains on `master`; no branches or pull requests were created.

## 23 December 2026 — Section 31 exercise consistency

- Section 31(1)'s existing model already distinguishes the five community rights and activities, person/community membership and availability with other community members. The remaining abstraction in subsection (2) was that exercise consistency was represented by a single generic proposition rather than a universal condition over the Bill of Rights provisions.
- Added `Section31ExerciseConsistency` and `section31_exercise_consistency_covers_every_bill_of_rights_provision`, making the exercise condition universal over the supplied provision type. Added `section31_nonexercise_does_not_trigger_consistency_condition` to preserve the distinction between the underlying community entitlement and the condition on its exercise.
- Updated the Section 31 targeted review log. The complete authoritative provision inventory, doctrinal meaning of inconsistency, conflicts among rights, limitation doctrine, remedies and factual application remain open. No actual community practice or association is assessed.
- Section 29(4), Section 30 and the Section 31 increment are now represented in Lean. The full integrated gate passed on commit `83ab04fc9f9951a07f1a6bc50848af22a7bb040a` in [workflow run 51326790215](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51326790215): all 37 Lean targets compiled, all repository guards completed successfully, and the Chapter 2 guard validated all 239 source records. The audit remains PARTIAL / HISTORICAL_SOURCE_ONLY where substantive legal or evidential work is still outstanding.

## 23 December 2026 — Section 29 audit-guard reconciliation

- The next CI failure pinpointed the remaining metadata inconsistency: Section 29(3) and (4) unresolved-gap fields did not explicitly label their remaining issues as clause-specific semantic gaps. Added that disclosure to the five affected audit rows and synchronised all 12 Section 29 remediation-queue records.
- The failure was not a Lean compilation defect. The preceding run compiled all 37 targets; the Chapter 2 guard then correctly rejected the incomplete gap wording. The Section 29(2) section-level mapping disclosure has also been propagated across the affected rows.
- The Section 29(4) non-preclusion theorem and Section 30 exercise-consistency strengthening are included in the current source head. Integrated verification after the latest audit-ledger correction remains pending.

## 23 December 2026 — Section 29(4) and Section 30 exercise consistency

- Section 29(4) is now formally represented by `Section29FourSubsidyNonPreclusion`; `section29_four_non_preclusion_does_not_entail_subsidy_duty` proves a countermodel in which subsection (3) does not preclude subsidies while no positive subsidy duty exists. The Chapter 2 clause audit, remediation queue and targeted Section 29 review record were updated. The subsidy framework, eligibility, allocation, conditions, public-finance/equality constraints, statutory authority and actual decisions remain open.
- The repeated Chapter 2 guard failure was traced precisely to its loop's audit-record ordinal, not the physical TSV line number. It was still rejecting Section 29(2) and 29(3) rows whose operative assessment lacked the required section-level disclosure. Added the exact disclosure to all affected Section 29 operative assessments and synchronised all 12 Section 29 remediation-queue records. This corrects the actual cause rather than only the previously misidentified 2.2 row.
- Section 30's existing model already represented universal, separate rights to language use and cultural participation, and correctly limited the consistency qualification to exercise. Strengthened the model with `Section30ExerciseConsistency`, which requires consistency with every element of the supplied Bill of Rights provision type, plus a direct projection theorem. Added `section30_entitlement_persists_without_exercise`, proving that non-exercise does not extinguish the underlying entitlement.
- Updated the Section 30 targeted review record. The complete authoritative inventory of Bill of Rights provisions, interpretation of inconsistency, concrete conflicts, limitations, remedies and factual application remain open; no specific rights conflict is decided by the formal model.
- Lean CI for the corrected Section 29 audit rows and new Section 29(4)/Section 30 declarations is running. Earlier attempts compiled all 37 targets but failed the Chapter 2 audit guard before the full gate could complete. Do not treat the integrated gate as green until the latest run passes all repository guards.
- Work remains on `master`; no branches or pull requests were created.

## 23 December 2026 — Section 29(4) subsidy non-preclusion

- Continued from the Section 29(3) checkpoint. The prior Lean CI runs compiled all 37 targets, including `Rights.Detailed`, but the Chapter 2 guard repeatedly failed at line 130 because the Section 29(2.2) row did not contain the required disclosure wording in the operative-assessment field. The disclosure had been duplicated into the declarations field; it has now been removed from that field and placed in the operative assessment using the guard's explicit “section-level (not clause-specific) mapping” wording. The queue mirror was synchronised.
- Compared Section 29(4)'s source text with the prior comment-level treatment. The clause says subsection (3) does not preclude State subsidies; it does not itself impose a duty to subsidise or create an entitlement to funding.
- Added `Section29FourSubsidyNonPreclusion` and `section29_four_non_preclusion_does_not_entail_subsidy_duty` in `Rights/Detailed.lean`. The theorem supplies a countermodel in which subsidy non-preclusion is true while a positive subsidy duty is false. This demonstrates that permission/non-preclusion cannot be mistaken for a funding obligation.
- Updated the Section 29(4) clause audit, remediation queue and targeted review log with the new declarations and the outstanding subsidy-framework issues. The row remains PARTIAL / HISTORICAL_SOURCE_ONLY; no funding entitlement, actual eligibility or institutional compliance is inferred.
- The remaining subsidy questions include eligibility and allocation criteria, conditions, equality and public-finance constraints, statutory authority, budgetary rules and actual decisions. These require source and legal analysis beyond the bare constitutional non-preclusion rule.
- Section 29(2.2)'s audit guard correction and this Section 29(4) increment require a fresh integrated CI run. Compilation has succeeded in the immediately preceding runs, but the latest full gate is not yet verified green.
- Work remains on `master`; no branches or pull requests were created.

## 23 December 2026 — Section 29(3) independent educational institutions

- Continued from the Section 29(2) checkpoint. Verified the prior integrated run on commit `d43c7165a2ba14c70eb9e10673dc6b1c5e43b083`: all 37 Lean build targets compiled, but the Chapter 2 audit guard failed at line 130 because the Section 29(2.2) operative assessment did not explicitly disclose that its declaration list included section-level rather than exclusively clause-specific mappings.
- Corrected that narrow audit disclosure and synchronised the corresponding Section 29(2.2) remediation-queue record. This is a documentation/traceability correction; it does not alter the constitutional source or the legal status of the provision.
- Compared the exact Section 29(3) source text with the existing institution model. The previous `IndependentEducationalInstitution` structure represented four institutional predicates, but did not separately express the universal rights-holder scope of “Everyone has the right”.
- Added `Section29UniversalIndependentEducationEntitlement`, indexed by person, and a theorem projecting the establishment-and-maintenance entitlement to every person in its domain. Kept this universal holder model distinct from the institution-specific exercise conditions.
- Retained the four cumulative conditions in `IndependentEducationalInstitution.permitted` and added separate proof projections for own expense, racial non-discrimination, State registration, and standards not inferior to those at comparable public educational institutions. This makes it impossible to mistake one condition for a substitute for another.
- Updated the four Section 29(3), 29(3)(a), (b), and (c) Chapter 2 audit rows, their remediation-queue mirrors, and the Section 29 targeted review-log entry. All remain PARTIAL / HISTORICAL_SOURCE_ONLY: the legal content, discrimination standard, registration regime, comparator and standards evidence, implementation, current-law concordance, binding authority and institution-specific application remain unresolved.
- No actual institution is assessed; no claim of statutory compliance or current-law completeness is made. Section 29(4)'s permissive subsidy rule remains distinct and is not converted into an entitlement or State funding duty.
- Verification correction: the first run for this increment reached the Lean build and caught a type error in the new universal-holder theorem. The structure initially stored only a proposition-valued predicate; it now also carries an explicit universal proof field, and the theorem projects that proof. This preserves the intended universal-right semantics and fixes the proof/prop distinction. A fresh full CI run is pending.
- Integrated verification detail: after the proof-field correction, the next CI run successfully compiled all 37 Lean targets, including `Rights.Detailed`. It then failed only at the same Chapter 2 audit guard because the mapping disclosure had been placed in the declarations column rather than the operative-assessment column. The disclosure is now in the required operative-assessment field and the queue mirror already carries the matching text; a new run is pending.
- The Lean build and integrated guards for the new increment are pending. The prior run's failure was specifically the Section 29(2.2) audit-disclosure guard; it was not a Lean compilation failure.
- Work remains on `master`; no branches or pull requests were created.

## 23 December 2026 — Section 29(2) reasonable educational alternatives inquiry

- Continued from the Section 27 increment and its integrated-check repair; no earlier constitutional replay or audit phase was restarted.
- Added `Section29ReasonableAlternativesAssessment` in `Rights/Detailed.lean`. Its five separate conjuncts record consideration of all reasonable educational alternatives, explicit inclusion of single-medium institutions, equity, practicability, and the need to redress past racially discriminatory laws and practices.
- Added five Lean theorem projections, one for each required consideration. This prevents the three paragraph (a)–(c) factors from being collapsed into a generic alternatives inquiry and makes the express single-medium-institution example visible in the model.
- Kept this alternatives inquiry distinct from the separate reasonable-practicability qualification governing provision of education in the official language of choice at public educational institutions.
- Anchored the new model and proofs in the Section 29(2), 29(2)(a), 29(2)(b) and 29(2)(c) Chapter 2 audit rows, their remediation-queue mirrors, and the section 29 review-log entry. The records remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN because the substantive legal and factual questions remain.
- Remaining gaps include the meaning and weight of equity, practicability and redress; the actual reasonable-alternatives process; the reasonable-practicability threshold; relevant school-language and admission legislation; binding authority; amendment/current-law concordance; and evidence-based application. The formal model makes no finding that any actual State decision is adequate or compliant.
- Section 27 CI repair: the first integrated run after the new projections failed at the Chapter 2 audit guard because the stale gap description still said the projections were outstanding. The Lean build itself had compiled all 37 targets. Corrected the stale audit and remediation wording while preserving the substantive semantic gaps. A fresh integrated run is required to verify the repaired records.
- No source text, amendment replay, legal coverage class or historical-source status was changed. Work remains on `master`; no branches or pull requests were created.

## 23 December 2026 — Section 27(1)(a) independent access-right projections

- Continued from the verified Section 21 checkpoint without replaying earlier work. Inspected the current master history and confirmed that Sections 22–28 had already received subsequent source-bounded audit/model work; the next concrete gap was explicitly recorded in the Section 27 audit and remediation rows.
- Compared the four Section 27(1)(a) access categories in pinned `en/02.md` with `Section27UniversalSocialRightsEntitlement`. The existing theorem proved the four entitlements only as one conjunction, leaving the audit's stated direct-projection gap.
- Added four independent Lean theorems for access to health-care services (including reproductive health care), sufficient food, sufficient water, and social security. Each theorem projects only its own limb from the universal person-indexed entitlement.
- Kept appropriate social assistance conditional on inability to support oneself and dependants; it is not promoted to an unconditional fifth universal access right. Kept the State's subsection (2) measures/resource/progressive-realisation duty and subsection (3) emergency-treatment prohibition separate.
- Anchored the four new declarations in all six Section 27 Chapter 2 audit rows, the exact remediation-queue mirrors and the Section 27 review-log entry. Updated the gap description: the four universal projections are now proved; substantive standards, legislation, precedent, current-law reconciliation, evidence and factual application remain open.
- No constitutional source text, amendment replay entry, legal test, or coverage status was changed. All six Section 27 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY pending the outstanding legal and evidential work.
- Lean CI verification is pending for this increment; no successful build is claimed until the workflow completes.

## 23 December 2026 — Children’s Act sections 9 and 31 reconciled

- Reviewed the Department of Justice-hosted consolidated Children’s Act text (downloaded 29 May 2025; amendment/commencement table current through 28 May 2025) against the relevant principal-Act provisions. Sections 9 and 31 both commenced on 1 July 2007 and carry no section-specific amendment annotation in that consolidated text. The amendment table identifies the amending Acts and commencement dates, while amendments to other provisions are expressly annotated (for example ss 24 and 45). This supports a bounded finding that no amendment to principal-Act ss 9 or 31 is identified in the listed commenced instruments.
- Section 9 imposes a paramount best-interests standard for matters concerning a child's care, protection and well-being; it is not a consent mechanism. Section 31(1) requires a parental-responsibility holder to give due consideration to a child's views and wishes before specified major decisions; s 31(1)(b)(iv) includes decisions likely significantly to change or adversely affect the child's health or general well-being. This is a participation constraint on the decision-maker, not an express transfer of legal consent authority to the child.
- The principal-Act section numbers must be distinguished from section numbers in an amending Act. The 2022 Amendment Act does amend several principal-Act provisions, but the consolidated text's annotations do not identify amendments to principal ss 9 or 31.
- Legal boundary unchanged: neither s 9 nor s 31 is treated as displacing NHA s 71's express research-consent requirements. The statutory tension between NHA s 71 and the 2024 Guidelines' independent-choice/parental-permission-waiver route remains unresolved.
- Source: [Department of Justice consolidated Children’s Act PDF](https://justice.gov.za/legislation/acts/2005-038%20childrensact.pdf), including its commencement/amendment table and text of ss 9 and 31. See also [South African Government Act portal](https://www.gov.za/documents/childrens-act) for the amendment list.

## 23 December 2026 — latest CI verification and Children’s Act amendment-boundary audit

- Reviewed the complete job and decoded log for [CI run 51308006877](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51308006877), on `master` at `dd6db840deb003b382f11d2c834e04e1dcf5f718). The single “Build constitutional model” job and all five substantive steps completed successfully. All 37 Lean targets compiled, including `Rights.Detailed`; all repository validators and the no-placeholder guard passed.
- The run confirms 33 pinned source files, sequential coverage for sections 1–243, 28 Constitutional Court authority records (20 targeted propositions, one interpretive-lineage model and seven initial references), nine-province section 161 inventory, 18 health-consent/human-research sources, all 18 enacted constitutional amendment instruments, 14 schedule/annexure source files, 1,943 reproduced clause-register records, 243 section records and 1,700 clause/text records. The six source-heading defects remain explicit. The 1,555-row PARTIAL remediation queue retains exact parity; that validates the queue, not semantic completion. The run separately reports the 124 unnumbered spans and their current classifications.
- Corrected interpretation remains in place: Guidelines §3.2.2.4 treats older-adolescent status (especially 16+) and minimal risk (generally) as contextual factors, not absolute gates. No s 71 statutory-consent requirement was removed from the Lean model.
- Extended the Children's Act amendment check. The official Proclamation 263 of 2025 brought only Children’s Amendment Act 17 of 2022 sections 4, 5, 8(e), 11 and 12 into force on 28 May 2025. The Act’s other listed provisions had commenced on 8 November 2023 under Proclamation 142 of 2023. Neither commencement tranche amends Children’s Act s 129. This narrows the identified 2022-amendment risk for the s 129 treatment-consent analysis, but does not replace a full amendment/commencement trace for every potentially relevant Children’s Act provision or establish that s 129 creates a research-consent route.
- The latest CI is a formalisation build, not a deployment. The paired deployment run’s deploy-to-web-server job was skipped; no live deployment is claimed.
- Primary sources checked: [Children’s Amendment Act 17 of 2022](https://www.gov.za/documents/acts/children%E2%80%99s-amendment-act-17-2022-english-isixhosa-05-jan-2023); [Proclamation 263 of 2025](https://justice.gov.za/legislation/notices/2025/20250528-gg52742-proc263-CA-Sections.pdf); [Department of Justice Children’s Act legislation index](https://www.justice.gov.za/vg/children.html).

## 23 December 2026 — CI audit and independent-minor-consent model refinement

- Reviewed the complete job record and decoded job log for [CI run 51297110402](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51297110402). The run completed successfully on `master` at `de1b64a1d32fedd7b3d5aeae7a3d3fc968722a82`; its sole job, “Build constitutional model”, and every listed step succeeded. The run summary confirms the source/register validators, clause audits, generated coverage reports, exact 1,555-row PARTIAL remediation-queue parity and no-placeholder guard. No deployment is inferred from this Lean workflow.
- The decoded job summary exposed a stale administrative description: it called the health-consent register an “eight-source” register although the validator and milestone now cover eighteen records. Corrected the generated CI summary to say “eighteen-record”; this is documentation accuracy, not a relaxation of validation.
- Re-read NDoH 2024 Guidelines v3.2 §3.2.2.4 against the Lean model. The text says “especially” older adolescents (16+) and “generally” minimal-risk research. These are not expressed as absolute age and risk preconditions. Corrected the model so those two features remain explicit contextual factors, while special circumstances, stakeholder engagement/evidence, REC approval, waiver and documentation remain distinct. Updated the review's account of the model. The statutory s 71 parent/guardian-consent issue remains unresolved; the model does not declare the guideline route legally effective.
- NHA consolidation audit remains bounded: the official Government Act portal points to the 2003 base Act and identifies the 2013 Amendment Act and 2023 NHI Act; the 2013 consolidated secondary text is dated 2 September 2013 and cannot serve as a post-2023 consolidation. The located 2013 amendment provisions do not amend ss 11 or 71; the NHI Act Schedule likewise does not amend those sections, and the Government portal still labels NHI Act commencement “To be proclaimed” at the time of review. No fully consolidated official provision-level NHA source was located. HC-001/HC-003 therefore remain base-text records read with the separately recorded amendment/commencement instruments; a consolidated provision-by-provision source map remains open.
- The Constitutional clause status is unchanged: s 12(2)(c) remains `PARTIAL / HISTORICAL_SOURCE_ONLY`.
- Primary/official sources checked: [NHA Act portal and amendment/commencement history](https://www.gov.za/documents/acts/national-health-act-61-2003-23-jul-2004); [official NHA base text](https://www.health.gov.za/wp-content/uploads/2022/05/NHREC-NHA-of-2003.pdf); [NHA Amendment Act 12 of 2013](https://www.gov.za/sites/default/files/gcis_document/201409/36702gon529_0.pdf); [NHI Act 20 of 2023](https://www.gov.za/sites/default/files/gcis_document/202405/50664nathealthinsuranceact202023.pdf); [NDoH 2024 Guidelines v3.2, §§3.2.2.1–3.2.2.4](https://www.health.gov.za/wp-content/uploads/2026/06/NDoH-2024-v3.2-master-signed.pdf).

## 23 December 2026 — Minor research consent, POPIA dual authorisation and CI corrections

- Reviewed the latest Lean CI logs. The Section 71 addition initially had a Lean documentation-comment parsing defect; that was corrected. A subsequent run built all 37 Lean targets but failed in the health-consent register validator because the current Children's Act source date check was case-sensitive. The validator now normalises case; the legal source requirement itself was retained.
- The current Children's Act consolidated text (HC-007, updated 28 May 2025) is now distinguished from the historical Justice Department Act copy (HC-006). The current source confirms the s 129 treatment/surgery boundary; it does not create a general research-consent route. HC-007 remains targeted secondary-source review pending Gazette-level verification of the relevant amendment and commencement history.
- Added HC-008 (POPIA) and HC-009 (Proclamation 11 of 2012) to the health-consent register. The latter records commencement of NHA ss 11 and 71 on 1 March 2012.
- Added HC-010, the NHREC registered-HREC list dated 23 October 2026. It lists SAMRC-HREC as Registered, verifying the registration condition at that date. This does not prove ongoing compliance or that the s 92(a)(ii) delegation remains in force; the validator now enforces this distinction. The first integrated run exposed that HC-010 was absent from the validator's explicit ID allowlist; the allowlist is now updated.
- Refined the POPIA analysis: s 35(1)(d) is a child-personal-information research-processing route, not participation consent. For a child's special personal information (including health information), POPIA s 4(5) requires both the s 27 and s 35 regimes. The research-purpose routes are separately represented by s 27(1)(d) and s 35(1)(d); the model includes a boundary theorem showing that s 35 alone is insufficient for the combined s 4(5) research exception.
- The POPIA model is deliberately bounded: it does not formalise the separate Information Regulator authorisation routes in ss 27(2) and 35(2), nor every Chapter 3 lawful-processing condition. It does not imply that data-processing authorisation satisfies NHA s 71 consent.
- Added a second Section 71 guideline boundary theorem: an REC-approved independent-choice route and capable minor's own consent can be recorded while the statutory parent/guardian-consent proposition remains false. Together with the waiver/consent coexistence theorem, this shows neither the presence nor absence of statutory parental consent follows merely from the guideline waiver record. The theorem does not decide the legal validity of that guideline route.
- Formalised ongoing participation withdrawal separately from withdrawal of consent to store/retain human biological material or data. The model captures cessation of future participation without prejudice, cessation of further use after storage withdrawal, return/destruction of remaining HBM, and the distinct feasible/infeasible data-withdrawal paths. It does not infer that participation withdrawal automatically deletes all prior data or that technical infeasibility authorises further use.
- Refined the 2024 independent-minor-consent model after checking the exact wording of Guidelines §3.2.2.4: older adolescence (especially 16+) and minimal risk (generally) are contextual suitability factors, not categorical gates. The request predicate now centres special circumstances and evidenced community engagement/support; REC approval and documentation remain separate. The theorem that a supported request does not compel REC approval is retained.
- Corrected a category distinction in the POPIA review: personal information concerning a child is separately regulated under ss 34–35 and is not automatically 'special personal information' solely because the data subject is a child. Where the child's data also falls within a s 26 category (e.g. health information), s 4(5) requires both the s 27 and s 35 regimes. Updated HC-008, its validator, the review and README.
- Updated the health-consent register and validator, Section 12(2)(c) review, Lean README and this milestone. The health-consent authority register now contains eighteen records.
- No constitutional clause status was promoted. Section 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Sources: [2024 NDoH Ethics in Health Research Guidelines, v3.2](https://www.health.gov.za/wp-content/uploads/2026/06/NDoH-2024-v3.2-master-signed.pdf); [POPIA 4 of 2013, official Justice Department text](https://www.justice.gov.za/legislation/acts/2013-004.pdf); [Children's Act consolidated text](https://www.saflii.org/za/legis/consol_act/ca2005104.pdf); [Proclamation 11 of 2012](https://www.gov.za/documents/proclamation-11-commencement-certain-sections-national-health-act-2003-27-feb-2012); [NHREC registered-HREC list, 23 October 2026](https://www.health.gov.za/wp-content/uploads/2026/10/List-of-NHREC-HRECs-23-Oct-2026.pdf).
- CI corrections recorded: run [51294695794](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51294695794) exposed the missing HC-010 validator ID; a subsequent run exposed a mismatch between HC-008 limitation wording and its validator phrase; and run [51295911766](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51295911766) exposed a noncomputable `if` over an arbitrary Lean proposition in the withdrawal model. The model now uses explicit feasible/infeasible implications, and the source/validator wording and ID allowlist are reconciled. Full Lean CI passed on [51296816457](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51296816457) and again on [51296908658](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51296908658): all 37 Lean targets built; all eighteen health-consent sources validated; all 239 Chapter 2 records remained PARTIAL/HISTORICAL_SOURCE_ONLY; and the 1,555-row PARTIAL remediation queue retained exact parity. The CI guard found no `sorry`, `admit`, or `axiom` declarations. Deployment pre-checks passed, but the deploy-to-web-server job was skipped because `master` is not an allowed deployment branch; no live deployment is claimed.

## 23 December 2026 — Children's Act interface for minor research consent

- Reviewed the official Children's Act 38 of 2005 source, including s 129(1)–(10), s 130 and s 134. Section 129 concerns medical treatment and surgical operations; ss 130 and 134 are specific HIV-testing and contraceptive routes. None is treated as a general independent-consent route for research participation.
- Kept the Children's Act s 129 age-over-12 and maturity test confined to medical treatment. It is not imported into NHA s 71's separate capable-of-understanding research-consent test. NHA s 71(1)'s notwithstanding-any-other-law wording is recorded as a key statutory boundary, subject to full interpretive review.
- Added HC-006 to the health-consent register and expanded its validator to guard against conflating treatment consent with research consent. The register now contains fourteen records.
- The linked Justice Act PDF reflects amendments only through Act 41 of 2007; the Government portal identifies later amendments, including Act 17 of 2022. Current amended wording and the amendment history of ss 9, 31 and 129–134 remain to be reconciled. HC-006 therefore remains INITIAL_SOURCE_REVIEW.
- Updated the Section 12(2)(c) review and Lean README. No clause status was promoted; s 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Sources: [Children's Act — Justice Department PDF](https://www.justice.gov.za/legislation/acts/2005-038%20childrensact.pdf); [South African Government Act portal and amendment history](https://www.gov.za/documents/childrens-act).
- CI verification is pending; no deployment is claimed.

## 23 December 2026 — Section 92(a)(ii) minor-research delegation evidence and model gate

- Located the primary one-page Minister of Health delegation letter hosted by the South African Medical Research Council. It is addressed to the MRC Ethics Committee chairperson (REC reference REC-050809-22-RA Level 02) and delegates the s 71(3)(a)(ii) power under NHA s 92(a)(ii), subject to NHREC registration under s 73 and adherence to NHREC research-ethics norms and standards.
- The handwritten date appears to read 7 October 2014; it is expressly recorded as provisional. The instrument names the MRC Ethics Committee. It is not treated as a blanket delegation to every NHREC-registered REC.
- Added source record DELEGATION-001 to the health-consent authority register and extended its validator to require the named-REC and limited-scope caveats.
- Tightened Section71MinorResearchSafeguards: the non-therapeutic pathway now requires both a consent decision and a separate recorded proposition that the decision-maker's authority is valid. This prevents a mere ministerial/delegated-consent flag from silently proving the delegate's legal authority.
- Reconciled the Section 12(2)(c) review's stale source counts and outdated description of the minor-research model. The review now distinguishes the located MRC instrument from unresolved current registration/compliance, continued delegation, later variation/revocation and other RECs' instruments.
- No constitutional clause status was promoted. Section 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Sources: [SAMRC-hosted Minister of Health delegation letter](https://www.mrc.ac.za/sites/default/files/attachments/2022-12/MOHletter.pdf); SAMRC's [HREC guideline page](https://www.mrc.ac.za/research/rio-hrec-guideline-documents) identifies the letter and describes the conditions.
- Full Lean CI passed on commit `7105d1ea4406d06af2fbe60799adf9e58d5a8503` (run [51289382780](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51289382780)): all 37 Lean targets built; all fourteen health-consent sources validated; all 239 Chapter 2 records remained PARTIAL / HISTORICAL_SOURCE_ONLY; and the 1,555-row PARTIAL remediation queue retained exact parity. The CI validator initially exposed that s 92(a)(ii) appeared in the citation field but not the provisions/pinpoints field; the register was corrected, not the validator weakened. The paired deployment workflow passed its workflow/pre-check, but the actual deploy-to-web-server job was skipped because `master` is not an allowed deployment branch. A subsequent documentation-only correction to the Section 12 review's source-count text is commit `5bfa187cc0c1670e3955b1ed1cb87ad85a090f55`; its Lean CI run is pending. No deployment is claimed.

## 23 December 2026 — Section 9(3) ground-to-discrimination audit

- Compared the pinned clause in `en/02.md` with the State-claim representation. The claim already carried a non-empty open-ended ground list and a direct/indirect mode, but its `discriminationOccurred` proposition was unconstrained and could be asserted without a qualifying ground assessment.
- Replaced that free-standing proposition with a derived predicate. Each pleaded ground must have a matching `HarksenGroundAssessment`; discrimination is established only if at least one matching assessment satisfies the listed-ground or analogous-ground test.
- Added proofs that every pleaded ground has a matching assessment, that discrimination requires a qualifying assessment, and that direct and indirect modes are each representable. Added a negative witness showing that an unlisted attribute without the dignity/comparable-serious-impact threshold does not establish discrimination.
- Kept unfairness separate from discrimination. The Section 9(5) presumption remains in its own model and is not yet integrated into the Section 9(3) State-claim type. The dedicated State rule quantifies over every person, but real institutional classification and evidence remain outside the model.
- Updated the Section 9(3) clause-audit row, Section 9 review-log anchors, exact remediation-queue mirror, theorem-dependency explanation, authority review and CI dependency guard. No new case-law corpus or scope was added. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY and OPEN.
- Full Lean CI passed on commit `503f8f9ffd0b65e48f8a2a4ed902cf462187963b` (run [51253342663](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51253342663)): all 37 Lean targets compiled; the 33-entry review log, all 239 Chapter 2 source records, theorem-dependency checks, exact remediation queue and remaining repository guards passed. The deployment pre-check passed, but the actual deployment job was skipped; no deployment is claimed.

## 23 December 2026 — Section 9(1)–(2) semantic formalisation audit

- Rechecked the clause text in en/02.md against the Section 9 declarations. Found that the Section 9(1) distinct-limbs theorem was only a definitional expansion; Section 9(2)'s beneficiary-kind enum was not used by the measure qualification; and qualification, permission and actual adoption were not independently represented.
- Added three Section 9(1) non-entailment witnesses: equality before law does not entail equal protection or equal benefit; equal protection does not entail the other limbs; and equal benefit does not entail the other limbs. The universal person-scope projection theorems remain separate.
- Recast Section 9(2)'s full-and-equal-enjoyment limb as normative inclusion in equality's content, separate from factual achievement. Added a witness where the normative inclusion holds but actual full/equal enjoyment does not.
- Made the remedial-measure alternatives operative: beneficiary is either one person or a non-empty category; measure form is legislative or other; each target beneficiary must be disadvantaged by unfair discrimination and within the measure's design to protect or advance. Qualification, the constitutional permission to take the measure, and actual adoption are now distinct propositions, with an explicit permission rule and a non-adoption witness.
- Kept the Van Heerden three-limb internal test as a separate authority-derived assessment. No new case-law records, statutory corpus or wider subject matter were added.
- Updated the Section 9(1) and 9(2) clause-audit declaration anchors and limitations, the consolidated Section 9 review log, exact remediation-queue mirrors and theorem-dependency documentation. Added CI guards for each new counterexample witness. Both clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY and OPEN in the remediation queue.
- Verification sequence: the first CI run exposed Lean pattern/proposition mistakes in the new beneficiary and permission definitions; these were corrected. The next run compiled all 37 Lean targets successfully but exposed two trace-integrity issues: the review-log guard rejected a generated structure-field projection incorrectly written as a namespaced declaration, and the clause-audit guard required explicit disclosure that section-level links remain distinct from clause-specific semantic closure. Both were corrected; the review-log and audit anchors now resolve, and the remediation queue was resynchronised. Final full Lean CI passed on commit `00912c2b64858d9e551a6a24ad31ee1d50a5045f` (run [51250835852](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51250835852)): all 37 Lean targets compiled, and the source manifest, coverage index, Section 7 checks, case-law register, ontology, review log, Chapter 2 audit, remediation queue and remaining repository guards passed. The paired deployment pre-check passed (run [51250837038](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51250837038)), but the actual deployment job was skipped; no deployment is claimed.

## 23 December 2026 — Section 9 prohibition-route semantic audit

- Audited the five Section 9 source clauses against the pinned English text and the existing Rights.lean declarations. The audit found that the shared DiscriminationClaim.prohibited predicate required only that discrimination occurred and was unfair; it did not require the actor to fall within either constitutional prohibition route.
- Corrected the generic claim adapter. DiscriminationClaim.prohibitionSources now determines whether section 9(3), section 9(4), or both routes apply; hasProhibitionSource is a required conjunct of prohibited. A generic claim with no applicable route can no longer be classified as prohibited merely because discrimination and unfairness inputs are true.
- Added section9_no_prohibition_without_prohibition_source and the concrete witness section9_claim_without_actor_route_is_not_prohibited. The witness supplies true discrimination and unfairness inputs for an actor with neither route and proves the generic prohibition predicate remains false. Updated the listed-ground conversion theorem so its equivalence is conditional on an applicable route; this prevents the section 9(5) presumption from manufacturing a prohibition route by itself.
- Preserved the legal boundary: State capacity and section 9(4) person status remain independent classification inputs. The model does not decide whether a particular State entity is a "person" for section 9(4), nor whether discrimination, unfairness or the relevant facts are established.
- Updated all five Section 9 clause-audit declaration lists, the Section 9 review-log anchors, the canonical remediation queue entries, the selected theorem-dependency guard and the existing ontology mapping. No new concepts or authority records were added.
- All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY; the remediation queue remains OPEN. This correction closes one formal logic defect in the shared claim adapter, not the wider Section 9 semantic or legal review.
- Verification: the first CI attempts exposed and led to correction of (1) a proof projection mismatch in the revised section 9(5) adapter, (2) a missing theorem-dependency documentation anchor, and (3) the need to include a concrete source-free counterexample in the selected dependency guard. Full Lean CI passed on the final code and documentation commit `209b81ccaa059ef90a6755ffeb5a8460c24097b1` (run [51191042169](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51191042169)); all 37 Lean targets and configured repository guards passed, including the Section 9 review log, Chapter 2 audit, theorem-dependency guard, ontology validator and exact remediation-queue parity. The final witness uses internally consistent actor inputs. This verifies the checked artefacts, not the wider legal correctness or semantic closure of Section 9.

## 22 December 2026 — Latest integrated verification

- Full Lean CI passed on `5677eba7e4cf6fc43e525d8016eed843971c81e7` (run [51181409873](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51181409873)); all 37 build targets and configured repository guards passed.
- Verified 108 unique Section 7(2) right/duty cells (0 assessed / 108 unassessed), all 108 doctrinal starting points, all 239 Chapter 2 source records still PARTIAL / HISTORICAL_SOURCE_ONLY, and exact parity for all 1,555 remediation-queue rows.
- Ontology validation passed: 30 concepts, 22 relationships, 70 artifact mappings and 23 Lean ontology references.
- The workflow summary now reports the current 124-record unnumbered source register (44 model-scope reconciled, 78 amendment/commencement notes, one structural table caption and one superseded placeholder); the stale 121-record diagnostic is corrected.
- Deployment pre-check passed (run [51181412413](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51181412413)); actual deployment was skipped.

## 22 December 2026 — Section 8(1) institutional-reference catalogue completeness

- Added `section8_every_named_institutional_reference_is_listed` to prove that every constructor in the four-label Section 8(1) institutional-reference type appears in its catalogue.
- The existing duplicate-free theorem and four-entry list-length theorem remain separate. The model asserts distinct textual references, not mutually exclusive real-world institutional membership.
- Updated the Section 8 audit anchors, remediation queue, review log and ontology mapping. This closes catalogue completeness only; classification of particular institutions and bodies remains open.

## 22 December 2026 — Section 7/8 tranche verification

- Lean CI passed on commit `e0263302cd5ca6dfea08213d923465316e221d9` (run [51180677355](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51180677355)): all 37 build targets and configured repository guards passed.
- Confirmed 108 Section 7(2) right/duty cells, all still unassessed; 108 right-specific doctrinal starting points validated; the 239 Chapter 2 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY; the 1,555-row remediation queue has exact audit parity; and ontology validation passed (30 concepts, 22 relationships, 70 artifact mappings).
- The paired deployment pre-check passed (run [51180679366](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51180679366)); actual deployment was skipped.
- The CI verification summary was corrected to report the current 124-record unnumbered register rather than its stale 121-record count. This summary-only correction is included in the subsequent verification run.

## 22 December 2026 — Section 8(3)(a) apply/develop branch correction

- Tightened `CommonLawRightsDevelopment.discharge`: where legislation does not give effect to a right, the model now requires common-law development if development is necessary; otherwise it requires application of existing common law.
- The earlier disjunction allowed a court to satisfy the model by applying existing common law even when the model's own `developmentNecessary` input was true. That logical branch was too permissive and has been removed.
- Added separate Lean theorems for the necessary-development and existing-law-application branches. The necessity determination remains an external legal input; the model does not decide it.
- Updated the Section 8(3)(a) clause audit, review log and remediation queue. Section 8 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending authority, extent and case-specific analysis.

## 22 December 2026 — Section 8(2) catalogue proof precision

- Refined the private duty-bearer proof names so the two-entry length/duplicate theorem does not overclaim completeness by itself.
- Added `section8_every_private_duty_bearer_is_listed`, which proves membership for both constructors of the dedicated natural-person/juristic-person type.
- Updated Chapter 2 audit anchors, section review log, remediation queue and ontology mapping. Section 8 remains PARTIAL / HISTORICAL_SOURCE_ONLY; the new proofs establish the type domain only, not the applicability of section 8(2) to any particular person or dispute.

## 22 December 2026 — Section 8(2) private duty-bearer domain

- Added a dedicated `Section8PrivateDutyBearer` type with exactly two constructors: `naturalPerson` and `juristicPerson`, matching the express section 8(2) text.
- Changed both section 8(2) horizontal-application records to use this restricted type rather than the general `DutyBearer` ontology, which also contains the State, legislature, executive, judiciary, organs of state and courts.
- Added a duplicate-free two-entry catalogue theorem and linked its anchors through all five Section 8 clause audit rows, the section review log and the Section 8(2) remediation queue entry.
- This closes a type-level category leak: the section 8(2) private-person route can no longer be instantiated with a State/public institution actor. It does not decide whether a particular natural or juristic person is bound in a particular matter, or the extent of that duty.
- Section 8 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Further work remains on the legal classification of particular bodies/instruments, horizontal application, common-law development, juristic-person compatibility, binding authority and current-law/factual application.

## 22 December 2026 — Section 7(2) contextual assessment boundary

- Reconciled the constitutional duty domain with the case-specific engagement inquiry. Section 7(2) attaches the four general duties to the rights in the Bill of Rights; the particular measure, positive response, intensity and factual trigger remain right- and context-specific.
- Corrected the method text so that a context-specific finding that a particular measure is not required cannot be mistaken for a categorical exclusion of one of the four duties from a right.
- Added an explicit `assessment_context` field to all 108 rows in `SECTION7_DUTY_MATRIX.tsv`. It remains blank for all unassessed rows and is now mandatory for any row advanced to review. A `NOT_APPLICABLE` outcome must be tied to that bounded context.
- Strengthened `check-section7-matrix.py` to reject reviewed rows without a defined context and to reject unassessed rows containing contextual findings. The 108 rows remain unassessed; no factual compliance, breach or blanket inapplicability finding has been manufactured.
- Renamed the Lean evidence-schema field `dutyApplicable` to `contextualDutyEngaged`, clarifying that it is a case-specific input and not a categorical right/duty classification.
- Updated the 108 doctrinal starting-point notes, source method, README target summary and reconnaissance/progress records. The Section 7(2) clause remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Next: verify the Lean build and all register guards; then continue the ordered Chapter 2 source-to-model review, beginning with the exact duty-bearer/holder and internal qualification semantics in sections 8–11.

## 22 December 2026 — Full verification after source-register and coverage-report corrections

- Full Lean build and all repository guards passed on commit `4d8a48c2627f1eb3207cc5963ecb63a59c1f6c17` (run [51176653090](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51176653090)).
- This run includes the 124-row unnumbered source register, explicit-marker coverage check across all 14 English source files, overlap handling for the three unnumbered markers already represented in numbered clause audits, 1,700-row generated clause register, 124-record coverage report and exact remediation-queue parity.
- The paired deployment pre-check passed (run [51176654049](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51176654049)); the actual deployment job was skipped. No deployment is claimed.
- The validation failures encountered while changing the register were guard/report defects, not Lean proof failures: stale 121-row assumptions, failure to count audit-overlapping unnumbered markers as reconciled, and a report-generator reference to an unloaded register variable. Each was corrected and the final complete run passed.
- Current status remains intentionally conservative: 239 numbered Chapter 2 audit rows are still PARTIAL / HISTORICAL_SOURCE_ONLY; the unnumbered register's 44 model-scope reconciliations are bounded source-to-model links, not a certification of current law or exhaustive legal semantics.

## 22 December 2026 — Unnumbered source-marker completeness and Section 24

- Scanned all 14 pinned English Markdown source files for explicit `unnumbered` markers. Three operative spans were absent from the register: Section 1's opening state-character statement, Section 24(1)'s introductory rights span, and Section 38(1)'s opening standing/remedy span.
- Added records U122–U124 with exact file/line spans and links to the existing formal models. The register now has 124 contiguous records; `MODEL_SCOPE_RECONCILED` rises from 41 to 44.
- Strengthened the unnumbered-register validator to scan the source corpus and require every explicit unnumbered marker to be covered by a record. This catches omissions that contiguous record IDs and expected counts cannot detect.
- Section 24: added duplicate-free and exhaustive-relative-to-type proofs for the three environmental-measure constructors, plus a theorem explicitly connecting the justifiable economic/social development qualification to the sustainable-development/resource-use measure. Updated clause/review mappings, theorem guard and remediation queue.
- The 239 numbered Chapter 2 rows remain PARTIAL/HISTORICAL_SOURCE_ONLY; these source inventory and structural proof improvements do not close the underlying legal review.

## 22 December 2026 — Sections 23, 25, 28 and 35 catalogue completeness

- Section 23: added duplicate-free and constructor-exhaustive proofs for all ten LabourRight categories.
- Section 25(3): added duplicate-free and constructor-exhaustive proofs for all five compensation circumstances. Case-specific relevance remains independently modelled; no rule that every factor applies in every case has been introduced.
- Section 28: added an exhaustive-constructor proof for all thirteen child-right categories; the existing length and duplicate-free proof remains.
- Section 35: added duplicate-free and exhaustive-constructor proofs for the twelve arrested/detained categories and seventeen fair-trial categories. The arrest/detention stage partition and separate arrested, detained and accused holder triggers remain unchanged.
- Updated Chapter 2 audit rows, review log and theorem-dependency guard. Reconciled 88 affected remediation-queue rows; a fresh comparison against all thirteen chapter audits again shows 1,555 expected/actual PARTIAL rows and zero missing, extra or trace drift.
- Full Lean CI passed on commit `5ec9dcc` (run 51173522410). The paired deployment pre-check passed (run 51173524223); actual deployment was skipped.
- Next: continue clause-level semantic review beyond finite catalogue integrity, then complete current-law temporal and primary-source provenance work.

## 22 December 2026 — Section 23 collective-bargaining proof guard

- Confirmed that the formal model already separates the three section 23(5) holder classes: trade unions, employers' organisations and employers.
- The Chapter 2 clause audit and targeted review log already listed all three proofs, but the theorem-dependency CI guard checked only the trade-union theorem. Added the employers' organisation and employer theorems to the guard.
- Updated the dependency documentation to name all three proofs explicitly. No change to the substantive model was required; this closes a proof-governance gap, not the outstanding labour-law doctrine or current-law review.

## 22 December 2026 — Verification and reconciliation checkpoint

- The finite catalogue additions for Sections 12–17 and 19 are present in the model, audit registers and theorem-dependency guard. A static source check found all 89 configured anchors (49 in `Rights.lean`, 40 in `Rights/Detailed.lean`) in their declared modules after the Section 14 anchors were relocated correctly.
- The remediation queue was rechecked against all thirteen chapter audits after the latest Chapter 2 catalogue changes: 1,555 expected PARTIAL spans, 1,555 queue entries, zero missing, zero extra and zero declaration/gap/currency drift.
- Full Lean CI passed on commit `afa20b1` (run 51172446250). The paired deployment workflow's configuration/branch pre-check passed (run 51172447919); the actual deployment job was skipped. A later theorem-dependency script normalisation commit `d666441` is still undergoing its own Lean verification, so the passing run is not represented as verification of that later commit.
- No clause was reclassified as legally complete or current-law verified. The Chapter 2 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY; the remediation queue is an open execution inventory.

## 22 December 2026 — Sections 12 and 14 catalogue completeness

- Section 12(1): added duplicate-free and exhaustive-relative-to-type proofs for all five freedom/security catalogue constructors.
- Section 12(2): added the corresponding proofs for all three bodily/psychological integrity catalogue constructors. The separate umbrella-right mappings remain unchanged.
- Section 14: added duplicate-free and exhaustive-relative-to-type proofs for all four privacy catalogue constructors in `Rights.lean`.
- Updated Chapter 2 audit and review-log anchors; added the new proof anchors to the theorem-dependency CI guard.
- The latest workflow for the guard changes is still running; no green result is claimed for these additions yet.

## 22 December 2026 — Section 38 remedy relationship refinement

- Added `Section38RemedialPower.declarationOfRightsIsIncludedInAppropriateRelief` and `section38_declaration_of_rights_is_a_form_of_appropriate_relief`, connecting the expressly named declaration-of-rights option to the general appropriate-relief power.
- Preserved the separate witness that appropriate relief may be available without a declaration, so the inclusion relationship is not misread as making declarations mandatory.
- Updated the Section 38 clause audit, review log, theorem-dependency guard/documentation, reconnaissance report and remediation queue. The queue now mirrors the clause audit's declaration traces and unresolved gaps.
- This is a structural source-faithfulness refinement; it does not settle which remedy is appropriate in a particular case.

## 22 December 2026 — Full remediation queue reconciliation

- Compared `CLAUSE_REMEDIATION_QUEUE.tsv` against all thirteen `CHAPTER*_CLAUSE_AUDIT.tsv` files using the canonical five-field source-span key.
- Result: 1,555 PARTIAL audit rows and 1,555 queue rows; zero missing, zero extra and zero declaration/gap/legal-currency drift. Refreshed 226 Chapter 2 queue rows from the canonical audit register.
- This repairs tracker integrity only. It does not close any clause or convert historical-source-only status into current-law verification.
- The Lean workflow on commit `ed7f35d` passed (run 51171138413); its paired deployment pre-check passed (run 51171140213), while the actual deploy job was skipped. A later guard-only commit `2cf3e3b` is currently undergoing its own Lean run.
- The latest unnumbered-register guard now requires the Section 13 universal and duplicate-free catalogue anchors; U006 retains the three original individual prohibition theorem references as well.
- Next: continue semantic audit of Chapter 2 and then provision-version/current-law and primary-source provenance work. The README continues to point to the milestone backlog as the controlling target.

## 22 December 2026 — Section 37 emergency model refinement

- Added `emergencyThreatCategories`, a six-entry catalogue for the statutory qualifying threat categories, with cardinality, duplicate-freedom and completeness proofs.
- Corrected `ReviewableEmergencyMatter` so section 37(3) covers legislation or any other action consequent on an emergency declaration, not only executive action.
- Confirmed the extension model carries an underlying declaration and requires its validity before extension. The first/subsequent vote thresholds, public debate and three-calendar-month limit remain distinct conditions.
- Updated the Chapter 2 clause audit, targeted review log and theorem-dependency guard. This does not determine the factual national-life threshold, necessity, strict necessity, international-law compliance or exact calendar computations.
- CI is running against the current changes; no deployment is claimed.

## 22 December 2026 — Sections 13, 15–17 and 19 catalogue proof coverage

- Extended Section 13 and Section 15 beyond duplicate-free lists: each finite catalogue is now proved to include every constructor of its corresponding inductive type.
- Added the same exhaustive-and-duplicate-free checks for Section 16's five expression forms and Section 19's three political-choice activities.
- Section 17's four activities already had exhaustive and duplicate-free proofs; both remain in the theorem-dependency guard.
- Corrected theorem-dependency module assignments: 29 anchors had been listed under `Rights.lean` despite their declarations residing in `Rights/Detailed.lean`. The guard now checks the declarations in their actual source module; a static cross-check found zero missing anchors in either module.
- CI exposed two further register issues and they were corrected: U006 again contains all three original Section 13 individual theorem anchors (plus the new catalogue proofs), and parent rows in Sections 16/19 disclose the wider section-level mapping as required. Section 39 parent rows were normalised to the same disclosure rule.
- The current Lean run on commit `217f4e6` is still in progress. Earlier failures are not counted as successful verification; deployment status is not inferred from a pre-check.
- Next: continue the chapter-level semantic audit, with priority on Sections 12–20 catalogue/holder/condition fidelity, then recheck the remainder of Chapter 2 and move to current-law temporal semantics and primary-source provenance.

## 22 December 2026 — Repository-wide source-span reconciliation

- Reconciled the coverage index, remediation queue and unnumbered register rather than treating their row counts as interchangeable.
- Current `CLAUSE_COVERAGE.tsv`: 1,943 records (243 section headings + 1,700 clause/text spans); clause/text semantic statuses are 64 MODELLED, 1,556 PARTIAL and 80 UNASSESSED.
- The remediation queue has 1,555 OPEN rows because it covers numbered PARTIAL clauses. The additional PARTIAL text span is section 82's unnumbered operative text, separately tracked as U033 with MODEL_LINKED_REVIEW_REMAINS. This is intentional scope separation, not a missing numbered-clause queue entry.
- The 121-row unnumbered register comprises 40 operative-text spans, 78 amendment/commencement provenance notes, two constitutional reference tables and one superseded-provision placeholder. Corrected U004's record_kind from the erroneous MODEL_SCOPE_RECONCILED value to UNNUMBERED_OPERATIVE_TEXT.
- Verified six source-heading anomalies against official Justice chapter pages: s36 headed "26"; s52 headed "53"; s95 missing its heading period; s146 heading omits its number; s192 headed "193"; s226 heading omits its number. The coverage index records canonical provision mapping. Source text remains unchanged pending an explicitly reviewed source-baseline refresh.
- Of 243 section headings, 237 remain HEADING_LOCATED_UNASSESSED. This is structural discovery, not semantic or current-law review.
- These findings have been added to `FORMALISATION_RECON_AUDIT.md`; next step is primary-source verification of the six heading anomalies and then clause-level reconciliation of the 1,556 PARTIAL spans.

## 22 December 2026 — Sections 38–39 refinement and guard repair

- Section 38: added `Section38StandingFacts` so each of the five constitutional standing bases maps to its corresponding actor capacity. Added `Section38GroundedEnforcementClaim`, requiring the actor to satisfy the selected basis in addition to an alleged infringement/threat and competent-court availability. The generic claim now also requires an explicit standing-established premise.
- Section 39(1): added `Section39UniversalInterpretationDuties`, indexing the mandatory duties over courts, tribunals and forums and triggering them only when interpreting the Bill of Rights. Foreign-law consideration remains permissive.
- Section 39(2): added `Section39UniversalDevelopmentDuties`, binding spirit, purport and objects promotion to the decision-maker and the listed task.
- Corrected the theorem-dependency guard's module map: 24 Chapter 2 anchors previously checked in `Rights.lean` actually reside in `Rights/Detailed.lean`. Corrected U006 and its guard to use the current Section 13 universal-catalogue and duplicate-free proof names.
- CI exposed three actual guard/build defects during this tranche: stale module paths, obsolete U006 theorem names, and an initial Section 39 theorem projection arity mismatch. These are corrected in committed source and validation files. Latest verification is pending; deployment has not been requested or claimed.
- Updated Chapter 2 clause audit, targeted review log, theorem dependency guard/documentation and reconnaissance report. README continues to identify the formalisation audit backlog as the primary work target.
- Next: confirm the corrected Lean workflow, then continue the full Chapter 2 source-to-model audit and the outstanding provenance/current-law work. Do not mark Chapter 2 semantically complete: all 239 numbered Chapter 2 rows remain PARTIAL/HISTORICAL_SOURCE_ONLY.

## 22 December 2026 — Section 17 activity catalogue verification

- Added `section17_activity_catalogue_is_duplicate_free` and `section17_every_activity_constructor_is_listed`. Together these prove that the four source-listed assembly activities are represented exactly once in the finite activity type.
- The universal right remains per-person and per-selected-activity, subject to both peacefulness and being unarmed. This does not require a person to exercise all four activities, and it does not assess any particular gathering.
- Updated U007, the Section 17 review log and theorem-dependency CI guard. The three current catalogue-integrity additions (Sections 13, 15 and 17) are now in the enforced proof-anchor list.
- Verification of the newest CI run remains pending.

## 22 December 2026 — Sections 36–39 refinement

- Section 36: reviewed the limitation assessment. The model correctly requires law of general application and a case-specific relevance assessment; only factors found relevant must be considered. The relevance decision remains an external legal input.
- Section 37: each extension now contains an actual `EmergencyDeclaration` and requires its `valid` proof. Added uniqueness checks for the seven non-derogable provisions and twenty protected extents. Extension duration remains expressed in calendar months, not a fixed 90-day conversion.
- Section 38: added uniqueness proof for the five standing bases. The remedy assessment remains conditional on an alleged infringement/threat, necessity and tailoring; Fose is kept as interpretive lineage rather than direct authority on the 1996 text.
- Section 39: added no-duplicate proofs for the three interpretive instructions, three founding values, three development tasks and three additional-right sources. Mandatory international-law consideration remains distinct from permissive foreign-law consideration.
- Updated Chapter 2 audit/review records and theorem-dependency documentation. No case-specific limitation, emergency, standing, remedy or interpretive outcome is inferred.
- Second-pass review has now reached sections 7–39. The 239 numbered Chapter 2 source-span records remain PARTIAL / HISTORICAL_SOURCE_ONLY; the remaining work is individual clause-level semantic closure, full unnumbered-span reconciliation and doctrinal integration.

## 22 December 2026 — Sections 13 and 15 catalogue reconciliation

- Section 13: added `Section13UniversalProhibitions.includedProhibition`, mapping slavery, servitude and forced labour to their separate universal person-level protections. Added a theorem covering every constructor and a duplicate-free catalogue proof. Updated U006 and the section review log.
- Section 15(1): added `Section15UniversalFreedoms.includedFreedom`, a theorem covering every listed freedom and a duplicate-free catalogue proof. Updated the Chapter 2 clause audit and review log.
- Updated the theorem-dependency guard so the Section 12 anchors are checked in their actual module (`Rights/Detailed.lean`) and Sections 13 and 15 catalogue proofs are now enforced in CI.
- A prior CI failure was a stale module-location guard, not a Lean theorem failure. The corrected guard is under fresh CI verification; deployment pre-checks from the affected commits passed, but no deployment is claimed.
- Next: continue the source-to-model audit of the remaining Chapter 2 rights, checking constructor/catalogue mappings, holder scopes, conditional triggers and cross-references; then reconcile temporal/current-law and primary-source provenance gaps.

## 22 December 2026 — Section 15 source-catalogue mapping

- Added `Section15UniversalFreedoms.includedFreedom`, connecting each of the five source catalogue constructors (conscience, religion, thought, belief and opinion) to its own person-indexed entitlement.
- Added `section15_every_included_freedom_is_universally_held` and `section15_freedom_catalogue_is_duplicate_free`. This closes a traceability gap; it does not expand the substantive right or treat the five listed freedoms as exhaustive.
- Updated the Section 15 clause audit, review log and theorem-dependency CI guard.
- The previous Lean run failed at the theorem-dependency guard because Section 12 anchors had been moved from `Rights.lean` to `Rights/Detailed.lean`; the check now points to the actual module. The new Section 15 anchor is also enforced. Verification of the latest commit is pending.
- Next: complete the active Chapter 2 source-to-model pass, prioritising any catalogue/field mismatches and the unnumbered operative-text records; then audit current-law temporal semantics and provenance.

## 22 December 2026 — Sections 32–35 refinement

- Section 32: added `Section32UniversalAccessToInformationEntitlement Person Information` with separate theorems for State-held information (no rights-purpose condition) and qualifying third-party information. Updated clause/review mappings.
- Section 33: added `Section33UniversalAdministrativeActionEntitlement Person Action` and a per-person/per-action projection to the compact action record. The adverse-effect trigger for written reasons remains separate from the general administrative-action guarantees.
- Section 34: added `Section34UniversalAccessToCourtsEntitlement Person Dispute` for fair public hearings in disputes resolvable by application of law; updated unnumbered source record U012 and review log.
- Section 35: introduced an explicit procedural-stage classifier and partitioned the twelve arrest/detention rights into six arrested-person and six detained-person rights. Added `Section35UniversalProceduralRights` with separate arrested, detained and accused holder predicates; the seventeen fair-trial rights remain a distinct catalogue. Updated clause/review records and theorem dependency documentation.
- These are holder-scope and structural proofs, not findings about actual access, administrative action, tribunal appropriateness, detention, trial fairness or compliance.
- CI verification is pending for the latest changes.

## 22 December 2026 — Sections 28–31 refinement

- Section 28: added `Section28UniversalChildRightsEntitlement` to bind every child to each of the thirteen listed rights; added cardinality/distinctness proof. Refined `ChildBestInterests` so the paramountcy rule is conditional on a matter concerning a child. Updated review and clause anchors.
- Section 29(1): added `Section29UniversalEducationEntitlement` with person-indexed rights to basic education, adult basic education and further education. The progressive State duty for further education remains distinct.
- Section 30: corrected `LanguageAndCultureRight.guaranteed` so consistency with the Bill of Rights is a condition on exercise, not on holding the right. Added a universal person-indexed model and a projection for each separate activity; updated U011 and section review log.
- Section 31: replaced duplicate unlinked `rightNotDenied` and `rightAvailableWithOtherMembers` propositions with one operative availability entitlement. Added `Section31UniversalCommunityEntitlement Person Community` indexed by member, community and activity, with a projection theorem. The exercise qualification remains separate.
- Updated Chapter 2 audit rows, review log and unnumbered-text register. These models do not decide case-specific standards, factual application or limitations.
- Next: verify the latest build/guards, then continue sections 32–35 and complete the unnumbered-text reconciliation.

## 22 December 2026 — Sections 25–27 refinement

- Section 25(1): separated the independent no-arbitrary-deprivation rule from the conditional law-of-general-application/non-arbitrariness test for an actual deprivation. Added `Section25UniversalPropertyProtection`, person-indexed holder/deprivation predicates and a bridge to the compact `PropertyDeprivation` record.
- Section 25(5): split the land-access duty into reasonable legislative measures and reasonable other measures, both within available resources. Updated the non-conflation theorem so both measure forms are required while section 25(9)'s separate enactment duty remains independent.
- Section 26: added `Section26UniversalHousingEntitlement` for everyone's access-to-adequate-housing right. Refined the case model to distinguish reasonable legislative and other measures within available resources; updated the eviction safeguard theorem.
- Section 27: added `Section27UniversalSocialRightsEntitlement` for core access rights, conditional appropriate social assistance and emergency medical treatment. Reworked `SocialRightsGuarantee.complete` so legislative measures, other measures, resource availability and progressive realisation are indexed by each access right, instead of a single global assertion.
- Updated the Chapter 2 clause audit and section review log. These are normative models and conditional structures, not findings of actual State compliance or adequacy.
- CI verification remains pending after the latest corrections.

## 22 December 2026 — Sections 21–23 refinement

- Section 21: linked the universal person-indexed movement/exit and citizen-only entry/residence/passport model to the compact `MovementAndResidenceRight` record through `atPerson` and a theorem proving the compact guarantee.
- Section 22: linked the universal citizen-indexed free-choice entitlement to the compact `TradeOccupationProfessionRight` record with a per-person projection theorem. The permissive power to regulate practice remains separate.
- Section 23(5): added `Section23CollectiveBargainingEntitlement` with distinct trade-union, employers' organisation and employer domains, and separate theorems establishing the express collective-bargaining right for each class. The permissive national-legislation power and section 36 limitation condition remain separate.
- Updated Chapter 2 clause audit and section review log. No labour statutes, collective agreements or factual compliance are inferred.
- Next: continue the source-to-model review with sections 24–28, then sections 29–35 and the remaining unnumbered text.

## 22 December 2026 — Sections 19 and 20 refinement

- Section 19(1): added `Section19PoliticalChoiceRight`, parent mapping for all three `PoliticalChoiceActivity` constructors, a mapping to the universal person-indexed entitlements and a theorem proving every listed activity for every citizen.
- Removed the unused `CitizenPoliticalChoice` record. Its `activity` field was not used by its `guaranteed` predicate and the record duplicated the stronger `Section19PoliticalChoiceEntitlement` model.
- Section 19(2)–(3): added `Section19UniversalElectoralEntitlement Person LegislativeBody`. It quantifies elections over every constitutional legislative body, constrains every adult citizen to be a citizen, and distinguishes voting/secret ballot from standing for and holding public office. Added projection theorems and a bridge to the compact `ElectoralRight` record; the compact guarantee now requires the adult-citizen-to-citizen implication.
- Section 20: added a per-person projection from `Section20UniversalCitizenshipProtection` to the compact `CitizenshipNonDeprivation` record, with a proof of the citizen-only non-deprivation guarantee. Updated U009.
- Updated Chapter 2 audit rows, section review log and ontology MAP-051. Electoral legislation, election administration, body classification and factual/legal application remain open.
- CI verification of the latest Chapter 2 code and register changes is pending.

## 22 December 2026 — Sections 14 and 16 inclusion structures

- Extended the umbrella/component audit beyond section 12. Sections 14 and 16 both use express "includes" language; their component catalogues and universal right models had not been structurally linked.
- Section 14: added `Section14UmbrellaRight`, component-to-parent mapping and theorem; connected each `PrivacyProtection` constructor to its universal person-level predicate; added a per-person projection from `Section14UniversalPrivacyGuarantees` to the compact `PrivacyGuarantees` record with a completeness theorem.
- Section 16: added `Section16UmbrellaRight`, component-to-parent mapping and theorem; connected all five `ExpressionGuarantee` constructors to the corresponding universal predicates and proved every listed form is universally held.
- Updated Chapter 2 clause rows, section review entries and ontology MAP-051. These structures preserve non-exhaustiveness and do not settle doctrinal scope.
- Next: verify all Section 7–16 model and audit changes, then continue with sections 17–20 and the remaining Chapter 2 rights.

## 22 December 2026 — Sections 10 and 11 representation consistency

- Found duplicate compact and universal representations for sections 10 and 11: `DignityGuarantee` / `Section10DignityGuarantee`, and `LifeGuarantee` / `Section11UniversalLifeRight`. The compact records previously had no formal relationship to the universal person-indexed models.
- Added `Section10DignityGuarantee.atPerson` and `section10_universal_model_instantiates_compact_person_record`; added the corresponding Section 11 per-person projection and theorem. The compact records are now derived views from the universal models.
- Updated unnumbered source records U004/U005 and the section review log with the new declaration anchors. The records remain bounded textual reconciliations, not claims of doctrinal completeness or current-law certification.
- CI has caught stale audit wording after the Section 8 extent-indexed refinement; the required section-level mapping and clause-specific gap disclosures have been restored. Verification of the latest commit remains pending.

## 22 December 2026 — Chapter 2 sections 7–9 refinement

- Section 7: renamed the conditional evidence model to `Section7DutyEvidenceAssessment`; its theorem now explicitly has applicability and evidence as premises. Updated clause and section review anchors, method documentation and ontology MAP-018. All 108 matrix cells remain UNASSESSED.
- Section 8(3)(a): replaced the global legislation-gives-effect proposition with an extent-indexed `CommonLawRightsDevelopment Extent`. For each extent, the model distinguishes legislative coverage from the common-law application/development route. Updated the Chapter 2 clause and review records. The legal granularity of an extent and contextual common-law questions remain open.
- Section 9(4): corrected the legislative-duty model to record enactment for the purpose of preventing/prohibiting unfair discrimination, rather than suggesting that actual prevention is guaranteed. Added separate theorem anchors for enactment and statutory purpose. Updated the Chapter 2 clause and review records.
- Reviewed sections 8 and 9 against the pinned English source spans. Section 8(2)/(4) remain contextual/evaluative; the Pridwin model is bounded. Section 9(3)–(5) preserves the open-ended grounds, direct/indirect modes and rebuttable listed-ground presumption; substantive unfairness and evidential standards remain open.
- Added these findings to `FORMALISATION_RECON_AUDIT.md`. All 239 Chapter 2 numbered rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- CI previously caught stale section 7 review-log anchors after the model rename; those references are now updated. Verification for the latest source and register changes is pending.

## 22 December 2026 — Milestone backlog activation and Chapter 2 refinements

- Updated `MILESTONES.md` with a consolidated, ordered outstanding-work backlog. It is now the primary execution target: Chapter 2 semantic audit; Section 7 duty applicability/evidence; Section 12 inclusion structure; temporal/current-law semantics; primary-source provenance and hashes; clause-to-model semantic completeness; ontology/proof-strength audit; corpus/translations/schedules; and final bounded recheck with independent legal review.
- Updated the README with a prominent **Primary work target** section linking directly to that backlog. The README now makes clear that the amendment replay and a green build do not constitute completion.
- Section 12: added `Section12UmbrellaRight`, component-to-parent mappings for all five section 12(1) protections and all three section 12(2) guarantees, and theorems proving that each listed component belongs to its corresponding umbrella right. The model explicitly does not make the lists exhaustive or claim that component predicates entail one another. Updated the Chapter 2 clause audit, section review log and ontology mapping MAP-051.
- Section 7: replaced the misleading `Section7DutyDischargeRecord` / `criterionEstablished` naming with `Section7DutyEvidenceAssessment` / `evidenceSupportsCriterion`. Its proof field states only that an accepted evidential premise supports the duty-specific criterion. Applicability, the truth/admissibility/sufficiency of evidence, and actual discharge or breach remain external and unassessed. Updated the Section 7 method and ontology mapping MAP-018.
- The 108-cell Section 7 matrix remains entirely UNASSESSED; no applicability or factual outcome was fabricated. The 239 Chapter 2 numbered clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Next: verify the latest Lean build and validators; then continue clause-level review with section 8 (horizontal application) and section 9 (equality), keeping the Chapter 2 audit in constitutional order.

## 22 December 2026 — Verification update

- The combined Lean build and repository guards passed on commit `c05afe8c2479f59fcbac71c5960d6ad1f1832eee`, workflow run `51160164571`. This run includes the Preamble/Chapter 1 model refinements, corrected Section 13 theorem names and review-log references, U006 guard, and Chapter 2 audit-validator changes.
- Deployment pre-check passed on run `51160166961`; the actual deploy-to-web-server job was skipped. No deployment is claimed.
- The latest commit `3f4960e70552e21c43ed2406c796057c9ff95693` changes only audit/progress documentation after the passing code verification; its CI run `51160232642` was queued at this update.

## 22 December 2026 — Chapter 2 initial reconnaissance

- Began the next constitutional tranche after the Preamble and Chapter 1. Inspected the 239 numbered Chapter 2 audit records, Chapter 2 source spans, Rights and Detailed Rights Lean modules, section 7 duty framework/matrix, unnumbered-text register and corresponding validators.
- Confirmed that all 239 numbered Chapter 2 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Most are deliberately linked to section-level models rather than clause-specific formal semantics; sections 24 and 28 are separately treated. The audit text discloses the remaining clause-specific semantic gaps.
- Strengthened `check-chapter2-clause-audit.py` to reject duplicate declaration anchors. The targeted review log and clause audit have different scopes, so their declarations are resolved independently; the validator does not claim that a declaration is semantically relevant or complete for its clause.
- Confirmed the section 7(2) framework contains 108 right/duty cells (27 rights × four duties). All 108 applicability and factual-discharge cells remain UNASSESSED; the separate framework records doctrinal starting points only. No duty is presumed applicable to every right.
- Corrected three inverted Section 13 theorem names: the old names said people were not protected from slavery, servitude or forced labour, while their conclusions correctly said no person may be subjected to them. The corrected names now state the prohibition accurately, and the unnumbered-text validator rejects reintroduction of the inverted names.
- Recorded that Section 13 is in the unnumbered-text register (U006), not the 239-row numbered Chapter 2 audit. The audit must reconcile both registers; the absence of a numbered row is not evidence of omitted source text.
- The Section 7 duty-discharge record remains a conditional evidence-soundness schema, not proof of real-world applicability or discharge. The 108-cell matrix remains explicitly unassessed. Detailed-rights structures and projection theorems continue to require clause-by-clause semantic-strength review.
- Updated `FORMALISATION_RECON_AUDIT.md` with the Chapter 2 findings. Latest Lean run for commit `d8970fe8014231647c54daeec9042a239c43bde2` (run `51159226233`) was still in progress at this update. The earlier corrected Chapter 1 audit commit `a9cee91f0fb5c985c5e7c92d885ed2470fbdb107` passed Lean CI (run `51158526619`).
- Next: finish the Chapter 2 pass on section 7's evidence/discharge contract and the detailed models for sections 8, 9, 12 and 13, then proceed through the remaining rights.

## 22 December 2026 — Chapter 2 follow-up findings

- Added two open semantic findings to the audit: section 12's detailed model lists the subsection guarantees but does not yet encode their "includes" relationship to the umbrella rights; and the section 7 duty-discharge record is a conditional evidence implication, not a finding of applicability or discharge. The 108-cell matrix remains unassessed.
- The Section 13 theorem-name correction exposed a stale reference in the section review log. That reference was updated, and the unnumbered-text validator now requires the corrected theorem names in U006. The Chapter 2 validator resolves review-log and clause-row anchors independently and rejects duplicate anchors; it does not yet prove semantic relevance or completeness of each clause mapping.
- CI for the earlier Chapter 2 commit failed because the section review log still referenced the old Section 13 theorem names; the reference was corrected. Verification for the latest commit is pending.

## 22 December 2026 — Preamble and Chapter 1 formalisation audit

- Completed the first clause-level pass over all eleven Preamble audit records, all 24 numbered Chapter 1 clauses, and the three Chapter 1 unnumbered operative-text records for sections 2, 4 and 5.
- Unified the Preamble acknowledgement representation: `PreamblePeopleDeclaration` now carries the canonical ordered `preambleAcknowledgements` list rather than four parallel proposition fields. Its completeness predicate binds the record to that list. P001 now maps specifically to the speaker field; P002–P005 map to the exact acknowledgement constructors. The Preamble validator now checks exact source-order catalogues for acknowledgements, purposes and closing invocations.
- Removed the duplicate section 1 founding-value type/list. `section1FoundingElements` is now derived from the grouped catalogue. `RepublicFoundingStatus.valid` now binds the Republic's founding status to the canonical fourteen-value list, with an explicit theorem and audit anchor.
- Replaced broad section 3 audit mappings with the exact citizenship fields for common citizenship, equal entitlement, equal duties, and the acquisition/loss/restoration legislative duty. The Chapter 1 validator now requires those clause-specific anchors.
- Refined section 6(2): the duty model explicitly identifies indigenous languages as its target and preserves both statutory ends, without requiring proof that the ends have already been achieved. Removed the unused outcome-based legacy model.
- Corrected section 6(3)(a): a two-entry list containing the same language twice no longer satisfies the constitutional minimum. Compliance requires at least two distinct official languages; Lean now exposes both the positive condition and a negative duplicate-entry theorem.
- Refined section 6(4): the model expressly preserves the subsection (2) non-derogation clause and scopes parity of esteem/equitable treatment to all official languages. Removed the older, broader abstraction in favour of the clause-specific model.
- Recorded a further source conflict in `CURRENT_LAW_SOURCE_AUDIT.md`: the Department of Justice Chapter 1 HTML page retrieved on 22 December 2026 still displays the pre-Eighteenth-Amendment eleven-language list and the former separate sign-language limb. It is not treated as the operative post-commencement wording.
- The Preamble remains textual `MODELLED` / `HISTORICAL_SOURCE_ONLY`; all 24 Chapter 1 clauses remain `PARTIAL` / `HISTORICAL_SOURCE_ONLY`. No semantic or legal-currency promotion was made.
- Intermediate CI attempts caught two audit-ledger column-alignment errors during these edits; both were traced to the TSV schema and corrected. The latest correction is commit `a9cee91f0fb5c985c5e7c92d885ed2470fbdb107`; its Lean workflow run `51158526619` was queued at the time of this update. The prior successful run `51154837157` verifies only the pre-audit baseline, not these latest changes.
- Next: complete the Preamble/Chapter 1 review against the final passing CI result, then proceed to Chapter 2 with the same source-rule-model-proof method.

## 22 December 2026 — Consolidated documentation and status audit

- Audited the repository's public summary, inventory, milestone plan, Lean README, formalisation checklist, amendment register, commencement audit and reconnaissance report against the current replay matrix and Lean/validator anchors.
- Confirmed 101 chronological effects across eighteen enacted amendment Acts. A18-01 and A18-02 capture the Eighteenth Amendment's section 6 substitutions and preserve the commencement discrepancy.
- Confirmed A06-02/A06-03/A06-04 are `CURRENT_RULE_REPRESENTED` and guarded by explicit checks for the section 52(2), section 54 and section 58(1) models/proofs. A06-04 is classified narrowly as substitution of introductory words.
- Corrected the stale closing statement in `AMENDMENT_REGISTER.md` that still described the replay as a first tranche covering only amendments one to five.
- Updated repository-level and Lean-level status summaries, milestone records and inventory. Kept generated coverage reports untouched because they must be regenerated from their source ledgers using the repository scripts.
- Reconfirmed the distinction between the 33 hash-pinned historical English source files and the still-incomplete provenance/hash register for external legal instruments and authorities.
- CI status is not carried forward from an earlier commit: the latest documentation commit's Lean workflow must complete before this audit is called verified. No deployment is claimed.

## 22 December 2026 — Formalisation reconnaissance and first-pass audit

- Began a repository-wide audit from the formalisation foundations rather than adding another constitutional amendment tranche. Added `FORMALISATION_RECON_AUDIT.md` with the audited commit, measured baseline, assurance boundaries, findings and ordered audit method.
- Inspected the historical source manifest, Preamble audit, all seventeen Lean source files, clause and schedule registers, ontology and mapping register, proof-dependency record, validation scripts and Lean CI workflow.
- Recorded the current baseline: 1,700 clause/text records (64 MODELLED, 1,556 PARTIAL, 80 UNASSESSED), 243 separately UNASSESSED section-heading records, 1,579 numbered chapter-audit spans, 121 unnumbered spans and a separate 11-record Preamble audit. The English source snapshot is 33 pinned Markdown files at baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`; it is historical, not a consolidated current-law text.
- Confirmed that the latest Lean workflow for audited commit `e3961608af0114ce863e04ced78d61a53434ce60` passed (run `51154837157`). This confirms compilation and the configured guards, not semantic or legal completeness.
- Identified the principal assurance risk: many Lean records carry `Prop`-valued fields and their validity predicates conjoin those fields; a number of theorems project assumptions rather than derive the legal condition from typed inputs. This can be appropriate for evidence and open-textured assessments, but must not be mistaken for a complete encoding of determinate rules.
- Identified that current validators establish register integrity and source/declaration traceability, not the legal-semantic correctness of each declaration. The clause-path generator also relies on inferred Markdown indentation paths that still require editorial validation. The ontology and theorem-dependency maps are useful but not exhaustive at declaration level.
- Corrected two documentation defects found during reconnaissance: `BUILD_AND_TRUST.md` now lists the full Lean CI guard sequence, and `AMENDMENT_COMMENCEMENT_AUDIT.md` now includes the Eighteenth Amendment and preserves the disputed 26 March/26 June 2026 commencement evidence.
- No constitutional rule or model was rewritten during this reconnaissance tranche. The next audit begins with the Preamble and then proceeds through Chapter 1, sections 1–6, checking source text, rule components, Lean representation, proof substance and status promotion clause by clause.

## Fourteenth Amendment chronological replay — implementation tranche (22 December 2026)

- Added seven ordered effects (A14-01–A14-07) for sections 61, 62, 105 and 106, Schedule 3 Part B items 3–4, and repeal of the national/provincial Schedule 6A. The replay matrix now contains 81 effects across the First to Fourteenth Amendments.
- Verified the Act's assent on 6 January 2009 and publication in Government Gazette 31791 on 9 January 2009. The Act delegated commencement to presidential proclamation; Proclamation R21, published in Gazette 32130 on 16 April 2009, fixed commencement for 17 April 2009. The Gazette date is not treated as the operative date.
- Added a source-bounded Parliament model for the restored post-election-only NCOP delegation allocation, removal of party-composition-change recalculation and restoration of the ordinary delegate-term endpoint.
- Added explicit repeal-state predicates for the Tenth Amendment's national/provincial floor-crossing Schedule 6A and removal of the related sections 105 and 106 qualifications. Preserved the distinction from the Eighth Amendment's municipal Schedule 6A, renumbered Schedule 6B and repealed separately by the Fifteenth Amendment.
- Added a separate Schedule 3 Part B items 3–4 model: descending last-election vote totals, the qualifying-new-party democratic exception, and the distinct equal-surplus/equal-vote democratic tie-break.
- Extended the chronological replay validator to require all seven Fourteenth Amendment effects, the 9 January 2009 Gazette date, 17 April 2009 commencement, source links and Lean proof anchors.
- Full Lean CI passed on commit `36b7506ad0411ee4d1ee6feb95d4569167b65418` ([run 51150833537](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51150833537)): the Lean build and all repository guards, including the 18 instrument source-audit checks and 81-effect chronological replay validator, passed. Deployment pre-check passed and deployment was skipped ([run 51150834382](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51150834382)); no deployment is claimed. The remaining chronological replay is Amendments Fifteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open.

## Sixth Amendment chronological replay — bounded tranche (22 December 2026)

- Replayed the Sixth Amendment Act 34 of 2001 as twenty ordered provision-level effects, covering sections 51, 52, 54, 58, 64, 86, 93, 110, 111, 128, 167, 168, 174–176, 178 and 230A, plus Schedule 2, Schedule 3 Part A item 9 and Schedule 6 item 16.
- Used the official Government Gazette Act (Government Gazette 22853, published 21 November 2001) as the primary source. The Act's 20 numbered clauses are individually represented in the replay matrix; commencement is recorded as 21 November 2001.
- Mapped current Lean anchors where identifiable, including first sittings, NCOP presiding authority, presidential and provincial election procedures, Deputy Minister appointment limits, judicial composition/appointments/tenure/JSC composition, municipal loans, Schedule 2 oath events, Schedule 3 rulemaking and the historical Schedule 6 judicial-office transition.
- Explicitly left sections 52(2), 54 and 58(1) as PARTIAL_MODEL_GAP because no dedicated provision-specific declarations were identified in the current Lean modules. These are actionable formalisation gaps, not silently treated as covered by adjacent models.
- Preserved the distinction between the 2001 historical rule and later Seventeenth Amendment changes to judicial offices, appointment routes, tenure and JSC composition. Schedule 6 item 16(7) is recorded as a completed historical transition, not a current appointment power.
- Extended the amendment replay validator from 17 to 37 ordered effects and added guards for the Sixth Amendment's model anchors and explicit partial-gap classifications. Full Lean CI passed all 37 build jobs and the amendment validators on commit `af3a0a2ecb70046750f042f980f41ffb67fc0f52` ([run 51041054576](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51041054576)); deployment pre-check passed, while the deployment job was skipped ([run 51041055922](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51041055922)).
- No ontology change was required: this tranche adds temporal/legal-instrument replay links to existing provision, institutional, model and proof concepts without introducing a new reusable concept.

## Preamble — complete source-to-model formalisation (20 December 2026)

- Replaced the prior catalogue-only treatment with a source-bounded model of the entire Preamble: the people of South Africa as the speaking/adopting subject; the four acknowledgements; adoption through freely elected representatives; adoption of the Constitution as the Republic's supreme law; the four purposes linked by "so as to"; and the seven closing invocation lines.
- Added direct theorem anchors for the representative route, supreme-law adoption and preservation of all four purposes; added distinctness/cardinality proofs for the four acknowledgements, four purposes and seven closing invocations.
- Kept the closing invocation as textual material and did not infer an enforceable religious duty or a condition of constitutional validity. The model does not turn historical acknowledgements into factual findings.
- Added PREAMBLE_AUDIT.tsv with eleven source records covering all operative Preamble lines, plus scripts/check-preamble-audit.py to validate exact source boundaries, declaration links and status.
- Wired the Preamble audit into the Lean CI workflow and documented its reproducible command in BUILD_AND_TRUST.md. Updated FORMALIZATION_STATUS.md.
- Validation pending. Preamble source coverage is now separately audited; it is not included in the 1,700 section-clause/text aggregate.

## Formalisation execution reset — Golden Path established (20 December 2026)

- Reasserted the sole project objective: complete the source-traceable Lean formalisation of the Constitution of the Republic of South Africa, including operative amendments, schedules and annexures.
- Added lean/GOLDEN_PATH.md as the controlling ordered execution plan, with explicit gates for canonical source coverage, semantic clause formalisation, schedules/annexures, chronological amendment replay, interpretive dependencies, proof integrity and final review.
- Linked the Golden Path from the repository README and placed it at the top of FORMALIZATION_STATUS.md. The existing status checklist remains the detailed task ledger; it is subordinate to the ordered Golden Path and must not be treated as a collection of parallel workstreams.
- Baseline remains 1,700 clause/text records: 1,556 PARTIAL, 64 MODELLED and 80 UNASSESSED. Structural indexing, module imports and CI success are not semantic completion.
- Execution rule: work on the earliest open Golden Path gate; within semantic formalisation, proceed in canonical constitutional order and close each source unit before moving on. Section 161 remains a bounded Chapter 7 dependency, not a separate research programme or blocker to unrelated provisions.
- No legal completion, current-law certification or milestone closure is claimed by this documentation change. Next substantive work is Gate 2, beginning with the earliest incomplete constitutional source unit.

## Schedule 6 item 15 — exact transitional competence boundary (20 December 2026)

- Tightened the competence predicate to an exact equivalence: the commencement-time national administering authority remains competent if and only if the legislation has not been assigned to a provincial executive and fewer than two years have elapsed.
- Added direct proofs for pre-expiry continuation, immediate termination upon provincial assignment and the absolute two-year lapse.
- Upgraded item 15 from PARTIAL to MODELLED. Whether a particular instrument fell outside Parliament's legislative power, the responsible authority at commencement and the occurrence of assignment remain historical evidence questions.

## Validation — Schedule 6 item 14 assignment refinement (20 December 2026)

- The refined item 14 model compiles and the Schedule 6 audit validator passes. The source's 10-day tabling deadline and both-Houses disapproval condition were retained after checking the exact source text; the model now also captures the necessity limits and exact pre-lapse savings.
- Full 37-target Lean build and Schedule 6 audit validation passed: [50566085468](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50566085468); website deployment passed: [50566085935](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50566085935).

## Schedule 6 item 14 — assignment necessity and disapproval savings (20 December 2026)

- Refined the assignment model to express the necessity limits on amendment/adaptation, partial repeal/re-enactment and ancillary transfer regulation.
- Preserved the source's 10-day tabling deadline and the requirement that both Houses disapprove before the proclamation or affected provision lapses.
- Replaced broad savings shorthand with explicit preservation of anything done before lapse and of rights, privileges, obligations and liabilities acquired or incurred before lapse.
- Added direct proof anchors for the complete assignment scope/necessity rule and each disapproval/savings branch. Item 14 remains PARTIAL pending actual proclamations, tabling dates, resolutions and temporal-effect evidence.

## Validation — Schedule 6 expanded formalisation (20 December 2026)

- The expanded item-level audit and model passed the full 37-target Lean build and schedule-coverage validator. Schedule 6 now has 17 MODELLED and 11 PARTIAL items; all 28 items and Annexures A–D remain source-indexed.
- CI run [50565859644](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565859644) passed; deployment [50565860690](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565860690) passed.
- All MODELLED statuses are source-bounded only. Historical events, instrument-specific application, and survival/repeal/current-law effects remain separate open gates.

## Schedule 6 items 9–13 — national and provincial institutional transitions (20 December 2026)

- Added a direct proof for item 9's national executive continuity, Annexure B temporary reading/deadline and former-senator Minister route.
- Refined item 10 to distinguish former provincial membership, the former-constitution membership count plus former senators, and existing rules subject to amendment/repeal.
- Refined item 11 into the three distinct former Schedule 2 application routes and the section 106(4) suspension until the second election.
- Added direct proofs for item 12's Premier/Executive Council continuity and Annexure C expiry trigger, and item 13's section 143 compliance requirement.
- Upgraded items 9–13 to MODELLED at the source-bounded clause level. Actual historical office-holders, election/vacancy records, provincial-constitution enactment and temporal endpoints remain external.
- Schedule 6 now has seventeen MODELLED and eleven PARTIAL items.

## Schedule 6 items 3 and 17–19 — contextual interpretation and transitional rules (20 December 2026)

- Completed the item 3 reference-translation model: it now distinguishes legislation existing at commencement from remaining old-order legislation, preserves the territorial-area exclusion, item 9 and item 12 qualifications, and the national/provincial administration-dependent mappings.
- Added direct proof anchors for item 17's pending-proceedings/justice exception, item 18's prosecuting-authority transition and item 19's oath non-repetition rule.
- Upgraded items 3, 17, 18 and 19 to MODELLED at the source-bounded clause level. Application to particular instruments, proceedings, office-holders and historical oath evidence remains external.
- Schedule 6 now has twelve MODELLED and sixteen PARTIAL items; all four annexures remain targeted PARTIAL models.

## Schedule 6 item 2 — existing-law continuity and application scope (20 December 2026)

- Refined ExistingLawContinuity so old-order legislation may have wider territorial or other application only where subsequently amended to do so; the previous model incorrectly treated non-expansion as unconditional.
- Added a direct theorem for the full item 2 rule: continuation versus amendment/repeal, constitutional consistency, the conditional application limit and continuity of the previously responsible administering authority.
- Upgraded item 2 to MODELLED at the source-bounded clause level. Instrument-specific survival, amendment history, administration and current legal effect remain open.
- Schedule 6 now has eight MODELLED and twenty PARTIAL items.

## Schedule 6 items 27–28 — safekeeping and state-property registration (20 December 2026)

- Added direct theorem anchors for the protection of pre-commencement Acts' safekeeping arrangements and the mandatory registration/no-charge consequences following a competent vesting certificate.
- Upgraded items 27 and 28 to MODELLED at the source-bounded clause level; actual property certificates, title-register entries and current custody arrangements remain fact/current-law verification tasks.
- Schedule 6 now has seven MODELLED and twenty-one PARTIAL items; all four annexures remain targeted PARTIAL models.

## Schedule 6 item 1 — definitions and contextual qualifier (20 December 2026)

- Refined Schedule6Definitions to include the global "unless inconsistent with context" qualification, the Republic-territory element of "homeland", its pre-previous-Constitution legislative status, and the four defined terms.
- Added a direct theorem anchor proving all definition components are present in a valid model.
- Upgraded item 1 from PARTIAL to MODELLED at the source-bounded clause level. Context-specific interpretation in individual historical instruments and current legal effect remain outside this model.
- Together with the strengthened item 7 table, Schedule 6 now has five MODELLED and twenty-three PARTIAL items; Annexures A–D remain targeted PARTIAL models.

## Schedule 6 item 7 — initial NCOP delegation table verification (20 December 2026)

- Expanded the item 7 audit mapping to include the explicit nine-province numeric table, its validity predicate and all existing kernel-checked theorems.
- Verified table cardinality, unique province coverage, no duplicate party rows, six permanent plus four special delegates per province, 54 permanent delegates, 36 special delegates and 90 total.
- Narrowed the unresolved gap to actual historical party-seat basis, nomination/appointment evidence, first-term operation and temporal endpoint application. The item remains PARTIAL / NOT_A_CURRENT_LAW_AUDIT.

## Validation — Schedule 3 integrated election and delegation models (20 December 2026)

- The integrated Schedule3ElectionProcess and NCOPProvincialDelegationAllocation compile in the full 37-target build.
- The Schedule 3 coverage guard validates all thirteen item-level audit rows against their exact source spans and Lean declarations; all retain PARTIAL / NOT_A_CURRENT_LAW_AUDIT.
- Full Lean build and repository guards passed: [50565016712](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565016712); website deployment passed: [50565017363](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565017363).
- Remaining work is substantive rather than merely enumerative: iterative election termination, candidate/meeting evidence, global residual-seat ordering, actual rule instruments and current-law analysis.

## Schedule 3 — integrated election process and delegation allocation (20 December 2026)

- Added a Schedule3CoveredElection-to-forum mapping for all eight constitutional office election types.
- Added forum-specific signatory identity/authorisation predicates and tied them to the nomination record, prescribed form and written candidate acceptance.
- Added an integrated Schedule3ElectionProcess binding the meeting, presiding authority, applicable constitutional candidate-eligibility gate, nomination call/announcement/no-debate duties and exclusive single-candidate/contested-election branches.
- Retained explicit contested-election majority, secret-ballot, elimination, tie-break and seven-day further-meeting semantics; iterative termination and complete candidate-by-candidate tallies remain open.
- Added per-party quota bounds and a complete Part B aggregate allocation model requiring base and residual allocations to sum to ten delegates; evidence that the input party set is complete and global residual ranking remains open.
- Updated all thirteen Schedule 3 audit rows to the integrated models and precise remaining limitations. All remain PARTIAL / NOT_A_CURRENT_LAW_AUDIT pending validation and legal review.

## Validation — Schedule 2 complete oath-event binding (20 December 2026)

- All six Schedule 2 items now trace through Schedule2OathEvent, binding the office-specific commitment, oath/affirmation invocation, administering authority, judicial-court context and required Assembly presence.
- Direct theorem anchors cover the executive-office authority route, legislative vacancy alternative, new-Chief-Justice fallback order, other judicial officers under national law and oath-only closing words.
- Full 37-target Lean build and repository validation passed: [50564714315](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564714315); website deployment passed: [50564715017](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564715017).
- Actual performance by individual office-holders and current-law/doctrinal reconciliation remain outside the formal text model.

## Schedule 2 — complete oath-event binding (20 December 2026)

- Added event-level theorem anchors that bind each Schedule 2 office to the correct commitment record, distinguish oath from solemn affirmation, and prove the prescribed administering-authority routes.
- Explicitly anchored the President/Deputy President presence requirement, legislative-member vacancy alternative, new-Chief-Justice swearing route and national-law route for other judicial officers.
- Updated all six Schedule 2 audit rows and the schedule coverage register. The formal model now binds the complete event structure; current-law certification and proof that a particular office-holder actually took the oath remain open.
- Validation pending.

## Schedule 1 — National Flag illustration review (20 December 2026)

- Retrieved and visually inspected the exact repository illustration referenced by en/schedule-1.md. The monochrome diagram labels all six prescribed colours and qualitatively matches the flag's Y-band orientation, hoist-side triangle, edging and upper/lower band arrangement.
- Updated all six Schedule 1 audit limitations to distinguish visual correspondence from exact geometric proof. Ratios remain text-derived; the raster is not treated as a scale-certified source, and monochrome labels do not certify pigment or colour-space values.
- Schedule 1 remains MODELLED at clause level, but its current-law certification and technical geometric tolerances remain open.

## Validation — heading boundary guards and ontology mapping (20 December 2026)

- The corrected source-index guard now confirms all 243 constitutional section headings are located or explicitly title-mapped; zero section records remain SOURCE_HEADING_MISSING_OR_DEFECTIVE. Six known malformed/misnumbered headings remain explicitly classified and guarded: Sections 36, 52, 95, 146, 192 and 226.
- Added regression checks for the exact Section 95, 146 and 226 source boundaries and numbered-clause counts, excluding separately classified metadata spans.
- Expanded ontology mapping descriptions for the Executive, Provinces, Local Government, Judiciary and Chapters 9–14 modules to cover their material institutions, powers, duties, procedures and proof anchors. The mapping validator rejected tags not annotated in the source modules; those tags were removed rather than weakening the validator. The final mapping uses only source-declared ontology concepts.
- Full 37-target Lean build, source-index, ontology, audit, remediation and repository validation passed: [50564347997](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564347997). Website deployment passed: [50564348845](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564348845).

## Validation guard correction — source-heading boundary checks (20 December 2026)

- The first run after adding regression guards for all three title-mapped headings passed Lean and all chapter audit checks but failed the new Section 226 clause-count assertion because it included two source-metadata text spans alongside the eight numbered clauses.
- Corrected the guard to count only numbered clause paths, excluding metadata rows where clause_path equals text. The Section 226 source register remains unchanged: eight numbered clauses plus two separately classified metadata spans.
- The Section 95 source-index/audit changes are implemented and Chapter 5 audit/remediation parity is 97/97; final full CI and deployment after the guard correction are pending.

## Validation — Section 95 source-heading correction (20 December 2026)

- Resolved the malformed "95 Oath or affirmation" heading by exact title, preserving the omitted period as a source defect rather than changing the source text.
- Reassigned the oath clause from Section 94(2) to Section 95(1); Section 94 now has one clause and Section 95 one clause. The Chapter 5 audit/remediation ledger has 97 rows with exact declaration parity.
- Full 37-target Lean build, source-index and repository validators passed: [50563998197](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563998197); deployment passed: [50563998845](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563998845).

## Source-index correction — Section 95 oath heading (20 December 2026)

- The English source heading is "95 Oath or affirmation": the section number is present but the required period is omitted. The source-index generator now resolves the unique heading by title and retains the punctuation defect as an explicit source-mapping status.
- Reassigned the sole oath clause from Section 94(2) to Section 95(1), reset its clause path, and mapped it to the existing ExecutiveMemberOath model and direct pre-function oath theorem. Section 94 now contains only its actual continuation clause.
- Updated the generated source-coverage record and synchronised Chapter 5 audit/remediation rows. Validation pending.

## Validation — Sections 146–150 source-index and clause-path repair (20 December 2026)

- The English source heading for Section 146 omits its number. The source-index generator now resolves the unique title "Conflicts between national and provincial legislation" while preserving the defect as a heading-number omission; the enacted/source text was not altered.
- Reassigned 22 clauses previously attributed to Section 145 to Section 146, resetting their paths to the actual subsection/paragraph hierarchy. Section 145 now has its three actual clauses; Section 146 has 22.
- Mapped all 22 Section 146 audit rows to the existing NationalProvincialConflictTest model and the targeted Section 146 theorem anchors. Updated the matching remediation rows; all 288 Chapter 6 audit/queue records have exact parity.
- Full 37-target Lean build, generated source-index checks and repository guards passed: [50563793542](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563793542). Website deployment passed: [50563794122](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563794122).
- All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law, authority and independent legal review.

## Source-index correction — Section 146 heading and clause boundary (20 December 2026)

- Reconciled the unnumbered English heading "Conflicts between national and provincial legislation" to Section 146 by its unique title, while preserving the heading-number omission as a source-provenance defect.
- Reassigned the 22 operative clause spans previously attributed to Section 145 to Section 146, resetting clause paths to the correct subsection/paragraph hierarchy (146(1)–(8), including nested grounds and six Section 146(2)(c) purposes).
- Mapped the clauses to the existing detailed NationalProvincialConflictTest model and its Section 146 theorem anchors; synchronised the Chapter 6 audit and remediation queue.
- Updated the generated coverage records and heading validator to retain the missing-number status without fabricating source text. All records remain PARTIAL / HISTORICAL_SOURCE_ONLY; validation pending.

## Validation — Chapter 13 and Section 226 source-index correction (20 December 2026)

- The Finance model corrections passed the full 37-target Lean build and repository guards.
- Section 226's unnumbered English heading is now resolved by its unique title in the source-index generator. The defect remains explicitly classified as a heading-number omission; the source text itself was not altered.
- Reassigned all eight Provincial Revenue Fund clauses and the two related amendment/commencement metadata spans from the erroneous Section 225 boundary to Section 226. Section 225 now correctly maps only the Reserve Bank powers paragraph; Section 226 has eight numbered audit rows.
- Corrected Chapter 13 provision-specific declaration mappings; all 112 audit rows have matching remediation traces and remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Lean validation [50563534917](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563534917); deployment [50563535581](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563535581).

## Source-index correction — Section 226 heading (20 December 2026)

- Reconciled the unnumbered English Markdown heading "Provincial Revenue Funds" to constitutional Section 226 by its unique title, without altering the source text. The generated index now preserves the defect as a heading-number omission while assigning the correct section boundary.
- Reassigned the eight Section 226 operative clause rows previously misattributed to Section 225, and reassigned the two associated amendment/commencement metadata spans in the unnumbered register.
- Updated Chapter 13 audit/remediation rows and generated coverage records so Section 225 contains its actual Reserve Bank powers paragraph and Section 226 contains the Provincial Revenue Funds provisions.
- The total numbered-clause and unnumbered-source span counts remain unchanged; full generator, source coverage, Chapter 13 audit and remediation validators are pending.

## Validation — Chapter 12 Sections 211–212 (20 December 2026)

- The Section 211(2) temporal-scope field was added to the structure after CI caught the missing declaration field; the existing validity predicate and theorem anchors now compile against the actual structure.
- Full 37-target Lean build, Chapter 12 audit checks and repository guards passed; website deployment passed. Lean run [50563020597](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563020597); deployment [50563021275](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563021275).
- Chapter 12's formalisation increment is closed. Determining customary-law applicability, conflicts and current-law currency remain open legal-review tasks.

## Latest increment — Chapter 13 finance-model corrections (20 December 2026)

- Corrected National and Provincial Revenue Fund withdrawal rules: appropriation and authorised direct charge are alternatives, not cumulative conditions imposed on each withdrawal.
- Corrected Section 229 modelling: the five-criterion division duty is conditional on overlapping municipal fiscal powers/functions in the same area; consultation and consideration of FFC recommendations are conditional on enactment of national legislation under the section. Revenue sharing remains a permissive possibility, not a mandatory compliance condition.
- Added direct proof anchors for the Section 213 and 226 withdrawal alternatives, Section 229 overlap/consultation conditions and Section 217's five procurement principles.
- Replaced the generic/incorrect Chapter 13 clause declaration mappings with provision-specific Finance model declarations across all existing audit and remediation rows. Section 226 is present in the generated audit: its unnumbered title is uniquely mapped to the canonical provision, with eight operative clause rows and two metadata spans. This is a heading-number omission, not a missing-source gap.
- All existing clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. Validation pending; no Lean or repository pass is claimed.

## Validation — Chapter 11 Sections 198–210 (20 December 2026)

- The corrected Section 201/203 notification requirements compiled successfully in the full 37-target Lean build.
- Chapter 11 clause-audit checks and repository guards passed; the Chapter 11 audit/remediation declaration mappings have exact parity across all 72 rows.
- Website deployment passed: Lean run [50562852703](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562852703); deployment [50562853289](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562853289).
- Chapter 11's formalisation increment is closed. Current-law, factual application and independent legal review remain separate open gates.

## Latest increment — Chapter 12, Sections 211–212 formalisation (20 December 2026)

- Extended the Section 211(2) traditional-authority model to retain the express reference to amendments and repeal of applicable legislation or customs.
- Added direct theorem anchors for constitutional recognition of traditional leadership; the temporal scope of applicable customary law/legislation; judicial application of customary law subject to the Constitution and specific legislation; and the permissive local role and differentiated national/provincial legislative authority for houses and councils.
- Updated all existing Chapter 12 clause-audit and remediation declaration mappings. Existing records remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; the model does not decide when customary law is applicable or resolve factual conflicts between customary law, legislation and the Constitution.
- No ontology expansion was required. Validation pending; no build pass is claimed.

## Latest increment — Chapter 11, Sections 198–210 formalisation and defect correction (20 December 2026)

- Corrected Section 201(3) modelling: prompt and appropriately detailed notice to Parliament is now mandatory for every covered deployment; the first-seven-days non-sitting condition adds the oversight-committee notification rather than displacing Parliament's notification.
- Corrected Section 203(1) modelling by adding prompt and appropriately detailed Parliamentary notification as an express validity requirement for a state-of-national-defence declaration.
- Added direct Lean theorem anchors for the Section 198 national-security principles; Section 199 service classes and conduct rules; defence mandate, political responsibility, deployment, command and national-defence declaration; police objects/framework, national policy, provincial oversight and commissioner control; civilian police secretariat; intelligence establishment and civilian oversight.
- Updated existing Chapter 11 clause-audit and remediation declaration mappings by section. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; no current-law or factual-compliance claim is made.
- Validation pending; no Lean or repository pass is claimed.

## Validation repair — Chapter 9 ontology mapping (20 December 2026)

- Corrected ontology mapping MAP-026 after CI identified four undeclared concept identifiers. The mapping now uses only the four canonical ontology concepts already registered for the Chapter 9 module; the ontology validator was not weakened and no concepts were fabricated.
- The corrected Chapter 9 increment passed the full 37-target Lean build, Chapter 9 clause audit, repository validation suite and website deployment: Lean run [50562580746](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562580746); deployment [50562581345](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562581345).
- Chapter 9 Sections 188–194 milestone is therefore closed for this formalisation increment. Its legal-currency and independent-review gates remain open; this is not a claim that the clauses are legally complete.

## Latest increment — Chapter 10, Sections 195–197 proof coverage (20 December 2026)

- Added direct Lean theorem anchors for the nine enumerated Section 195 values, all twelve represented service-standard limbs, the scope and legislative framework, and conditional regulation of policy appointments.
- Added Section 196 anchors for the single independent Commission, protection and non-interference, accountability and annual reporting; its listed oversight and grievance functions; the 14-member national/provincial composition; proportional committee recommendation and majority approval routes; and commissioner eligibility, tenure and removal conditions.
- Added Section 197 anchors for public-service structure, lawful-policy execution, employment conditions and pension, political neutrality, and provincial personnel administration within uniform norms.
- Updated the Chapter 10 clause audit and corresponding remediation queue declaration traces for all 63 existing clause records. Every affected row remains PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; these proofs do not establish factual administrative compliance or current-law currency.
- Existing model fields that overlap with Section 195 standards are not reclassified as independent Section 197 constitutional text; the Section 197 political-neutrality/provincial-control model remains separately anchored.
- Ontology expansion was not needed. The prior Chapter 9 mapping regression was repaired by restricting MAP-026 to concepts actually registered in the canonical ontology; validation is running separately.
- Lean and repository validation for this Chapter 10 increment is pending; no pass is claimed.

## Latest increment — Chapter 9, Sections 188–194 formalisation (20 December 2026)

- Extended the Auditor-General model to include the additional national-legislation powers limb in Section 188(4); added direct proofs for the mandatory audit remit, the two alternative discretionary-audit gateways, report recipients/publication and the statutory-powers limb.
- Added the Section 189 proof anchor for the inclusive five-to-ten-year term bounds and non-renewability.
- Extended the Electoral Commission function model to include additional national-legislation powers; added proof anchors for election management, free/fair elections, the reasonably-short statutory result deadline and Section 191's minimum composition/statutory term requirements.
- Added Section 193 proof anchors for baseline qualifications, commission representivity as a consideration (not a quota), the Auditor-General's specialised-knowledge due-regard requirement, category-specific Assembly thresholds, proportional committee nomination and presidential appointment.
- Added Section 194 proof anchors for specified removal grounds and committee findings, the distinct two-thirds/majority Assembly thresholds, permissive suspension after proceedings commence, and mandatory presidential removal after the resolution.
- Updated every existing Chapter 9 audit row and matching remediation-queue row for Sections 188, 190, 193 and 194 with the new declaration anchors. No audit rows were fabricated for Sections 189 or 191 because the current source-derived audit does not contain them; Section 192 remains blocked by the known duplicated/misnumbered source heading and requires provenance correction.
- No ontology expansion was required: existing institution, legal-standard, procedure, competence and duty concepts cover the refined structures.
- All affected rows remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. Full Lean and repository validation is pending; no pass is claimed.

## Latest increment — Chapter 7, Sections 154–157 proof coverage (20 December 2026)

- Section 154 now has direct theorem anchors for intergovernmental capacity support and the prior-publication/representation requirements for affected draft legislation.
- Section 155 now has proof anchors for the national municipality-establishment framework, the equitable and sustainable service-delivery constraint on category B/C power division, and provincial establishment, monitoring and capacity-support duties.
- Section 156 now exposes the selected competence basis and the conditional agreement/conditions requirement for assignment of Schedule 4 Part A or Schedule 5 Part A administration.
- Section 157 now has proof anchors for the proportional electoral framework, independent ward delimitation where ward representation is used, and the national-law/fair-representation conditions for appointed Council members.
- Updated the Chapter 7 clause audit and matching remediation-queue declaration mappings for all 40 clause records in Sections 154–157. Records remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; the new theorem anchors do not establish factual compliance or current-law currency.
- No ontology change was required: the existing institution, competence, duty, procedure and formal-model concepts remain sufficient for this increment.
- Lean CI validation is pending; no build pass is claimed until the workflow completes.

## Latest increment — Chapter 7, Sections 151–153 direct proof anchors (20 December 2026)

- Added direct theorem anchors for Section 151's whole-Republic municipal establishment, authority vested in Municipal Councils, self-government subject to higher law, and protection against higher-sphere compromise or impediment.
- Added a structural proof that Section 152 enumerates five constitutional objects.
- Added a conjunctive proof anchor for Section 153's three developmental duties, retaining the financial and administrative capacity qualification in the underlying model.
- No new ontology terms were needed: the existing institution, competence, duty and legal-norm concepts cover this increment.
- The Chapter 7 clause audit already maps the relevant source spans to the existing section-level declarations; the new theorems strengthen proof coverage without changing audit scope or overstating clause completeness.
- All affected Chapter 7 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Current-law reconciliation and independent legal review remain outstanding.
- Validation is pending the CI run triggered by this increment; no technical pass is claimed until that run completes.

## Latest increment — Chapter 6, Sections 116–118 internal rules, privilege and public access (20 December 2026)

- Section 116 is now split into a dedicated internal-arrangements model. It preserves the legislature's permissive control of internal arrangements and rule-making; the four due-regard considerations; all six mandatory committee-rule attributes; minority-party participation in both legislature and committee proceedings with democratic consistency; financial and administrative assistance to each represented party in proportion to representation; the effectiveness purpose for each party and its leader; and recognition of the largest opposition party's leader.
- Section 117 is now a separate privilege model. It expressly identifies members and permanent NCOP delegates as protected persons; retains freedom of speech subject to rules and orders; separates civil/criminal proceedings, arrest, imprisonment and damages protections; covers things said, produced or submitted and anything revealed as a result; preserves the national-legislation route for additional privileges; and records the direct Provincial Revenue Fund charge for members' salaries, allowances and benefits.
- Section 118 is now a separate public-access model. It distinguishes public involvement, meaningful opportunity and enabling measures; open business and public legislative/committee sittings; reasonable measures for public/media access, searching, refusal of entry and removal; and the narrow reasonable-and-justifiable exception for excluding the public from committee sittings.
- Retained the bounded Doctors for Life theorem for the meaningful-opportunity and enabling-measures floor; it does not purport to decide the full fact-sensitive reasonableness of a particular process.
- Added direct theorem anchors for the operative Section 116 rule categories, Section 117 holders/liabilities/material/financial provisions, and Section 118 participation/open-access/security/exclusion rules.
- Updated all 21 clause-audit and matching remediation-queue rows for Sections 116–118. Across Sections 106–118, all 75 affected audit and queue declaration mappings were checked and match exactly.
- Ontology review: the existing internal arrangement, privilege, immunity, public participation, procedure and legal-source concepts remain sufficient; no ontology expansion was warranted.
- Validation: intermediate Lean builds exposed proof-pattern arity errors and a missing explicit immunity-holder result; both were corrected. Final CI [50547103558](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50547103558) passed all 37 default Lean targets and repository guards. All Sections 116–118 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

## Latest increment — Chapter 6, Sections 112–115 provincial voting, delegate participation, oversight and evidence (20 December 2026)

- Section 112: corrected the Bill/amendment quorum to a strict majority of the full membership present (more than half), retained the one-third threshold for other questions, and made all subsection (1) rules conditional on the Constitution not providing otherwise.
- Section 112: represented the majority-of-votes-cast outcome using the ordinary vote counts and the presiding member's separately represented deciding vote. Equal votes require the presiding member to decide; the deciding vote must select one side and is confined to a tie. The presiding member has no ordinary deliberative vote; the exceptional deliberative-vote permission is tied to a question requiring at least two-thirds support.
- Section 113: completed the omitted power allowing the provincial legislature to require permanent NCOP delegates to attend its meetings or committees, while preserving delegates' attendance/speaking rights and prohibition on voting.
- Sections 114–115: expanded the model to distinguish all provincial legislative powers, the mandatory accountability and oversight mechanism categories, legislature/committee scope, summons to appear, evidence on oath/affirmation, document production, reports from persons or provincial institutions, the source and subject-matter limits on compulsion, and receipt of interested persons' petitions, representations and submissions.
- Added direct theorem anchors for the quorum thresholds, majority outcome, deciding-vote conditions, two-thirds deliberative-vote permission, delegate attendance, legislative oversight categories and each evidence/information power.
- Updated all 21 audit and remediation-queue rows for Sections 112–115. Across Sections 106–115, all 54 affected audit and queue declaration mappings now match exactly.
- Ontology review: existing voting, legislative authority, participation, oversight, evidence, procedure and legal-source concepts suffice; no ontology expansion was warranted.
- Validation: the final synchronized run [50546680547](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50546680547) passed all 37 default Lean targets and repository guards. The paired audit/queue state is synchronized. Coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY; current-law reconciliation and independent legal review remain outstanding.

## Latest increment — Chapter 6, Sections 107–111 oath, election cycle, dissolution and presiding officers (20 December 2026)

- Section 107: separated the two required commitments (faithfulness to the Republic and obedience to the Constitution) from the Schedule 2 form requirement; all must precede the beginning of legislative functions.
- Section 108: formalised the five-year term; the Premier's proclamation duty and 90-day election deadline; the express permission to issue the proclamation before or after term expiry; the President's repeat-election duty with distinct 90-day anchors for the two alternative triggers; and caretaker competence from dissolution/expiry through the day before polling.
- Section 109: retained the mandatory character of both dissolution duties. The Premier's route requires a resolution supported by more than half of the legislature's full membership and at least three years since election. The Acting Premier's route separately requires a Premier-office vacancy and failure to elect a successor within 30 days after that vacancy.
- Section 110: represented the first-sitting 14-day limit and judge designated by the Chief Justice; the legislature's authority over other sittings and recess periods; the Premier's permissive extraordinary-sitting power, including “at any time” and special-business limits; and the legislature's ordinary sitting-place power.
- Section 111: represented the Speaker/Deputy Speaker election trigger and membership restriction; distinct presiding authority for the two elections; Schedule 3 Part A incorporation; removal by resolution with a majority of the legislature's total membership present; and the permissive election of additional presiding officers under rules and orders.
- Added direct theorem anchors for each operative clause group. Replaced the former Section 111 removal-presence boolean with a numeric strict-majority-of-total-membership predicate, avoiding confusion with a majority vote.
- Updated all 19 clause-audit rows and matching remediation-queue rows for Sections 107–111. The audit and queue declaration mappings were checked for exact agreement. All rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Ontology review: existing oath, procedure, legislative office, competence, timing and legal-source concepts suffice; no ontology expansion was warranted.
- Validation: the corrected Section 109–111 model compiled in CI [50546077746](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50546077746). The first audit-only commit correctly failed the queue trace guard; after the paired queue update, CI [50546117582](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50546117582) passed all 37 Lean build targets and repository guards. The earlier Section 107–108 model build also passed in [50545905172](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50545905172).

## Latest increment — Chapter 6, Section 106 provincial legislature membership (20 December 2026)

- Reworked the Section 106 membership model against the pinned source text. Eligibility now distinguishes citizenship and qualification to vote for the National Assembly from qualification to be an Assembly member.
- Split the paid-state-service trigger into appointment by the state or service of the state, together with remuneration; retained the Premier/Executive Council exception and the separate compatible-office plus national-legislation declaration requirements.
- Kept the three incompatible memberships distinct; represented unrehabilitated insolvency and a court declaration by a court of the Republic as separate exclusions.
- Preserved every criminal-disqualification element: the post-commencement conviction trigger, sentence exceeding 12 months, absence of a fine option, domestic or equivalent foreign conduct, appeal-finality condition, and five years from completion of sentence.
- Restricted the subsection (2) candidacy exception to the exclusions in subsection (1)(a) and (b); the (1)(c)–(e) exclusions remain, and national-legislation limits/conditions are explicit.
- Modelled all three subsection (3) membership-loss grounds. Unauthorised absence is not sufficient by itself: the legislature's rules and orders must prescribe loss for the relevant circumstances. Subsection (4) separately requires a vacancy to be filled under national legislation without inventing that statute's mechanism.
- Added direct theorem anchors for voter qualification, paid-service exceptions, incompatible memberships, insolvency, court declaration, criminal-disqualification timing, candidate conditions, membership-loss grounds, the rules-dependent absence condition and statutory vacancy filling.
- Updated all 14 Section 106 clause-audit rows and all 14 matching remediation-queue rows to the clause-specific declarations and proof anchors. Rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Ontology review: existing eligibility, disqualification, membership, legislative procedure and legal-source concepts suffice; no ontology expansion was warranted.
- Validation: early CI runs exposed two Lean proof-projection errors in the new paid-service and candidate-condition theorems. Both were corrected; final Lean CI [50545710032](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50545710032) passed all 37 default Lean build targets and the workflow's repository guards. No current-law or independent legal review is implied.

## Validation reconciliation — Chapter 6 Sections 103–105 (19 December 2026)

- Section 103 and Section 104 Lean models and repository validators passed in CI run [50544439161](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544439161), commit `a4ad0c3`. This run also validated the corrected Section 102 resignation proof in the Executive module.
- Section 105 Lean model passed in CI run [50544495680](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544495680), commit `a41bdc9`.
- The intermediate audit-only commit failed the remediation-queue trace check because the audit had been updated before its paired queue update. The queue was synchronised in `d7c2c27`; CI run [50544518707](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544518707) then passed the Lean build and all repository validators.
- The complete documentation state at commit `45df737` also passed CI run [50544531450](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544531450).
- These results establish technical compilation and repository-ledger validation only. Sections 103–105 remain PARTIAL / HISTORICAL_SOURCE_ONLY pending authoritative current-law reconciliation and independent legal review.

## Latest increment — Chapter 6, Section 105 provincial legislature composition and election (19 December 2026)

- Added direct proof anchors for each Section 105(1) electoral-system condition: national prescription, use of the province's segment of the common voters roll, minimum voting age of 18, and general proportional representation.
- Added separate proof anchors for the 30–80 membership range and the national-legislation membership formula requirement in subsection (2).
- Updated all six Section 105 clause-audit rows and all six matching remediation-queue declaration mappings.
- The model preserves the Constitution's qualification “in general” for proportional representation and does not invent the content of the national electoral system or membership formula.
- Ontology review: existing election, representation, competence and legal-source concepts suffice.
- Validation: Section 104's module compiled in an earlier full build, but the full build was blocked by the separate Section 102 proof projection, now corrected in `6f2ea69`. The current Section 103–105 full build and repository validators are pending. Do not mark these increments technically verified until the latest run passes.

## Validation correction — Section 102 proof projection (19 December 2026)

- The Section 104 module compiled successfully in the Lean build, but the full build exposed an unrelated outstanding projection error in the Section 102 presidential no-confidence resignation theorem.
- Corrected the theorem to project the three required resignation consequences explicitly from the four-part implication result, without discarding the separate motion-target exclusion.
- Correction committed as `6f2ea69`. A fresh full Lean build and all repository validators remain required; no success is claimed yet.

## Latest increment — Chapter 6, Section 104 provincial legislative authority (19 December 2026)

- Replaced the coarse Section 104 competence representation with four distinct legislative bases: Schedule 4, Schedule 5, express assignment by national legislation, and matters for which the Constitution envisages provincial legislation.
- Made the vesting of provincial legislative authority in the provincial legislature explicit.
- Expanded Section 104(1)(a), (c) and subsection (3): provincial-constitution power is tied to sections 142 and 143; the provincial constitution's binding force is conditional on one having been passed; the national-constitution constraints remain distinct; and assignment of provincial legislative powers to a municipal council remains an express power.
- Formalised subsection (2)'s two-thirds threshold for a province-name-change request, with a structural upper bound on votes cast.
- Formalised subsection (4)'s two alternative grounds (reasonable necessity OR incidence) and its Schedule 4 classification consequence.
- Kept subsection (5)'s two recommendation grounds distinct: matters outside provincial competence, and matters where an Act of Parliament prevails.
- Added direct theorem anchors for legislative-authority vesting, the two-thirds threshold, the vote bound, conditional provincial-constitution constraints and Schedule 4 classification.
- Updated all 12 Section 104 audit rows and all 12 matching remediation-queue declaration mappings. Rows remain PARTIAL / HISTORICAL_SOURCE_ONLY; no factual compliance or current-law conclusion is asserted.
- Ontology review: existing competence, power, procedure and legal-source concepts are adequate; no ontology expansion was necessary.
- Validation: the Section 104 module compiled in CI run 50544319734, but the full build failed in the pre-existing Section 102 resignation theorem in the Executive module. The theorem projection has now been corrected in commit `6f2ea69`; fresh full validation is pending. Section 103 remains included in the same outstanding full validation.

## Latest increment — Chapter 6, Section 103 provincial boundaries and transition rules (19 December 2026)

- Expanded the Section 103 model beyond the province-name list and a coarse transfer predicate. Section 103(2) now has an explicit source-linked predicate for the Schedule 1A Notice maps; map geometry is deliberately not reconstructed from prose.
- Formalised Section 103(3)(a)'s trigger (geographical redetermination by constitutional amendment), the permissive nature of Parliament's power to enact consequence-regulating legislation, the three express consequence categories (legal, practical and other), and the reasonable-time qualification.
- Formalised Section 103(3)(b)'s temporal distinction: the contemplated Act may be enacted and implemented before the constitutional amendment takes effect, while transfers under that Act of provincial functions, assets, rights, obligations, duties or liabilities are barred until the amendment has taken effect.
- Added theorem anchors for the nine-province enumeration, Schedule 1A map dependency, all consequence-measure categories and the transfer timing restriction.
- Updated all 14 Section 103 clause rows in the Chapter 6 audit and the corresponding 14 remediation-queue rows. Both ledgers retain PARTIAL / HISTORICAL_SOURCE_ONLY; no current-law reconciliation or independent legal review is claimed.
- Ontology review: existing concepts for legal source, temporal operation, competence and formal model are sufficient; no new core concept was necessary.
- Verification: implementation and ledger changes are committed, but a fresh Lean build and repository-validator run has not yet been obtained. Do not treat this increment as technically verified until CI passes.

## Latest increment — Chapter 5 executive ethics, function transfers, intervention, decisions and no-confidence (19 December 2026)

- Added direct Lean proof anchors for sections 96–102, covering the ethics-code requirement and each express prohibition; presidential proclamation for section 97 transfers; the absence/inability trigger for temporary assignment; all four section 99 assignment conditions; the provincial executive-failure trigger and necessity/ground bound for section 100; both independent section 101 writing triggers and assigned-function countersignature; and section 102 absolute-majority, bounded-vote and differentiated consequences.
- Corrected section 101's representation so that a decision taken under legislation and a decision with legal consequences are distinct triggers. Either independently entails writing; they are no longer collapsed into a single opaque input.
- Tightened both section 102 representations with the ballot bound that votes in favour cannot exceed total National Assembly membership. Added a direct proof anchor for the bounded absolute-majority threshold and separate consequence proofs for the two motion targets.
- Updated every Chapter 5 audit row and matching remediation-queue row for sections 96–102 with the new proof anchors. Existing statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY; no current-law or factual-compliance conclusion is made.
- Ontology review: no new concept or relationship is required; existing Institution, Actor, Duty, Power, Competence and Procedure concepts cover these refinements.
- Verification: Lean CI run [2120](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50543133018) compiled 36/37 targets but failed in the new section 102 resignation proof because its conjunction projection selected the wrong component. Corrected the projection in commit `9b55c46ded741beda47e53f51218b7b6068e55c0`; the run predates that correction. A fresh full validator result is not yet available, so this increment remains technically unverified.

# Formalisation progress and outstanding work

> **Governing objective (reaffirmed 19 December 2026):** faithfully formalise the Constitution's complete enacted text and its express structure in Lean 4. The constitutional text is canonical. Formalisation precedes interpretation; no new doctrine, policy theory, factual compliance assessment or inferred constitutional obligation is to be introduced as though it were part of the text. External authority is supplementary, bounded and separately sourced. Uncertainty is recorded rather than resolved by conjecture.

**Project:** South African Constitution, Lean 4 formalisation  
**Working branch:** `master`  
**Tracker owner:** implementation workstream  
**Last verified source baseline:** commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`  
**Latest code changes:** the current section 7 work distinguishes general duties, ten express mandatory implementation clauses and two permissive legislative powers; section 24 is cited as paragraph (b), not a nonexistent subsection (1); section 29(1)(a) basic education is immediately realisable while section 29(1)(b) further education is progressively available and accessible. The latest model is linked to Juma Musjid [2011] ZACC 13 para 37. Earlier section 3/6, section 36, equality, section 231, socio-economic, public-participation and institutional models remain documented below.
**Latest substantive model/validator commit:** `db023fdeac673f109ef62eea93d7e18eba6347e9` on `master` (section 7(2) matrix preserves the ten express mandatory implementation-clause references and separately flags the permissive powers in sections 23(5)–(6); CI enforces their retention). The integrated head `27ae46ea822e7a17d302df7d3c5d976ea606a2b6` passed [Lean CI run 50519427821](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50519427821): all 37 build targets, all 108 matrix cells and 108 doctrinal starting points validated, ontology (30 concepts, 22 relationships, 69 mappings), clause coverage/report reproducibility and exact remediation-queue parity. The matrix deliberately remains 0 assessed / 108 unassessed because abstract right/duty pairs cannot establish context-specific applicability or factual discharge. [Deployment run 50519428514](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50519428514) also passed.
**Current status:** active; substantial formal model; not yet a complete semantic formalisation of current constitutional law. Latest authority increment: Carmichele [2001] ZACC 22 is recorded as an initial, right-specific authority pointer for section 11 / protect; the 108 contextual assessments remain unassessed pending facts and full doctrinal review.

## Latest increment — section 11 life/protect authority pointer (19 December 2026)

- Added *Carmichele v Minister of Safety and Security* [2001] ZACC 22, paras 44–45, as an INITIAL_REFERENCE_ONLY Constitutional Court authority record. It supports the proposition that the State's positive protective obligation may, in appropriate circumstances, require laws and structures to protect life, dignity and freedom/security; it also identifies the narrow operational-protection proposition discussed by the Court.
- Added the authority to the section 11 life / protect cell only. The other three life-duty cells do not receive a generic spill-over citation. The matrix validator now enforces retention of this right/duty-specific pinpoint.
- Extended the case-law register validator to require the fifteenth authority record and preserve its initial-reference-only status. No Lean theorem or completed doctrinal integration is claimed.
- The four section 11 cells remain UNASSESSED. Carmichele does not establish strict liability or a universal duty to prevent private harm; later treatment, precise risk/knowledge/reasonableness standards and factual application remain open.
- No ontology concept was required. Existing MAP-009 and MAP-054 descriptions were refined to expose the right-specific authority link and its non-conclusive status.

## Latest increment — section 7(2) right-specific source integration (19 December 2026)

- Cross-referenced the ten express mandatory implementation clauses in sections 9(4), 24(b), 25(5), 25(9), 26(2), 27(2), 29(1)(b), 29(2), 32(2) and 33(3) in each of the four duty rows for the corresponding right in `SECTION7_DUTY_MATRIX.tsv` and the matching doctrinal framework rows.
- Added section 23(5)–(6) to the labour-relations rows as permissive legislative powers, expressly distinguished from mandatory duties.
- Strengthened `check-section7-matrix.py` so CI fails if any of these source references disappear. The matrix still contains 108 unique right/duty cells and all remain UNASSESSED for contextual applicability and factual discharge; no hypothetical or nationwide compliance finding has been manufactured.
- No ontology concepts were needed. Existing mappings MAP-009, MAP-010 and MAP-054 were refined to describe the richer source links.

## Latest increment — section 7(3) limitation routes (19 December 2026)

- Added `Section7LimitationRoute` and `BillOfRightsLimitationReference` in `Rights.lean`. The model distinguishes limitations contained in or referred to in section 36 from limitations contained elsewhere in Chapter 2 (sections 7–39 other than section 36), and checks that the latter route is genuinely a different provision. It does not infer that every right is limited, that a source provision actually limits a particular right, or that a limitation is justified or factually engaged.
- Added direct proof anchors for recognised source routes, the bounded 'elsewhere' section range and the distinction between section 36 and the other-provision route.
- Updated the section 7(3) Chapter 2 audit row, its remediation-queue counterpart and ontology mapping `MAP-018`. Section 7(3) remains PARTIAL pending exhaustive right-specific limitation inventory, current-law reconciliation, binding authority review and factual application. The 108 section 7(2) applicability/discharge cells remain UNASSESSED.

This file is the working progress ledger. It supersedes informal status summaries. Every item is classified as complete, in progress, or externally blocked. A checkbox is not marked complete merely because a heading or data type exists: semantic coverage requires the operative rule, qualifications, exceptions and temporal scope to be represented.


## Latest increment — municipal council voting (19 December 2026)

- **Section 160(3)–(4), Chapter 7:** refined `MunicipalCouncilVote` to separate the majority-of-all-members quorum, ballot bounds (`membersPresent ≤ totalMembers` and votes for/against no greater than members present), the majority-of-all-members threshold for non-delegable matters, and the majority-of-votes-cast threshold for other questions. By-law passage independently requires a majority of all Council members (as a non-delegable function), reasonable notice to all Council members and publication for public comment. Added direct theorems deriving quorum and each applicable voting threshold from `validDecision`, plus boundary proofs that exactly half the Council is not a quorum and exactly half of all members' votes is not a majority. A further theorem exposes the ballot-attendance bound. The canonical aggregate `MunicipalCouncilVote.valid` now composes the complete decision and by-law validity predicates, preventing callers from bypassing ballot bounds or the mandatory by-law majority. Abstentions are not counted as votes cast; the model does not determine whether any actual Council vote complied.
- **Audit and ontology:** all 29 section 160 source-audit rows and matching remediation-queue rows now link the strengthened predicates and theorem anchors. `MAP-068` maps the declarations to Institution, Procedure, LegalNorm, Power, Right, Competence, FormalModel and Proof. The model now includes subsection 160(5) national criteria subjects and subsection 160(6) municipal by-law subjects as permissive powers, not duties. Subsection 160(7) separately models open business and reasonable closure of Council/committee sittings; subsection 160(8) models member participation in both proceedings, fair representation, democratic consistency and national regulatory competence. Section 160 remains PARTIAL: specific institutional standards under subsection (1), enacted criteria legislation and regulations, actual by-law content, current-law reconciliation and factual compliance remain open.
- **Verification:** Lean CI run [50513857726](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50513857726) passed all 37 build targets; ontology, clause coverage, report reproducibility and remediation-queue validators passed. Documentation CI [50513882614](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50513882614) and deployment [50513883352](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50513883352) also passed. This remains historical-source modelling, not current-law reconciliation.

## Latest increment — AB v Pridwin horizontal education duties (19 December 2026)

- Added a bounded model for the Constitutional Court majority in *AB v Pridwin Preparatory School* [2020] ZACC 12, paras 85–89. It distinguishes the absence of a constitutional duty to establish or maintain an independent school from the negative duty not to diminish basic education once a private provider voluntarily provides it; it does not impose a positive duty to continue providing education.
- The model retains the section 8(2) nature-of-right/duty inquiry and has direct theorem anchors for the three propositions. Added the fourteenth case-law register entry and CI guard; the register now contains thirteen targeted proposition models and one interpretive-lineage model.
- Updated sections 8 and 29 review/audit/remediation records and the Rights ontology mapping. The model is limited to the independent-school context and does not resolve every horizontal application or any school's factual compliance.

## Latest increment — section 29 education realisation distinction (19 December 2026)

- Added an explicit realisation-mode classifier for the four section 29 education guarantees. Basic education under s 29(1)(a) is represented as immediately realisable; further education under s 29(1)(b) is separately represented as progressively available and accessible; the language-of-choice and independent-institution guarantees retain their own qualifications.
- Added direct Lean theorem anchors for the basic/further education distinction and integrated *Juma Musjid* [2011] ZACC 13 para 37 as a targeted Constitutional Court proposition. The case-law register now has thirteen entries: twelve targeted proposition models and one interpretive-lineage model.
- Updated section 29 review/audit/remediation records, the case-law register validator and the Section 7 method. The section 29 clauses remain PARTIAL and HISTORICAL_SOURCE_ONLY; actual school-place provision, statutory implementation, section 36 application and subsequent horizontal-duty treatment (including *AB v Pridwin*) remain open.
- The distinction does not make basic education absolute: the judgment recognises section 36 limitation. Nor does the model declare factual compliance.

## Latest increment — express right-specific implementation duties (19 December 2026)

- Added a typed inventory of ten express mandatory implementation provisions: sections 9(4), 24(b), 25(5), 25(9), 26(2), 27(2), 29(1)(b)–(2), 32(2) and 33(3). The model preserves the different textual forms: mandatory national legislation, parliamentary legislation, reasonable legislative and other measures, available-resource qualifications, and progressive availability/accessibility.
- Added source-specific theorem anchors and proofs that the ten-entry inventory is duplicate-free. Sections 23(5) and 23(6), which say national legislation may be enacted, are represented separately as permissive powers and are not misclassified as mandatory duties.
- Updated the section-level review log, all affected Chapter 2 audit rows and their remediation-queue counterparts, plus ontology mapping MAP-069. The exact target clauses now disclose their specific source-to-model links; all affected clauses remain PARTIAL and HISTORICAL_SOURCE_ONLY.
- Corrected stale wording in SECTION7_METHOD.md: the case-law register now has fourteen entries (thirteen targeted proposition models and one interpretive-lineage model); none is represented as fully integrated.
- This is a source-text inventory, not a conclusion that required legislation has been enacted, measures are adequate/reasonable, resources are sufficient or the State has complied. The 108 contextual section 7(2) applicability/discharge cells remain UNASSESSED.

## Latest repository state (19 December 2026)

- **Core ontology and milestone integration (19 December 2026):** `ontology/CORE_ONTOLOGY.md` defines 30 canonical concepts and 22 relationships; `TERMS.tsv` is checked for exact entity parity, unique identifiers and valid relationship references. `MAPPING_REGISTER.tsv` now contains 69 mappings: 50 canonical register/document mappings and 19 declaration-linked mappings, covering the root model, every domain module and the section 160 municipal voting declarations. `SCHEDULE_COVERAGE.tsv` inventories all ten schedules and four annexures; `SCHEDULE1_CLAUSE_AUDIT.tsv` links the six textual Schedule 1 items to source lines and formal declarations; `SCHEDULE2_CLAUSE_AUDIT.tsv` records all six Schedule 2 items as MODELLED at item-level source-to-model scope. `REPOSITORY_INVENTORY.md` records the initial source-language, formalisation, audit, ontology, workflow and publication artefact map; language-by-language provenance and publication-asset completeness remain open. `STATUS_VOCABULARY.md` separates semantic coverage, source mapping, legal currency, authority integration, contextual assessment and operational CI status. `lean/scripts/check-ontology.py` validates ontology structure, TSV integrity, relationship references, mapping paths, complete coverage of all Lean modules and canonical registers, and Lean ontology references. CI runs when ontology, governance or Lean files change. The corrected module mapping passed Lean CI run [50507985365](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50507985365); the expanded 60-entry mapping, schedule inventory and six-item Schedule 1 clause audit passed Lean CI run [50509118402](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50509118402), including the full model build and repository guards.
- **Canonical inventory snapshot (19 December 2026):** the generated clause register contains 243 section records (all UNASSESSED) and 1,700 clause/text records: 1,556 PARTIAL, 64 MODELLED and 80 UNASSESSED. The 1,579 numbered chapter-audit rows comprise 1,555 PARTIAL and 24 MODELLED. Of the 121 unnumbered source spans, 40 are MODELLED and one PARTIAL through explicit source-to-model reconciliation; the remaining 80 are 78 amendment/commencement metadata notes, one structural caption and one superseded placeholder. These figures describe recorded status, not completion. GitHub Issues are disabled (HTTP 410), so the milestone plan and canonical registers remain the actionable work queue.

- **Schedule 3 election procedure refinement (19 December 2026):** the contested-election model now separates single-candidate and multi-candidate routes, requires secret ballot and one vote per member/represented province, bounds winner votes by votes cast, makes majority equivalent to more than half the votes, requires lowest-vote elimination without a majority, and requires repeated separate voting for a lowest-vote tie. A final two-candidate tie requires a further meeting within seven days at a time set by the presiding person, with the first-meeting procedure reapplied. Direct theorems expose the no-majority elimination and final-tie meeting consequences. Schedule 3 remains PARTIAL because the complete candidate-level iterative election state machine and operational meeting process are not yet modelled.
- **Schedule 1 formalisation (19 December 2026):** all six numbered textual items now have clause-level audit rows tied to source lines 7–12 and Lean models/proof anchors. Added a distinct Schedule 1 colour vocabulary to preserve its wording `chilli red` separately from section 5's `red`, plus exact geometric ratios and item-specific theorems for the rectangular proportion, Y-band, edging, hoist triangle and horizontal bands. Schedule 1 remains PARTIAL because the supplied diagram is not independently validated and legal currency is not certified. Schedule 2 now has six MODELLED source-to-model audit rows. President, Deputy President, executive-office, legislative-member and judicial oath commitments are represented as separate predicates, bound to oath/affirmation form, closing words, administering authority, vacancy route, new-Chief-Justice priority/fallback and judicial court designation. Current-law reconciliation and doctrinal review remain outstanding. Its source is the Sixth Amendment's 2001 substituted text; the audit deliberately uses NOT_A_CURRENT_LAW_AUDIT rather than incorrectly labelling the text historical-only. Schedule 3 now has source-to-model audit rows for all nine Part A and four Part B items, all PARTIAL. Schedules 4 and 5 now have all 83 functional areas item-mapped but remain PARTIAL pending scope/qualification modelling. Schedule 6 now has bounded models for all 28 items (four MODELLED, twenty-four PARTIAL); Annexures A–D have targeted PARTIAL models with temporal-effect review outstanding. Schedule 1A and Schedule 7 have PARTIAL source audits; Schedules 6A/6B have PARTIAL lifecycle-only records because their substantive text is absent from the corpus. All fourteen schedule/annexure source files now have bounded audit records, but semantic completion remains outstanding. Lean CI [run 50509118402](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50509118402) passed the new audit, validator and Lean model.
- **Multilingual source structure (19 December 2026):** compared the directory-entry sets in `en/`, `af/`, `nr/`, `nso/`, `ss/`, `st/`, `tn/`, `ts/`, `ve/`, `xh/` and `zu/`. All eleven contain matching chapter, schedule, annexure and index filenames; the English directory alone has an additional `audio/` subdirectory. This establishes structural filename parity only. Translation completeness, provenance, authority, currency and clause-level alignment remain open M1 work.

## Latest repository state (18 December 2026)

- **Chapter 1 clause refinements (18 December 2026):** the section 3(3) model now separates acquisition, loss and restoration as three required legislative subjects; section 6(2) models the duty as practical and positive measures directed to elevating status and advancing use, without incorrectly treating immediate outcomes as strict guarantees; section 6(4) separately requires legislative and other measures and distinguishes these from parity/equitable treatment; section 6(5)(a) now expressly models both promotion and creation of conditions for language development/use. The Chapter 1 audit was updated at the corresponding clause rows. Lean CI [run 1507](https://github.com/zharia/south-africa-constitution/actions/runs/50392094020) passed all build targets and repository guards. These refinements close specific modelling omissions only; the affected clauses remain PARTIAL pending current-law, doctrinal and factual work.

- **Branch:** `master`; no feature branch or pull request has been introduced.
- **Section 8(2) horizontal application refinement:** commit `2e51125d` adds a separate `HorizontalDutyAssessment` that makes the extent of applicability an explicit constraint on any private duty, rather than treating consideration of the right and duty as sufficient. Two kernel-checked theorems establish that a private duty cannot be imposed beyond the identified applicable extent. The same pass adds negative proofs for section 8(3)(b)'s section 36 safeguard and both compatibility limbs of section 8(4) juristic-person entitlement. This refines the earlier contextual `HorizontalApplication` record; it does not decide applicability in a real dispute or replace the separate section 8(3) common-law and section 8(4) juristic-person models. Lean CI run [50381181260](https://github.com/zharia/south-africa-constitution/actions/runs/50381181260) (run 1358, commit `90cb2f2e4e40dc4ec72cac0c3570caa897e365dd`) passed the build and repository guards, verifying the section 8(2), 8(3)(b) and 8(4) declarations and proofs. The section 7/8 review-log and clause-audit alignment passed Lean CI [run 1504](https://github.com/zharia/south-africa-constitution/actions/runs/50386852823).
- **Section 9(3)–(5) discrimination refinement:** commit `47bbdaac` now requires an actual discrimination event and unfairness before the model treats conduct as prohibited; distinguishes the State prohibition in s 9(3) from the prohibition binding any person in s 9(4); and proves negative consistency results for absence of either element. The listed-ground s 9(5) presumption remains a separate type, avoiding extension of that presumption to unlisted grounds. CI verification is pending.
- **Section 7(2) duty-specific discharge model:** commits `538ff455` and `4b839a28` introduce four distinct duty criteria (respect/non-interference, protect/protective measures, promote/rights-awareness, fulfil/positive realisation measures) and require evidence for an applicable duty to entail the criterion selected for that duty. `SECTION7_METHOD.md` documents the scope and limitations; CI now guards the theorem anchors. The initial build exposed a declaration-order error (the record referred to `Right` before its declaration); commit `8c488218` moved the record below the type declaration, and [Lean CI run 1377](https://github.com/zharia/south-africa-constitution/actions/runs/50382300040) passed. This improves the formal structure but does not complete the 108 contextual applicability assessments or determine factual compliance.
- **Sections 1 and 6 catalogue proofs:** commit `5fd68f9e` proves the section 1 founding-value groups have sizes 3/2/2/7, fourteen distinct entries, and proves the amended section 6(1) twelve-language catalogue is duplicate-free and includes South African Sign Language. Chapter 1 audit rows and theorem-dependency guards were updated. These exact enumeration proofs do not resolve the doctrinal meaning of founding values or implementation of language duties. Lean CI [run 1383](https://github.com/zharia/south-africa-constitution/actions/runs/50382525666) passed.
- **Glenister majority integration:** commits `af4a2a4a` and `34637765` formalise the majority's corruption-specific section 7(2) holding at paras 189–196: an effective anti-corruption mechanism with adequate structural/operational autonomy and protection from undue political interference, while preserving the State's choice among reasonable institutional forms. The case-law register now records a targeted proposition model rather than an initial reference; the section 7 method and theorem dependency map are updated. Lean CI [run 1383](https://github.com/zharia/south-africa-constitution/actions/runs/50382525666) passed for commit `4f5f8aa0`, verifying the section 1/6 catalogue proofs and the updated Chapter 1 audit. The later Glenister separation/refinement passed CI [run 1425](https://github.com/zharia/south-africa-constitution/actions/runs/50383954780).
- **Helen Suzman Foundation (2014) follow-up:** commits `8a992260` and `75d94a14` model the main judgment's adequate-not-absolute independence standard and preserve that SAPS location or ministerial oversight is not, without more, disqualifying. The case-law register now records 12 Constitutional Court authorities, with the main judgment separated from Cameron J's concurrence on appointment. CI guards both the formal proof anchors and the distinction. This is an abstract non-disqualification model, not a factual finding about the DPCI. Lean CI [run 1425](https://github.com/zharia/south-africa-constitution/actions/runs/50383954780) passed the build and repository guards for the HSF model, updated twelve-case register and dependency checks.
- **Section 36(1) relevance correction:** commit `3b8f883f` removes an overbroad requirement that all five listed factors be considered in every limitation case. The model now records the factors relevant in the particular case, requires each identified relevant factor to be considered, and allows additional relevant factors because the constitutional list is introduced by 'including'. A constructive theorem proves that an irrelevant listed factor need not be treated as a mandatory hurdle. Chapter 2 audit rows, theorem dependencies and CI guards were updated. This corrects a substantive modelling defect; full proportionality doctrine and case-specific application remain outstanding. Lean CI [run 1422](https://github.com/zharia/south-africa-constitution/actions/runs/50383841636) passed the build and repository guards for the corrected model.
- **Section 9(5) presumption integration:** commit `a745d2ed` connects the listed-ground unfairness presumption to the section 9(3)/(4) discrimination-claim model. The actor and mode remain explicit, while the listed-ground presumption supplies the unfairness premise; the type prevents automatic extension to unlisted grounds. CI proof guard, theorem dependency documentation and Chapter 2 clause-review traceability were added. Lean CI [run 1424](https://github.com/zharia/south-africa-constitution/actions/runs/50383902746) passed the build and repository guards.
- **Law Society (2018) section 231(1) integration:** commits `4978bef3` and `e652eeac` formalise the majority's holding that executive signature power cannot be used to undermine a pre-existing access-to-justice right secured by the Constitution and a binding treaty while those protections remain in force. The model separates this constraint from section 231(2) parliamentary approval and preserves Cameron and Froneman JJ's concurring reasons as distinct. The case-law register, dependency map and CI guards now link the targeted proposition. Lean CI [run 1434](https://github.com/zharia/south-africa-constitution/actions/runs/50384227652) passed the build and repository guards for the section 231 signature model and Chapter 14 review trace.
- **Mazibuko section 27 integration:** commit `3bd55a11` separates the State's water-policy reasonableness assessment (resources, progressive realisation, reasonable measures and context) from the Court's judicial-role holdings (no policy substitution and no universal fixed water quantity). This removes the category error that treated judicial restraint as a condition of government-policy compliance. The case-law register, Chapter 2 review/audit trace, theorem dependency map and CI guards now link the bounded proposition. Lean CI [run 1447](https://github.com/zharia/south-africa-constitution/actions/runs/50384610757) passed the build and repository guards for the Mazibuko model and its Chapter 2 trace.
- **2026 NHI public-participation split judgment:** commits `0dbd67b4` and `79b9ff07` add separate models for Kollapen J's binding CCT 269/25 majority and Majiedt J's minority reasoning. The majority model requires holistic reasonableness and meaningful consideration of provincial concerns while allowing formal defects where substance reached the NCOP; the minority model records the high-impact procedural-care threshold and the three cumulative defects. The case-law register and CI now enforce the separation. This models the competing judgments without treating the minority as law or re-adjudicating the evidence. Lean CI [run 1477](https://github.com/zharia/south-africa-constitution/actions/runs/50385664055) passed the split models and Chapter 4/6 clause-audit trace. The BHF no-duty-to-adopt refinement passed Lean CI [run 1487](https://github.com/zharia/south-africa-constitution/actions/runs/50386024426). A subsequent correction keeps submission-consideration/non-adoption as a separate response rule rather than making it a condition of information sufficiency; this separation passed Lean CI [run 1495](https://github.com/zharia/south-africa-constitution/actions/runs/50386417760), including the 37-target build, Chapter 4 audit and case-law register guards.
- **Canonical inventory:** 243 constitutional section headings and 1,700 clause/text records. Fourteen chapter audit ledgers cover all 1,579 numbered records: 1,555 PARTIAL and 24 MODELLED. The canonical clause register still marks 121 unnumbered spans UNASSESSED; the supplementary `UNNUMBERED_TEXT_REGISTER.tsv` now classifies them as 78 amendment/commencement provenance notes, zero unnumbered substantive records remain without a bounded source-to-model classification, with all 41 substantive rules reconciled within their stated scope, one table caption structurally linked, and one superseded section 155(6A) placeholder. The chapter audits are historical-source-only.
- **Latest completed Lean verification:** run [50386852823](https://github.com/zharia/south-africa-constitution/actions/runs/50386852823) (run 1504, commit `37272960c7c59e6efe375cb923e78f9ae6324040`) passed all 37 Lean build targets and repository guards, including the section 7/8 review-log and clause-audit alignment. The 108-cell section 7(2) matrix remains 0 assessed / 108 unassessed. All fourteen chapter audits, eighteen amendment source audits and 52 Schedule 1A map references remain structurally guarded; this is not a claim of complete semantic or current-law coverage. Deployment remains subject to the workflow's `live`/`staging` branch restriction; no production deployment is claimed.
- **Report repair:** commits `9a2137c7`, `d1b4475d` and `19083c00` corrected Chapter 13 provenance, removed a stale zero-count row and reconciled the generated report with its generator. Run 50354625164 passed the reproducibility check.
- **Workflow maintenance:** commit `32febd9c` pins `actions/checkout` v7.0.1 by immutable SHA. `BUILD_AND_TRUST.md` now lists all fourteen chapter audit validators and the canonical register/report checks.
- **Source-baseline guard hardening:** commits `c816d38a`, `6ab5d689` and `3cf83136` make the source manifest fail on duplicate/malformed entries and on any tracked `en/*.md` file omitted from the pinned manifest. The first CI execution exposed a repository-root path assumption; the check now resolves the Git root explicitly. Runs [50379186580](https://github.com/zharia/south-africa-constitution/actions/runs/50379186580) and [50379484401](https://github.com/zharia/south-africa-constitution/actions/runs/50379484401) passed the corrected guard; the latter also syntax-checks the controlled updater.
- **Controlled baseline refresh:** added `scripts/update-source-baseline.sh` (`52f0c6c7`). It requires explicit review acknowledgement, committed source changes, and `master`, then regenerates the 33-file manifest from the exact current Git tree. The process is documented in `SOURCE_BASELINE.md`; it is intentionally manual and is not run by CI.
- **Register integrity repair:** the enacted-amendments summary table now has a consistent five-column schema; all 18 rows carry a provision-level audit status and findings. CI run 1076 validates the repaired table.
- **Unnumbered-source audit:** all 121 supplementary records are classified and assigned stable IDs. Forty-one substantive source rules have candidate Lean links: all forty-one are reconciled within their stated rule scope, including the ratio-based Schedule 1 flag geometry specification. One table caption is separately linked. The 78 provenance notes and one superseded placeholder are classified separately. The 78 amendment/commencement notes are separated from operative clauses, and the section 155(6A) ellipsis is correctly treated as a deleted historical provision rather than a missing current rule. New CI guard validates the classification and required model links.
- **Case-law register:** twelve source-linked Constitutional Court authorities: eleven `TARGETED_PROPOSITION_MODELLED` and one `INTERPRETIVE_LINEAGE_MODELLED` (*Fose*). There are no remaining `INITIAL_REFERENCE_ONLY` entries. Targeted models now include *Doctors for Life*, *Sonke*, *Grootboom*, *Treatment Action Campaign*, *Du Toit*, *Mazibuko*, *Glenister*, *Helen Suzman Foundation*, *Law Society*, *Hyundai* and the 2026 BHF/Premier public-participation judgments. None is represented as fully integrated; exhaustive doctrinal coverage and subsequent-treatment review remain open.
- **Proof dependency map:** added a source-level module import map and selected theorem chains for the rights matrix, section 36 limitations, local-government legislative authority, parliamentary Act custody, defence secretariat, FFC appointment process and borrowing provisions. CI guards the 16 module import boundaries and named theorem anchors. Exhaustive declaration-level DAG extraction and premise analysis remain open.
- **Case-law register status:** twelve authorities are now classified as eleven `TARGETED_PROPOSITION_MODELLED` and one `INTERPRETIVE_LINEAGE_MODELLED`; no entry is represented as fully integrated or left as an initial reference. The CCT 269/25 majority and minority reasoning is now separately represented; broader doctrinal integration and subsequent-treatment reviews across the register remain open.
- **Hyundai case-law status:** the section 39(2) conforming-interpretation rule is now a targeted model; the case-law register and CI guard its textual-meaning, no-undue-strain and post-invalidity remedy distinctions.
- **Constitution-conforming interpretation:** formalised *Hyundai* [2000] ZACC 12: prefer a reasonably available Bill-of-Rights-consistent meaning, remain within the text and avoid undue strain; reading in/severance remain distinct post-invalidity remedies. Three theorem anchors are CI-guarded. This is a bounded s 39(2) proposition, not exhaustive interpretive doctrine.
- **Property expropriation precedent:** linked *Du Toit v Minister of Transport* [2005] ZACC 9 to the section 25(3) model. CI now guards the rule that all relevant listed factors must be considered without treating every listed factor as peremptory in every case. The judgment remains a bounded proposition model, not complete expropriation doctrine.
- **2026 public-participation authority:** the unanimous CCT 251/25 BHF information-sufficiency threshold and separate submission-response rule are modelled; the CCT 269/25 Kollapen majority and Majiedt minority analyses are separately represented and CI-guarded. Information sufficiency, consideration of submissions, adoption of submissions, and substantive rationality remain distinct inquiries.
- **Public participation precedent:** added the *Doctors for Life* two-part minimum to the Assembly (s 59), NCOP (s 72) and provincial legislature (s 118) predicates: a meaningful opportunity and measures enabling the public to use it. Three theorems are guarded in CI and linked from the case-law register. The two-part proposition is `TARGETED_PROPOSITION_MODELLED`; full judgment integration, contextual reasonableness and later treatment remain open.
- **Socio-economic precedent:** added bounded *Grootboom* housing-programme and *Treatment Action Campaign* mother-to-child transmission programme propositions. These capture the cases' specific reasonableness, crisis-relief, counselling, testing and medically indicated treatment requirements; they do not replace full sections 26/27 doctrine or factual assessment.
- **Expropriation and participation-information precedent:** the *Du Toit* section 25(3) open-ended-factor rule and both CCT 251/25 BHF participation rules are linked to bounded Lean propositions. The divided CCT 269/25 NCOP judgment is separately represented, with binding majority and minority reasoning kept distinct.
- **Judicial Service Commission:** formalised the distinction between s178(7) automatic deputy substitution and s178(8) optional alternates. The model now captures eligible categories, same-manner designation and temporary inability/qualifying reasons; all 19 s178 Chapter 8 audit rows link to the relevant declarations. This closes a specific gap identified in the earlier amendment audit, subject to full legal review.
- **Amendment model cross-check:** completed the bounded checks for the Second/Third/Seventh/Ninth/Fourteenth amendment impacts identified in the register: s 159 continuity, s 178 alternate categories, deleted s 155(6A)/s 157(4) non-carry-forward, Schedule 3 NCOP quota/surplus allocation and s 221 FFC composition. The First Amendment's s 90(4), Schedule 2 item 1 and Schedule 6 item 22(2) effects are separately formalised; its express deemed-effective date of 4 February 1997 (distinct from Gazette publication on 29 August 1997) now has a dedicated Lean predicate, theorem and CI guard. Full chronological replay across all affected declarations remains open.
- **First Amendment formalisation:** `Schedule2PresidentOath` now captures both President and Acting President, the administering judicial officer and the substantive oath commitments; `ActingPresidentAuthority` is linked to it and proves s 90(4)'s same-inter-election-period non-repetition rule. `Schedule6AmnestyDateCorrection` formalises item 22(2)'s 6 December 1993 → 11 May 1994 reading. Chapter 5 audit rows 87 and 90 now trace the oath and non-repetition declarations.
- **Section 159 amendment reconciliation:** added the missing Council-continuity rule after dissolution or term expiry, with the express section 139 intervention exception, a theorem, and an updated Chapter 7 clause audit. The existing 90-day election and five-year term model remains separate.
- **Section 7(2) doctrinal framework:** added 108 right-specific starting points and inquiries, with Sonke as the general duty authority and additional Grootboom/TAC/Mazibuko, property and remedial references where relevant. CI cross-checks every right/duty pair against the canonical matrix. This improves the analytical work queue; all 108 contextual applicability and factual discharge determinations remain unassessed.
- **Section 7(2) negative consistency:** proved that an assessment cannot be compliant where a duty is applicable but undischarged. The theorem is included in the documented proof chain and CI anchor checks; it does not itself decide applicability or factual discharge.
- **Section 230A index split:** `PROVISION_VARIANTS.tsv` and the canonical `CLAUSE_COVERAGE.tsv` now carry s 230A as a first-class `provision_ref`, with clause paths 1, 1.1, 1.2 and 2 linked to `MunicipalLoan`/`MunicipalLoanFramework`. Provincial s 230 remains separately indexed with paths 1 and 2. The Chapter 13 audit, generator, validators and coverage report all preserve the suffix.
- **Amendment audit:** all eighteen enacted amendment instruments have provision-level Gazette source audits. The Eighteenth Amendment chronology was refined after checking Erratum 324: signature on 26 March 2026 is confirmed; Gazette publication was 26 June 2026. The remaining issue is legal construction of the statutory “by proclamation in the Gazette” requirement, not uncertainty about the two documentary dates. The next task remains chronological replay of all amendments against the historical source baseline and reconciliation of every affected Lean declaration with the current consolidated text. This is not current-law certification.
- **Website deployment:** runs [50355736947](https://github.com/zharia/south-africa-constitution/actions/runs/50355736947) and [50355793271](https://github.com/zharia/south-africa-constitution/actions/runs/50355793271) both passed pre-check and skipped the deploy job because the reusable deployment workflow permits only branch names `live` or `staging`; the repository's active branch is `master`. This is a workflow policy mismatch, not a build failure. I have not bypassed the production-branch restriction or claimed a new live publication. The last confirmed successful deployment remains run `50352489987`.
- **Current limitations:** source-span traceability is not complete clause semantics or current-law verification. All 108 section 7(2) cells remain unassessed: without a defined factual record, neither applicability in a particular dispute nor discharge/breach can responsibly be concluded. Binding-precedent integration, Schedule 1A vector geometry, full semantic legal assessment of 121 unnumbered spans remains separate from their completed source classification (41 bounded model-scope reconciliations, one table caption linked, 78 provenance notes and one superseded placeholder), negative consistency tests, exhaustive theorem-DAG extraction and premise analysis, full amendment replay and independent legal review remain open. No external legal review or current-law certification is claimed.


### Amendment instrument audit milestone (18 December 2026)

- [x] Audited First Amendment Act 35 of 1997 against GG 18240: Constitution s 90(4), Schedule 2 item 1 and Schedule 6 item 22(2); captured the express deemed-effective date of 4 February 1997.
- [x] Audited Second Amendment Act 65 of 1998 against GG 19321: s 159, s 178 JSC alternates, s 196(4)(g), SAHRC naming and Schedule 6 item 26 transition.
- [x] Audited Third Amendment Act 87 of 1998 against GG 19411: ss 155(6A) and 157(4), including provincial concurrence, national legislative framework and cross-boundary ward restriction.
- [x] Audited Fourth Amendment Act 3 of 1999 against GG 19862: s 108(2) election proclamation timing and Schedule 3 Part B item 3 equal-surplus allocation.
- [x] Audited Fifth Amendment Act 2 of 1999 against GG 19861: s 49(2) election proclamation timing and s 221(1)(a) Financial and Fiscal Commission chair/deputy-chair status.
- [x] Recorded operative amendments, commencement findings, transitional clauses, Gazette links and required Lean cross-checks in `AMENDMENT_REGISTER.md`. These are text audits, not proof that the resulting model already reflects every amendment.
- [ ] Reconcile every affected Lean declaration against the amended consolidated text and later amendments before upgrading any affected model to current-law status.
- [x] All six subsequent instrument audits (Sixth–Eleventh) are recorded in the next milestone; independent legal review remains external.

### Amendment instrument audit milestone: Sixth–Eleventh Amendments (18 December 2026)

- [x] Audited Sixth Amendment Act 34 of 2001 against GG 22853: leadership, parliamentary/provincial sitting, Deputy Minister, judicial appointment/tenure, municipal borrowing and oath/schedule amendments; recorded Schedule 6 item 16 continuity and office-transition provisions.
- [x] Audited Seventh Amendment Act 61 of 2001 against GG 22932: money-Bill routes, Treasury controls, procurement framework, Financial and Fiscal Commission composition, provincial revenue and borrowing; preserved staggered commencement for sections 4 and 7.
- [x] Audited Eighth Amendment Act 18 of 2002 against GG 23542: municipal electoral-system changes and Schedule 6A floor-crossing/party-restructuring rules, including limited windows and transitional provisions.
- [x] Audited Ninth Amendment Act 21 of 2002 against GG 23544: NCOP permanent/special delegate allocation, tenure and equal-surplus rule.
- [x] Audited Tenth Amendment Act 2 of 2003 against GG 24597: National Assembly/provincial legislature eligibility and membership, insertion/renumbering of Schedule 6A/6B, 1993 Schedule 2 changes and repeal of Act 22 of 2002.
- [x] Audited Eleventh Amendment Act 3 of 2003 against GG 24744: financial-interest bills, national/provincial intervention, Limpopo renaming and municipal intervention/recovery provisions.
- [x] Recorded Gazette source links, amended provision lists, commencement and transition findings in `AMENDMENT_REGISTER.md`.
- [ ] Reconcile affected Lean declarations against subsequent amendments and current consolidated text; the floor-crossing provisions are historical and must not be treated as current operative law.
- [ ] All eighteen instruments now have provision-level source audits; chronological model reconciliation and independent legal review remain outstanding.

### Amendment instrument audit milestone: Twelfth–Seventeenth Amendments (18 December 2026)

- [x] Audited Twelfth Amendment Act of 2005 against GG 28364: substituted s 103, deleted s 155(6A) and s 157(4)(b), inserted Schedule 1A, and recorded the split commencement (s 103(3) on publication; remainder by proclamation) and delayed-transfer rule.
- [x] Audited Thirteenth Amendment Act 23 of 2007 against GG 30597: corrected the Schedule 1A Eastern Cape and KwaZulu-Natal map-sheet determinations.
- [x] Audited Fourteenth Amendment Act of 2008 against GG 31791: amended ss 61, 62, 105 and 106, revised Schedule 3 equal-surplus allocation and repealed Schedule 6A, abolishing national/provincial floor-crossing.
- [x] Audited Fifteenth Amendment Act of 2008 against GG 31792: amended ss 46, 47, 157 and 158, repealed Schedule 6B and completed municipal floor-crossing abolition.
- [x] Audited Sixteenth Amendment Act of 2009 against GG 32065: updated the Schedule 1A Gauteng and North West map references to Notice 1490 of 2008.
- [x] Audited Seventeenth Amendment Act of 2012 against GG 36128: amended ss 165–170, 172, 173, 175 and 178, including court hierarchy, jurisdiction, High Court structure and acting judicial appointments.
- [x] Added Gazette links, exact provision lists and commencement/transition findings to `AMENDMENT_REGISTER.md`. All eighteen enacted amendment instruments now have provision-level source audit entries.
- [ ] Replay all eighteen amendments chronologically against the baseline and reconcile every affected Lean declaration with the current consolidated text, including later repeals and substitutions.
- [ ] Complete authoritative Schedule 1A geometry acquisition and validation; the constitutional map references are not themselves geographic data.
- [ ] Resolve the Eighteenth Amendment commencement-date discrepancy and obtain independent legal review.

### Schedule 1A map-source inventory and amendment-model correction (18 December 2026)

- [x] Indexed all 52 operative Schedule 1A map references across the nine provinces in `SCHEDULE_1A_MAP_REGISTER.tsv`, preserving the amended references to Notice 1490 of 2008 for Gauteng map 4 and North West map 5.
- [x] Added `SCHEDULE_1A_MAP_REGISTER.md` documenting the legal source hierarchy, the Twelfth/Thirteenth/Sixteenth Amendment chain, and the distinction between Gazette map sheets and later secondary GIS datasets.
- [x] Added `check-schedule1a-map-register.py` and integrated it into Lean CI. It validates all nine province groupings, 52 map references, source metadata and the two amended map references. It deliberately does not certify vector geometry.
- [ ] Obtain the official raster sheets at adequate resolution, georeference/digitise their boundary linework, validate topology and compare polygons against the authoritative Gazette maps. Do not substitute modern municipal boundaries for the constitutional source.
- [x] Corrected the section 169(2) model: each High Court Division has one or more seats, not one or two.
- [x] Split the Finance model's former combined provincial/municipal borrowing abstraction into separate `ProvincialLoan` (s 230) and `MunicipalLoan` (s 230A) structures. Added proofs for current-expenditure bridging restrictions and the limited future-Council loan/investment commitment.
- [x] Updated the Chapter 13 clause audit to map provincial borrowing clauses to `ProvincialLoan` and municipal borrowing clauses to `MunicipalLoan`, with a CI guard for the distinction.
- [x] The pinned source index and canonical clause register now preserve section 230A as a suffix-bearing provision_ref, without changing the 243-section numeric baseline.
- [ ] Re-run the complete Lean workflow after these changes; the earlier run 1053 failed because the old Chapter 13 audit still named the removed combined declaration. That audit mapping has now been corrected.

## 1. Completed in this workstream

### Latest Chapter 13 audit milestone (18 December 2026)

- [x] Added a 112-record numbered-clause audit for Chapter 13 sections 213–230, linking exact source spans to Finance model declarations for revenue funds, equitable allocations, budgets, treasury control, procurement, guarantees, remuneration, the Financial and Fiscal Commission, Reserve Bank, provincial and municipal taxes and loans.
- [x] Added a validator and integrated the audit into register generation, source-span integrity, report generation and Lean CI. All 112 records remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Recorded the source defect at section 226: the pinned English chapter omits the section number from the 'Provincial Revenue Funds' heading, but the operative body is present and mapped to section 226. No text is reconstructed from the model.
- [x] All 1,579 numbered clause records in the pinned source index now have a PARTIAL or MODELLED audit classification. The 121 remaining UNASSESSED records are unnumbered source text, not silently promoted to numbered clauses.
- [ ] Clause traceability does not establish exhaustive meaning, current law, factual compliance or full contextual and binding-precedent integration for the seven bounded cases and four remaining initial authorities.


### Latest Chapter 11 audit milestone (18 December 2026)

- [x] Added a 72-record numbered-clause audit for Chapter 11 sections 198–210, linking every indexed source span to the SecurityServices model's national-security principles, defence force, police service, civilian secretariats, provincial policing and intelligence oversight declarations. All 72 records remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Added a validator for exact source-index correspondence, source-line bounds, declaration references and explicit semantic/current-law limitations; integrated it into the register generator, coverage checker, report and CI.
- [x] Current register totals: 1,700 clause/text records; 1,579 numbered records audited (1,555 PARTIAL, 24 MODELLED); 121 unnumbered text records remain UNASSESSED.
- [ ] Complete security-law statutory, operational, precedent and current-law reconciliation; the audit is traceability, not semantic completeness.


### Latest Chapter 10 audit milestone (18 December 2026)

- [x] Added a 63-record numbered-clause audit for sections 195–197, mapping the exact pinned source spans to PublicAdministration model declarations for public-administration values, Public Service Commission independence/functions/composition/appointments/tenure and public-service employment.
- [x] Added a source/index/declaration validator and integrated the audit into canonical register generation, coverage integrity checks, report generation and CI. All 63 records remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Updated the canonical inventory: 1,700 clause/text records; 1,579 numbered records audited (1,555 PARTIAL, 24 MODELLED); 121 unnumbered text records remain UNASSESSED.
- [ ] Complete administrative-law doctrine, statutory, precedent and current-law reconciliation; source traceability is not semantic completeness.


### Latest Chapter 9 audit and source-index correction (18 December 2026)

- [x] Added an 84-record numbered-clause audit for the indexed Chapter 9 provisions, linking the exact source spans to Chapter9.lean declarations for the six Chapter 9 institutions, their powers, independence, appointments and removal. All 84 remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Corrected the source's duplicated `193` heading: `Broadcasting Authority` is constitutional section 192, while `Appointments` is section 193. The source index now maps the broadcasting text to section 192 and preserves it as unnumbered text rather than inventing a numbered subsection. The correction is explicit and validated.
- [x] Integrated Chapter 9 into the register generator, coverage validator, report generator and CI. The register now has 1,700 clause/text records, 1,579 audited numbered records (1,555 PARTIAL, 24 MODELLED), and 121 UNASSESSED records, including 121 unnumbered text records.
- [ ] Complete the legal amendment, statutory, precedent and current-law review of the Chapter 9 institutions; the audit is traceability, not semantic completeness.


### Latest Chapter 8 audit milestone (18 December 2026)

- [x] Added a 124-record numbered-clause audit for Chapter 8 sections 165–180, linking every indexed source span to the Judiciary model's relevant declarations. The audit covers judicial authority and independence, court classes and jurisdiction, constitutional remedies, appointments, tenure, removal, the Judicial Service Commission, prosecuting authority and residual justice matters.
- [x] Added a dedicated validator checking exact correspondence with the canonical source index, source-line bounds, declaration references, required operative-rule summaries and explicit legal-currency limitations. All 124 records remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Integrated Chapter 8 into the register generator, coverage integrity checker, generated coverage report and Lean CI workflow. At that milestone the register contained 1,248 audited numbered clauses: 1,224 PARTIAL and 24 MODELLED; 451 clause/text records remained UNASSESSED (including 120 unnumbered text records). Subsequent Chapter 9–11 audits bring the current totals to 1,467 audited numbered clauses: 1,443 PARTIAL and 24 MODELLED; 233 UNASSESSED.
- [ ] Complete doctrinal, statutory, precedent and current-law reconciliation; clause traceability is not semantic completeness.


### Latest Chapter 7 audit milestone (18 December 2026)

- [x] Added a 103-record numbered-clause audit for Chapter 7 sections 151–164, linked to the LocalGovernment model. Every record remains PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Added an explicit section 163 model for the national section 76 Act, recognition of national/provincial municipal organisations and the three statutory participation procedures; proved the statutory route and all three procedure requirements. The model distinguishes provision of procedures from an assertion that municipalities exercise them in every case.
- [x] Distinguished unnumbered text in sections 161 and 164 from numbered clauses; those text records remain UNASSESSED rather than being treated as operative clause coverage.
- [x] Added the Chapter 7 validator to CI and joined all 103 numbered outcomes into the canonical register and generated coverage report.

### Latest Chapter 6 audit milestone (18 December 2026)

- [x] Added a 288-record numbered-clause source-to-model audit for the Chapter 6 provisions indexed in sections 103–150. Each record is linked to the corresponding Provinces-model declarations and remains PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Preserved the missing section 146 heading in the pinned English corpus as an explicit gap. The model's section 146 rules are not used to invent absent source text.
- [x] Added the Chapter 6 validator to CI and integrated its audit outcomes into canonical register generation, coverage integrity checks and the generated coverage report.

### Latest Chapter 5 audit milestone (18 December 2026)

- [x] Added a 97-record numbered-clause source-to-model audit for the Chapter 5 clauses indexed in sections 83–102. The ledger links each source span to the Executive model and records both the rule stated by the pinned text and the limits of the current model. All rows remain PARTIAL/HISTORICAL_SOURCE_ONLY.
- [x] Preserved section 95 as a missing heading in the historical source corpus. The Lean module contains an oath model, but the missing text is not fabricated or inferred into the source index.
- [x] Added Chapter 5 validation to the audit pipeline, canonical register generation, coverage report and CI workflow.

### Latest clause-audit milestone (18 December 2026)

- [x] Added a source-ranged Chapter 4 audit for all 320 numbered clauses in sections 42–82. Each record links to Parliament-model declarations and states the clause-level rule visible in the pinned corpus while explicitly preserving interpretive, factual, procedural and current-law gaps. All records remain PARTIAL and HISTORICAL_SOURCE_ONLY.
- [x] Corrected a source-heading defect: `en/04.md` labels the Speaker and Deputy Speaker provision as section 53, but it is constitutional section 52; the distinct Decisions provision is section 53. The canonical index now records section 52 separately and restores its five previously omitted clauses. The source text itself remains unchanged.
- [x] Integrated Chapter 4 into the canonical register generator, source-span validator, coverage report generator and Lean CI workflow. The new audit is validated against all 320 numbered Chapter 4 clauses.
- [ ] Validate inferred clause paths and paragraph boundaries editorially; the new audit uses the generated paths as navigation keys, not as independent legal identifiers.


### Latest implementation delta (18 December 2026)

- [x] Corrected section 231(3): specified agreements bind without House approval when entered by the national executive; the reasonable-time tabling requirement is modelled as a separate duty, not a condition of binding. Added Lean theorems proving both propositions independently.
- [x] Corrected section 234: consistency with the Constitution and parliamentary enactment define the Charter validity conditions; deepening democratic culture remains the stated purpose, not an additional factual validity test. Added a Lean theorem for the operative conditions.
- [x] Added a Chapter 14 (sections 231–243) source-to-model review ledger with exact pinned-corpus line ranges, declaration references, scope and explicit limitations. Added a CI validator that checks all 13 sections, source boundaries, module/declaration references and historical-only legal-currency status.
- [x] Expanded and integrated the Constitutional Court authority register to twelve primary-source records. Eleven now have bounded proposition models (including `Hyundai`, `Mazibuko`, `Glenister`, `Helen Suzman Foundation` and `Law Society`); one is recorded as remedial lineage (`Fose`). No authority is described as fully integrated; the 2026 CCT 269/25 split reasoning and broader subsequent-treatment review remain open.
- [x] Added a clause-by-clause Chapter 1 audit for all 24 numbered source records across sections 1–6. Each row records exact source line, Lean declarations, operative-rule summary and limitations. The records are deliberately classified PARTIAL: the abstract predicates do not exhaust open-textured legal meanings, implementing legislation or all current-law questions. Section 6(1) and the Board's section 6(5) duties are cross-checked against the Eighteenth Amendment's current twelve-language rule; the pinned source line remains historical. A dedicated CI validator checks all 24 numbered spans and declaration references. The canonical register now joins Chapter 1 through Chapter 11, Chapter 12, Chapter 13 and Chapter 14 audits: 1,555 PARTIAL, 24 MODELLED (historical-source-only), 121 UNASSESSED.
- [x] Added an official-source commencement and subject chronology for all First–Seventeenth Amendment Acts. It records whole-Act and staggered commencement dates, including the Seventh Amendment's sections 4/7 split and the Twelfth Amendment's section 103(3) publication-date exception. It also flags the 2005 short-title normalisation and avoids treating Government Notice 72 of 2013 as an Act number. This is an instrument inventory, not a substitute for provision-by-provision redline, savings, transition and current-text reconciliation.
- [x] Added a 250-record Chapter 2 source-to-model audit for every indexed clause/text record in sections 7–39. Each record carries its exact pinned source line and the existing section-level Lean declaration mapping. All 250 remain PARTIAL: the audit expressly does not claim dedicated subclause predicates, current-law currency or complete doctrinal coverage. CI checks exact register spans, source bounds, declaration resolution and the disclosure of section-level mapping limitations.
- [x] Added a clause-by-clause Chapter 3 audit for all 22 records in sections 40–41. The ledger maps each clause to the co-operative-government structures, eight principal duties, six mechanisms and dispute-settlement gates in `Government.lean`, and records operative rule plus unresolved legal/factual gaps. All 22 remain PARTIAL and HISTORICAL_SOURCE_ONLY. A dedicated CI validator checks source spans and Lean declaration references. The canonical register now joins 24 Chapter 1, 239 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6, 103 Chapter 7 and seven Chapter 12 PARTIAL records plus 24 Chapter 14 MODELLED records; 616 remain UNASSESSED.
- [x] Added a clause-by-clause Chapter 12 audit for all seven records in sections 211–212. The ledger maps customary-law recognition/application, local institutional roles, houses and councils to `TraditionalLeadership.lean`, with operative-rule summaries and explicit statutory/doctrinal/factual gaps. All seven remain PARTIAL and HISTORICAL_SOURCE_ONLY. A dedicated CI validator checks exact source spans and Lean declaration references. The canonical register now joins 24 Chapter 1, 239 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6, 103 Chapter 7, 124 Chapter 8, 84 Chapter 9, 63 Chapter 10, 72 Chapter 11 and seven Chapter 12 PARTIAL records plus 24 Chapter 14 MODELLED records; 121 remain UNASSESSED.
- [x] Audited all 24 numbered Chapter 14 clauses individually against the pinned source and `GeneralProvisions.lean`: All 24 numbered clauses are now classified MODELLED; none is left partial or unmodelled at the level of explicit rule/predicate mapping.
- [x] Integrated numbered-clause audit pipeline for Chapters 1–13 and 14: all thirteen validators, canonical register generation, source-span checks, generated report and CI workflow are integrated. The current inventory is 1,700 clause/text records: 1,555 PARTIAL, 24 MODELLED (historical-source-only), 121 UNASSESSED. Integrated CI verification passed in run 50356554735 after all fourteen chapter validators, the all-eighteen amendment audit guard and the Schedule 1A 52-map register guard were integrated.
- [x] Joined those 24 numbered outcomes into the canonical `CLAUSE_COVERAGE.tsv` source register by exact section/source-line span. The generator and validator enforce the join; 678 other clause/text records remain UNASSESSED. The coverage report now distinguishes the audited Chapter 14 subset from the outstanding remainder. Each row records the operative rule, exact source span, declaration mapping and remaining gap. A separate validator checks the ledger against the generated source index and Lean declarations. Section 231(1) was initially identified as unmodelled and now has a dedicated responsibility predicate and theorem. Further corrections gate section 233's preference rule on statutory interpretation, give section 239's contextual exception explicit effect across all definitions, preserve section 243's 'as soon as possible' and contextual commencement qualifications, and complete the full textual elements of sections 235 and 238. This is a bounded historical-source audit, not a current-law certification.
- [x] Completed targeted section-level source/model review entries for every Bill of Rights section 7–39 (33 entries). Each entry records exact source lines, mapped Lean declarations, scope and unresolved limitations. CI checks the section domain, source heading/boundary, declaration references, schema and historical-only legal-currency status. These entries do not certify exhaustive clause review or current law.
- [x] Corrected section 7(2)'s broad duty polarity: respect is negative; protect, promote and fulfil are positive. Added Lean theorem checks. The 108 right/duty matrix cells have constitutional source pointers, but applicability and discharge remain UNASSESSED.
- [x] Refined section 8 horizontal application, conditional common-law application/development, section 36 constraint and juristic-person compatibility predicates.
- [x] Corrected sections 9 and 12–19 to preserve open-ended discrimination grounds and independent protected interests/activities. Section 12's five freedom/security protections and three integrity guarantees are separate; section 17's four activities and section 19's three political-choice examples are alternatives. Section 19 explicitly models the adult citizen's right to vote in legislative elections, to vote in secret, to stand for public office and, if elected, to hold office.
- [x] Corrected section 20 citizenship non-deprivation scope; section 21's universal movement/exit rights versus citizen-only entry/residence/passport rights; and section 22's citizen-specific choice right and law-based regulation of practice.
- [x] Separated section 23(5) collective-bargaining regulation from section 23(6) union-security recognition. Section 24's environmental measure inventory remains distinct from factual compliance.
- [x] Refined section 25 property, public-interest and expropriation compensation rules. Section 25(3)'s five examples are not treated as universally relevant in every case: the model records which listed factors are relevant in the particular case and requires those to be considered, alongside all other relevant circumstances. A Lean existence theorem guards against reintroducing an all-five mandatory condition. Corrected the subsection 9 legislative-duty field name; the 19 June 1913 threshold and section 36 qualification remain explicit.
- [x] Corrected section 26 eviction/demolition safeguards so court-order and relevant-circumstances conditions are triggered by an eviction or demolition.
- [x] Corrected section 27 social-security assistance to express access to appropriate assistance when a person cannot support themselves and their dependants, rather than an unconditional direct-provision guarantee. Food, water and health-care rights remain access rights; emergency medical treatment is separately protected.
- [x] Corrected section 28's conditional labour, detention, legal-practitioner and armed-conflict protections.
- [x] Corrected section 29(2): language-of-choice and state decision duties are scoped to public educational institutions; actual provision is conditional on reasonable practicability. Section 29(3) independent-institution conditions remain separate; section 29(4) preserves subsidy possibility without creating an entitlement.
- [x] Corrected sections 30–31 so language use, cultural participation and each community activity are represented independently, subject to the Bill of Rights consistency qualification, rather than as cumulative conditions.
- [x] Corrected sections 32–35: access to state-held information does not depend on a rights-purpose test or enactment of section 32(2) legislation; third-party access retains the rights-purpose condition; administrative-action standards are action-specific; section 34's dispute trigger and appropriate independent forum are conditional; section 35's arrest, detention, legal-assistance, visitor and fair-trial guarantees are separately represented. Section 35's prompt notice of the general choice/consultation or representation right is distinct from notice of the conditional state-assignment right: assignment and prompt notice of that right are both required only when substantial injustice would otherwise result. Negative Lean existence theorems demonstrate that neither state assignment nor notice of the conditional entitlement is required when the substantial-injustice trigger is absent, for both detainees and accused persons.
- [x] Reviewed sections 36–39: limitation factors are considerations rather than independent merits hurdles; section 37's emergency duration, extension, derogation, non-derogable and detention safeguards are distinguished; section 38's five standing bases and remedial powers are modelled; section 39's mandatory international-law consideration is distinct from permissive foreign-law consideration.
- [x] Corrected the canonical source index for the duplicate source heading: section 26 now maps to Housing at lines 169–174; the later source heading “26. Limitation of rights” maps to constitutional section 36 at lines 292–301. Three previously omitted section 26 Housing clauses are restored, and seven limitation clauses are assigned to section 36.
- [x] Regenerated CLAUSE_COVERAGE.tsv: 243 section records and 1,700 clause/text records (1,579 numbered and 121 unnumbered). Five headings remain missing and one is misnumbered; all source defects are explicit. The canonical register now marks 24 Chapter 1, 239 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6, 103 Chapter 7 and seven Chapter 12 numbered clauses PARTIAL, 24 Chapter 14 numbered clauses MODELLED at historical-source level, and the 121 unnumbered text records UNASSESSED; inferred clause paths still require editorial validation.
- [x] Added regression checks for the section 26/36 source mapping, duplicate source spans, source bounds, the 33-entry review log, mapped Lean declarations, amendment consistency and proof placeholders. COVERAGE_REPORT.md is generated and reproducibly checked in CI.
- [x] Pinned Lean 4.37.1, removed unnecessary dependency resolution (no external Lake dependencies are declared), documented the proof trust boundary and reproducibility limits in BUILD_AND_TRUST.md, and added a verification summary to successful CI runs.
- [x] Completed provision-level source audits for all eighteen enacted amendment instruments. The Eighteenth Amendment Act 3 of 2023 audit records both section 6 substitutions, commencement clause, Gazette proclamation, erratum, absence of savings/transition text, affected Lean declarations and the twelve-language regression theorem. Its 26 March/26 June commencement discrepancy remains unresolved; the amended text is operative by 26 June 2026 at the latest. Chronological model reconciliation remains open.
- [x] Audited the Eighteenth Amendment Act 3 of 2023 against its Gazette text: section 6(1) adds South African Sign Language; section 6(5)(a) is replaced, removing the separate sign-language limb because SASL is now included among all official languages. The current amended text is operative by 26 June 2026 at the latest. The exact commencement date is disputed (26 March signature/DOJ index versus 26 June Gazette publication and 'immediate effect'); the model uses the current text without claiming a resolved historical date. The source corpus remains unchanged. Bills 19–25 remain proposals in the recorded official status snapshot; B13-2026 and B37-2026 are not applied as operative law.
- [x] Latest consolidated Lean CI passed on 84a0c4d0 (run 50313565935); the deployment workflow also succeeded (run 50313567155). The canonical source-index regression checks passed on 26828c98 (run 50313367900).

- [x] Rechecked section 9(5): the existing model records discrimination and the rebuttal of fairness as separate predicates; no redundant wrapper was retained.
- [x] Formalised section 8(3)(a) as a conditional court duty where legislation does not give effect to a right; separated application of common law from necessary development and proved the relevant implication.
- [x] Kept section 8(3)(b)'s section 36 constraint and corrected section 8(4) so a claimed juristic-person entitlement must satisfy both nature-of-right and nature-of-entity compatibility predicates.
- [x] Expanded section 39(1)–(3): mandatory values and international-law consideration, permissive foreign-law consideration, development of legislation/common law/customary law, and preservation of additional consistent rights.
- [x] Tightened section 37(1)–(2): emergency declarations must operate prospectively and remain within the initial 21-day period; extensions require public debate and a positive duration not exceeding three months.
- [x] Corrected the Eighteenth Amendment commencement record: the Act's substantive changes are audited, but the precise effective date remains disputed between 26 March (signature date and DOJ Acts index) and 26 June (Gazette publication with immediate effect). The amended text is treated as operative by 26 June 2026 at the latest. The separate Justice Chapter 1 webpage and 2026 commemorative PDF remain stale and are not used as current section 6 text. The amendment register now records Bills 19–25 as proposals only; the Twenty-Fifth Amendment Bill B37-2026 proposes repeal of section 235 but is not enacted as of the Justice amendments page's 3 December 2026 status. The Twenty-Fourth Amendment Bill B13-2026 proposes disqualification of former judges removed for gross misconduct and Chapter 9 appointees removed for misconduct in sections 47, 106 and 158; Parliament's tracker shows “Sent for Assent”, but the Justice index still lists it as a Bill. The current eligibility models deliberately do not apply the proposed paragraphs pending enactment and commencement.
- [x] Lean CI passed on `e6bb690` (build, source-baseline check, section-index check and placeholder guard).
- [x] Formalised section 78 Mediation Committee composition (nine Assembly members and nine provincial delegates) and its five-from-each-group agreement threshold.
- [x] Expanded section 79 to encode mandatory NCOP participation triggers, mandatory assent where reservations are accommodated, and the residual Constitutional Court route.
- [x] Corrected section 77 money-Bill classification to exclude the section 214 direct-charge exception.
- [x] Lean CI passed for the section 41 refinement (`40787a2`).
- [x] Lean CI passed for section 77–79 refinements at documentation head `03311eb` (run `50264620479`): all 37 Lean build jobs, source-baseline verification, sequential section-index verification and placeholder guard completed successfully.
- [x] Section 100 now ties each intervention ground to its corresponding factual predicate, limits assumed responsibility to the necessary extent, treats the directive as an available rather than universally mandatory step, requires written NCOP notice within 14 days when responsibility is assumed, and models the 180-day approval/disapproval termination rules and regular review.
- [x] Section 80 now distinguishes the Court's discretionary interim suspension and costs powers, with the statutory preconditions represented and proved as implications.
- [x] Section 101 now models conditional tabling and parliamentary approval requirements for subordinate instruments where national legislation specifies them.
- [x] Verified the consolidated section 80/100/101 changes: Lean CI run `50265318299` passed on commit `9ec9361` (all Lean build jobs and repository guards).
- [x] Added section 89(2): removal for serious constitutional/legal violation or serious misconduct triggers loss of office benefits and disqualification from public office; inability alone does not trigger those consequences.
- [x] Inspected failed Lean CI run `50265831365` (commit `8a4ba40`): `Executive.lean` section 89 theorem failed because Lean did not reduce a match on the structure projection in the attempted case split.
- [x] Corrected the theorem by rewriting the explicit ground equality into the validity hypothesis (`2bba10a`).
- [x] Added section 94 post-election executive continuity and section 95 oath-before-function prerequisites (`5d91300`, domain corrected in `b48c70c`).
- [x] Verified corrected section 89 and sections 94–95: Lean CI runs `50266150800`, `50266169725`, `50266184351` and `50266207863` all passed; deployment run `50266209153` passed.
- [x] Formalised section 84's eleven enumerated presidential function classes, including conditional authority for statutory referenda and non-executive appointments.
- [x] Corrected section 86 so the 30-day election deadline applies only to a vacancy election; included the Schedule 3 Part A procedure.
- [x] Expanded section 90 to represent the triggering circumstances, provisional Speaker role, presidential powers, oath-before-assumption and repeat-oath exception.
- [x] Verified section 84/86/90 changes in Lean CI run `50266676585` and progress-ledger run `50266711056`.
- [x] Formalised section 97 transfers by presidential proclamation, with the source function/administration entrusted to another Cabinet member and transfer to a Cabinet member.
- [x] Formalised section 98 temporary assignments, requiring the relevant member to be absent or unable to act.
- [x] Formalised section 99 assignments to a provincial Executive Council member or Municipal Council, requiring an Act-based function, agreement, consistency with the enabling Act and presidential proclamation.
- [x] Verified section 84, 86 and 90 changes: Lean CI run `50266676585` passed.
- [x] Verified section 97–99 changes: Lean CI run `50266759710` passed.
- [x] Formalised section 85 executive authority vested in the President and exercised with Cabinet; the national-legislation implementation exception is represented as an exception to the default implementation duty.
- [x] Expanded section 91 Cabinet constraints to include presidential dismissal authority, the Deputy President's assistance role and the distinction between Assembly and non-Assembly minister selection.
- [x] Expanded sections 92–93 to include assigned executive responsibilities, Deputy Minister dismissal and the two-person outside-Assembly cap.
- [x] Verified section 85 and sections 91–93 changes: Lean CI run `50266842923` passed.
- [x] Verified the section 85 exception correction in Lean CI run `50266860445` and progress documentation run `50266895868`.
- [x] Tightened section 90's succession model to enforce the constitutional precedence: the Deputy President first, then a presidentially designated Minister, then a Cabinet-designated Minister, and only then the Speaker pending Assembly designation.
- [x] Verified the section 90 succession-precedence refinement: Lean CI run `50266950268` passed; both subsequent progress/status documentation runs `50266977914` and `50266984029` passed.
- [x] Added section 106 eligibility/disqualification and loss-of-membership predicates, including the public-service compatibility and party-membership conditions.
- [x] Added sections 107–111 oath, election-cycle, dissolution, sitting and presiding-officer conditions.
- [x] Added sections 112–118 quorum/voting, NCOP delegate participation, legislative oversight/evidence, internal arrangements, privilege and public-access safeguards.
- [x] Added sections 119–124 money-Bill subject limits and introduction, Premier assent/reconsideration, Constitutional Court challenge thresholds/interim relief/costs, publication and custody.
- [x] Verified provincial legislature additions in Lean CI run `50267455947` and follow-on documentation runs.
- [x] Corrected section 128 so the 30-day Premier-election deadline applies only when filling a vacancy; added the Schedule 3 Part A election procedure.
- [x] Formalised sections 126–127: MEC-to-municipality assignment safeguards and the Premier's enumerated function classes.
- [x] Formalised sections 130–138: differentiated removal consequences, Acting Premier precedence/oath, Executive Council composition/dismissal/accountability/continuity/ethics, and function transfer/temporary assignment.
- [x] Added section 139's distinct local-government intervention routes, including directives, assumption of responsibility, dissolution, notice/approval periods, budget intervention, financial recovery plans and national substitution.
- [x] Added sections 140–141 executive-decision safeguards and no-confidence consequences.
- [x] Verified provincial legislative additions in Lean CI run `50267455947` (source commit `3519531`) and follow-on documentation runs.
- [x] Formalised sections 142–145: two-thirds adoption, content constraints for optional provincial structural/monarch provisions, Constitutional Court certification, Premier assent, Gazette publication, commencement and safekeeping.
- [x] Extended section 146 conflict precedence to distinguish delegated legislation requiring NCOP approval and judicial due regard to NCOP approval/rejection in necessity disputes; recorded the national-economic-policy ground in the ground enumeration.
- [x] Verified sections 106–124 and documentation: Lean CI runs `50267455947`, `50267484867` and `50267491529` passed.
- [x] Verified sections 126–141 and the provincial executive documentation: Lean CI runs `50267578779`, `50267604778` and `50267611886` passed.
- [x] Verified section 142–145 conditional provincial-constitution content constraints: Lean CI run `50267695207` passed; section 142–150 baseline changes also passed in run `50267674336`.
- [x] Refined section 146 so subsection (2) uniform national legislation grounds are distinguished from subsection (3)'s independent grounds for preventing unreasonable provincial action.
- [x] Replaced the generic section 146 ground premise with explicit predicates for each statutory ground, including national uniformity, security, economic unity, common-market mobility, cross-boundary activity, equal access, environmental protection and the two subsection (3) grounds.
- [x] Verified explicit section 146 ground refinements and the subsection (2)/(3) distinction in the subsequent green provincial module builds.
- [x] Refined section 106 conviction disqualification to require the constitutional elements: post-commencement conviction, sentence exceeding 12 months, no option of a fine, and domestic offence/equivalent foreign conduct; preserved the appeal and five-year rehabilitation conditions.
- [x] Separated eligibility for membership from permission to stand as a candidate under section 106(2).
- [x] Corrected section 118 so committee exclusion is constrained only when the public is in fact excluded.
- [x] Corrected section 121's assent route: the Premier may assent despite reservations or refer the Bill back; where reservations are fully accommodated after reconsideration, assent is mandatory.
- [x] Corrected section 128 so the first-sitting election route and vacancy-election route are distinct, with the 30-day deadline applying only to a vacancy.
- [x] Tightened section 139's national-substitution duty so it is triggered by provincial inability, failure or inadequate exercise of the section 139(4) or (5) powers.
- [x] Diagnosed the `c6544ff` CI failure: section 118's validity predicate referenced a public-exclusion field not yet present in the structure.
- [x] Added the missing conditional public-exclusion field in `d7984ae`; Lean CI run `50267917106` passed, confirming the correction.
- [x] Verified final sections 147–150 consolidation and documentation in Lean CI runs `50267993756` and `50268028094`.
- [x] Added section 147's separate precedence rules for conflicts with provincial constitutions, including section 44(2) intervention and Schedule 4/5 distinctions.
- [x] Reworked sections 148–150 as conditional rules: national priority only where a court cannot resolve the conflict, non-prevailing legislation is not invalidated and is inoperative only while conflict remains, and courts prefer reasonable conflict-avoiding interpretations.
- [x] Consolidated the section 148–150 definition to avoid duplicate declarations.
- [x] Diagnosed the `f406057` Lean failure: the section 148–150 conflict-resolution structure had been inserted twice.
- [x] Consolidated the duplicate into one conditional definition in `bed3408`.
- [x] Verified the consolidated section 147–150 model and documentation: Lean CI run `50268028094` and documentation run `50268056918` passed.


- [x] Created and pinned the Lean 4 / Lake project and CI build.
- [x] Imported the Preamble and all fourteen constitutional chapter modules into the root project.
- [x] Modelled the principal Bill of Rights structure, selected rights and qualifications, limitation framework, emergency powers, non-derogable rights, standing, remedies and interpretation.
- [x] Added formal models for the principal institutions, legislative competences, procedures and thresholds across Chapters 3–14.
- [x] Enumerated Schedules 1–5 to varying levels of detail, including functional-area lists and structural count theorems.
- [x] Added Schedule 6's complete 28-item subject index and its four annexure identifiers.
- [x] Extended Schedule 6 operative modelling: the initial NCOP table is transcribed and proved exhaustive over all nine provinces, duplicate-free, and six-permanent/four-special per province (54 permanent, 36 special, 90 total). Annexure A includes national/regional quotas, base-seat/surplus allocation and forfeiture recalculation, with the amended national quota retaining the post-division `+1` in old Schedule 2 item 7(3)(c); the regional formula is grounded in the official 1993 Constitution, Schedule 2, item 5(a)–(g), DOJ PDF pp. 124–125. Annexures B/C now use the prescribed two-decimal portfolio quota (scaled integer hundredths), party quotient and surplus; a regression theorem distinguishes 14.28 from integer truncation to 14, and the surplus bound is proved. Item 14 now distinguishes disapproval of the proclamation from disapproval of an individual provision by both Houses and preserves acts already done and accrued rights/obligations; item 15 has proofs for competence before and after its two-year expiry. The 2001 court-transition succession, rules continuity and reference conversion are modelled. This remains partial: exact clause/temporal review of every item and complete Annexures A–D semantics remain outstanding. Latest code CI `50323338969` passed all default Lean targets and repository integrity guards after the highest-surplus award rule; associated server deployment `50323340822` succeeded. The preceding item 14/15 proof run `50322861292` also passed.
- [x] Distinguished repealed historical Schedules 6A and 6B from active schedules.
- [x] Enumerated all eleven Acts in the supplied Schedule 7 repeal table, retaining Act number, year and title.
- [x] Added count theorems for the Schedule 6 items, annexures and Schedule 7 entries.
- [x] Improved Annexures B/C portfolio-allocation model: the party surplus is defined as the remainder after quotient allocation, and a Lean theorem now proves that every valid party surplus is strictly less than the quota.
- [x] Improved the public constitutional-network graph's initial framing so the full network is visible on load; GitHub Pages build/deploy `50319750578` and server deployment `50319751857` succeeded.
- [x] Pinned the Git blob IDs of all 33 English Markdown source files in `SOURCE_MANIFEST.tsv`.
- [x] Added a 243-section source-to-module index in `PROVISION_COVERAGE.md`, with known source numbering defects called out.
- [x] Added a machine-readable 243-row index and CI validator (`PROVISION_COVERAGE.tsv`, `scripts/check-provision-index.sh`).
- [x] Added an interpretation/evidence assessment schema in `SouthAfricaConstitution/Interpretation.lean`.
- [x] Added a register of open-textured constitutional standards and formalisation rules in `INTERPRETATION_REGISTER.md`.
- [x] Added an 18-instrument constitutional amendment inventory in `AMENDMENT_REGISTER.md`.
- [x] Added `scripts/check-source-baseline.sh` and made CI verify every pinned source file has remained unchanged.
- [x] Preserved the historical source corpus rather than silently editing it to resemble amended law.
- [x] Recorded the known section 6 amendment and section 36 numbering defect in `SOURCE_BASELINE.md`.

## 2. Work still required inside the repository

### 2.1 Clause-level constitutional semantics

**Current implementation notes:** Chapter 3 models section 41(3)'s court-access gate and section 41(4)'s discretionary remittal permission. Chapter 4 has targeted refinements to sections 77–79 and section 80. Chapter 6 now has additional clause-level models for sections 106–150 covering membership, election cycle, dissolution, sittings, voting, privilege, public participation, money Bills, assent, constitutional challenges and Act custody. Chapter 5 now models section 85's allocation of executive authority, section 91's Cabinet appointment/dismissal constraints and section 92–93 accountability/Deputy Minister conditions, alongside section 84's enumerated presidential functions, section 86's vacancy-only 30-day deadline, section 90's acting-presidential succession/oath rules, section 89(2)'s removal consequences, sections 94–95 continuity/oath rules, sections 97–99 transfer, temporary assignment and inter-sphere assignment conditions, section 100 intervention grounds to their respective predicates and captures its NCOP notice/approval safeguards; section 101 includes conditional tabling and approval rules. These targeted refinements do not constitute exhaustive clause audits of those chapters. Chapter 2 review additionally corrected section 32(1)/(2) separation (the access right is not conditional on implementing legislation), removed an unsupported unconditional section 25(6) enactment requirement, and represented section 9(3)'s listed discrimination grounds as non-exhaustive. The subsequent targeted review refined sections 15(2)–(3), 16(2), 21, 22, 25–27, 30–33 and 35: holder-specific rights, conditional procedural safeguards, separate legislative duties, land-reform thresholds, expropriation compensation factors, open-ended rights and legal-assistance/visitor guarantees. See [CLAUSE_REVIEW_LOG.tsv](CLAUSE_REVIEW_LOG.tsv) for source-line traceability and limitations.

- [x] Create a section-level source-to-module index for sections 1–243.
- [x] Define the 108-cell section 7(2) assessment work queue (27 rights × four statutory duty verbs), while expressly avoiding a presumption that every duty is independently applicable to every right in every context. Every cell has source pointers to section 7(2) and the corresponding right section; all applicability and discharge outcomes remain UNASSESSED. See SECTION7_METHOD.md for the right-specific doctrinal method and initial Constitutional Court authorities.
- [x] Add `scripts/check-section7-matrix.py` to CI; it checks unique complete coverage, valid domains and source pointers, and requires factual evidence, reasoning and reviewer metadata before any row can be marked reviewed.
- [x] Add `CLAUSE_REVIEW_LOG.tsv` for targeted semantic review of all 33 Bill of Rights sections (7–39). The log records pinned-source line ranges, Lean declarations and unresolved limitations; every entry remains `HISTORICAL_SOURCE_ONLY`, not an authoritative current-law audit.
- [x] Generate `CLAUSE_COVERAGE.tsv`: 243 section records and 1,700 source-line clause/text records (1,579 numbered list items and 120 unnumbered text records), with source file, line range and navigational Lean-module mapping. Six heading anomalies (three misnumbered headings and three omitted-number/punctuation headings: 36, 52, 95, 146, 192 and 226) are explicitly recorded; section 36 is mapped to its actual source lines while preserving the source's erroneous `26` label.
- [x] Final verification: Lean CI run `50313424688` passed all 37 build targets and the deterministic 1,693-record register, 33-section review-log/source/declaration checks, section 7 matrix, case-law schema, amendment consistency, and proof-placeholder guards. Documentation deployment `50313426252` succeeded.
- [x] Add `scripts/generate-clause-coverage.py` and run it in `--check` mode in CI; the 1,693-record register is now reproducible from the pinned source corpus.
- [x] Added a generated coverage report and CI reproducibility check: 243 section headings, 1,700 clause/text records and 33 targeted section-level model-review entries; 24 Chapter 1, 239 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6 and seven Chapter 12 numbered clauses are PARTIAL, 24 Chapter 14 numbered clauses are MODELLED at historical-source level, and 121 unnumbered text records remain UNASSESSED.
- [x] Add `COVERAGE_REPORT.md`, generated by `scripts/generate-coverage-report.py` and checked reproducibly in CI. It reports 243 sections, 1,700 clause/text records, 46 targeted section-level review entries, 1,555 numbered clauses classified PARTIAL, 24 Chapter 14 numbered clauses MODELLED at historical-source level, and 121 unnumbered text records remaining UNASSESSED. `scripts/check-clause-coverage.py` checks all 243 section references against `PROVISION_COVERAGE.tsv`, verifies source line bounds and mappings, and permits semantic status only where the source-ranged Chapter 1, Chapter 2, Chapter 3, Chapter 4, Chapter 5, Chapter 12 or Chapter 14 audits authorise it; no row can claim current-law verification.
- [x] Initial line-bound validation passed in Lean CI run `50273882424` on the 1,613-clause precursor register; the 1,690-clause intermediate was verified by run `50274777247`; the corrected 1,693-clause canonical register restores the three omitted section 26 Housing clauses and assigns the seven limitation clauses to canonical section 36.
- [x] Verified the section 74 vote-input constraints and the complete repository guards in Lean CI run `50274076908` (all 37 Lean build jobs passed).
- [x] Verified deterministic regeneration and integrity validation of the 1,690-clause intermediate register in Lean CI run `50274777247`; this historical run predates the canonical section 26/36 mapping correction. The corrected 1,693-clause register now has explicit CI regression guards for both mappings.
- [x] Targeted Bill of Rights refinements through commit `5ed0736` passed Lean CI run `50277622355`; this includes sections 15, 16, 21, 22, 25–27, 30–33 and 35 and the section 25 compensation-factor proof.
- [ ] Validate inferred clause paths and each paragraph boundary against the source; the current paths are generated from Markdown list indentation and are a navigation aid, not a legally reviewed clause identifier.
- [ ] Complete the semantic clause-by-clause audit across the remaining chapters and schedules: every subsection and paragraph still needs a reviewed amendment state, model location, operative-rule assessment and coverage classification. A module mapping is not evidence that the clause is modelled. Chapter 1's 24, Chapter 2's 239, Chapter 3's 22, Chapter 4's 320, Chapter 5's 97, Chapter 6's 288, Chapter 7's 103, Chapter 8's 124, Chapter 9's 84, Chapter 10's 63, Chapter 11's 72 and Chapter 12's seven records are separately classified PARTIAL; Chapter 14's 24 numbered records are separately classified MODELLED. The other 121 unnumbered text records remain UNASSESSED, and all fourteen numbered-clause audits remain historical-source-only.
- [ ] Replace remaining chapter-level structural placeholders with operative rules, including all qualifications, exceptions, cross-references, deadlines, voting thresholds and review procedures.
- [ ] Complete the Bill of Rights clause audit, especially the detailed scope of each guarantee and every qualification or internal cross-reference.
- [ ] Formalise the full content and implementation of section 7(2)'s duties to respect, protect, promote and fulfil rights, including the fact that the duties differ by right and context.
- [x] Formalise section 8(3) common-law development and section 8(4) juristic-person rights with explicit contextual compatibility inputs.
- [x] Correct section 32 so state-held information is within section 32(1) without a separate rights-purpose test, third-party information requires a rights-protection purpose, and the section 32(2) legislative implementation duty is modelled separately. Proved that the individual right remains within scope even when implementing legislation is absent.
- [x] Keep section 9(3)'s listed grounds non-exhaustive by allowing additional grounds, rather than treating the sixteen examples as a closed set.
- [x] Verified all three Chapter 2 semantic corrections and the source/register guards in Lean CI run `50275742937`: all 37 build targets succeeded; the 33-file source baseline, 243-section index and then-current 1,690-clause register checks passed; that intermediate count has since been corrected to 1,693.
- [x] Remove an unsupported unconditional section 25(6) legislation-enactment requirement; the tenure/redress consequence remains conditional on the qualifying insecure-tenure circumstance.
- [x] Model section 74's 75%/two-thirds Assembly thresholds, NCOP approval trigger, affected-province consent, advance publication, provincial views, public debate/comments and 30-day voting delay. Added input validity constraints requiring a positive Assembly membership and preventing affirmative votes from exceeding total membership. The wider amendment/provenance audit remains open.
- [ ] Complete the Schedule 6 operative-clause and temporal audit. Items 1–28 have models at varying levels; item 14's paired-House disapproval and savings effects, item 15's two-year expiry, initial NCOP delegation, selected item 7/9 rules and some 2001 court transitions have explicit structure/proof coverage. Remaining item subclauses, exact temporal conditions and savings effects still require source-by-source review.
- [ ] Complete clause-level semantics and legal-effect cross-links for Schedule 6 Annexures A–D. Annexure A's principal list/quota/recalculation rules, Annexures B–C's portfolio quota arithmetic and Annexure D's seven amended prior-Constitution sections are represented, but appointment/consensus edge cases, complete legacy amendment effects and historical temporal conditions remain incomplete.
- [ ] Complete Schedule 1A's underlying geospatial boundary representation from authoritative map data; the current model identifies map references only.
- [x] Inventory all eighteen enacted amendment Acts identified by the Department of Justice.
- [x] Complete the provision-level source audit of all eighteen enacted amendment instruments, recording insertions, deletions, substitutions and known commencement/savings/transitional effects in `AMENDMENT_REGISTER.md`.
- [ ] Replay those instruments chronologically against every affected Lean declaration and the current consolidated constitutional text; resolve the Eighteenth Amendment commencement discrepancy and obtain independent legal review.
- [ ] Add subsection-level source-to-provision traceability for all schedules and annexures.

### 2.2 Legal interpretation and proof quality

- [x] Add a traceable interpretation/evidence data model for open-textured standards, authorities, evidence, assumptions and review state.
- [ ] Populate it with case-specific assessments and binding precedent for each relevant provision; independent legal review remains external.
- [ ] Separate constitutional text, binding judicial interpretation, legislation, factual predicates and modelling assumptions.
- [ ] Add negative consistency tests demonstrating that a conclusion cannot be derived when a required premise is absent.
- [x] Audit current Lean source: no axiom, unsafe declaration, sorry or admit was found; external imports are limited to Lean's standard library.
- [x] Enforce the axiom/unsafe/placeholder prohibition in CI.
- [ ] Document the full theorem dependency graph. The trusted computing base, pinned Lean toolchain and reproducibility limits are documented in `BUILD_AND_TRUST.md`.
- [ ] Strengthen proofs beyond definitional restatements and list-count theorems. Prioritise supremacy, institutional competence, limitation, emergency powers, amendment procedures and intergovernmental allocation.
- [ ] Validate the section 37 non-derogable-right extents and emergency safeguards against binding Constitutional Court authority.
- [ ] Record relevant binding judgments with neutral citations, pinpoint paragraphs and the proposition formalised.
- [ ] Obtain independent South African constitutional-law review before treating the model as authoritative legal analysis.

### 2.3 Engineering and reproducibility

- [x] Pin the English Markdown source snapshot by Git object IDs.
- [x] Fail CI if any pinned source Markdown file changes without an intentional baseline update.
- [x] Fail CI if the section index is not a sequential 1–243 inventory.
- [x] Fail CI on unreviewed axiom, unsafe declaration or proof placeholder.
- [x] Add automated sequential section-index coverage validation for sections 1–243.
- [x] Add `scripts/check-clause-review-log.py` to CI; it enforces exactly one correctly shaped, source-ranged, explicitly historical-source-only review record for each Bill of Rights section 7–39. It caught and corrected three malformed rows whose missing currency field had shifted the remaining columns.
- [ ] Add subsection/paragraph reference resolution and ensure every modelled declaration maps to a source clause.
- [x] Extend the generated coverage report and canonical clause register to classify the completed Chapter 14 audit as 24 MODELLED/HISTORICAL_SOURCE_ONLY records, with 24 Chapter 1, 239 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6 and seven Chapter 12 records PARTIAL and the 121 unnumbered text records UNASSESSED. The generator and validators enforce exact source-span joins; this is not current-law certification.
- [x] Add CI checks for unreviewed axioms/unsafe placeholders, sequential unique section identifiers, duplicate clause source spans, review-log coverage/source boundaries, case-law register schema and internal amendment-baseline consistency. These checks validate repository coherence; they do not independently establish that external legal sources remain current.
- [x] Pin Lean 4.37.1, declare no external Lake dependencies, document the kernel/toolchain trust boundary in `BUILD_AND_TRUST.md`, and publish the toolchain/build/guard summary in each successful Lean CI run. The hosted runner remains non-hermetic (`ubuntu-latest`); bit-for-bit reproducibility remains open. The workflow now runs `lake build` directly without `lake update`, avoiding implicit dependency-manifest refresh.
- [ ] Add a controlled process for updating the source baseline when the English corpus is intentionally revised.

## 3. External dependencies and limits

These items cannot honestly be closed by writing more Lean code alone:

1. **Authoritative legal baseline.** The supplied `en/` corpus is a historical transcription, not a verified consolidated current Constitution. The source manifest pins that corpus, not the current law. A complete current-law audit requires authoritative consolidated text and every relevant amendment and commencement instrument.
2. **Geospatial boundaries.** Schedule 1A references demarcation maps. The Markdown corpus does not contain the underlying complete map geometry. Those official map datasets must be obtained and checked before a geospatial formalisation can be claimed.
3. **Judicial interpretation.** Open-textured constitutional standards cannot be converted into objective machine predicates without stated interpretive premises and authoritative case law. The model must expose those premises rather than inventing them.
4. **Independent legal review.** No automated build can certify that the interpretation is accepted South African law. A qualified independent review remains necessary.

An external dependency is not silently treated as complete. If the required authoritative source or review is unavailable, the corresponding item remains explicitly blocked.

## 4. Source baseline

The exact English Markdown source snapshot is pinned in [`SOURCE_MANIFEST.tsv`](SOURCE_MANIFEST.tsv). Its baseline Git commit is:

```
e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49
```

CI checks the Git blob ID of every listed source file. A changed source file fails the check until the baseline is deliberately reviewed and updated.

See [`SOURCE_BASELINE.md`](SOURCE_BASELINE.md) and [`AMENDMENT_REGISTER.md`](AMENDMENT_REGISTER.md) for the section 6 amended-text conflict and verified commencement, section 36 source-numbering defect, and the status and scope of pending constitutional amendment Bills.

## 5. Verification

- Lean project build: enforced by `.github/workflows/lean.yml`.
- Placeholder guard: CI rejects `sorry` and `admit`.
- Source integrity: CI runs `scripts/check-source-baseline.sh`.
- A successful build establishes that the Lean sources compile; it does not establish that the formal model is a complete or legally authoritative representation.

## 6. Definition of completion

The formalisation is complete only when:

1. every operative constitutional clause and schedule provision is accounted for;
2. each clause is classified as current, amended, repealed, spent, transitional or not yet commenced;
3. the operative legal effect, qualifications, exceptions, temporal scope and cross-references are represented;
4. each formal rule is traceable to authoritative text and, where relevant, binding interpretation;
5. proofs establish the stated consequences from explicit premises without smuggling legal conclusions into assumptions;
6. automated source, reference, axiom and build checks pass; and
7. the legal interpretation has been independently reviewed.

Until then, the project must be described as a substantial, compiling formal model with identified gaps—not as a completed formalisation of the Constitution.

## Exhaustive PARTIAL-clause remediation inventory (18 December 2026)

- Added `CLAUSE_REMEDIATION_QUEUE.tsv` with one row for each of the **1,555 PARTIAL numbered clauses** in Chapters 1–13. Every row carries the source span, existing Lean declaration trace, operative-rule assessment, recorded gap, legal-currency flag, a clause-specific remediation direction and a completion gate. The queue is deliberately marked OPEN throughout: creating an inventory is not legal analysis and does not convert historical source coverage into current-law verification.
- Added `scripts/check-clause-remediation-queue.py` and wired it into Lean CI. It checks exact parity with all 13 chapter audits, unique clause keys, chapter/declaration/gap/currency trace integrity, required remediation fields and permitted status values. This prevents a partial clause silently disappearing from the work inventory or being marked current-law verified without completion.
- **Important limitation:** this commit does not claim the 1,555 clauses are legally resolved. The queue makes the outstanding work enumerable and CI-enforced. Current-law amendment/commencement review, binding authority analysis, clause-specific Lean proofs, factual application inputs and independent legal review remain open for each applicable row. The pinned source snapshot is not itself a current consolidated constitutional text.

## Section 7(2) authority integration — 19 December 2026

- Added `Dawood and Others v Minister of Home Affairs and Others; Shalabi and Others v Minister of Home Affairs and Others; Thomas and Another v Minister of Home Affairs and Others` [2000] ZACC 8, paras 35–37, as an initial Constitutional Court authority pointer for section 10 dignity / the respect duty. The pinpoint supports dignity's status as an enforceable right as well as a foundational value, and records the case-specific focus on state interference with intimate relationships.
- Added the authority to the case-law register and the section 10 / respect matrix cell only. The matrix validator now enforces retention of the citation and pinpoint.
- Corrected the Carmichele case-law validator: the previous literal `s 11` check did not match the register's valid plural citation `ss 7(2), 10, 11, 12`. The provision check now accepts the register's recorded form; the authority-count guard now expects sixteen records.
- Carmichele [2001] ZACC 22 paras 44–45 remains an initial reference for section 11 / protect. Dawood is likewise `INITIAL_REFERENCE_ONLY`; neither pointer is represented as a completed Lean encoding, exhaustive doctrinal test or factual assessment.
- The section 7(2) matrix remains 108/108 contextual cells unassessed. The two new authority pointers do not alter applicability or discharge statuses.
- Verification pending for this commit series: rerun the Lean workflow and all repository guards. The preceding run built all 37 Lean targets but failed at the Carmichele validator assertion; deployment workflow reported success while its deploy job was skipped.

- Follow-up validator hardening: the Carmichele provision check now recognises the section number in the register's multi-provision field, and the Dawood register guard checks the exact `humanDignity / respect` model link. The matrix guard uses the concise `Dawood [2000] ZACC 8 paras 35–37` citation recorded in the cell.
- No workflow run or combined status was returned for the final commit series during this review; successful verification is therefore not claimed. A fresh Lean CI run is still required to close the technical verification gate.

## Section 12 freedom and security authority integration — 19 December 2026

- Added `S v Baloyi and Others` [1999] ZACC 19, para 11 (with paras 12–13 as context), as an initial Constitutional Court authority pointer for section 12(1)(c) and the section 7(2) duty to protect. The Court states that section 12(1)(c), read with section 7(2), directly obliges the State to protect everyone against private or domestic violence.
- Added the authority to the case-law register and the section 12 / freedomAndSecurityOfPerson / protect matrix cell only. The matrix validator now enforces the exact citation and pinpoint; the case-law validator enforces the authority's provision, pinpoint, model link and INITIAL_REFERENCE_ONLY status.
- The judgment also recognises overlapping protections (including bodily and psychological integrity and dignity) and the need to reconcile protective measures with fair-trial rights. Those propositions are recorded as context, not collapsed into one undifferentiated legal test.
- Scope limitation: `Baloyi` adjudicated a reverse-onus issue under the Prevention of Family Violence Act 133 of 1993. It is not treated as an interpretation of the later Domestic Violence Act 116 of 1998 or Domestic Violence Act 14 of 2021, nor as prescribing a universal protective measure.
- The authority remains `INITIAL_REFERENCE_ONLY`; no Lean theorem, complete doctrinal test, later-treatment audit or factual application is claimed. Section 7(2) matrix applicability and discharge statuses remain unassessed.
- Verification of the updated validators and Lean build remains pending; no CI pass is claimed until a workflow reports success.

- Final register reconciliation for this increment: 17 Constitutional Court records (13 targeted proposition models, 1 interpretive-lineage model and 3 initial references). The method inventory and validator expectations now agree.
- The final head is `affca49194d754e6aed3dd9d5de871d01a0a3dce`. GitHub returned no push workflow run and no combined status for this head during this review. The new Python guards and Lean build therefore remain CI-unverified; do not treat the source-level checks above as an executed test pass.


## Section 12(2) bodily and psychological integrity authority — 19 December 2026

- Added *AB and Another v Minister of Social Development* [2016] ZACC 43 to the Constitutional Court case-law register as an INITIAL_REFERENCE_ONLY authority for the content of section 12(2).
- Preserved the judgment's divided structure: Khampepe J's minority reasons are paragraphs 1–236, with the broad section 12(2) analysis at paragraphs 65–72; Nkabinde J's majority reasons are paragraphs 237–330, with the distinct analysis of the surrogacy challenge at paragraphs 307–318.
- Recorded the minority's account of section 12(2) as a freestanding right to bodily and psychological integrity, including the proposition that non-consensual interference with decisional autonomy may injure psychological integrity. Recorded separately the majority's rejection of the specific section 12(2)(a) challenge to the genetic-link requirement in the statutory surrogacy scheme.
- Explicitly avoided elevating Khampepe J's broader minority reasoning into binding ratio. Equally, the majority's fact-specific conclusion is not characterised as a general denial of psychological-integrity protection.
- Deliberately did not assign the case to a section 7(2) duty cell: the recorded propositions clarify the content and limits of section 12(2), but the cited analysis does not itself determine a section 7(2) duty of respect, protection, promotion or fulfilment.
- Extended the case-law validator to enforce the two-opinion pinpoint distinction, the non-binding status of the broader minority analysis, the absence of a section 7(2) duty-cell mapping, and the reconciled inventory totals.
- Register total: 18 Constitutional Court authorities (13 targeted proposition models, 1 interpretive-lineage model and 4 initial references). No Lean encoding, complete section 12(2) doctrinal test, later-treatment audit or factual assessment is claimed for this authority.
- CI and local execution of the updated guards remain unverified at this point; no test pass is claimed.


## Section 12(2)(b)–(c) authority and subsequent-treatment review — 19 December 2026

- Added *H v Fetal Assessment Centre* [2014] ZACC 34 as an `INITIAL_REFERENCE_ONLY` Constitutional Court authority pointer for the contextual relationship between reproductive decision-making and security in/control over the body under section 12(2)(a)–(b). The unanimous judgment's paragraph 59 recognises both interests in discussing free and informed choice in prenatal diagnosis; paragraphs 80–81 make clear that the Court was deciding the procedural/common-law-development question, not finally determining the child's claim or an independent section 12(2) infringement.
- This does not convert *H* into a standalone section 12(2)(b) test. Nor does it establish that every medical-negligence or reproductive-choice dispute is a bodily-integrity violation. The distinction between the rights' textual content and a proved limitation remains essential.
- Section 12(2)(c): *AB* [2016] ZACC 43, Khampepe J (minority) para 66 expressly identifies the subsection's protection against medical or scientific experiments without informed consent; Nkabinde J's majority reproduces the text at para 307. Neither opinion adjudicates an actual section 12(2)(c) experiment/informed-consent claim or formulates its elements. No Constitutional Court merits decision directly applying subsection (c) was identified in this targeted search. This is recorded as an authority gap, not as proof that no such decision exists.
- Section 12(2)(b): *AB* minority paras 70–71 distinguishes bodily security/control from reproductive decision-making and notes that the rights may reinforce one another while remaining independently enforceable. Nkabinde J's majority paras 308–313 discusses bodily integrity in the surrogacy context but decides the section 12(2)(a) challenge; it should not be presented as a dispositive interpretation of subsection (b). *H* para 59 is contextual recognition, not a direct infringement holding.
- Subsequent-treatment check: targeted searches for later Constitutional Court citations to *AB* and for merits decisions applying section 12(2)(c) did not identify a later Constitutional Court judgment expressly adopting, rejecting or materially developing Khampepe J's section 12(2)(a) analysis, nor a direct subsection (c) application. Search results did surface later judgments that reproduce section 12's text, including *Saidi and Others v Minister of Home Affairs* [2018] ZACC 9 para 30 and *Moyo and Another v Minister of Police* [2019] ZACC 40 para 30; reproduction of the text alone is not substantive subsequent treatment. This is a targeted search outcome, not an exhaustive LawCite/SAFLII note-up audit.
- The case-law register now contains 19 Constitutional Court records: 13 targeted proposition models, 1 interpretive-lineage model and 5 initial references. The validator enforces the *H* provision/pinpoint and limitations, and the inventory totals.
- No section 7(2) duty cell was added or marked assessed. No Lean theorem, complete section 12(2)(b) or (c) test, or factual assessment is claimed. The next doctrinal work is to identify and verify primary authorities on medical consent, experimentation and bodily intervention, then determine whether any subsection-specific proposition is sufficiently settled for formalisation.
- CI status remains to be checked for the final commit; no pass is claimed in advance.


## Section 12(2)(b)–(c) medical consent and human-research source review — 19 December 2026

- Created a separate `lean/HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` for eight mixed primary sources. It is intentionally separate from `CASE_LAW_REGISTER.tsv`, which remains a Constitutional Court-only inventory.
- National Health Act 61 of 2003 ss 6–8: documented ordinary-treatment information, informed-consent, statutory exceptions and participation rights. Section 7(3)'s statutory definition is limited to its own scheme and is not assumed to exhaust the constitutional meaning of informed consent.
- National Health Act s 11: documented the additional disclosure and multi-party prior written authorisation required before a health establishment provides a health service for experimental or research purposes.
- National Health Act ss 71–73: documented written participant consent for research/experimentation on living persons, additional safeguards for minors, NHREC functions and the requirement for registered health research ethics committee access and review. Sections 11 and 71 commenced on 1 March 2012.
- Added GN R.719, Government Gazette 38000 (2014), including registered-ethics-committee review and compliance requirements, and the 2024 South African Ethics in Health Research Guidelines as distinct regulatory and normative-guideline sources.
- Added *Castell v De Greef* 1994 (4) SA 408 (C) as a pre-constitutional full-bench treatment-disclosure authority: materiality is patient-oriented, including both the reasonable-patient and particular-patient limbs. It is not an experimentation case or a Constitutional Court construction of s 12(2)(c).
- Added *Broude v McIntosh* [1998] ZASCA 28 as an appellate qualification. The SCA questioned the conceptual soundness of the assault pleading but expressly declined to decide it, and expressly did not decide whether *Castell* was correct. It must not be represented as approval or overruling.
- Added *Oliver N.O. v MEC for Health* [2022] ZAWCHC 208 para 30 as a negative boundary example only: the court noted no pleaded allegation of bodily-integrity threat or non-consensual experimentation. It did not decide a s 12(2)(c) merits claim.
- No Constitutional Court merits decision defining s 12(2)(c), and no higher-court decision applying it to an actual non-consensual experiment, was identified in this bounded search. This is not an exhaustive citator result and must not be restated as proof that no such authority exists.
- No Lean theorem was added, no s 12(2)(c) test was claimed, and no section 7(2) duty cell was assigned or assessed. All 108 section 7(2) matrix cells remain unassessed.
- Temporal caution recorded: the official government page lists the National Health Insurance Act 20 of 2023 as an amendment to the NHA but states that it is "to be proclaimed". This review did not identify its commencement; a complete current consolidated NHA amendment audit remains open.
- Added `lean/scripts/check-health-consent-register.py` to enforce the eight-source inventory and key distinctions. CI and execution of the new guard remain unverified until an Actions run or local test result is available.
- Superseded workstream note: the NHA/case-law follow-up proposed in this historical entry is not the next project task. It remains supplementary reference research only and must not displace the Constitution's source-to-model formalisation queue.

- Verification close-out: the first Lean CI attempts exposed two existing/new guard mismatches, not Lean compilation defects. The Constitutional Court guard required explicit separate s 12(2)(a) and s 12(2)(b) tokens rather than a compressed range; the H register entry was made explicit. The new health-consent guard was aligned with the actual register wording for the s 7(1)–(3) range, the *Broude* non-decision, and the *Castell* scope field. These corrections are committed.
- Final verification on `dd1db9d8ee9541cf553230d75da98f31c3314e0b`: Lean CI run 1921 completed successfully. All 37 Lean build jobs compiled; the full repository guard sequence passed, including the new eight-source health-consent register guard, the 19-record Constitutional Court register, ontology validation (70 artifact mappings), chapter and schedule audits, coverage generation checks and theorem-dependency checks. The workflow summary confirms 108 section 7(2) cells remain unassessed.
- Deployment workflow run 2122 also completed successfully for the same commit. This establishes deployment workflow success, not an independent live-site content audit.


## Scope correction and return to the golden path — 19 December 2026

The recent medical-consent/National Health Act research is supplementary reference material only. It does not advance the primary constitutional formalisation milestone and must not become the project's organising workstream. No new constitutional test, section 7(2) duty, s 12(2)(c) interpretation or compliance conclusion is to be inferred from that research. Retain the material as a clearly separated external-authority record; do not expand it absent a concrete need arising from a constitutional text-to-model gap.

The next work is to resume the ordered M1/M3 source-to-model queue: take the next open constitutional clause from the canonical chapter audit and remediation queue, compare its exact source span with the existing Lean representation, formalise only its express text and necessary structural dependencies, synchronise the chapter audit/remediation queue/review record, and run the relevant validators and Lean CI. Current-law reconciliation is a separate M2 task and must be based on enacted amendment and commencement instruments, not speculative interpretation.


## Golden-path formalisation increment — Chapter 3 (19 December 2026)

- Returned implementation to the constitutional text-to-model queue; the immediate target was the exact wording of sections 41(1)(g) and 41(1)(h)(iii) in the pinned `en/03.md` corpus.
- Section 41(1)(g) expressly names geographical, functional and institutional integrity. `Government.lean` now represents those three dimensions independently, provides a three-item textual inventory and direct projection theorems for each component of the non-encroachment conjunction.
- Section 41(1)(h)(iii) expressly contains both informing and consulting. The model now records these as two distinct actions and separate conduct fields, while correctly retaining six parent-level cooperation mechanisms because the Constitution presents them as six subparagraphs.
- Updated the Chapter 3 audit, remediation queue and ontology mapping to match the new declarations. No new doctrine, case-law proposition, factual compliance assessment or inferred duty was introduced.
- Verification completed on commit `5672bb9905bb71d9132e29fb708a62928757a0aa`: Lean CI run [1936](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50526490683) passed, including the Lean build and the full repository guard sequence. Deployment workflow run [2138](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50526491414) also succeeded. The two audit rows remain PARTIAL/HISTORICAL_SOURCE_ONLY because broader clause review and current-law reconciliation are not complete; the specific textual refinements are verified.


## Golden-path formalisation increment — section 42(2) (19 December 2026)

- Continued from the Chapter 4 source audit, using the pinned `en/04.md` section 42(2) source span (line 12).
- Added `ParliamentLegislativeParticipation` to `Parliament.lean`, with separate propositions for National Assembly participation and National Council of Provinces participation in the legislative process in the manner set out in the Constitution.
- Added a conjunction predicate and two direct projection theorems proving that both Houses are represented. The cross-reference is preserved as written; this clause model does not attempt to restate or interpret the detailed procedures in other constitutional provisions.
- Updated the section 42(2) Chapter 4 audit row and remediation queue to reference the exact declarations and bounded scope. The row remains PARTIAL and HISTORICAL_SOURCE_ONLY; this increment does not claim current-law reconciliation or full semantic completion.
- Verification pending: Lean build and repository guards must pass before this increment is recorded as verified.


## Golden-path formalisation increment — section 42(3) (19 December 2026)

- Confirmed that the section 42(2) increment is verified: Lean CI run 1943 and deployment run 2145 both completed successfully for commit `af7321dfaa4edf2fdc613a3abd74a943bc68c90c`.
- Continued with the next Chapter 4 source item, section 42(3), using the pinned `en/04.md` source span at line 13.
- Refined `NationalAssemblyMandate` to represent the two express purposes separately: representing the people and ensuring government by the people under the Constitution.
- Added the four means expressly listed in the clause to a conjunction predicate and added six projection theorems, one for each purpose/function. This preserves the distinction between the Assembly's stated purposes and the four means by which the text says it acts.
- Updated the Chapter 4 clause audit, remediation queue and existing parliamentary ontology mapping. No additional constitutional function, substantive judicial test, factual compliance conclusion or current-law claim was introduced.
- The clause remains PARTIAL and HISTORICAL_SOURCE_ONLY. The source-to-model refinement is not a substitute for amendment/commencement reconciliation, complete semantic review or independent legal review.
- Initial verification exposed two defects: the final Lean projection proof used one excess `.1` projection, and the remediation queue's unresolved-gap text differed from the authoritative Chapter 4 audit row. The projection was corrected and the queue gap is now copied exactly from the audit record, as required by `lean/scripts/check-clause-remediation-queue.py`.
- Lean CI runs 1947–1950 exposed these issues; run 1950 also confirmed that the queue guard compares the unresolved-gap field byte-for-byte with the audit. The corrected source and queue now await a fresh complete CI run. Deployment of the preceding commit succeeded, but deployment success is not Lean verification.


## Golden-path formalisation increment — section 42(4) (19 December 2026)

- Verified the preceding section 42(3) increment: Lean CI run 1952 and deployment run 2154 both completed successfully for commit `23833ad3cb05d31f17caba8b85d26e652e3bfc09`.
- Continued with section 42(4), checked against the pinned `en/04.md` source span at line 14.
- Refined `NCOPMandate` with an explicit conjunction predicate and direct theorems for the two stated purposes and two listed means.
- Preserved the operative qualifier **"mainly"** in a separate `NCOPMandateMeansQualifier` type and constrained the mandate predicate to that value. This avoids incorrectly representing the two listed means as exhaustive.
- Updated the Chapter 4 clause audit and remediation queue to identify the five represented components and to record the express limitation: the model does not define the full content of provincial representation/interests, infer other means, or assess factual performance.
- Section 42(4) remains PARTIAL and HISTORICAL_SOURCE_ONLY. Amendment/commencement reconciliation and independent legal review remain outstanding.
- Verification for this increment is pending until the Lean build and repository guard sequence complete successfully.


### Section 42(4) verification correction

- Lean CI runs 1953–1957 exposed a source-level Lean syntax defect in the new documentation comment: two consecutive doc comments preceded the `NCOPMandateMeansQualifier` declaration, so Lean rejected the second comment at parse time. This was not a failure of the clause predicate or its projection proofs; compilation stopped before those could be checked.
- Consolidated the ontology and section-specific documentation into one declaration comment and committed the correction as `1df3218eddf43fcb06f4b309251432e8591166c5`.
- Lean CI run 1958 is queued against the corrected commit. Deployment run 2160 is in progress. Section 42(4) remains unverified and its milestone remains unchecked until the complete Lean build and repository guards pass.


### Section 42(4) verification completed

- Lean formalisation CI run **1959** passed for commit `074dfa69309c2eb0ed0be840b99d153c3a0f8ec0`; deployment run **2161** also succeeded.
- The corrected source, clause audit and remediation queue passed the repository's Lean build and guard workflow. Section 42(4)'s formalisation milestone is therefore marked verified.
- This verification is technical, not a declaration that the clause has been fully legally audited. Its status remains PARTIAL / HISTORICAL_SOURCE_ONLY pending amendment and commencement reconciliation, wider legal review, and resolution of the expressly documented semantic boundaries.


## Section 42(5) formalisation increment — 19 December 2026

- Verified section 42(4): Lean CI run **1959** and deployment run **2161** both passed for commit `074dfa69309c2eb0ed0be840b99d153c3a0f8ec0`. Its milestone is marked verified; its legal-review status remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Checked the canonical section 42(5) wording in `en/04.md`, line 15.
- Added `PresidentialExtraordinarySummoning` and `PresidentialSummoningModality`. The model keeps the permissive **"may"**, extraordinary sitting, **"at any time"**, and special-business purpose distinct.
- Added four direct theorems exposing those four components.
- Updated the Chapter 4 clause audit and remediation queue. Explicitly recorded that this is permission, not a duty; the model does not define "special business", infer procedure from other sections, or decide factual legality of a particular summons.
- Section 42(5) remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-text reconciliation and wider legal review. CI verification for this increment is pending.


### Section 42(5) verification completed

- Lean formalisation CI run **1966** passed for commit `bbd2b706b3aeb3d9839b86ad175d86c8204bfaab`; deployment run **2168** succeeded.
- The clause-specific model, audit entry, remediation queue and repository guards passed. The technical milestone is marked verified.
- The legal review status remains PARTIAL / HISTORICAL_SOURCE_ONLY. The successful build does not determine the meaning of "special business", establish the lawfulness of any particular summons, or substitute for current-text and amendment/commencement reconciliation.


## Section 42(6) formalisation increment — 19 December 2026

- Closed section 42(5): Lean CI run **1966** and deployment run **2168** passed for commit `bbd2b706b3aeb3d9839b86ad175d86c8204bfaab`; its technical milestone is verified.
- Checked the canonical section 42(6) wording in `en/04.md`, line 16.
- Added `ParliamentSeatDetermination` with the Cape Town constitutional default and a distinct alternative-seat route requiring an Act of Parliament.
- Preserved the section 76(1) and section 76(5) cross-references as separate conjunctive conditions on the alternative route. The model deliberately does not reproduce or interpret those sections' detailed procedures.
- Added a theorem exposing the Cape Town default and a theorem exposing both cross-reference conditions on the alternative route.
- Retained the older `ParliamentSeatAndExtraordinarySitting` aggregate as a documented legacy compatibility surface; the new clause-specific declarations are the mapping for section 42(6).
- Updated the Chapter 4 audit and remediation queue. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY pending detailed section 76 analysis, current-text reconciliation, evidence for the operative seat and wider legal review.
- Lean verification for section 42(6) is pending.


### Section 42(6) verification completed

- Lean formalisation CI run **1973** passed for commit `f2ab888d2baced6188c8c1a1d6ec36577b186f02`; deployment run **2175** succeeded.
- The clause-specific model, audit record, remediation queue and milestone documentation are now checked and green.
- Section 42(6) remains PARTIAL / HISTORICAL_SOURCE_ONLY: the model does not determine whether any particular Act complies with sections 76(1) and 76(5), and current-law reconciliation and independent legal review remain outstanding.


## Section 43(1) formalisation increment — 19 December 2026

- Closed the preceding section 42(6) verification checkpoint: Lean CI run **1973** and deployment run **2175** passed for commit `f2ab888d2baced6188c8c1a1d6ec36577b186f02`.
- Checked section 43(1) against `en/04.md`, lines 20–23.
- Added `LegislativeAuthorityAllocation`, preserving the three separate vesting relationships: national authority in Parliament; provincial authority in provincial legislatures; local authority in Municipal Councils.
- Preserved the respective references to sections 44, 104 and 156 as distinct propositions. Added six projection theorems exposing each vesting relationship and its corresponding cross-reference.
- Updated all four section 43(1) audit/queue records (parent and three subparagraphs) to point to the clause-specific model.
- The model does not expand the referenced sections or infer the scope of any institution's powers. Section 43(1) remains PARTIAL / HISTORICAL_SOURCE_ONLY pending analysis of those provisions, current-law reconciliation and independent legal review. Lean CI run 2007 passed for the implementation commit. A remediation-queue column-alignment defect caused runs 2008–2011 to fail the repository inventory check; the queue row was corrected and Lean CI run 2012 passed. Deployment run 2214 succeeded. The milestone is now eligible to be marked checked.


### Section 43(1) verification completed

- Lean CI run **1980** passed for commit `24f995d297cebd0eec0d341707f38f2ffce24adf`; deployment run **2182** succeeded.
- The clause-specific allocation model, six projection theorems, audit mappings and remediation queue passed the repository's verification workflow.
- The milestone is now checked as technically verified. Its legal assessment remains PARTIAL / HISTORICAL_SOURCE_ONLY pending detailed treatment of sections 44, 104 and 156, current-law reconciliation and independent legal review.


## Section 44(1) formalisation increment — 19 December 2026

- Confirmed section 43(1) documentation verification: Lean CI **1980** and deployment **2182** passed for commit `24f995d297cebd0eec0d341707f38f2ffce24adf`.
- Checked the canonical section 44(1) wording in `en/04.md`, lines 27–35.
- Added `NationalAssemblySection44Powers` for the National Assembly's three powers: constitutional amendment; legislation subject to the Schedule 5/subsection (2) qualification; and assignment of legislative powers to a legislative body in another sphere, excluding the constitutional amendment power.
- Added `NCOPSection44Powers` for the three distinct NCOP powers: participation in constitutional amendment under section 74; passage of Schedule 4 and other constitutionally required section 76 legislation under section 76; and consideration under section 75 of other legislation passed by the National Assembly.
- Added six projection theorems and updated all nine section 44(1) parent/subclause audit and remediation rows.
- Kept the earlier aggregate `NationalLegislativeCompetence` declaration intact as a legacy section-level model; it is not treated as a substitute for the new clause-specific mappings.
- Section 44(1) remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not interpret the Schedules or procedures in sections 74–76, adjudicate concrete competence, or claim current-law reconciliation. Lean verification is pending.


### Section 44(1) verification completed

- Lean CI run **1987** passed for commit `de6d818e64cd2ad0c268336a551b5f9a758b2346`; deployment run **2189** succeeded.
- The intervening Lean CI run 1984 exposed a declaration-trace mismatch between the clause audit and remediation queue. The queue was corrected in the subsequent updates; runs 1985, 1986 and 1987 passed, including the final documentation commit.
- Section 44(1)'s two House-specific structures, six theorems, audit mappings and remediation records are technically verified.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY; no current-law or substantive interpretation claim is made.


## Section 44(2) formalisation increment — 19 December 2026

- Closed section 44(1): Lean CI run **1987** and deployment run **2189** passed for commit `de6d818e64cd2ad0c268336a551b5f9a758b2346`. An earlier run 1984 failed the queue declaration-trace parity check; the subsequent queue correction was validated by runs 1985–1987.
- Checked section 44(2) and its five listed grounds against `en/04.md`, lines 36–41.
- Added `ParliamentSchedule5Intervention` and an explicit permissive `may` modality. Its validity predicate preserves: a matter within Schedule 5; legislation passed in accordance with section 76(1); necessity; and one of the five enumerated grounds.
- Retained the five existing `Schedule5InterventionGround` alternatives. The fifth ground additionally requires both unreasonable provincial action and prejudice to another province or the country, represented as separate propositions.
- Added theorems exposing permissive modality, Schedule 5 scope, section 76(1), necessity and the two-part fifth-ground condition.
- Updated all six section 44(2) parent/subclause audit and remediation records to reference the clause-specific model.
- Section 44(2) remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not define the substantive content of the five grounds, establish factual necessity or determine whether a concrete intervention is justified. Section 76(1) and Schedule 5 require their own detailed treatment. Lean verification is pending.


### Section 44(2) verification completed

- Lean CI run **1996** passed for commit `252bffb5f00ff70fe872f415ae9aa4df06228446`; deployment run **2198** succeeded.
- The initial audit-only update correctly failed the repository's audit/queue declaration-trace parity check because the corresponding queue row had not yet been updated. The queue was brought into parity; Lean CI runs **1992**, **1993**, **1995** and **1996** passed, with run 1996 covering the final audit/queue wording correction.
- The clause-specific intervention model, five grounds, fifth-ground predicates, audit records and remediation queue are technically verified. The milestone is checked.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. This is a formal representation of the enacted text, not a judicial determination of any intervention or an interpretation of the substantive grounds.


## Section 44(3) formalisation increment — 19 December 2026

- Confirmed section 44(3)'s enacted wording in `en/04.md`, line 42.
- Added `Schedule4IncidentalLegislationBasis` with distinct alternatives: reasonably necessary for effective exercise, OR incidental to effective exercise.
- Added `Section44Schedule4IncidentalLegislation`. Its validity predicate requires the underlying power to concern a Schedule 4 matter, then requires the predicate corresponding to the selected alternative, and records the statutory consequence that the legislation is treated as Schedule 4 legislation for all purposes.
- Added projection theorems for the underlying Schedule 4 power, each alternative basis, and the classification consequence. A separate theorem establishes that the basis is one of the two alternatives.
- This refinement deliberately avoids making both alternatives cumulative. It also avoids claiming that every item of legislation merely touching Schedule 4 is automatically classified as Schedule 4 legislation: the relationship must be to the effective exercise of a power concerning a Schedule 4 matter.
- Updated the section 44(3) audit and remediation records to point to the clause-specific model.
- The older `NationalLegislativeCompetence.schedule4IncidentalLegislationTreatedAsSchedule4` aggregate field remains as a legacy section-level representation; the new clause-specific structure is the operative mapping for this clause.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not settle the scope of 'reasonably necessary', 'incidental', 'effective exercise', Schedule 4, or 'for all purposes', and does not displace other constitutional limits. Lean verification is pending.


### Section 44(3) verification completed

- Lean CI run **2004** passed for commit `6841f8ffeff55309c44399e32d7e2908228819a5`; deployment run **2206** succeeded.
- The first audit-only update triggered a declaration-trace parity failure in CI run 2001. The remediation queue was then updated to match the clause-specific declarations; CI run **2002** passed. CI run **2004** passed for the combined progress/milestone documentation commit.
- Section 44(3)'s clause-specific formalisation and its audit/queue records are technically verified. The milestone is checked.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY; formal verification does not resolve the interpretive standards or the factual application of the clause.


## Section 44(4) formalisation increment — 19 December 2026

- Confirmed the enacted wording in `en/04.md`, line 43.
- Added `ParliamentSection44ConstitutionalConstraint` as a clause-specific model. Its explicit context is Parliament exercising its legislative authority; under that context it preserves the three separate requirements that Parliament is bound only by the Constitution, must act in accordance with it, and must act within its limits.
- Added separate projection theorems for each requirement. The legacy `NationalLegislativeCompetence.parliamentBoundByConstitution` field remains for compatibility and is not treated as the operative clause-specific mapping.
- Updated the section 44(4) chapter audit and remediation queue to reference the new structure and theorems.
- The model does not construe the phrase “bound only” as displacing interpretation, adjudication or every other source of law; nor does it establish factual compliance. Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review. Lean verification is pending.


## Section 45(1) formalisation increment — 19 December 2026

- Confirmed the enacted wording in `en/04.md`, line 47. Section 45 has no subsection (5); the next provision after section 44(4) is section 45(1). The earlier suggested “section 44(5)” was an incorrect continuation label.
- Added `Section45JointRulesCommitteeMandate` as a clause-specific model. It preserves the duty on both Houses to establish the joint rules committee, the committee's duty to make rules and orders, the joint-business subject-matter boundary, and the inclusive scope of paragraphs (a)–(d).
- Added separate projection theorems for each of those four propositions.
- Updated the section 45(1) chapter audit and remediation queue. The four subordinate paragraphs remain separately identified for further formalisation; their detailed procedural content is not asserted to be complete by the parent model.
- The pre-existing `JointRulesAndCommittees` aggregate remains as a legacy section-level representation. This clause-specific model does not import unsupported assumptions about committee composition or infer legal effects beyond the enacted wording.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY pending subordinate-clause modelling, current-law reconciliation and independent legal review. Lean CI and deployment verification for this increment are pending.


## Section 45 completion increment — 19 December 2026

- Lean CI run **2017** passed for the section 45(1) parent-clause commit `fe4614e39b9f2a3c6ef85c90b9296ecf8a4936c1`; deployment run **2219** succeeded.
- Extended the clause-specific formalisation across section 45(1)(a)–(d), including the four separately enumerated subjects in paragraph (d), and section 45(2).
- Paragraph (a) preserves the legislative-process facilitation purpose and the included time-limit mechanism. The model does not require a time limit for every step.
- Paragraph (b) models joint committees with representatives from both Houses, the sections 74/75 Bill scope, referral to the committee, and the duties to consider and report on the referred Bill.
- Paragraph (c) models establishment of a joint constitutional-review committee and the minimum annual review frequency.
- Paragraph (d) separately maps regulation of the business of the joint rules committee, Mediation Committee, constitutional review committee and paragraph (b) joint committees.
- Subsection (2) separately maps the parity of privileges and immunities for Cabinet members, Assembly members and NCOP delegates before a joint committee.
- Updated the Chapter 4 clause audit and remediation queue for clauses 45(1)(a)–(d), 45(1)(d)(i)–(iv), and 45(2). All remain PARTIAL / HISTORICAL_SOURCE_ONLY: the formalisation does not determine the content of House privileges, detailed committee procedures, current legal force or factual compliance.
- The earlier broad `JointRulesAndCommittees` aggregate remains a legacy representation; the new clause-specific structures are the operative mappings for the clauses above.
- Verification of this consolidated increment is pending Lean CI and deployment.


## Section 46 formalisation increment — 19 December 2026

- Added `Section46NationalAssemblyComposition` for subsection (1), with separate predicates and projection theorems for the 350–400 membership range, women and men elected as members, and all four electoral-system conditions.
- Preserved the qualifier “in general” for proportional representation. The minimum age of 18 is explicitly the minimum voting age provided by the electoral system, not an age qualification for Assembly membership.
- Added `Section46MembershipDeterminationFormula` for subsection (2), separating the requirement for an Act of Parliament from the formula's function of determining Assembly membership numbers.
- Updated all six section 46 audit and remediation rows (46(1), (1)(a)–(d), and (2)) to point to the clause-specific models.
- The pre-existing `NationalAssemblyElection` aggregate remains as a legacy representation; the new structures are the clause-specific mappings.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not settle the content or current legal status of electoral legislation, the design of proportional representation, or factual compliance. Verification is pending.


## Section 47 formalisation increment — 19 December 2026

- Replaced the section-level-only mapping with clause-specific models for subsections (1)–(4), including the nested disqualification, exception and membership-loss grounds.
- Section 47(1) now preserves citizenship and voting qualification as the eligibility basis; the remunerated state-service exclusion and its two express exceptions; the institutional membership exclusion; unrehabilitated insolvency; court declaration; and the detailed criminal-sentence disqualification.
- The criminal model retains the post-commencement requirement, more-than-12-month threshold, absence of a fine option, domestic/qualifying foreign offence routes, appeal finalisation rule and five-year period after sentence completion.
- Section 47(2) is a separate permissive candidacy model confined to ineligibility under subsection (1)(a) or (b), subject to applicable national legislative limits or conditions. It does not assert an automatic or unconditional candidacy right.
- Section 47(3) separates its three membership-loss grounds. Unauthorised absence is conditional on Assembly rules prescribing loss for the relevant circumstances. Section 47(4)'s statutory vacancy-filling duty is modelled separately.
- The older `NationalAssemblyMemberEligibility` and `AssemblyMembershipLoss` aggregates remain for compatibility only and are explicitly labelled legacy; broad approximations in them are not additional constitutional disqualifications.
- Updated all 15 section 47 audit and remediation rows. All remain PARTIAL / HISTORICAL_SOURCE_ONLY; current-law reconciliation, amendment commencement, factual eligibility and statutory implementation remain outside this source-text formalisation. Verification is pending.


### Section 47 CI correction

- Lean CI run **2024** identified a namespace-resolution error in the proof exposing the two state-service exception routes. The underlying model declarations and the rest of the module built; the failing proof referenced the namespaced predicate without its namespace.
- Corrected the proof to unfold `Section47MembershipEligibility.remuneratedStateServiceDisqualifies` explicitly and discharge the resulting propositional alternatives.
- This correction is not considered verified until the subsequent full Lean CI run passes.


### Sections 45–46 verification completed

- Section 45: Lean CI run **2022** passed for commit `26adc08d5dd371ad99a93910069e3723dd52076d`; deployment run **2224** succeeded. The consolidated section 45 clause model, audit and remediation mappings are technically verified.
- Section 46: Lean CI run **2023** passed for commit `b247bafb1ce5b467be008c14d30c6b60605ac38b`; deployment run **2225** succeeded. The section 46 clause model, audit and remediation mappings are technically verified.
- Both sections remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review. Technical verification does not upgrade legal status.


- A subsequent Lean CI run **2025** showed that the environment does not provide the `tauto` tactic used in the first correction. Replaced it with an explicit case split over remunerated state service, the senior executive exception, and the conjunctive compatibility/legislative-declaration exception. The proof now uses only core tactics. Verification remains pending.


## Sections 48–50 formalisation increment — 19 December 2026

- Section 48 separately models the timing condition (before performing Assembly functions), oath/affirmation alternative, faithfulness to the Republic, obedience to the Constitution and incorporation of Schedule 2.
- Section 49 has four clause-specific models: the five-year term; the mandatory post-dissolution/expiry election and 90-day period with proclamation timing preserved; repeat-election triggers under the section 190 period or court setting aside; and continuing Assembly competence through the day before polling.
- Section 50 models the President's mandatory dissolution duty only when both the majority-of-all-members resolution and three-year condition are met. Majority is strictly more than half of total membership, not a majority of those present.
- The Acting President's duty is separately conditional on both a vacancy in the Presidency and failure to elect a new President within 30 days after the vacancy.
- Older section-level aggregates remain as legacy compatibility representations; the new clause-specific structures are the source mappings for these provisions.
- Updated the Chapter 4 clause audit and remediation queue for section 48 and every existing subsection/paragraph row in sections 49 and 50.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. Schedule 2 wording, section 190 period, current-law reconciliation, concrete date calculations and factual application remain external. Verification pending.

### Section 47 verification status correction

- Lean CI runs 2024–2027 exposed a failing auxiliary theorem intended to derive the state-service exception alternatives from a negated disqualification predicate. Removed that auxiliary theorem rather than retain a defective proof. The substantive eligibility predicate continues to encode both constitutional exceptions directly.
- Section 47 remains unverified until the next full Lean CI run passes. Its milestone remains unchecked.


### Section 48 audit inventory treatment

- Section 48 is an unnumbered standalone provision rather than a numbered subsection/paragraph in the clause inventory. The audit validator correctly rejected a synthetic `48(1)` row because it is not an indexed clause.
- Removed the invented audit/queue row while retaining the clause-specific Lean structure and the progress/milestone documentation. The standalone provision remains covered in the formalisation; it is not misrepresented as a numbered subsection.


- Corrected the section 47 declaration trace in both the Chapter 4 audit and remediation queue to remove the auxiliary theorem deleted after its repeated Lean proof failures. The eligibility and exception predicates remain; the audit no longer references a non-existent declaration.


## Verification completed: sections 47–50 — 19 December 2026

- Section 47: after removing the failed auxiliary exception theorem and reconciling its audit/queue declaration trace, Lean CI run **2030** passed for commit `f69410298b84c0e354ae6e62adf35a40b422da1a`; deployment run **2232** succeeded.
- Section 48: the clause-specific oath/affirmation model compiled in the same Lean CI run. It is a standalone unnumbered constitutional provision, so no synthetic subsection row was added to the indexed clause audit.
- Section 49: clause-specific models for subsections (1)–(4) compiled in Lean CI run **2030**; deployment run **2232** succeeded.
- Section 50: separate mandatory dissolution models for the President and Acting President compiled in Lean CI run **2030**; deployment run **2232** succeeded.
- The audit and remediation queue now point to the clause-specific models for all indexed section 49 and 50 clauses. Section 48 is documented as an unnumbered provision.
- All four sections remain PARTIAL / HISTORICAL_SOURCE_ONLY. Technical verification does not validate current law, resolve the meaning or application of the provisions, or establish factual compliance.


## Sections 51–53 formalisation increment — 19 December 2026

- Section 51 is now represented clause by clause: first-sitting timing and Chief Justice authority; later sittings and recess allocation; the President's permissive extraordinary-sitting power; and the three alternative grounds plus Assembly-rules condition for sittings away from Parliament's seat.
- Section 52 is now represented clause by clause: mandatory election triggers and membership qualification; the separate presiding authorities for the two elections; Schedule 3 Part A; removal by resolution with a majority-of-all-members presence threshold; and permissive election of additional presiding officers under Assembly rules.
- Section 53 is now represented clause by clause: Bill-vote quorum, other-question quorum, majority of votes cast, the presiding member's mandatory tie-breaking vote, and the limited deliberative-vote exception requiring at least two-thirds support of all Assembly members.
- Identified the duplicated section-heading number in the supplied English source corpus: the Speaker and Deputy Speaker provision is constitutionally section 52, while the following Decisions provision is section 53. Preserved the pinned source corpus unchanged and retained the correct constitutional numbering in the audit and Lean models; the discrepancy is documented in `lean/SOURCE_BASELINE.md`.
- The older AssemblySittings, AssemblyPresidingOfficers, AssemblyVote and AssemblyPresidingVote structures remain as legacy aggregate models; clause-specific structures now supply the operative mapping for these provisions.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. Schedule 3 detail, current-law reconciliation, factual date calculations and application remain external. Verification pending.


### Pinned-source heading treatment for section 52

- The supplied English corpus labels the Speaker and Deputy Speaker heading as section 53, duplicating the following Decisions heading. The constitutional clause inventory correctly assigns the Speaker provision to section 52 and Decisions to section 53.
- Preserved `en/04.md` unchanged. The source-baseline guard pins the supplied corpus and its blob IDs; an editorial heading correction must not silently rewrite that canonical historical input.
- The discrepancy is recorded in `lean/SOURCE_BASELINE.md`; clause audit and Lean models use the constitutional numbering. The source-baseline validation failure from the attempted heading edit is thereby resolved without refreshing or weakening the pinned baseline.


## Sections 51–53 verification completed — 19 December 2026

- Lean CI **2037** passed for final audit/queue commit `2a4bbb9f5a1dea3f9989f797ced9a2ecb8f7de90`.
- Deployment **2239** succeeded for the same commit.
- All 37 Lean build jobs succeeded. The source baseline check verified all 33 pinned English Markdown files and exact manifest coverage.
- Chapter 4 audit and remediation-queue validators passed, including the declaration-trace checks for sections 51–53.
- Earlier validation runs exposed two integration issues: an attempted edit to the pinned English source corpus (reverted, preserving its blob baseline), and a non-declaration phrase in the section 53(1) audit trace (replaced with the exact Lean declarations). No source-manifest refresh was performed.
- The section 52 heading discrepancy remains documented rather than silently edited in the source corpus.
- Sections 51–53 remain PARTIAL / HISTORICAL_SOURCE_ONLY. Technical compilation and repository validation do not establish current-law status or factual compliance.


## Sections 54–59 formalisation increment — 19 December 2026

- Section 54: standalone unnumbered participation provision for the President and non-member Cabinet members/Deputy Ministers; attendance and speech subject to Assembly rules, with no vote.
- Section 55: permissive legislative dispositions and money-Bill exclusion separated from mandatory accountability mechanisms and oversight. National executive authority (including implementation of legislation) remains distinct from oversight of any organ of state.
- Section 56: summons, reporting requirements, bounded compulsion and petitions/submissions formalised separately. Compulsion is tied to national legislation or Assembly rules and only to compliance with paragraphs (a) and (b).
- Section 57: internal control, permissive rule-making with four due-regard considerations, committee framework, minority participation, proportional party assistance and Leader of the Opposition recognition separated.
- Section 58: speech freedom, proceedings immunity, causal extension to matters revealed as a result, additional statutory privileges and direct-charge remuneration represented separately.
- Section 59: public involvement, open business/public sittings, reasonable access/security measures and the committee-exclusion exception represented separately.
- Legacy aggregate models retained for compatibility. Section 54 is unnumbered and is not assigned a synthetic audit row.
- Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. Verification pending; technical proof does not establish current-law status or factual compliance.


## Sections 54–59 verification completed — 19 December 2026

- Lean CI **2039** passed for implementation commit `c1acb1836381663d6c83d71545d2dcb17ea714f8`.
- Deployment **2241** succeeded for the same commit.
- Clause audit and remediation queue now map all 34 indexed clauses in sections 55–59 to the clause-specific models and proofs.
- Section 54 is a standalone unnumbered provision and is not assigned a synthetic subsection row.
- The legacy aggregate models remain for compatibility. The new clause-specific declarations distinguish permissive powers from mandatory duties and retain the scope and conditions of the relevant provisions.
- Sections 54–59 remain PARTIAL / HISTORICAL_SOURCE_ONLY. Technical validation does not establish current-law status, legal interpretation or factual compliance.


## Section 60 NCOP composition formalisation — 19 December 2026

- Replaced the section-level-only audit mapping with a clause-specific model for the nine provincial delegations and their ten-member composition.
- Modelled four special delegates and six permanent delegates separately; the three other special delegates are distinct from the Premier/designated-member place.
- Preserved the Premier's special-delegate fallback (a provincial-legislature member designated generally or for specific NCOP business) separately from the fallback for heading the delegation (a member of that province's delegation designated by the Premier).
- Retained the express section 61(2) appointment dependency for permanent delegates.
- Added direct Lean theorem anchors for the delegation counts and appointment dependency; synchronised all seven section 60 clause rows in the Chapter 4 audit and remediation queue.
- Section 60 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not establish actual appointments, current-law wording or factual compliance. CI verification is pending.


### Section 60 verification completed — 19 December 2026

- Lean CI **2043** passed for implementation commit `13c5b9e3d2f7a100aa581503ff65c80acb54cbcd` ([run 50538168230](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168230)). The Lean build, pinned-source checks, ontology validator, Chapter 4 audit validator, generated coverage checks and remediation-queue parity validator all passed.
- Deployment **2245** succeeded for the same implementation commit ([run 50538168886](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168886)).
- The seven section 60 audit and remediation rows now point to the new clause-specific declarations and theorem anchors.
- Section 60 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Technical verification does not establish current-law wording, valid real-world appointments, interpretation or factual compliance.


## Section 61 NCOP delegate allocation formalisation — 19 December 2026

- Added clause-specific predicates for party entitlement under Schedule 3 Part B, the 30-day post-election allocation process, the permanent/special split under national legislation, permanent appointments in accordance with party nominations, minority-party participation in both components consistently with democracy, and special-delegate designation with concurrence of the Premier and entitled-party leaders.
- Added theorem anchors for the 30-day trigger, the statutory split dependency, nomination-conforming permanent appointments, minority participation in both components, democratic consistency and special-delegate concurrence.
- Explicitly retained Schedule 3 Part B and national implementing legislation as external dependencies; the model does not calculate allocation numbers or assert actual appointments.
- Preserved section 61(2)(b) as omitted in the pinned English source. No omitted constitutional text was reconstructed from inference.
- Updated all eight section 61 clause-audit and remediation rows. The omitted paragraph row records the source omission rather than inventing a Lean declaration.
- Section 61 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending CI, amendment/commencement reconciliation, current national legislation review and independent legal analysis.


## Section 61 audit correction and Section 62 NCOP permanent-delegate formalisation — 19 December 2026

- The first Section 61 CI run (Lean workflow **2052**, run **50538457293**) compiled the Lean module successfully, then failed the Chapter 4 audit validator because the paragraph 61(2)(b) row had no declaration trace. The source-omission treatment was correct in substance but did not satisfy the repository's declaration-parity invariant.
- Added `Section61ParagraphBSourceRecord` and `section61_2b_pinned_source_records_omission`. This formalises only the pinned corpus's explicit omission marker; it does not create or infer operative constitutional text.
- Added Section 62 clause-specific models for: nomination eligibility; termination of provincial-legislature membership upon appointment; the ordinary term-expiry event before the first sitting of the newly elected provincial legislature; the source omission at paragraph 62(3)(b); all five cessation grounds; vacancy filling under national legislation; and the pre-function oath/affirmation under Schedule 2.
- The five cessation grounds preserve the two recall requirements as conjunctive conditions and preserve the rule-dependent condition for unauthorised absence. No automatic cessation is inferred from absence alone.
- Added theorem anchors for each operative Section 62 requirement and source-omission evidence for paragraph 62(3)(b).
- Updated the Chapter 4 clause audit and remediation queue for the Section 61(2)(b) source record and all 13 indexed Section 62 clause rows. The clause mappings now reference concrete Lean declarations rather than the legacy aggregate alone.
- Section 62(3)(b), like 61(2)(b), remains an omission in the pinned historical source; no substitute expiry event is modelled.
- Technical verification of this increment is pending. Current-law wording, amendment commencement, implementing legislation, Council rules and independent legal review remain outstanding. Sections 61–62 remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 63–65 NCOP sittings, presiding officers and decisions — 19 December 2026 (verified)

- Added clause-specific Section 63 models for Council control of its sitting calendar, presidential summoning of extraordinary sittings for special business, and the conjunctive conditions governing sittings away from Parliament's seat.
- Added clause-specific Section 64 models for election of the Chairperson and two Deputies; the five-year permanent-delegate terms subject to earlier delegate-term expiry; the one-year rotating Deputy; election presiding authority; Schedule 3 Part A procedure; removal; and additional rule-bound presiding officers.
- Added a Section 65(1) provincial decision model that makes the nine-province denominator, one vote per province, delegation-head casting, constitutional-exception qualification and five-province threshold explicit.
- Added a Section 65(2) uniform delegation-authority procedure model preserving the section 76(1)/(2) enactment dependency.
- Added clause-level theorem anchors for Sections 63–65 and replaced the corresponding coarse Chapter 4 audit mappings with concrete declaration references.
- Repaired the remediation queue schema: `work_status` is a workflow state (`OPEN`), while `PARTIAL` remains the separate audit coverage classification. Removed surplus columns introduced by the earlier Section 62 update. The queue validator had rejected the conflation; no Lean type error caused that failure.
- Updated all 14 indexed Section 63–65 audit and remediation rows. All remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and amendment/commencement reconciliation, review of Council rules and Schedule 3, and independent legal analysis.
- Section 64(4) in the pinned corpus carries a note that it was substituted by the Sixth Amendment Act of 2001. The model follows the displayed amended wording but does not independently certify its current legal status.
- Verification: Lean CI workflow run **2062** ([run 50539533888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50539533888)) completed successfully, including Lake build and verification-summary publication. This verifies compilation and repository checks for the then-current Section 63–65 increment; it does not resolve legal currency.


## Section 66–72 NCOP participation, powers, procedure, privilege and public access — 19 December 2026

- Added clause-specific Section 66 representation distinguishing the permissive attendance/speaking rights of Cabinet members and Deputy Ministers (without a vote) from the Council's power to require attendance by specified national or provincial executive actors.
- Added a standalone Section 67 model for up to ten part-time local-government representatives designated by organised local government under section 163, representing different municipal categories, participating when necessary and without a vote. The pinned provision does not mention traditional leaders; the legacy aggregate model comment was corrected to avoid implying that it does.
- Added Section 68 legislative-power predicates preserving the Council's Chapter-bound legislative consideration powers, Schedule 4 and section 76(3) initiation/preparation routes, and the express money-Bill exclusion.
- Added Section 69 evidence/information predicates for sworn/affirmed evidence, document production, reports, interested submissions and compulsion under national legislation OR Council rules and orders. The alternative legal basis is preserved rather than incorrectly requiring both.
- Added Section 70 predicates for internal control, rule-making values, committee architecture, participation of all provinces and minority-party participation when section 75 applies.
- Added Section 71 actor scope, freedom of speech subject to Council rules, proceeding-related immunities, permissive additional statutory privileges and the direct-charge treatment of permanent-member remuneration.
- Added Section 72 duties of public involvement, open business and public sittings, reasonable access/search measures, and the conjunctive reasonableness/justifiability condition on committee exclusion.
- Added direct theorem anchors and mapped all 30 indexed Section 66 and 68–72 audit rows and their remediation-queue counterparts to the clause-specific structures. Section 67 is a standalone unnumbered provision in the pinned corpus and was modelled separately; it was not assigned an artificial subsection number in the clause inventory.
- Existing Section 72 public-participation authority models (including *Doctors for Life* and the BHF information-sufficiency analysis) remain distinct from the new constitutional source predicates; they do not turn factual compliance into a theorem.
- All these clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current consolidated text, amendment/commencement reconciliation, applicable legislation and Council rules, contextual authority review, factual application and independent legal review.
- CI diagnostics: the first build exposed an incorrect nested-conjunction projection in the Section 70 theorem; the next exposed the remuneration projection shifting after two additional Section 71 predicates were appended. Both proof projections were corrected in subsequent direct commits. Lean workflow **2074** ([run 50540163548](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50540163548)) compiled past Lean and failed the remediation-queue validator because the queue's unresolved-gap text differed from the Chapter 4 audit's corresponding gap text. Reconciled all 30 Section 66 and 68–72 queue rows to the audit wording. The follow-up Lean workflow **2077** ([run 50540287780](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50540287780)) is queued. No successful Section 66–72 CI result is claimed yet.


## Sections 77–82 money Bills, mediation, presidential assent and Acts — 19 December 2026

- Expanded the existing Section 77 model: four money-Bill classification grounds; the section 214 direct-charge exception; four permitted ancillary subject-matter categories; mandatory section 75 procedure; and the statutory duty to provide a procedure for amending money Bills before Parliament.
- Strengthened Section 78 with explicit committee composition proof (nine National Assembly members and nine NCOP provincial delegates) alongside the existing proportionality/designation predicates and five-from-each-House agreement threshold.
- Clarified Section 79's two alternative NCOP reconsideration triggers and preserved the President's conditional reconsideration/assent/Constitutional Court paths.
- Strengthened Section 80 with direct proofs of the one-third applicant threshold, 30-day deadline, and conjunctive conditions for discretionary interim suspension; the separate costs condition remains explicit.
- Added explicit Section 81 commencement-trigger representation (publication or a date determined under the Act) and proofs that assent/signature and publication precede effectiveness. No calendar date is inferred.
- Added Section 82 proofs for both the signed copy's conclusive evidentiary status and post-publication custody by the Constitutional Court.
- Updated the Chapter 4 clause audit and remediation mappings for Sections 77–80. Sections 81 and 82 are standalone numbered sections with no numbered subsections; they remain represented in the Lean model but are not inserted as synthetic clause rows into the indexed clause audit or remediation queue. The first attempt to add such rows caused CI's exact-count validator to report 322 audited entries against 320 indexed clauses; the two synthetic rows have been removed, restoring the canonical 320-row audit. All six sections remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.
- Sections 73–76 verification is confirmed by Lean CI **2089** ([run 50541841288](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541841288)). Sections 77–82 compile in Lean; CI **2098** ([run 50542256531](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542256531)) failed only at the Chapter 4 audit-count validator after the two synthetic standalone-section rows were added. Those rows have now been removed; the full validator rerun is pending.


## Chapter 5 — Sections 90–95 acting President and Cabinet — 19 December 2026

- Added direct proofs for the four-source acting-presidency succession list, constitutional triggers, the Acting President's authority and pre-assumption oath rule; Cabinet appointment limits; collective and individual accountability/reporting; the Deputy Minister outside-Assembly cap; executive continuity after an Assembly election; and the oath required before executive members begin their functions.
- Corrected two proof-expression defects before validation: the succession theorem now preserves the model's actual absence/inability/vacancy ordering, and the Minister outside-Assembly proof now projects the numerical bound rather than the remaining conjunction.
- Lean CI **2113** ([run 50542788615](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542788615)) passed the Lean build and repository validators for Sections 90–95. All 27 corresponding Chapter 5 audit and remediation rows are now mapped to the new declarations and proofs. Follow-up CI **2117** ([run 50542878071](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542878071)) is queued to validate the updated ledgers.

## Chapter 5 — Sections 83–89 presidential office, powers, election, tenure and removal — 19 December 2026

- Added direct theorem anchors for Section 83's Head of State/head of national executive status and affirmative constitutional/unity duties; Section 84's eleven enumerated function classes; Section 85's vesting of executive authority; Section 86's 30-day vacancy-election limit; Section 87's five-day assumption and Schedule 2 oath; Section 88's two-term cap and vacancy-period exclusion; and Section 89's exhaustive three grounds, two-thirds threshold and misconduct consequences.
- Re-mapped all 35 Chapter 5 audit rows and matching remediation-queue rows for Sections 83–89 to the more specific declarations and proofs. Coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY; this is a source-faithful formalisation, not a finding that a particular presidential act or removal is lawful.
- The Sections 77–82 Lean code compiled in CI **2098**, but the run failed the clause remediation queue validator because the Sections 77–80 audit declarations had not been propagated to the queue. The queue trace was synchronised in [80c7c50](https://github.com/zharia/legal-za-south-africa-constitution/commit/80c7c508deef9a0ece75e604634239eb4518a2dc). CI **2101** ([run 50542490897](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542490897)) confirmed the 320-row Chapter 4 audit and then exposed that queue trace drift; the correction is now in place.
- Lean CI **2105** ([run 50542627764](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542627764)) passed the Lean build and repository validators with the new Section 83–89 proofs. CI **2107** ([run 50542660080](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542660080)) passed the synchronised remediation queue and full repository validators. Deployment workflow **2308** completed successfully.

## Sections 73–76 legislative introduction, constitutional amendment and ordinary Bill procedures — 19 December 2026

- Strengthened Section 73 models with theorem anchors for Assembly introduction eligibility and the special national-finance Cabinet-member reservation for money Bills and section 214 Bills; NCOP introduction is restricted to qualifying section 76(3) Bills and the pinned exclusions; inter-House referral is separately anchored.
- Added Section 74 theorem anchors for category-specific Assembly thresholds, six-province approval, affected-province approval, advance publication and provincial legislative views, Council public debate where NCOP approval is not required, and content/cooling-off/comment-tabling constraints.
- Added Section 75 theorem anchors for the separate delegate-voting regime, one-third quorum, majority vote and presiding delegate's casting vote, as well as Assembly reconsideration with NCOP amendments taken into account.
- Added a Section 76(5) route enum distinguishing the majority threshold for paragraphs (g)/(h) from the two-thirds threshold for paragraphs (e)/(i)/(j), rather than representing the threshold as an unqualified boolean. Added theorem anchors for money-Bill exclusion and the 30-day mediation/fallback rule.
- Re-mapped 96 audit and remediation-queue rows across Sections 73–76 to the more specific structures and theorem anchors. The queue's unresolved-gap column is now aligned to the audit's unresolved-gap field, not its operative-rule assessment.
- The previous Sections 66–72 CI failure was caused by this exact queue/audit field mismatch. After correcting all 30 affected rows, Lean workflow **2080** ([run 50541548034](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541548034)) completed successfully, including the Lake build and all repository validators.
- Lean workflow **2083** ([run 50541637925](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541637925)) compiled the previous Parliament module with three errors: a module-doc comment was placed mid-file, the Section 75 reconsideration projection selected the wrong conjunction, and the Section 76 route proof did not eliminate the route-dependent structure. These were partially corrected in commit [afdc440](https://github.com/zharia/legal-za-south-africa-constitution/commit/afdc440a8af70d98a80ff707b949f1dcf45ae3fd). Follow-up workflow **2086** ([run 50541753249](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541753249)) then exposed a dangling documentation comment, a second Section 75 conjunction projection error, and an incomplete Section 76 threshold proof. These have been corrected in [1fd8273](https://github.com/zharia/legal-za-south-africa-constitution/commit/1fd82731116077a417e39bf580937a34a43bf38b). Verification of this correction is pending the next CI run; no successful Sections 73–76 result is claimed yet.
- All provisions remain PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not independently reconcile current consolidated law, amendment commencement, transitional provisions, the Rules of the National Assembly/NCOP, or factual application. Section 74's special thresholds and procedural requirements remain subject to contextual legal review; formal predicates are not a substitute for that review.


## Next execution block — Sections 119–124 provincial legislative process (20 December 2026)

The Sections 116–118 increment is complete and its full CI/ledger validation passed. The next contiguous Chapter 6 work is Sections 119–124. Initial source review identifies this bounded sequence:

- **Section 119 — introduction of Bills:** replace the coarse ProvincialMoneyBill section-level mapping with explicit introducer classes (Executive Council members, a legislature committee or a legislature member) and the narrower money-Bill rule (only the Executive Council member responsible for provincial financial matters).
- **Section 120 — money Bills:** model the four independent classification grounds; the closed list of permitted ancillary matters; the prohibition on other subject matter; and the provincial-Act duty to provide a money-Bill amendment procedure. Preserve the amendment note: section 120 was substituted by section 3 of the Constitution Seventh Amendment Act, 2001. Do not infer the contents of provincial implementing Acts.
- **Sections 121–124:** next, preserve the Premier's conditional assent/reconsideration routes, the 20 per cent and 30-day Constitutional Court application conditions, discretionary interim relief and costs conditions, publication/effectiveness alternatives, and signed-copy evidentiary/custody rules.

Source cross-check: the South African Government's Chapter 6 page and the Department of Justice's Chapter 6 text reproduce the section 119 introducer restriction and substituted section 120 categories/ancillary-matter list. This is discovery evidence only; it does not reconcile the pinned historical corpus with all amendment instruments, commencement, provincial implementing legislation or current law. No clause status is promoted by this note.

**Execution state:** Sections 119–120 now have clause-specific models, theorem anchors and synchronised audit/remediation mappings; Sections 121–124 and full CI remain outstanding.


## Sections 119–120 — provincial Bill introduction and money Bills (20 December 2026)

Implemented the first substantive part of the queued Chapter 6 block.

- **Section 119:** added an explicit introducer enumeration (Executive Council member, provincial legislature committee, or provincial legislator) and a separate money-Bill restriction requiring the finance-responsible Executive Council member. Added theorem anchors for exhaustive introducer classes and the money-Bill restriction.
- **Section 120(1):** added four distinct classification predicates: appropriation, imposition of provincial taxes/levies/duties/surcharges, abolition/reduction/exemption, and direct charges against the Provincial Revenue Fund.
- **Section 120(2):** introduced a closed four-entry ancillary-matter enumeration and proved its cardinality and absence of duplicates. The scope model separately requires exclusion of other subject matter.
- **Section 120(3):** represented and proved the provincial-Act duty to provide a procedure for legislative amendment of money Bills.
- **Ledger synchronisation:** updated all 12 indexed Section 119–120 clause rows in CHAPTER6_CLAUSE_AUDIT.tsv and the matching remediation-queue rows. No synthetic section-only audit rows were added. All rows remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; no legal-currency status was promoted.
- **Ontology review:** the existing concepts (Bill, Introducer, Money Bill, Provincial Revenue Fund, Procedure) suffice. The ancillary-matter enum is a controlled classification, not a new top-level ontology concept.
- **Source limitation:** section 120's Seventh Amendment substitution is retained as an explicit reconciliation gate. The model does not infer provincial implementing legislation, decide whether a real provision is incidental, or establish current-law status.

**Remaining in this block:** Sections 121–124 still need clause-specific strengthening and theorem anchors. Full Lean build, repository validators and CI for this increment have not yet been confirmed. The previous coarse models remain for compatibility; the new clause-specific models supplement them rather than silently changing their semantics.


## Sections 121–124 — assent, constitutional challenge and provincial Acts (20 December 2026)

Implemented the remaining clause-specific models in this Chapter 6 execution block.

- **Section 121:** added an explicit Premier decision enumeration and conditional model for initial assent or reconsideration, mandatory assent where reservations are fully accommodated, the alternative of assent or Constitutional Court referral where they are not, and mandatory assent following a Constitutional Court finding of constitutionality. Added theorem anchors for the principal transitions.
- **Section 122:** separated eligibility from judicial discretion. Eligibility now explicitly requires applicants to be provincial legislature members, a non-zero legislature denominator, at least 20 per cent support (`applicants * 5 ≥ total members`) and filing within 30 days of assent. Interim suspension and costs have separate, proved precondition pairs.
- **Section 123:** represented commencement as the Act's specified effective day when present, otherwise the publication day. Prompt publication and assent/signature remain explicit predicates.
- **Section 124:** separated the signed copy's conclusive evidentiary status from the obligation to entrust it to the Constitutional Court after publication.
- **Ledger synchronisation:** updated all 15 indexed clause rows across Sections 121–124 in the Chapter 6 audit and remediation queue. All remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- **Ontology review:** no new top-level concepts were needed. The decision, eligibility, commencement and custody structures refine existing provincial legislative-process concepts.

**Validation status:** Lean CI and repository guards have not yet been confirmed for this increment. The models formalise the stated conditions; they do not prove actual constitutional compliance, factual inputs, the exercise of judicial discretion, or the current legal effect of amendment and commencement instruments. Section 120's Seventh Amendment reconciliation gate remains in force. Independent legal review remains outstanding.


## Sections 125–127 — provincial executive authority and Premier functions (20 December 2026)

- **Section 125:** added theorem anchors for vesting in the Premier, joint exercise with the Executive Council, the administrative-capacity condition, national assistance in capacity development, the 30-day NCOP dispute deadline, exclusive implementation of provincial legislation, and conditional compliance with a provincial constitution.
- **Section 126:** added separate theorem anchors for the enabling-Act source, municipal agreement, consistency with the enabling Act and effectiveness upon Premier's proclamation.
- **Section 127:** proved membership of each of the six enumerated Premier-function classes in the closed catalogue. The catalogue is expressly not treated as exhaustive of powers conferred elsewhere by the Constitution or legislation.
- **Ledger synchronisation:** refreshed the Lean declaration mapping for all 27 indexed audit and remediation records across Sections 125–127. No synthetic clause rows were introduced.
- **Validation repair:** CI for the previous Section 119–124 increment had compiled all 37 Lean targets but failed at the remediation queue because the Section 119 currency-status cell contained explanatory prose rather than the required HISTORICAL_SOURCE_ONLY value. Corrected that cell, aligned the Section 119 audit assessment with the clause-specific model, and retained the outstanding current-law and independent-review work in the remediation field.
- **Legal status:** all affected records remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. No assertion is made about current-law currency, factual compliance, the operation of provincial implementing legislation or judicial interpretation.

**Validation status:** Lean formalisation and all repository guards passed in CI run [50548984019](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50548984019) after the Section 119–124 currency-cell repair and the Section 127 declaration-order correction. All 37 Lean build targets completed successfully. Deployment also succeeded in run [50548984614](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50548984614). The successful run validates the committed Sections 125–127 models and the synchronised ledger state. Current-law reconciliation and independent legal review remain outstanding.


## Sections 128–130 — Premier election, assumption, term and removal (20 December 2026)

- **Section 128:** strengthened the election model to require a judge designated by the Chief Justice to preside, Schedule 3 Part A procedure, and (for a vacancy election) a date determined by the Chief Justice with a 30-day maximum. Added theorem anchors for legislature election, member eligibility, first-sitting/vacancy triggers, presiding judge and vacancy timing.
- **Section 129:** strengthened the assumption-of-office model to distinguish the five-day deadline, the faithfulness/obedience oath or affirmation and conformity with Schedule 2. Added direct theorem anchors for each requirement.
- **Section 130(1)–(2):** added explicit term-boundary and term-limit models. The term begins on assumption and ends on vacancy or the next Premier's assumption; no more than two terms may be counted, and the partial vacancy interval is excluded where the Premier was elected to fill a vacancy.
- **Section 130(3):** added a resolution-based removal model with a non-zero legislature denominator, bounded vote count, two-thirds threshold and closed enumeration of the three constitutional grounds.
- **Section 130(4):** added a theorem anchor for the loss of office benefits and public-office disqualification following removal for serious constitutional/legal violation or serious misconduct; the inability ground does not trigger those subsection (4) consequences.
- **Ledger synchronisation:** updated all 11 indexed audit and remediation records for Sections 128–130 with clause-specific declaration mappings and operative-rule assessments. No synthetic rows were added.
- **Ontology review:** no new top-level concepts were required; the work refines existing PremierElection, PremierAssumptionOfOffice, PremierTermAndRemoval and PremierRemovalConsequences concepts.
- **Legal qualification:** models are conditional on supplied facts and do not establish the validity of an actual election, oath, term count, legislative vote or removal. All affected records remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law amendment/commencement reconciliation and independent legal review.

**Validation status:** Lean CI and repository guards are pending for this increment. No successful build is claimed until the workflow completes.


## Sections 131–136 — Acting Premier and Executive Council (20 December 2026)

- **Section 131:** strengthened the Acting Premier succession model with explicit triggering conditions (absence, inability or vacancy), ordered designation safeguards (the Premier-designated member before the Council-designated member, then the Speaker pending legislative designation), full Premier powers and the pre-assumption oath requirement. The Speaker's interim authority is now expressly required to continue until the legislature designates another member, and to cease thereafter. Added direct theorem anchors for the trigger, fallback hierarchy, powers and oath.
- **Sections 132–133:** added theorem anchors for the five-to-ten MEC range, legislative membership, Premier appointment/assignment/dismissal, responsibility for assigned functions, collective and individual accountability, constitutional compliance and full/regular reporting.
- **Sections 134–136:** added theorem anchors for continuity of the Executive Council until the successor Premier assumes office, the oath before members begin functions, compliance with the national ethics code, the prohibition on other paid work, conflict/inconsistent conduct restrictions and the prohibition on improper enrichment.
- **Formal build repair:** the previous Section 128–130 CI run exposed two Lean 4 proof-script errors in Section 130's inductive-ground proofs (attempted elimination of structure projections as variables). Replaced these with equality-case analysis and simplification. The repair is committed with this increment; successful CI is not yet claimed.
- **Ledger synchronisation:** refreshed all 20 indexed clause records across Sections 131–136 in the Chapter 6 audit and remediation queue with the new declaration mappings. No synthetic rows were added. All remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- **Legal qualification:** the models prove conditional consequences from supplied predicates; they do not determine who is lawfully designated, whether a person is conflicted, whether conduct breaches an ethics code, or whether any factual event occurred. Current consolidated-law reconciliation, relevant national/provincial implementing-law review and independent legal review remain outstanding.

**Validation status:** the earlier Section 128–130 run failed on the two Section 130 proof scripts described above. The repair and Sections 131–136 additions are committed; the updated full Lean build and repository guards must pass before these clauses are marked validated. Deployment/legal currency are separate gates.


## Sections 137–141 — Provincial executive transfers, municipal intervention and accountability (20 December 2026)

- **Section 137:** separated the two statutory transfer subjects—administration of legislation and a power/function conferred by legislation—and retained the Premier's proclamation and transfer-to-another-MEC requirements. Added independent theorem anchors.
- **Section 138:** added direct theorem anchors for the distinct temporary-assignment route, including the other MEC's absence or inability and the assignment of that MEC's function.
- **Section 139:** strengthened the intervention model across ordinary municipal executive failure, directives, assumed responsibility and its permitted purposes, written notice and 14-day period, dissolution notice and 14-day effectiveness period, mandatory budget intervention, financial-crisis recovery plans, seven-day notice and national substitution where the province fails. Corrected the dissolution model so that a dissolution can be set aside within the statutory period rather than incorrectly requiring that it never be set aside. Added theorem anchors for principal triggers and safeguards.
- **Sections 140–141:** added theorem anchors for decisions that must be written, countersignature for another MEC's assigned function, public accessibility of subordinate instruments, conditional tabling/approval and the distinct consequences of Council-only versus Premier no-confidence motions. The majority threshold is modelled as strictly more than half of all members.
- **Ledger synchronisation:** mapped 50 existing Chapter 6 audit rows and 50 remediation rows across Sections 137–141 to the formal declarations. No synthetic clause records were added. All remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- **Legal qualification:** the Lean predicates express conditional requirements; they do not establish whether a municipality has failed, whether an intervention is justified, whether a recovery plan is legally adequate, whether a decision has legal consequences, or whether a motion was validly passed. Current consolidated-law and amendment reconciliation, implementing-legislation analysis and independent legal review remain open.

**Validation status:** the first full Lean run exposed proof-projection errors in the new Section 139 theorem anchors; the Provinces module itself was the failing target. Replaced brittle nested projections with explicit conjunction destructuring and direct hypothesis application in commit `0457e9f`. A fresh full Lean run and repository guards are pending. No successful validation is claimed until that run completes.


## Sections 142–145 — Provincial constitution adoption, certification and custody (20 December 2026)

- **Section 142:** retained the two-thirds threshold against the full provincial legislature membership and added a direct theorem anchor.
- **Section 143:** separated the unconditional consistency requirement from the conditional constraints applying to provisions that establish alternative provincial structures/procedures or provide for a traditional monarch. The latter must respect section 1 values and Chapter 3 and remain within both the Schedules 4/5 competence boundary and other powers/functions conferred by the Constitution.
- **Section 144:** represented the Speaker's submission duty and split Constitutional Court certification into two independently testable requirements: compliance with section 142 procedure and whole-text compliance with section 143.
- **Section 145:** added theorem anchors for Premier assent/signature, publication in the national Government Gazette, commencement on publication or a later constitutionally specified date, conclusive evidentiary status and post-publication custody. Corrected custody from an unconditional obligation to a duty triggered by publication.
- **Section 139 validation repair:** the previous full build exposed a projection mismatch in the subsection 1(b) written-notice theorem. The notice predicate returns the written-notice and 14-day requirements together with the remaining statutory safeguards; the proof now destructures the complete result and returns the two requested components without discarding the other model conditions.
- **Ledger synchronisation:** updated all 16 existing clause records for Sections 142–145 in both the Chapter 6 audit and remediation queue. No synthetic clause rows were introduced. All remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- **Ontology review:** no new top-level concepts were required; the existing ProvincialConstitutionProcedure concept was refined to distinguish competence boundaries and the two certification tests.
- **Legal qualification:** these are conditional formal models. They do not decide whether a particular provincial constitutional provision is valid, determine the scope of provincial competence, or establish actual certification, assent, publication or custody. Current consolidated-law/amendment reconciliation and independent legal review remain outstanding.

**Validation status:** the earlier run [50550431899](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50550431899) failed in Provinces.lean on the Section 139 notice projection. The proof has been repaired and Sections 142–145 added/refined in subsequent commits. A fresh full Lean build and repository-guard result have not yet been confirmed; no successful validation is claimed.


## Sections 146–150 — National/provincial legislative conflicts (20 December 2026)

- **Section 146:** added a detailed Schedule 4 conflict model that keeps the subsection (2)(a) individual-provincial-ineffectiveness ground, subsection (2)(b) uniformity plus national norms/standards/frameworks/policies, and the six subsection (2)(c) national purposes distinct. Subsection (3)'s unreasonable-provincial-action ground is separately modelled, including both listed forms of harm. The model retains the countrywide-uniformity condition for subsection (2), the NCOP approval/deemed-approval route for laws made under an Act, the 30-day period measured from the first sitting after referral, the 30-day reasons duty after rejection, and the narrowly scoped judicial due-regard duty for disputes about subsection (2)(c) necessity.
- **Section 147:** added separate theorem anchors for constitutionally required/envisaged national legislation, section 44(2) intervention, Schedule 4 application of section 146 to provincial-constitution conflicts, and section 44(2) precedence in Schedule 5 matters.
- **Section 148:** added a direct proof anchor for national precedence where a court cannot resolve the conflict.
- **Section 149:** corrected the prior model's over-narrow assumption that national law must be the prevailing law. The non-invalidation/inoperability rule now applies to whichever legislation a court determines prevails, and inoperability is expressly conditional on the conflict continuing.
- **Section 150:** added a direct theorem anchor for the court's preference for a reasonable conflict-avoiding interpretation.
- **Audit/remediation:** updated eight existing clause audit mappings for Sections 147–150 and synchronised all 288 remediation records to their corresponding audit declarations, operative-rule assessments, unresolved gaps and legal-currency states. This repairs the queue trace drift first exposed by run [50551053392](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50551053392). No synthetic clause rows were added.
- **Section 146 source-index defect:** the generated coverage index still records the Section 146 heading as SOURCE_HEADING_MISSING_OR_DEFECTIVE ("number omitted in heading"). The detailed model is now present, but no fictitious clause-level audit rows were manufactured. Correcting the English source heading requires a reviewed source-corpus change and a corresponding pinned source-manifest update.
- **Legal qualification:** these models do not determine whether legislation satisfies a constitutional precedence ground, whether the NCOP process was validly followed, whether a real conflict is irreconcilable, or how courts should decide disputed facts and constitutional meaning. Current consolidated-law/amendment/commencement reconciliation, case-law analysis and independent legal review remain open.

**Validation status:** run [50551053392](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50551053392) successfully built all 37 Lean targets, including Provinces.lean, and passed the source, amendment, ontology, Chapter 6 and coverage checks. It failed only at the remediation-queue exact-parity guard because the Section 137 audit gap text and queue trace had drifted. The queue has now been regenerated from the audit values; a fresh complete CI run is required to verify the repair and the new conflict-law declarations.


**Follow-up validation repair:** the next run compiled the updated Lean modules but the queue guard rejected a header accidentally changed while synchronising audit values. Restored the required queue column name, `existing_lean_declarations`, in commit `9ac5e5e`. The full workflow after this schema repair is pending; do not treat the milestone as validated until it passes.


## Chapter 7 — Sections 154–160 (20 December 2026)

- **Sections 154–157:** direct proof anchors cover intergovernmental support and prior-publication/representation duties; the national and provincial municipality-establishment framework; the equitable/sustainable service division; municipal competence and assignment conditions; and proportional electoral, ward-delimitation and appointment safeguards. The Section 155(5) provincial-law duty now has its own proof rather than being conflated with service-delivery division.
- **Sections 158–160:** added clause-level proof anchors for voter-qualified citizenship, the municipal-employment exemption, national-law-dependent disqualification of other-sphere employees, section 47 disqualifications, the limited legislative-membership exceptions, other-Council membership across categories, and the bounded candidacy exception. The NCOP representative exception is restricted to a Municipal Council member who is an NCOP delegate representing local government. Section 159 proofs cover the five-year term cap, 90-day election deadline and section 139 continuity exception. Section 160 proofs distinguish mandatory Council decisions/chairperson election from permissive committee/personnel powers; existing vote, non-delegable-function, by-law, openness and participation models are mapped clause by clause.
- **Audit/remediation:** updated 43 Chapter 7 clause-audit mappings for Sections 154–160 and synchronised the corresponding 40 Chapter 7 remediation declaration traces. Existing source-lineage and coverage counts are preserved; no synthetic clause rows were introduced.
- **Ontology:** no new top-level ontology concepts were required; the existing membership, election-cycle, governance and vote structures were refined and anchored with proofs.
- **Legal qualification:** Section 158(1)(c) continues to use the source's section 47(1)(c), (d) and (e) cross-reference. B13-2026 is not treated as operative without verified enactment and commencement. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; the formal models do not determine factual eligibility, actual Council compliance or current-law status.

**Validation status:** full Lean build and repository validators passed on the corrected source, Chapter 7 audit and remediation queue in run [50558728028](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728028). The Section 155(5) proof and the refined Section 158 NCOP candidacy exception compile. The source-only build also passed in [50558728896](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728896). Documentation deployment passed in [50558761734](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558761734).


## Chapter 7 — Sections 161–164 (20 December 2026)

- **Section 161:** retained the permissive character of the provision. Provincial legislation may confer privileges and immunities, but only within the framework of national legislation; no false positive duty to legislate was introduced.
- **Section 162:** refined `MunicipalBylawPublication` to distinguish three legal requirements: publication in the relevant provincial official gazette as a precondition to enforcement; the provincial gazette's duty to publish when the municipality requests publication; and public accessibility. Added separate proof anchors for each requirement.
- **Section 163:** retained the section 76 national-Act framework and added direct proof anchors for recognition of municipal organisations and each of the three statutory participation procedures: intergovernmental consultation, NCOP representation and the section 221(1)(c) process.
- **Section 164:** added a direct proof anchor for the two permitted legislative routes for residual local-government matters, preserving the condition that the matter is not dealt with in the Constitution and that provincial legislation remains within the national framework.
- **Audit/remediation:** refined all nine numbered-clause records in Sections 162–163 to point to clause-specific proofs. Sections 161 and 164 are unnumbered source paragraphs in the pinned text and are therefore represented by semantic proof anchors and progress documentation, not fabricated numbered-clause audit/queue rows. The Chapter 7 audit remains aligned to the generated source index; the corrected audit and remediation queue validators pass with exact parity.
- **Legal qualification:** all clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. These models do not establish current legal currency, enactment of any implementing legislation, or factual compliance.

**Validation status:** the Section 161–164 Lean source build passed in [50559209272](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559209272). The corrected 103-clause Chapter 7 audit and full remediation queue passed in [50559336652](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559336652); the final documentation commit also passed Lean CI in [50559363738](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559363738), and deployment succeeded in [50559364429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559364429).

## Chapter 8 — Sections 165–168 (20 December 2026)

- **Section 165:** added six direct proof anchors separating vesting of judicial authority, judicial independence and impartiality, non-interference, state support, binding court orders and the Chief Justice's judicial leadership/norms function.
- **Section 166:** made the five constitutionally enumerated court classes explicit in a reproducible enumeration theorem, preserving the statutory character of the residual court category.
- **Section 167:** added proof anchors for Constitutional Court composition and minimum panel size, ordinary jurisdiction and leave threshold, enumerated exclusive jurisdiction, direct access/appeal leave, and the constitutional-matter definition.
- **Section 168:** added separate proof anchors for statutory composition/bench size and the bounded appellate jurisdiction of the Supreme Court of Appeal.
- **Audit/remediation:** mapped the new anchors into the existing Chapter 8 audit and remediation records for Sections 165–168. No source text or legal-currency status was changed.
- **Legal qualification:** all clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. The formalisation does not resolve current-law amendments, statutory jurisdictional allocations, judicial interpretation or factual application.

**Validation status:** the corrected full Lean build passed all 37 targets and all repository guards in [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421). Chapter 8's 124-row audit and the 1,555-row remediation queue passed exact parity; the source manifest, 243-section index, amendment audits and schedule coverage guards also passed. Website deployment succeeded in [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041).
## Chapter 8 — Sections 169–173 (20 December 2026)

- **Section 169:** added proof anchors for High Court jurisdiction boundaries and the statutory Division/seat/jurisdiction framework.
- **Section 170:** added a direct anchor for the constitutional jurisdiction limit on courts below High Court status.
- **Section 171:** anchored the requirement that court operation, rules and procedures are provided for in national legislation.
- **Section 172:** separated the mandatory invalidity consequence from discretionary just-and-equitable remedial tailoring; anchored Constitutional Court confirmation, referral, interim relief and sufficient-interest direct application conditions.
- **Section 173:** anchored the inherent process-regulation and common-law development powers of the Constitutional Court, Supreme Court of Appeal and High Court, including the interests-of-justice constraint.
- **Audit/remediation:** updated the existing Chapter 8 clause records for Sections 169–173 with direct theorem references. Source text and legal-currency statuses remain unchanged.
- **Legal qualification:** all clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. The proofs do not decide actual jurisdiction, constitutional validity, remedy appropriateness or current-law status.

**Validation status:** the Sections 169–173 additions were included in the successful full build and repository-guard run [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421), which compiled all 37 targets and passed exact audit/queue parity. Website deployment succeeded in [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041).
## Chapter 8 — Sections 174–180 (20 December 2026)

- **Section 174:** extended the appointment model with direct anchors for qualification, fitness, Constitutional Court citizenship, representivity considerations, distinct senior-judicial consultation routes, the Constitutional Court JSC nominee-list/supplementation sequence, appointment of other judges on JSC advice, and the pre-function oath.
- **Section 175:** added distinct proof anchors for acting Constitutional Court/senior appointments, the section 174(4) eligibility restriction for an acting Deputy Chief Justice, and acting appointments to other courts after consultation with the senior judge.
- **Section 176:** exposed the existing tenure and remuneration model as a direct proof anchor, retaining the non-renewable Constitutional Court term, statutory extension/discharge qualifications and non-reduction protection.
- **Section 177:** separated the removal threshold (JSC finding plus two-thirds National Assembly support and presidential removal) from the distinct JSC-advised suspension route.
- **Section 178:** added anchors for JSC membership numbers, opposition and provincial thresholds, non-appointment sitting restrictions, advisory competence, membership continuity and alternate rules. Existing deputy-alternate and same-manner proofs were retained and mapped.
- **Section 179:** added direct anchors for the single national prosecuting authority, its prosecutorial mandate and independence, ministerial final responsibility, and the National Director's mandatory policy/direction duties versus conditional intervention and review powers.
- **Section 180:** recorded the listed administration-of-justice subjects as permissive legislative options, not mandatory enactments.
- **Audit/remediation:** mapped the new anchors to the existing numbered clause records for Sections 174–180. No new source-corpus or clause-index entries were fabricated.
- **Legal qualification:** clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. The model does not establish current-law currency, actual appointment/removal compliance, prosecutorial independence in practice, or the validity of any particular prosecution.

**Validation status:** the final Lean run [50560451915](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560451915) passed all 37 build jobs. All 124 Chapter 8 clauses validated as PARTIAL / HISTORICAL_SOURCE_ONLY; the 1,555-clause remediation queue passed exact audit parity. The pinned source manifest (33 files), 243-section index, 18 amendment audits, schedule/annexure coverage, 52 Schedule 1A map references and reproducible coverage report all passed. Website deployment succeeded in [50560452292](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560452292).
- **Scope corrections:** a final source-to-model pass identified two gaps. Section 174(5)'s minimum of four Constitutional Court members who were judges at appointment is now an explicit cardinality model and theorem. Section 180 now explicitly conditions its residual legislative authority on the matter not already being dealt with in the Constitution; its examples remain permissive rather than mandatory.

These two refinements are included in the Chapter 8 audit and remediation traces. CI validation remains pending.

## Latest increment — Chapter 9, Sections 181–187 (20 December 2026)

- Expanded the Section 181 model with a duplicate-free proof for the six enumerated institutions and explicit projection of all seven common independence, protection, non-interference and accountability guarantees.
- Strengthened Section 182 by making the additional national-legislation powers an explicit part of the Public Protector function model; added proof anchors for the three core functions, the court-decision exclusion, accessibility/public-report requirements and the statutory-powers limb.
- Added a direct Section 183 proof for the seven-year, non-renewable Public Protector term.
- Strengthened Section 184 so the Human Rights Commission's additional statutory powers are represented alongside its mandatory functions; retained the seven-item annual information-request catalogue and added clause-level proof anchors.
- Corrected the Section 185 model's omission of the third primary object: recommending establishment or recognition of community councils in accordance with national legislation. The model now also represents the Commission's additional statutory powers; added proof anchors for all three primary objects and the legislation-bounded recommendation route.
- Added a proof projection for Section 186's statutory membership/appointment/term prescription and representative-composition requirements.
- Strengthened Section 187 to represent the Commission for Gender Equality's additional statutory powers and added direct mandate/power proof anchors.
- Updated all 44 existing Chapter 9 audit rows and the corresponding 44 remediation-queue traces for Sections 181–187. No source records were invented; all clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- The previous Chapter 8 documentation-only Lean and website deployment runs both passed: [Lean 50560556033](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560556033), [deployment 50560556807](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560556807). The synchronised final state passed the full 37-target Lean build, all 84 Chapter 9 audit checks, exact 1,555-row remediation parity, source/amendment/schedule/coverage guards and reproducible coverage reports in [Lean CI 50561309904](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561309904); the final documentation state also passed [Lean CI 50561337902](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561337902) and website deployment [50561338483](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561338483).
- Outstanding: full Chapter 9 semantic audit and current-law reconciliation; statutory framework and precedent review; Section 192 source-heading/numbering anomaly in the pinned English source must be resolved through provenance review, not silent source editing; independent legal review remains open.


## Schedule 6 item 16 — courts and judicial officers (20 December 2026)

- Expanded the existing bounded court-transition model into direct theorem anchors for each operative rule group in item 16: continuity of all existing courts (including traditional-leader courts) and judicial officers subject to amendment/repeal and constitutional consistency; successor identity for the former Constitutional Court and Appellate Division; High Court conversion and continuity of jurisdiction areas subject to rationalisation; qualified translation of legacy court references; and the rationalisation duty/management route after Judicial Service Commission consultation.
- Added a separate theorem for item 16(7), preserving its conditional operation on the Constitution of the Republic of South Africa Amendment Act, 2001 taking effect: the four judicial leadership office translations, continuation of existing rules/regulations/directions until amended or repealed, and Chief Justice reference translation.
- Updated the Schedule 6 item 16 audit row with the theorem anchors and explicit limits. The deleted subitems (2)(b) and (3)(b), and the insertion of subitem (7) by section 20 of the Sixth Amendment, remain amendment-provenance facts rather than invented operative rules.
- Status remains MODELLED at item level, not COMPLETE or current-law certified. Historical office-holder identities, actual commencement, context-dependent reference translation, rationalisation history and subsequent amendments remain external evidence/review tasks.
- Validation: implementation committed to master; full Lean CI and repository guards are the next acceptance gate. No new ontology concept was required; existing court, judicial-office, legal-instrument and temporal-state concepts remain applicable.


## Schedule 6 item 20 — other constitutional institutions (20 December 2026)

- Replaced the coarse incumbent-continuity field with the three categories stated in the source: commission members; members of the Reserve Bank and Pan South African Language Board boards; and the Public Protector/Auditor-General. Retained the shared amendment/repeal and constitutional-consistency qualifications.
- Made the section 75 repeal condition explicit for both the enumerated former-Constitution security provisions and the specified Volkstaat provisions.
- Split continuity of the former Volkstaat Council from continuity of its incumbent members and retained the shared qualifications.
- Corrected a substantive model defect: the former field said that former Judicial Service Commission members ceased when new NCOP delegates were appointed. Item 20(4) actually ties cessation to appointment of the new section 178(1)(i) JSC members. The model, audit and proof now use that precise trigger.
- Added six theorem anchors covering the exact eight-institution catalogue, institution/office-holder continuity, both section 75 repeal routes, the JSC membership endpoint and Volkstaat Council/member continuity.
- The source's 1998 amendment note to the Human Rights Commission entry remains a provenance fact. Item 20 remains MODELLED / NOT_A_CURRENT_LAW_AUDIT; actual appointments, repeal dates, later amendments and legal effects remain outstanding.
- Validation: committed directly to master; full Lean CI and repository guards are the acceptance gate.


## Schedule 6 item 15 — proof projection repair (20 December 2026)

- The first full Lean build after the item 16 increment exposed stale conjunction projections in three item 15 theorems. The model's compliance predicate now has only one outer conjunction, with the competence equivalence at h.2; two theorems still attempted to project h.2.2.
- Corrected the assignment-termination and two-year-lapse proofs to use the exact current predicate shape. The pre-expiry proof already used the correct h.2 projection.
- This was a proof implementation defect, not a change to the constitutional rule or its assumptions. The exact source-derived rule remains: national administrative competence requires commencement-time national administration, no provincial assignment, and a period strictly before two years.
- Full Lean CI is the acceptance gate for the repair and the item 16/item 20 additions.


## Schedule 6 item 21 — required legislation and interim rules (20 December 2026)

- Replaced the item-level partial placeholder with a dedicated `Schedule6Item21` predicate that separately represents every subitem of the source.
- Added theorem anchors for the reasonable-period enactment duty; the section 198(b) non-enforcement gate; the three-month section 199(3)(a) delay; the section 217(3) three-year deadline; the distinct rule that absence of section 217(3) legislation does not prevent implementation of section 217(2) policy; the interim provincial-legislature procedure for authorising NCOP delegation votes; and the interim continuation of municipal taxes, levies and duties previously authorised at commencement.
- The model preserves the distinction between a deadline, a restriction on enforceability and an interim allocation/continuity rule. It does not collapse them into a generic “legislation enacted” condition.
- Updated the Schedule 6 audit row from PARTIAL to MODELLED. Historical dates, the open-textured reasonable-period assessment, particular provincial procedures, municipal authorisations and later legislation remain external evidence/reconciliation tasks. This is not a current-law audit.
- CI investigation: the Lean build itself completed successfully on the preceding run. The job failed in `check-ontology.py` because MAP-032 asserted six ontology concepts not literally referenced in `Schedules.lean`. The mapping is narrowed to the six concepts actually referenced; no ontology concept was added merely to satisfy a brittle register claim.


## Schedule 6 item 22 — national unity and reconciliation (20 December 2026)

- Expanded the amnesty transition predicate to preserve every express qualifier: notwithstanding the other provisions of the new Constitution, despite repeal of the previous Constitution, deemed inclusion of the previous-Constitution amnesty provisions, the specific Promotion of National Unity and Reconciliation Act 34 of 1995 purpose as amended, and the express inclusion of that Act's validity.
- Preserved the amendment provenance of subitem (2), added by the Constitution First Amendment Act of 1997, and modelled its substitution of 11 May 1994 for 6 December 1993 independently.
- Added theorem anchors for the continuity/statutory-purpose limb and the date substitution; promoted the clause audit from PARTIAL to MODELLED.
- The model does not purport to formalise the substantive content or resolve the validity/application of individual amnesty decisions. Statutory and case-law review, subsequent legal effects and temporal reconciliation remain separate tasks; no current-law certification is made.


## Schedule coverage validator reconciliation (20 December 2026)

- The expanded item-level audit exposed a stale hard-coded allowlist in `check-schedule-coverage.py`: it still treated Schedule 6 items 15, 16 and 20 as PARTIAL even though their clause audit rows and direct theorem anchors had already promoted them to MODELLED.
- Updated the validator's expected set to include all currently MODELLED Schedule 6 items, including the newly completed items 21 and 22, and corrected its aggregate count to 22 MODELLED / six PARTIAL.
- Updated the Schedule 6 source-inventory note to reflect the expanded clause-level work. This is a validator/register consistency correction; it does not promote Schedule 6 as a whole beyond PARTIAL.


## Schedule 6 items 23–26 — Bill of Rights, public administration, disqualification and local government (20 December 2026)

- Item 23: expanded the predicate from four coarse conditions to nine source-specific conditions. The model now distinguishes the three-year enactment duty; interim section 32 access to qualifying state-held information; interim section 33 lawful/procedurally fair administrative action, written reasons (unless made public) and justifiability; and the separate lapse of sections 32(2) and 33(3). Added five theorem anchors.
- Item 24: refined the former public-administration/security transition to preserve Annexure D amendments, section 75 amendment/repeal authority, consistency with the new Constitution, Chapter 13 national and provincial service commissions until abolition by a section 75 Act, and the separate savings of former section 237(3) proclamations. Added three theorem anchors.
- Item 25: retained the exact commencement-time threshold (more than 12 months' imprisonment without the option of a fine) and made the appeal and five-year expiry paths explicit in a theorem. The proof establishes that any one of the specified endpoints defeats the transitional disqualification.
- Item 26: expanded the local-government predicate to include the notwithstanding relationship with sections 151, 155, 156 and 157; Act 209 of 1993; constitutionally consistent national amendments; all express traditional-leader identification/community/residence qualifications; the replacement municipal council endpoint; section 245(4) lapse; and the 30 April 2000 non-repeal cutoff. Added three theorem anchors.
- Promoted items 23–26 from PARTIAL to MODELLED in the clause audit and synchronized the source inventory and coverage validator. Schedule 6 now has 26 MODELLED and two PARTIAL items; the two remaining partial items are deliberately bounded, and the schedule as a whole remains PARTIAL.
- CI defect repair: the latest Lean run failed at the item 22 date-substitution proof because it projected one conjunction too far. Corrected the proof projection (five right projections reach the sixth conjunct); subsequent build is the acceptance gate.
- These are historical transition models. Enactment dates, actual election declarations, officeholder/service-commission abolition instruments, prosecution/sentence records and repeal histories remain matters for documentary reconciliation. No current-law certification is made.


## Schedule 6 items 7 and 14 — close-out of all item-level clause audits (20 December 2026)

- Item 7: added a direct theorem over the complete temporary NCOP delegation predicate. This links the verified nine-province table and 90-seat arithmetic to the first-post-election-sitting endpoint, former-senator proportional basis and nomination priority, provincial appointment, first-appointment scope, section 62(1) exception and continued application of former Senate rules where applicable.
- Item 14: reviewed the existing assignment predicate and its three theorem anchors against all six subitems. The model covers the commencement-time and functional-area gateway, proclamation/designated authority, 10-day tabling in both Houses, necessity-limited adaptations and transfers, reference conversion, prior section 235(8) assignments, both-House disapproval and savings. Promoted its audit from PARTIAL to MODELLED.
- Promoted item 7 to MODELLED and synchronized the Schedule 6 inventory and validator. All 28 Schedule 6 numbered items now have MODELLED item-level audits; Annexures A–D remain PARTIAL historical models. This does not make Schedule 6 or its annexures a current-law audit.
- Documentary reconciliation remains for historical party representation and appointments, actual assignment proclamations, tabling, resolutions, and pre-lapse legal effects.


## Schedule 6 item 7 audit-reference repair (20 December 2026)

- The first full validation after closing all 28 numbered-item audits found a stale theorem identifier in the item 7 audit register. The Lean declaration itself exists and the Lean build completed; the register incorrectly inserted `delegation` into the theorem name for the 54-permanent-delegate arithmetic proof.
- Corrected the audit mapping to the exact declaration name in `Schedules.lean`. No model, theorem, source classification or legal-status claim was changed.
- The failed validator run is [50569689881](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50569689881). The correction is committed as a single master change; the next full Lean workflow is the acceptance gate. Deployment of the preceding commit succeeded.


## Chapter 7 — Sections 151–153 source-to-model refinement (20 December 2026)

- Section 151(4): replaced the single coarse higher-sphere non-interference field with sixteen separate propositions: national/provincial actor × compromise/impediment × ability/right × exercise of powers/performance of functions.
- Section 152(2): introduced a dedicated `MunicipalObjectsDuty` for the duty to strive to achieve the five subsection (1) objects, with financial and administrative capacity as separate qualifications.
- Section 153(1): removed the section 152 capacity qualification from the developmental-duty model. The revised predicate separately represents structuring/managing administration, budgeting and planning; prioritising basic community needs; promoting social/economic development; and participation in national and provincial development programmes as distinct cumulative elements.
- Added direct theorem anchors for section 151(4), section 152(2) and the complete section 153(1) conjunction. Updated all 14 existing clause-audit rows for sections 151–153 with provision-specific model declarations and source-specific assessments.
- The chapter audit remains PARTIAL / HISTORICAL_SOURCE_ONLY; this completes the bounded textual model, not doctrinal review, current-law reconciliation or factual municipal-compliance assessment. No new ontology concepts were needed; MAP-024 now records the refined declarations.
- Validation and deployment evidence are recorded after the corresponding CI runs.


## Chapter 7 clause-remediation trace repair (20 December 2026)

- The Section 151–153 refinement compiled successfully in Lean (37/37 targets), and the source, chapter audits, ontology, amendment, schedule and coverage validators passed.
- The full workflow then failed at the final remediation-queue consistency check: the Section 151(1) queue row still listed only `MunicipalityStatus`, while the Chapter 7 clause audit had been refined to include `section151_requires_municipal_establishment_for_whole_republic`.
- Synchronized the queue row to the exact audit declaration trace. This is a register-consistency repair; it does not alter the constitutional model or promote the clause beyond PARTIAL / HISTORICAL_SOURCE_ONLY.
- The failed validation run is [50570396742](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570396742). A fresh full Lean workflow is required to confirm the repaired queue and the complete 1,555-row remediation parity.


## Chapter 7 clause-remediation gap-trace repair (20 December 2026)

- The next full Lean workflow confirmed that the earlier declaration-trace correction was incomplete: the remediation queue also retains an exact copy of each clause audit's `unresolved_gap` field.
- Updated the Section 151(1) queue entry to match the Chapter 7 audit's current unresolved-gap wording exactly. The queue checker compares declaration, gap and legal-currency traces byte-for-byte; this repair addresses the identified gap-trace drift only.
- Lean compilation and all preceding source, chapter, ontology, schedule and coverage checks completed before the queue checker failed. The failed run is [50570615281](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570615281). Deployment succeeded on the same revision.
- A fresh full validation is the acceptance gate. Section 151(1) remains PARTIAL / HISTORICAL_SOURCE_ONLY; no legal-completion claim is made.


## Chapter 7 Section 151(2) remediation-trace correction (20 December 2026)

- Inspection of the three consecutive full Lean failures showed that the earlier repairs had targeted Section 151(1), while the validator's actual failing key was Section 151(2) (source line 10).
- The Section 151(2) chapter audit had already been refined to identify `section151_vests_municipal_authority_in_council`; the remediation queue still named only `MunicipalityStatus` and retained generic gap text.
- Synchronized the queue declaration, unresolved-gap and legal-currency fields to the canonical Chapter 7 audit row. This is a traceability repair only; Section 151(2) remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Failed validation runs: [50570789909](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570789909), [50570795258](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570795258), [50570798304](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570798304). Each reached the final queue checker after Lean compilation and preceding validators.
- A new full validation is required; no green status is claimed.


## Chapter 7 Section 151 remediation parity repair (20 December 2026)

- The full Lean run [50571096661](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50571096661) built all 37 Lean targets and passed the preceding source, chapter, ontology, amendment, schedule and coverage validators, then failed at the clause-remediation checker on Section 151(3).
- The preceding targeted repairs had corrected only individual Section 151 rows. The checker exposed a broader register-drift pattern across Section 151: the queue's declaration, unresolved-gap and legal-currency fields must mirror the Chapter 7 audit exactly.
- Reconciled all four Section 151 queue entries (clauses 1–4) against their canonical audit rows in one operation. This is traceability parity, not a change to constitutional semantics or legal status; all four remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- The previous revision's deployment succeeded ([50571097295](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50571097295)). A new full Lean run is required to establish whether other chapter rows contain similar drift.


## Schedule 6 Annexure A — party lists and seat split (20 December 2026)

- Added an item-level party-list model for Annexure A items 1–3. It represents party registration and contestation, national-legislation-compliant list preparation, the candidates' fixed party-preference order as an ordered Lean list, and the cap of one candidate per Assembly seat.
- Added a distinct seat-split model for item 2. It requires equal regional and other-half seat allocations, makes the second-half source track whether a national list was submitted (otherwise regional-list fallback), and records the evidential basis for regional reservations.
- Added kernel-checked theorem anchors for the candidate cap, equal split and regional-list fallback. Updated the Schedule 6 Annexure A audit row to identify the new declarations and sharpen the remaining gaps.
- Existing quota, regional allocation, designation, supplementation, vacancy and membership models remain targeted coverage; Annexure A therefore remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE. This work does not certify historical election conduct or present-day legal effect.
- Validation is pending on the new Lean workflow; compilation and the repository's full audit/queue checks remain the acceptance gate.


## Chapter 7 remediation queue full-chapter reconciliation (20 December 2026)

- Run [50571459862](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50571459862) confirmed that the earlier Section 151-only parity repair advanced the checker to a further mismatch at Section 152(1). This demonstrates the drift is not confined to Section 151.
- Reconciled declaration, unresolved-gap and legal-currency fields for every Chapter 7 remediation-queue row against its matching canonical Chapter 7 clause-audit record, rather than continuing one-clause-at-a-time repairs. 85 rows were changed.
- This is a mechanical audit/queue parity repair; it does not change Lean propositions, source interpretations or legal-currency classifications. The full Lean workflow on the current source revision remains the acceptance gate.


## Schedule 6 Annexure A — items 4–13 and Lean proof repair (20 December 2026)

- Inspected failed Lean run [50571514514](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50571514514). The new party-list theorem had an invalid conjunction projection and the fallback theorem rewrote the wrong conjunct; both proof errors are corrected directly.
- Added item-level provincial-list and section 105 seat-determination model (items 7–8); Commission designation, duplicate-candidacy resolution and publication timing (item 9); and continuity model for permanent NCOP appointment, one-off supplementation within 12 months at list end, original-list vacancy succession, written Speaker nomination, party-membership cessation, party-name changes and enabling-legislation accommodations (items 10–13).
- Existing quota/allocation structures cover items 4–6. Updated Annexure A audit declarations, coverage and residual-gap text. Items 14–16 (deletions and definitions) still require explicit item-level treatment or clear source-level audit mapping.
- Annexure A remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE. A fresh Lean run is required to verify proof repair and all validators.


## Schedule 6 Annexure A — items 14–16 and validation repair (20 December 2026)

- Completed explicit item-level treatment of the remaining Annexure A amendments: item 14 deletes former item 24; item 15 replaces the “Commission” definition with the section 190 Electoral Commission reference and inserts “new Constitution”; item 16 deletes former item 26.
- Added a dedicated editorial-amendment structure and theorem anchors, keeping these as historical source-edit operations rather than asserting current legal effect.
- The prior CI failure exposed two defects in the preceding Annexure A work: an unrelated Schedule 2 theorem body had been overwritten, and the candidate-count field was encoded with an invalid dependent field shape. Restored the Schedule 2 theorem from its own validity conjunction and represented the candidate-count condition explicitly as a proposition in the party-list validity predicate.
- Annexure A remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE. Historical legal effect and later electoral-law interaction remain outside this formal source model.
- Fresh Lean validation is required; no passing status is claimed until CI completes.


## Schedule 6 Annexure B — item-level national GNU formalisation and Lean repair (20 December 2026)

- Inspected failed Lean run [50572148507](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50572148507). The build reached the Schedules target and isolated one invalid projection in the Annexure A item 16 theorem. Corrected the right-associated conjunction projection; the previous deployment had succeeded ([50572149102](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50572149102)).
- Decomposed Annexure B's broad model into separate structures for the seven presidential consultation subjects; Executive Deputy President designation, fallback, membership choice, powers, vacancies and transitional tenure; Cabinet composition limits and participating-party threshold; portfolio governance, consensus and decision precedence; and Deputy Minister delegation plus ministerial accountability and Cabinet-policy compliance.
- Added theorem anchors for the consultation scope, 80-seat designation threshold and Cabinet composition limits. Existing quota/surplus arithmetic remains separately modelled.
- Updated the Annexure B audit row and retained PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE. No claim is made about historical political events or current executive-government law.
- Fresh full Lean and deployment workflows are the acceptance gate for this commit.


## Schedule 6 Annexure C — provincial GNU formalisation and CI queue repair (20 December 2026)

- Inspected failed Lean run [50572582145](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50572582145). The Lean build itself completed all 37 targets; the workflow failed at the clause-remediation queue validator because the Section 151(1) queue declaration trace had drifted from the canonical Chapter 7 audit. Reconciled that queue field to the audit's current clause-specific declarations; no legal semantics or work status were changed.
- Extended Annexure C beyond the earlier summary predicates. Added separate source-bounded structures for section 132(1)–(4) Executive Council composition, the 10% opt-in threshold, section 91(9) quota application, party-qualified appointments, variation, termination and vacancies; section 132(5)–(8) consensus, decision precedence, portfolio consequences, presiding and effective-government balance; and section 136(3)–(6) individual/collective accountability, Council policy, Premier directions and consultation before removal.
- Added theorem anchors for the detailed governance and accountability predicates. Reused the existing quota/surplus arithmetic rather than duplicating it.
- Updated the Annexure C audit row. It remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE: actual provincial appointments and events, the historical expiry trigger, and later legal survival/current effect are not established by this model.
- Ontology impact reviewed: no new reusable ontology concept or relation is introduced; the work refines existing institution, party, portfolio, appointment, accountability and policy concepts.
- The prior website deployment passed ([50572582672](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50572582672)); the fresh Lean run for this commit is the acceptance gate.


## Schedule 6 Annexure D — provision-level former-Constitution amendment model (20 December 2026)

- Diagnosed the failed Lean workflow for commit 5986284. The Lean compiler completed all 37 targets; the failure was the Section 151(1) remediation queue's unresolved-gap trace, not a Lean proof failure. The earlier repair had updated the declaration trace but not the unresolved-gap trace. Both queue fields are now synchronized to the canonical Chapter 7 audit; the validator remains unchanged.
- Decomposed Annexure D's seven amendments into bounded models: national commissioner directions/functions and provincial public-order deployment; provincial commissioner subordination to section 218; former armed-force personnel-list and political-organisation transitional conditions; Defence Force mandate and public-service/security-service continuity; the President's historical review commission and its date/scope/remedy conditions; national/provincial administration rationalisation and cooperation; and devolution of former-force assets, rights, duties and liabilities subject to law and ministerial directions.
- Added theorem anchors for national policing, historical review, rationalisation and former-force devolution. Retained the existing seven-section amendment inventory.
- Updated the Annexure D audit and this progress record. Annexure D remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE: source text describes amendments to the former 1993 Constitution; actual eligibility, appointments, commission decisions, institutional rationalisation and transfers are historical/factual questions, and no present-day effect is inferred.
- Ontology impact reviewed: no new ontology primitive required; models refine existing policing, public service, defence, appointment, commission, asset and liability concepts.
- Fresh Lean and deployment workflows are the acceptance gate for this commit.


## Section 151(1) queue-gap trace correction (20 December 2026)

- The full Lean workflow for Annexure D commit 9c36e25 completed all 37 Lean targets and every preceding source, chapter, ontology, schedule and coverage check, then failed because the Section 151(1) remediation queue's unresolved-gap field contained the audit summary rather than the canonical unresolved-gap text.
- Corrected the queue's unresolved-gap field to the exact Chapter 7 audit value. The declaration trace, legal-currency status, constitutional model and PARTIAL classification are unchanged.
- The Annexure D commit therefore remains unaccepted by full CI until a fresh workflow passes. The Annexure E source file is not present in the repository's English source corpus; no Annexure E model is inferred or fabricated.


## Section 151 full-clause remediation trace reconciliation (20 December 2026)

- Inspected the failed Lean run [50574077350](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50574077350). The Lean build completed all 37 targets and all preceding validators passed; the queue validator then identified a declaration-trace mismatch at section 151(2).
- Compared all four Section 151 queue records against the canonical Chapter 7 clause audit. Corrected clauses 1–4, including declaration lists, unresolved-gap statements and legal-currency fields, to match their exact clause-level audit records. This supersedes the narrower earlier note that only clause 1 required correction.
- This is a complete four-clause metadata reconciliation, not a change to Lean semantics or legal conclusions. All four remain PARTIAL / HISTORICAL_SOURCE_ONLY. The full Lean workflow is the acceptance gate.
- Annexure E remains out of scope: no English source file exists for it in this repository. Continue with evidence-backed audit and formalisation of the actual source corpus rather than creating a speculative annexure.


## Section 151 queue field-mapping correction (20 December 2026)

- The full Lean workflow for commit `69c6110` built all 37 Lean targets and passed every preceding source, chapter, ontology, schedule and coverage guard, but the remediation-queue validator still failed at Section 151(1) `unresolved_gap` parity.
- Root cause: the four Section 151 queue rows had copied the Chapter 7 audit's `operative_rule_assessment` into the queue's `unresolved_gap` column, and the audit's `unresolved_gap` into `legal_currency_status`. Earlier reconciliation had matched the wrong values rather than the queue schema's actual fields.
- Corrected all four rows: queue `unresolved_gap` now carries the exact audit `unresolved_gap`; queue `legal_currency_status` is `HISTORICAL_SOURCE_ONLY`. Retained the queue's separate operative-rule assessment and all work statuses. No Lean semantics or legal conclusions changed.
- The next full workflow is the acceptance gate. All four Section 151 clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Full remediation-queue audit-trace reconciliation (20 December 2026)

- The full Lean workflow for commit `2090b80` built all 37 Lean targets and passed source, chapter, ontology, schedule and coverage guards, then failed the remediation queue validator at Chapter 7, section 152(1), declaration-trace parity.
- Compared all 1,555 PARTIAL queue entries against the canonical audits for Chapters 1–13. The repository-wide comparison found 86 stale metadata fields across 80 rows: 78 declaration traces, 8 unresolved-gap traces and 0 legal-currency traces. All discrepancies were in Chapter 7; other chapters were already in parity.
- Reconciled those fields directly from the matching canonical Chapter 7 audit records. Preserved operative-rule assessments, required remediation, completion gates and work statuses. No Lean model semantics or substantive legal classifications changed.
- The queue retains one-to-one cardinality with the 1,555 PARTIAL audit entries. A fresh full Lean workflow is required to establish validator acceptance; no pass is claimed yet.


## Chapter 7 — Section 156 permissions separated from duties (20 December 2026)

- Corrected the municipal-competence model so Section 156(2)'s by-law authority and Section 156(5)'s incidental-power entitlement are represented as permissions, not mandatory acts required for a municipality to satisfy the competence predicate.
- Separated the competence basis and matter-scope condition from the distinct condition that a particular power is reasonably necessary or incidental to effective performance. Added direct theorem anchors for the by-law authority and conditional incidental-power right.
- Updated the Section 156(2) and 156(5) clause audit and their remediation-queue traces to state the permission/duty distinction and the remaining interpretive/factual limits. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY; no claim is made about any particular municipality or by-law.
- Full Lean build and repository validators are the acceptance gate.


## Section 156 validation follow-up (20 December 2026)

- The Lean build itself completed successfully (37/37 targets), and all source, chapter, ontology, amendment, schedule and coverage checks passed for commit `63e8f7b`.
- The workflow failed at the final remediation-queue validator because the Chapter 1, section 3(2) queue row (`en/01.md:33`) had been overwritten with Section 156(2) wording. This is an unrelated trace-corruption defect, not a Lean compilation or Section 156 proof failure.
- Restored that queue row's operative-rule and unresolved-gap fields verbatim from the canonical Chapter 1 clause audit. Preserved its declaration, historical-source status, remediation plan, completion gate and OPEN work status. The Section 156 clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY; a fresh full workflow is required.


## Remediation trace integrity repair after Section 156 refinement (20 December 2026)

- The Section 156(2)/(5) Lean changes compiled successfully (37/37 targets), but run [50576316040](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50576316040) exposed remediation-trace corruption at Chapter 1, section 3(2). Further reconciliation showed the same Section 156 wording had propagated into unrelated queue records and twelve unrelated Chapter 7 audit rows.
- Reconstructed the four mirrored queue fields (declarations, operative-rule assessment, unresolved gap and legal-currency status) against the corresponding chapter audit for all 1,555 PARTIAL records. Corrected 585 field mismatches; all 1,555 records matched a canonical source row, with no unmatched keys.
- Restored the twelve unrelated Chapter 7 audit rows from the preceding verified audit snapshot. Retained the two intended Section 156(2)/(5) audit refinements from the current model and kept both clauses PARTIAL / HISTORICAL_SOURCE_ONLY.
- No legal classifications, remediation plans, completion gates or work statuses were upgraded. The next full CI run is the acceptance gate for this repair.


## Chapter 7 — Section 157 composition and municipal voting (20 December 2026)

- Bound section 157(1)'s elected, nationally authorised appointed, and mixed Council-composition routes in one predicate. Elected members require the subsection (2)–(3) electoral framework; appointed members require national legislative authority and fair representation of the appointing Council's parties and interests.
- Added direct proof anchors for each composition route and non-empty Council composition. Added a separate section 157(5) proof anchor exposing the requirement that a voter be registered on the relevant municipality's segment of the national common voters roll.
- Updated the two clause-audit and remediation rows. Both remain PARTIAL / HISTORICAL_SOURCE_ONLY: actual membership, implementing legislation, roll accuracy and election administration are not established by the formal model.
- Full Lean and repository validation pending.


## Section 157 build correction and Section 158(3) vacancy formalisation (20 December 2026)

- CI for commit `1a7114c` built the other targets but failed in `LocalGovernment.lean`: the Section 157 composition predicate referenced `MunicipalCouncilElectoralSystem` before that structure was declared. Moved the predicate below the electoral-system declaration, preserving its semantics.
- Added a dedicated `MunicipalCouncilVacancy` model for Section 158(3). It separates an existing vacancy, the national-legislation filling procedure, and the act of filling under that procedure. Added a direct conditional proof anchor.
- Removed the vacancy-filling field from the membership-eligibility structure: vacancy procedure is not an individual eligibility condition. Updated the Section 158(3) audit and queue records accordingly.
- Section 158(3) remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not identify or validate the applicable statute, prove commencement, or establish facts about a particular vacancy. Full CI validation is pending.


## Section 160(1) mandatory duties and permissive powers (20 December 2026)

- Corrected the Section 160(1) governance model: Council decision-making and election of a chairperson remain mandatory; election of committees is permissive and subject to national legislation; employment of personnel is permissive and limited to personnel necessary for effective performance.
- The previous predicate incorrectly required committee-election authority and personnel-employment necessity as conditions of every valid Council. The revised predicate instead constrains those actions only when undertaken.
- Added separate proof anchors for the two mandatory duties and the two conditional permissions. Updated the Section 160(1) clause audit and remediation record.
- The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not resolve detailed national committee legislation, staffing facts or the validity of particular institutional acts. Full validation pending.


## Section 160(1) CI correction (20 December 2026)

- The first validation of commit `912a445` exposed a source-integration defect: the new Section 160(1) proof anchors duplicated declarations already present beside the governance structure, and a second aggregate theorem referred to a field name removed by the revised structure.
- Removed the redundant late declarations. Retained the canonical proof anchors adjacent to the structure, including the mandatory Council decision and chairperson duties and the conditional committee/personnel constraints.
- This is a Lean declaration/field-reference correction; it does not alter the intended legal model. The corrected commit requires a fresh full CI run.


## Section 160 audit-to-model reconciliation (20 December 2026)

- The corrected Lean source compiled successfully in CI, but the Chapter 7 audit gate then found two stale proof-anchor references in the Section 160(1)(c) and (d) audit rows.
- Reconciled those rows to the canonical conditional proof anchors: committee election requires national authorisation; personnel employment is limited by necessity for effective performance.
- The remediation queue already referenced these canonical declarations and required no change. This was a traceability defect, not a further change to the legal model.
- The failed run therefore confirms Lean compilation but not a complete repository validation. A fresh full CI run is required after this audit correction.


## Section 161 privilege provision audit coverage (20 December 2026)

- Identified a Chapter 7 coverage omission: Section 161 had a Lean model and proof anchor but no corresponding clause-audit or remediation-queue record.
- Added the missing Section 161 audit and queue entries, linked to `MunicipalCouncilPrivilegeFramework` and `section161_provincial_privileges_require_national_framework`.
- The assessment preserves the provision's permissive character: provincial legislation may provide privileges and immunities, but must remain within the national legislative framework. It does not imply a duty to legislate.
- Recorded the remaining legal work: identify and reconcile the operative national framework and provincial enactments, including commencement and scope. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Queue/audit parity and full CI validation are pending.


## Section 160 remediation-queue trace correction (20 December 2026)

- The next full CI run confirmed that the Chapter 7 audit now referenced the canonical Section 160(1)(c) and (d) theorems, but the mirrored remediation-queue rows still carried the removed aggregate theorem name.
- Updated both queue declaration references to match the audit and the Lean source. This restores exact audit/queue declaration trace parity for those clauses.
- The missing Section 161 audit and queue coverage was added in the preceding commit. Both changes now await validation together.


## Section 161 scope correction and Chapter 7 audit reconciliation (20 December 2026)

- The first validation after adding a Section 161 audit row showed 104 audit records against 103 indexed Chapter 7 clauses. Inspection of the generated source index and audit gate established the scope distinction: Section 161 is an unnumbered section-level provision, not a numbered clause record in the 103-clause inventory.
- Removed the misclassified Section 161 row from the clause audit and its mirrored clause-remediation queue. This does not remove the Section 161 Lean model or proof anchor, nor does it close the substantive legal gap.
- Section 161 remains documented here as section-level coverage only: provincial legislation is permissive, and any privileges or immunities provided must remain within the framework of national legislation. Identification, commencement, scope and application of the relevant legislation remain open.
- The Chapter 7 clause audit and queue now retain the exact indexed clause scope. Full validation is required on this correction; no CI success is claimed in advance.


## Section 161 statutory framework and authority reconciliation (20 December 2026)

- Reconciled the constitutional permission in section 161 with section 28 of the Local Government: Municipal Structures Act 117 of 1998. The national framework requires provincial legislation to provide minimum freedom-of-speech and immunity protections, subject to Council rules, and supplies an interim default for all Municipal Councils in a province until provincial legislation is enacted.
- Expanded the Lean model with MunicipalCouncilPrivilegeMinimums and separate proof anchors for the enacted-provincial-law minimums and the interim statutory protection. The earlier generic framework model remains as the high-level constitutional constraint.
- Added bounded Constitutional Court authority records for Swartbooi [2003] ZACC 25 and Dikoko [2006] ZACC 10. The record distinguishes the protection for full-Council deliberations on legitimate Council business from the questions Dikoko left open concerning activity outside Council/committee proceedings and executive functions.
- Updated the case-law register validator to expect 21 authority records: 13 targeted propositions, one interpretive-lineage model and seven initial references. No authority is represented as fully integrated.
- Remaining work: inventory provincial privilege legislation and verify enactment, commencement and amendments province by province; complete subsequent-treatment review; and assess any particular privilege claim against the statutory and judicial limits. No current-law or factual-compliance conclusion is claimed.


## Section 163 procedural-duty interpretation (20 December 2026)

- Reviewed the Section 163(1) source text and the existing OrganisedLocalGovernment model and proof anchors.
- The mandatory constitutional duty is imposed on Parliament: a section 76 Act must provide for recognition of national and provincial municipal organisations and determine procedures through which local government may consult, designate NCOP representatives and participate in the section 221(1)(c) process.
- The word “may” qualifies the participatory acts available to local government. It does not convert those acts into three unconditional duties to participate. The existing model correctly requires the procedures to be established while not representing actual exercise of every procedure as a validity condition.
- Added an explanatory Lean comment to preserve this actor/modality distinction. Existing clause-level proof anchors remain unchanged; Section 163 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and amendment reconciliation, provincial/national implementation evidence and independent review.


## Section 163 documentation build correction (20 December 2026)

- The first CI run after adding the Section 163 actor/modality comment found two adjacent Lean documentation comments before the same declaration. Merged them into one declaration comment; no theorem or legal model semantics changed.
- A fresh full CI run is required for the corrected source.


## Section 161 provincial enactment inventory — first source pass (20 December 2026)

- Created a nine-province register. The first source pass positively identifies North West Municipal Structures Act 3 of 2000, section 3, and Western Cape Privileges and Immunities of Councillors Act 7 of 2011, sections 2–4.
- Dikoko [2006] ZACC 10 confirms the North West Act's existence and the substance of section 3. The provincial index also identifies North-West Municipality Structures Amendment Act 4 of 2000; whether it amended section 3, and the original Act's commencement instrument, remain unverified.
- The Western Cape Act is recorded as assented 12 December 2011, published and commenced 13 December 2011. The available consolidated-version metadata states coverage through 10 October 2025. The official Gazette and complete amendment chain still require reconciliation.
- No province-specific enactment was identified in the reviewed sources for Eastern Cape, Free State, Gauteng, KwaZulu-Natal, Limpopo, Mpumalanga or Northern Cape. This is explicitly a search result, not proof that no enactment exists. Swartbooi records only the historical Free State position at the time of the 2000 resolutions.
- Added a dedicated register validator and wired it into the Lean CI workflow. The guard requires exactly one row for each province and rejects treating an unverified absence as an established fact.
- Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Outstanding: authoritative provincial Gazette texts, commencement notices, amendments/repeals, and subsequent judicial treatment. No province-by-province current-law conclusion is claimed.


## Section 161 inventory validation correction (20 December 2026)

- The first CI execution reached the new register guard and correctly rejected the Free State row because its enactment-description field did not use the same explicit NOT IDENTIFIED IN THIS REVIEW wording as the other unverified provinces.
- Corrected the row to distinguish the historical 2000 non-commencement evidence from the unresolved present-day position.
- Recorded a conflicting Western Cape Department annual-report Act number (Act 2 of 2011) against the primary Act/Gazette and Provincial Legislature evidence identifying Act 7 of 2011. The register follows the primary-source identification and preserves the discrepancy for reconciliation.


## Section 161 provincial Gazette discovery audit (20 December 2026)

- Ran a second source-discovery pass against the national statutory framework, the public SAFLII provincial-Gazette index, official Western Cape Gazette archive information, and legal-library descriptions of the Sabinet provincial Gazette and legislation collections.
- Confirmed the practical distinction between public discovery and exhaustive source verification: SAFLII provides province-specific Gazette collections, while Sabinet describes comprehensive provincial Gazette and point-in-time legislation coverage; the latter is subscription access and was not available for a full corpus search in this pass.
- Located the Western Cape Government's official Gazette archive page, including year/month groupings for 2011, but did not retrieve the exact Gazette 6937 issue PDF. The Western Cape Act's commencement remains supported by the available Act/version metadata, not by a newly verified official issue scan.
- No new province-specific municipal councillor privileges enactment was positively identified. The seven provinces therefore remain NOT_IDENTIFIED_IN_REVIEW, not confirmed non-enactment. North West's original/amending Act and commencement chain also remain open.
- Expanded the provincial register's source trail and unresolved-work descriptions to identify the Gazette discovery routes and the precise source-access limitations. Expanded the current-law audit and milestone record accordingly.
- No province-by-province section 28(2) fallback conclusion is drawn. Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY; the next decisive step is a systematic province-specific Gazette/legislation database search followed by primary Gazette retrieval.


## Section 161 provincial enactments — third source pass (20 December 2026)

- Reopened the province-by-province Gazette search and identified three additional provincial enactments, materially correcting the earlier seven-province search result.
- Gauteng: retrieved Gauteng Provincial Gazette Extraordinary Vol. 8 No. 90 (8 April 2002), Premier's Notice 7, publishing Privileges and Immunities of Councillors Act 1 of 2002. Recorded assent, publication and the substance of s 2(1)–(7), including the unlawful-act exclusion and arrest/service protections. Amendment/repeal/current consolidation remain open.
- Free State: retrieved the official Provincial Gazette No. 50 (2 August 2002), Act 2 of 2002. Section 2's protections are qualified by a public-interest requirement. Swartbooi [2003] ZACC 25, para 9 fn 7, expressly confirms publication and commencement on 2 August 2002, and that the Act was not yet in force for the 2001 events in that litigation. Recorded the compatibility question without reaching a validity conclusion.
- Northern Cape: identified Act 7 of 2000 through the provincial original-legislation index and independent reference in 2016 Constitutional Court heads of argument. A UFS-hosted provincial Gazette reproduction provides corroborating title context but not the Act text. Title variants, exact privilege provisions, commencement and current status remain unresolved.
- Revised the inventory: five provinces now have identified enactments (Free State, Gauteng, Northern Cape, North West and Western Cape); four remain NOT_IDENTIFIED_IN_REVIEW (Eastern Cape, KwaZulu-Natal, Limpopo and Mpumalanga). The four are not treated as proven non-enactment.
- Updated the nine-province register, current-law source audit and milestone record. The register continues to distinguish enactment identification from current legal status.
- Section 28(2) is confirmed historically as operative in Free State for the 2001 events litigated in Swartbooi and as ceasing to be the applicable interim rule once the Free State Act commenced on 2 August 2002. No present-day province-by-province fallback conclusion is made because current repeal/amendment status remains open for the identified Acts and absence is unproven in the other four provinces.
- Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Next work: retrieve the Northern Cape Act itself; obtain the current provincial consolidations and repeal/amendment histories for the five identified enactments; investigate the four remaining provincial Gazette collections.


## Section 161 municipal-by-law false-positive screening (20 December 2026)

- Screened apparent Eastern Cape and KwaZulu-Natal Gazette hits to distinguish provincial Acts from municipal subordinate legislation.
- Eastern Cape Provincial Gazette Extraordinary No. 3328 (22 January 2015) contains Port St Johns municipal rules and procedures by-laws, including s 85 on privileges and immunities; this is a municipal by-law, not a province-wide provincial Act.
- KwaZulu-Natal Provincial Gazette Extraordinary No. 894 (12 February 2013) contains a Greater Kokstad Municipality by-law on powers, privileges and immunities; the Gazette classifies it as a municipal notice. It is not a province-wide provincial Act.
- Updated the register source trails and unresolved-work descriptions. Eastern Cape and KwaZulu-Natal remain NOT_IDENTIFIED_IN_REVIEW; Limpopo and Mpumalanga likewise remain unlocated. None is represented as confirmed non-enactment.
- This screening prevents a Gazette search false positive from being mistaken for province-wide section 161 implementation. The current count remains five identified provincial enactments and four provinces not identified in the review.


## Section 161 — Northern Cape Act 7 of 2000 primary-text access attempt (20 December 2026)

- Followed the Northern Cape Act 7 of 2000 entry in LegalB's original-legislation index to its dedicated version page. The page identifies an unamended version dated 18 May 2001 and provides an official-Gazette-PDF access point.
- Following that access point redirects to a LegalB subscriber-login page. The complete Act was therefore not retrieved or inspected; no privilege section, commencement clause or commencement date is inferred from the index or version metadata.
- Confirmed that the UFS-hosted Northern Cape Provincial Gazette Extraordinary No. 555 (22 September 2000) is not the Act: its relevant text is municipal-establishment material containing only a definition that refers to the Act. The 2016 Constitutional Court heads of argument independently corroborates the Act's existence and subject matter, but is not a substitute for the primary text.
- Updated the Northern Cape register row to distinguish positive enactment identification from failed primary-text access and to record the exact source-access limitation. The five-act inventory is frozen; the four unresolved provinces remain unchanged.
- **Gate remains open:** obtain the complete signed Act/original Gazette from an accessible authoritative repository, then verify title, operative privilege provisions, commencement and subsequent amendment/repeal status. Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY. No CI or legal-currency closure is claimed by this source-access pass.


## Schedule 7 repeal qualifications and savings model (20 December 2026)

- Advanced the existing eleven-Act Schedule 7 inventory; no entries were recreated or renumbered.
- Added a source-bounded section 242 repeal assessment that makes the Schedule 7 listing and commencement of the relevant constitutional provision explicit inputs, while modelling Schedule 6 preservation independently. Repeal of a listed law does not imply that every provision or effect is extinguished.
- Added section 243(4)'s corresponding-1993-provision/same-date rule, keeping the proclamation's identification as documentary evidence rather than guessing it.
- Enumerated the ten provisions whose commencement section 243(5) fixed at 1 January 1998 and modelled the continued force of corresponding/incidental 1993 provisions before that date.
- Added a separate conditional model of Interpretation Act 33 of 1957 section 12(2): previous operation and things done, accrued rights and liabilities, penalties, and pending investigations/proceedings/remedies are preserved only where the Act applies and no contrary intention appears. The model deliberately does not decide those threshold questions for any Schedule 7 Act.
- Updated all eleven Schedule 7 audit rows to link the framework and state the remaining instrument-specific work. All rows remain PARTIAL / NOT_A_CURRENT_LAW_AUDIT; no legal-currency or historical-fact conclusion is claimed.
- Primary source basis: Constitution sections 242–243 and Schedule 7; Interpretation Act 33 of 1957 section 12(2). Full CI validation is the acceptance gate.


## Section 7(1) universal rights-bearing scope and Schedule 7 build correction (20 December 2026)

- Diagnosed the failed Schedule 7 CI run from its job log. The error was a proof projection mismatch: the repeal premise yielded a conjunction, but the theorem attempted to use that conjunction as the first conjunct of its result.
- Corrected the proof to project separately the Schedule 7 listing and commencement premises while retaining the independent Schedule 6 preservation implication. The corrected Lean build passed on commit `6fe2085a8e8c58f4fb64eacd32cb9c5f6d2ea982` (workflow run `50645041000`). A duplicate workflow run for the same commit was still in progress at the time of this record; the successful run compiled the model.
- Continued Gate 2 in canonical order after reconciling the earlier Chapter 1 models. Section 7(1) was the next clause whose audit expressly recorded only section-level mapping and no clause-specific rule.
- Added a distinct, source-ordered catalogue of the three values section 7(1) names: human dignity, equality and freedom; proved its exact size and distinctness.
- Added a parameterised universal-scope model: every person within the Republic is within the rights-bearing scope of the Bill of Rights. The model deliberately does not claim that each person holds every right regardless of the holder qualifications in individual rights provisions.
- Added the universal-scope theorem, updated the section 7(1) clause audit and formalisation checklist. The row remains PARTIAL because doctrinal meaning, right-specific eligibility, current-law concordance and factual application are not settled by this textual model.
- Validation for the section 7(1) addition is pending its own CI run. No coverage totals are promoted and no claim is made that section 7 or Gate 2 is complete.


## Section 8(1) universal application and institutional scope (20 December 2026)

- Continued Gate 2 in canonical order after section 7(1). The section 8(1) audit row still recorded only section-level mapping, although the source clause supplies two determinate universal rules.
- Added a parameterised model over an abstract domain of laws: every member of that domain is subject to the Bill of Rights. This preserves the universal quantifier without deciding whether a particular instrument qualifies as law.
- Retained the four expressly named institutional classes (legislature, executive, judiciary and organs of state), added a duplicate-free proof for the catalogue, and added separate theorems for universal application and binding effect.
- Updated the section 8(1) audit row and formalisation checklist. The row remains PARTIAL because the classification of particular laws and bodies, detailed legal effect, interpretive qualifications, amendment concordance and factual application remain open.
- The section 7(1) and section 8(1) model changes have individual successful preliminary builds on their Lean source commits; the full CI runs for the final audit/documentation commits are pending. No coverage totals are promoted.


## Section 9(1) universal equality guarantees (20 December 2026)

- Repaired the prior Chapter 2 remediation-queue failure: the CI log showed the Lean build and other audit checks passed, but the queue's declaration trace had drifted from the Chapter 2 audit. Reconciled all 239 Chapter 2 queue rows against their exact audit keys and synchronised declaration, unresolved-gap and legal-currency fields.
- Continued Gate 2 in canonical order. Section 9(1) was the next clause whose audit still described only section-level mapping despite an existing coarse equality record.
- Added `Section9UniversalEquality`, parameterised over persons, with separate predicates and universal rules for equality before the law, equal protection and equal benefit of the law.
- Added projection theorems for each universal guarantee and an equivalence theorem preserving the three distinct limbs of the existing equality record.
- Updated the section 9(1) clause audit, section-level review log and formalisation checklist. The clause remains PARTIAL: the model does not resolve substantive equality doctrine, comparator/differentiation analysis, remedies, section 36 interaction, binding authority, statutory implementation, current-law concordance or factual application.
- The full CI run for the latest commit is pending. No aggregate coverage figures have been promoted.


## Section 9(2) equality content and remedial-measure permission (20 December 2026)

- Added `Section9FullEqualEnjoyment` and a projection theorem: full and equal enjoyment of a right or freedom forms part of the conception of equality. This is a normative content rule, not a factual assertion that every person enjoys every right or freedom, and it preserves right-specific scope.
- Refined `EqualityAdvancementMeasure` to distinguish person and category-of-person beneficiaries, legislative and other measures, the design to protect or advance, and disadvantage arising from unfair discrimination.
- Added the `mayBeTaken` permission and proof that a qualifying measure falls within it. The model does not turn section 9(2)'s permissive wording into a general obligation to adopt every possible remedial measure.
- Reconciled the Chapter 2 audit, section review log and remediation queue. All section 9 clause records remain PARTIAL and HISTORICAL_SOURCE_ONLY; actual enjoyment, the qualification of real measures, substantive equality doctrine, binding authority, current-law concordance and factual application remain open.
- CI follow-up: the prior run failed at the Chapter 2 audit because the section 9(1) clause-specific assessment did not also disclose that wider section-level links remain. The audit record has now been corrected to state both levels of mapping.

## Section 9(3) State prohibition and non-exhaustive grounds (20 December 2026)

- Reviewed the existing shared discrimination model before adding declarations. It already distinguished State and non-State actors, direct and indirect modes, listed and other grounds, and selected the section 9(3) or 9(4) prohibition source. Those shared declarations were retained.
- Added a clause-specific State claim with a non-empty list of grounds, direct/indirect mode, and separate occurrence and unfairness predicates. The ground domain remains open-ended, consistent with the source's use of "including".
- Added a person-indexed section 9(3) rule and a theorem deriving the prohibition for any person where discrimination occurred and is unfair. Added proofs that every claim has at least one ground and that the two modelled modes exhaust the mode type. Each claim now carries its affected person, and the person-indexed rule proves that its claim is bound to that person.
- Reconciled the Chapter 2 clause audit, section review log and remediation queue. All five section 9 clause records remain PARTIAL and HISTORICAL_SOURCE_ONLY. The model does not decide the real-world discrimination or unfairness tests, evidential burdens, analogous grounds, section 36 interaction, remedies, statutory operation, current-law concordance or factual application.
- CI diagnosis: the preceding full Lean build succeeded, but the repository guard stopped at the Chapter 2 audit's section 9(3) row because its unresolved-gap wording did not satisfy the validator's clause-specific-gap check. The section 9 rows now consistently disclose both section-level links and clause-specific residual gaps.

- Follow-up CI diagnosis: the Lean build and all chapter audits passed, but the exact-parity queue guard detected stale unresolved-gap text on the section 9(1) record. Synced declaration, gap and legal-currency fields for all five section 9 queue rows directly from their audit counterparts.


## Section 9(4) prohibition applying to persons generally (20 December 2026)

- Added `Section9FourPersonClaim` with distinct discriminator and target, a non-empty ground set, direct/indirect mode, and separate occurrence and unfairness predicates.
- Added `Section9FourPersonRule`, indexed over every discriminator/target pair, with a party-consistency invariant so claims cannot be silently reassigned to different parties. Added a theorem deriving the prohibition for any such pair where discrimination occurred and is unfair.
- Preserved the separate mandatory national-legislation duty and its existing express implementation-duty inventory proof; the new person-to-person model does not collapse that positive legislative duty into the conduct prohibition.
- Updated the Chapter 2 clause audit, section review log, remediation queue, formalisation status and progress record. All section 9 clauses remain PARTIAL/HISTORICAL_SOURCE_ONLY. The meaning and scope of person (including juristic persons), real-world discrimination/unfairness, evidential burdens, statutory adequacy and operation, analogous grounds, section 36 interaction, binding authority, current-law concordance and factual application remain open.

## Section 9(5) — multi-ground rebuttable presumption (22 December 2026)

- Reconciled the subsection's express 'one or more grounds' wording with the prior single-ground assessment. Added a set-level record whose non-empty list is typed to the subsection (3) ground catalogue.
- Added direct theorems proving the minimum-one-listed-ground condition, that no presumption arises without actual discrimination, that established fairness rebuts the presumption, and that occurrence plus failure to establish fairness yields the presumption.
- Retained the existing single-ground conversion into the section 9(3)/(4) claim model as a per-ground adapter; it is no longer presented as the complete cardinality representation.
- Updated the clause audit, review log and remediation queue; synchronised section 9 queue records with audit rows. Section 9(5) remains PARTIAL / HISTORICAL_SOURCE_ONLY pending substantive fairness doctrine, evidential burden, multi-ground causal analysis, precedent, current-law concordance and factual application.
- Validation: final combined Lean formalisation workflow [50919243101](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50919243101) passed on commit `446bafe`; all 37 Lean targets and repository guards passed, including 239 Chapter 2 audit records and exact parity for 1,555 PARTIAL remediation-queue clauses.

## Latest increment — Chapter 2, Section 10 human dignity (22 December 2026)

- Scope correction: section 9 ends at subsection (5). There is no section 9(6) in the repository's current constitutional text; the next provision after section 9(5) is section 10. Work therefore proceeds on section 10 rather than inventing a subsection.
- Added `Section10DignityGuarantee`, universally quantified over the person domain. Inherent dignity, the right to have dignity respected and the right to have dignity protected are represented as distinct predicates, not a single undifferentiated dignity flag.
- Added projection theorems for each universal guarantee and a theorem preserving respect and protection as separate entitlements. Retained the earlier compact `DignityGuarantee` record for compatibility.
- Reconciled the targeted section 10 review entry and the existing unnumbered-text record `U004` in `UNNUMBERED_TEXT_REGISTER.tsv`. The generated Chapter 2 clause index correctly excludes this unnumbered sentence from the 239 numbered clause-audit rows; the audit and remediation queue were therefore left at their canonical indexed counts.
- The case-law register already contains *Dawood and Others v Minister of Home Affairs* [2000] ZACC 8, paragraphs 35–37. The review now makes its limited status explicit: an initial authority pointer arising from immigration interference with intimate relationships, not an exhaustive dignity test or universal factual rule.
- Section 10 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Substantive thresholds, positive protective duties, horizontal application, section 7(3)/36 limitations, conflicts, remedies, later treatment and current-law concordance remain open. The combined model and repository validation passed in CI run [50919243101](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50919243101), commit `446bafe`.

- Validation correction: section 10's operative sentence is an unnumbered text record (`U004`), not a numbered clause-audit entry. The generated clause index correctly excludes it from the 239 numbered Chapter 2 audit rows. Removed the provisional extra audit/queue rows and recorded the refined model in `UNNUMBERED_TEXT_REGISTER.tsv` instead; this preserves the generated-index parity rather than altering the index artificially.
- The preceding Lean run exposed a pre-existing section 9(5) proof-direction error in the rebuttal theorem (`hFair h.2`). Corrected it to apply the negated-fairness premise to the established-fairness proof (`h.2 hFair`); fresh full validation pending.

- Follow-up validation found that the section 9(5) proof correction had been lost when the subsequent source-index reconciliation tree was based on the earlier commit. Reapplied the correction on top of the reconciled tree; the final validation run must include both the Section 10 unnumbered-text registration and the corrected Section 9(5) proof.

- Final audit reconciliation: the Chapter 2 validator requires one section-level declaration inventory to be repeated consistently across all subsection rows. Unified the five section 9 audit rows, section 9 review-log entry and corresponding remediation-queue declaration mappings to the union of the existing section 9 declarations. Clause-specific operative assessments remain distinct; this is a traceability correction, not a claim that every declaration proves every subsection.

- Chapter 2 audit guard follow-up: preserved the required disclosure that section-level model dependencies remain on every section 9 audit row, including subsection (5), while retaining each subsection's separate operative assessment. The section 9 audit and remediation queue now carry matching operative-rule text. Validation pending.

- Chapter 2 audit guard follow-up: added an explicit clause-specific semantic-gap disclosure to the section 9(5) audit record (and synchronised all five section 9 queue rows to the audit). This retains the distinction between the formal presumption and the unresolved substantive fairness doctrine. Final combined validation subsequently passed in run [50919243101](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50919243101).


## Latest increment — section 11 right-to-life scope (22 December 2026)

- Corrected the next-provision sequence: section 9 ends at subsection (5); section 10 is followed by section 11, whose operative sentence is an unnumbered source span (register record U005), not a numbered subsection.
- Added `Section11UniversalLifeRight (Person)`, making the right-holder domain and universal entitlement explicit, with `section11_every_person_has_right_to_life` as its projection theorem. The existing compact `LifeGuarantee` remains for compatibility.
- Added `section11_entire_right_is_listed_as_non_derogable`, proving that section 37(5) lists the whole of section 11 as non-derogable. This is a source-table link, not a claim that every operational question or State obligation is absolute.
- Updated the section 11 review-log entry and U005 source register record. No numbered Chapter 2 audit or remediation-queue row was fabricated for this unnumbered sentence.
- Section 11 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The scope and thresholds of positive protection, private-actor duties, risk and knowledge standards, reasonableness, remedies, later case-law treatment, current-law reconciliation and factual application remain open. *Carmichele* [2001] ZACC 22 paras 44–45 remains a contextual authority pointer, not a complete test; no strict liability or universal prevention duty is inferred.
- Validation of the final documentation/source commit is pending; no CI success is claimed until the final master commit has passed the full workflow.


## Latest increment — section 12 freedom and security of the person (22 December 2026)

- Inspected the pinned constitutional source at `en/02.md` lines 40–49 and the existing models before extending them. The prior core and detailed modules already enumerated the five section 12(1) protections and three section 12(2) integrity guarantees; this increment adds the missing universal-person semantic layer rather than duplicating those catalogues.
- Added `Section12UniversalGuarantees (Person)` in `Rights/Detailed.lean`. It distinguishes the overarching freedom-and-security right from its five included protections, and bodily/psychological integrity from its three included guarantees. Each predicate is universally quantified over persons.
- Added projection theorems for the universal freedom/security entitlement, each of the five section 12(1) protections, bodily/psychological integrity and each of the three section 12(2) guarantees. Added a combined theorem preserving the separate five-plus-three subsection grouping.
- Preserved the express public/private-source scope of the violence protection and the express informed-consent condition for medical or scientific experimentation. No factual compliance, validity of consent, or operational State duty is inferred by the type declarations.
- Updated all ten section 12 numbered audit records with the clause-specific declaration inventory and distinct semantic-gap assessments; updated the section 12 review-log entry and synchronised the ten corresponding remediation-queue records with the audit.
- Section 12 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Open issues include the meaning of arbitrariness and just cause; the scope of trial and lawful detention; positive duties concerning public/private violence; definitions and thresholds for torture and degrading treatment; reproductive autonomy and bodily control; informed-consent doctrine; section 36; remedies; legislation; binding precedent; current-law concordance and factual application.
- Validation of the final documentation commit is pending. No CI success is claimed until the complete Lean build and repository guards pass on the final `master` commit.

## Latest increment — section 13 slavery, servitude and forced labour (22 December 2026)

- Inspected the pinned source at `en/02.md` line 53 and the existing Section 13 model before editing. The repository already had three distinct prohibition constructors and a claim-level violation predicate; these were retained rather than duplicated.
- Added `Section13UniversalProhibitions (Person)` with separate person-level predicates and universal guarantees for not being subjected to slavery, servitude or forced labour. Added projection theorems for each guarantee and an explicit three-category catalogue cardinality theorem.
- The model follows the source's “No one” scope without collapsing the three legal categories. It does not invent substantive definitions, exceptions or a test for classifying facts as slavery, servitude or forced labour.
- Updated U006 in `UNNUMBERED_TEXT_REGISTER.tsv` and added a targeted Section 13 entry to `CLAUSE_REVIEW_LOG.tsv`. As Section 13 is an unnumbered operative sentence, no numbered clause-audit or remediation-queue row was fabricated.
- Section 13 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Doctrinal boundaries, statutory implementation, section 36 interaction, evidential and factual classification, remedies, binding precedent, amendment/current-law concordance and factual application remain open.
- Final source/model/documentation commit validation is pending; no CI success is claimed until the full Lean build and repository guards complete on the final commit.

## Latest increment — section 14 privacy (22 December 2026)

- Inspected the pinned source at `en/02.md` lines 55–61, the existing privacy catalogue and all five Chapter 2 audit/queue records before editing.
- The existing core model already enumerated the four express inclusions and represented their conjunction as a completeness catalogue. Retained that work.
- Added `Section14UniversalPrivacyGuarantees (Person)` in `Rights/Detailed.lean`: the general right to privacy and four separate person-level entitlements concerning searches of the person/home, searches of property, seizure of possessions and communications privacy. Added projection theorems for each and retained the four-item catalogue invariant.
- Explicitly documented the interpretive boundary: the right is not encoded as an absolute rule that every search, seizure or communications interference is unlawful. Search/seizure authority, reasonableness, communications interception regimes, section 36, statutory implementation, binding precedent, remedies, current-law concordance and factual application remain open.
- Updated the five section 14 audit records with clause-specific declarations and gaps, synchronised their remediation-queue mappings, and refreshed the section 14 targeted review-log entry. All five remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Final Lean build and repository guard validation is pending on the resulting documentation commit; no CI success is claimed before completion.

## Validation correction — review-log integrity

- The Section 13 CI run exposed a pre-existing Section 12 review-log schema defect: its legal-currency status field was absent, shifting the scope and limitations columns. Restored the explicit `HISTORICAL_SOURCE_ONLY` field.
- The review log also contained an earlier Section 13 entry and the latest incremental entry had been appended rather than reconciled. Consolidated these into one complete Section 13 record containing the new universal-prohibition declarations. The log remains one entry per section, 7–39.
- This correction is included in the final Section 14 validation cycle; prior failing CI runs are not represented as successful.
- Follow-up normalisation: the repaired Section 12 record now conforms to the exact ten-column review-log schema; the review log has 33 unique section entries covering sections 7–39.

## Section 14 Lean build correction

- CI isolated one new compile defect: the detailed module could not resolve the core-module catalogue name `section14Protections` from its namespace. The catalogue and its four-item theorem already exist in the core rights module, so duplicating that cardinality theorem in the detailed module was unnecessary.
- Removed the redundant detailed-module theorem and its declaration-map references. The four universal person-level entitlements and their projection theorems remain unchanged; the existing core catalogue continues to provide the four-category invariant.
- The next complete build will validate this correction and the review-log schema repairs.

## Section 13 review-span correction

- The Lean build completed all 37 targets on the corrected Section 14 model. The next repository guard identified that the consolidated Section 13 review record began at line 53 instead of the section heading at line 51. Corrected the review span to lines 51–53; no model declarations changed.


## Section 15 — freedom of conscience, religion, thought, belief and opinion (22 December 2026)

- Inspected the pinned constitutional source at `en/02.md` lines 63–74 and the existing core/detailed declarations, audit rows, queue entries and review log before extending the model. The five freedom categories and conditional observance/recognition structures already existed; this increment refines their universal and clause-specific semantics rather than duplicating the catalogues.
- Added `Section15UniversalFreedoms (Person)` in `Rights/Detailed.lean`, with five distinct person-indexed predicates and universal guarantees, plus five projection theorems. The model does not collapse conscience, religion, thought, belief and opinion into one undifferentiated entitlement.
- Retained the section 15(2) distinction between permission to conduct observances at state or state-aided institutions and the three cumulative conditions: appropriate public-authority rules, equitable conduct, and free and voluntary attendance. No duty to conduct observances is inferred.
- Refined the section 15(3) recognition records to refer to legislation without narrowing the source to national legislation. Marriage recognition now carries the same express consistency qualification as personal/family-law system recognition: consistency with section 15 and the other provisions of the Constitution. The two paragraph (a) subject matters remain distinct.
- The section 15(3) model preserves the provision's permissive character: it does not compel enactment or make a marriage/system automatically recognised. It records the constitutional boundary on recognition legislation.
- Updated all ten section 15 Chapter 2 audit rows with clause-specific mappings and distinct operative assessments; synchronised the ten remediation-queue rows; updated the existing section 15 targeted review-log record and the formalisation status. No duplicate review record was added. All ten remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Corrected the separate CI guard defect on Chapter 2 audit line 18 (section 9(5)): the section 9(5) assessment now also discloses that wider section-level model links remain, as required by the audit validator. The corresponding queue record was synchronised.
- Remaining work includes doctrinal scope of the five freedoms; institutional equity and voluntariness tests; the legal effects and constitutional validity of specific recognition statutes; conflicts with other rights; section 36; statutory implementation; binding precedent; current-law/amendment concordance and fact-specific application.
- Validation of the final combined model, audit, queue and documentation commit is pending. No CI success is claimed until all 37 Lean targets and repository guards pass on the final commit.


## Section 15 validation corrections

- The first Section 15 build exposed stale references to the prior `recognisedByNationalLegislation` field name after the recognition records were deliberately broadened to the source's unqualified “legislation”. Both recognition structures and their validity predicates now use the consistent `recognisedByLegislation` field; the corrected detailed module compiled successfully in the subsequent 37-target build.
- The review-log validator then showed that Section 15's review entry referenced declarations from both the core rights module and the detailed module while listing only the latter as its source file. The review entry now names both Lean files, so its declaration inventory is checked against the actual modules containing those declarations.
- The preceding full build passed 37/37 targets, but the review-log guard failed on this path declaration issue. The corrected review entry is now on `master`; the final combined workflow remains the acceptance gate.


## Section 16 — freedom of expression and audit-trace repair (22 December 2026)

- Inspected the pinned source at `en/02.md` lines 76–87 and the existing core/detailed expression declarations before extending them. The five included forms and three exclusion categories already existed; the increment adds the missing universal holder model and makes the hatred exclusion's two cumulative elements explicit.
- Added `Section16UniversalExpressionRights (Person)` in `Rights/Detailed.lean`: the general freedom of expression and five separate universal person-indexed included forms (press/media; receiving or imparting information/ideas; artistic creativity; academic freedom; scientific research), each with a projection theorem. The five inclusions are not represented as an exhaustive definition of expression.
- Refined `HatredAdvocacy.withinSection16Exclusion` in `Rights.lean` so the predicate explicitly requires both membership in the four-ground list (race, ethnicity, gender or religion) and incitement to cause harm. Added proof anchors for the conjunction and for the finite ground catalogue. Existing section 16(2) treatment of propaganda for war and incitement of imminent violence remains distinct; the existing theorem continues to establish that hatred advocacy without the harm-incitement element does not satisfy that limb.
- Updated all nine section 16 Chapter 2 audit rows with a common declaration inventory and clause-specific operative assessments; updated the existing Section 16 review entry to cover both Lean modules. The nine queue records now mirror the audit's declarations, assessments, gaps and historical-source status. All remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Systematic audit-validator repair: the preceding run built all 37 Lean targets but failed at the Section 12(1) parent audit record because the required section-level disclosure was absent. Inspection of all 239 Chapter 2 audit records found 14 rows in Sections 12 and 14 without that disclosure; added it to all affected rows and synchronised the corresponding 25 queue records (including Section 16). A second full audit found 24 rows in Sections 14–16 whose unresolved-gap field lacked the validator's required clause-specific disclosure; corrected all 24 and synchronised the queue. The full audit now has no missing section-level disclosures and no missing clause-specific gap disclosures.
- The Section 12(1) correction is the parent clause, not Section 12(1.2); the earlier progress note's identification of the child clause was inaccurate. The Section 9(5) row was not the cause of the reported validator failure; that earlier diagnosis is superseded by this correction. No constitutional semantics in Sections 9 or 12 were changed by this trace repair.
- Outstanding Section 16 work: substantive scope of expression/media/academic/scientific freedom; doctrinal tests for propaganda for war, imminence, hatred, incitement and harm; section 36 analysis; applicable legislation; binding precedent; remedies; current-law/amendment concordance and fact-specific application.
- All nine Section 16 clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY. The final combined workflow is the acceptance gate; no CI success is claimed until the updated 37-target build and all repository guards pass on the final documentation commit.


## Section 16 audit-guard final schema alignment

- The validator's clause-gap token check is case-sensitive. The first repair used a capitalised initial in “Clause-specific”, so the semantic disclosure was present but did not satisfy the literal guard. Replaced it with the exact lower-case token `clause-specific` in all 24 affected Section 14–16 audit rows and synchronised the corresponding 24 remediation records.
- This is a validator/schema wording correction only; no legal rule or model status changed. The final acceptance run must include the subsequent audit, queue and progress commits.


## Section 14 audit declaration inventory reconciliation

- The next validator pass exposed a pre-existing trace mismatch in all five Section 14 audit rows: the audit had clause-specific declaration fragments while the section review log held the canonical full declaration inventory. The validator requires exact section-level declaration parity.
- Reconciled all five Section 14 audit rows to the existing review-log inventory and synchronised the five corresponding queue rows. No Section 14 Lean semantics or legal status changed.
- Rechecked all 239 Chapter 2 audit records against the 33 section review entries: zero declaration-inventory mismatches, zero missing section-level disclosures, zero missing lower-case `clause-specific` gap disclosures, and zero queue/audit parity failures across the 1,555 queue records.


## Section 17 — assembly, demonstration, picket and petition (22 December 2026)

- Inspected the pinned source at `en/02.md` lines 88–90 and the existing detailed declarations before changing the model. The four activities were already separately enumerated, and the existing `AssemblyRight` retained peacefulness and unarmed status as cumulative conditions.
- Added `Section17UniversalAssemblyEntitlement (Person)`, indexing the entitlement by both person and one selected `AssemblyActivity`. Added universal and individual-selection projection theorems. This closes the missing person-level holder link without turning the four listed activities into a cumulative participation requirement.
- Preserved the source's exact conjunction: the selected activity must be peaceful and unarmed. The model does not infer that any particular gathering is lawful or unlawful.
- Added the missing Section 17 Chapter 2 audit and remediation-queue records for source lines 88–90, aligned the declaration inventory with the existing review-log entry, and recorded the outstanding doctrinal and legal-currency work. The source-to-model record is MODEL_SCOPE_RECONCILED / HISTORICAL_SOURCE_ONLY; doctrinal, statutory, section 36, precedent, current-law and fact-specific work remains open.
- Outstanding: authoritative tests for peacefulness and unarmed status; boundaries between assembly and the listed forms; public-order legislation and practice; section 36; binding precedent; remedies; amendment/current-law concordance; and fact-specific application.
- Final CI must validate the Lean build, audit/review/queue parity and documentation on the final commit; no acceptance claim is made before that run completes.


## Section 17 audit reconciliation and Section 18 universal holder model (22 December 2026)

- Rechecked the Section 17 source coordinates against the generated clause register and the controlling unnumbered-text register. Section 17 is a standalone unnumbered operative sentence (`clause_path=text`), already classified `MODEL_SCOPE_RECONCILED` in unnumbered record U007. It is not one of the 239 numbered Chapter 2 clause-audit records and must not be duplicated in that audit or in the PARTIAL-clause remediation queue.
- Removed the erroneous Section 17 row from `CHAPTER2_CLAUSE_AUDIT.tsv` and its corresponding queue row. The section-level review record and U007 source-to-model reconciliation remain authoritative. This corrects the earlier progress entry that described adding Section 17 to the clause audit and queue.
- Extended Section 18's existing `FreedomOfAssociation` proposition with `Section18UniversalAssociationEntitlement (Person)` and a direct theorem establishing the entitlement for an arbitrary person. This makes the source's universal holder explicit without adding citizenship, association purpose or other unstated restrictions.
- Updated U008 and the Section 18 review log to reference the person-indexed model. Section 18 remains source-modelled and historical-source-only; doctrinal scope, statutory interactions, precedent, current-law reconciliation and fact-specific application remain outside this source-text proof.
- The relevant acceptance gate is the complete Lean build and repository validators, including exact Chapter 2 audit cardinality (239) and remediation queue parity (1,555 PARTIAL numbered clauses). No CI success is claimed until the combined run passes.


## Section 19(1) — universal political-choice entitlements (22 December 2026)

- Rechecked `en/02.md` lines 98–101 and the existing section 19 model. The prior activity catalogue distinguished the three examples, but the model did not explicitly guarantee each included entitlement to every citizen.
- Added `Section19PoliticalChoiceEntitlement (Person)` with a citizen predicate, the general freedom of political choice, and three separate person-indexed entitlements: forming a political party; participating in party activities or recruiting members; and campaigning for a party or cause.
- Added four direct projection theorems, one for the general freedom and each included entitlement. The model does not turn the three activities into cumulative duties or conditions for exercising political choice.
- Updated all four section 19(1) audit and remediation records and the existing section 19 review entry. All eight section 19 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY; subsections (2) and (3), including adult-citizen electoral rights, remain distinct and are not upgraded by this increment.
- Remaining work includes statutory/electoral administration, party registration, campaign regulation, eligibility rules, binding precedent, section 36, current-law/amendment reconciliation and fact-specific application. Final Lean and repository verification is pending.


## Section 20 — universal citizenship non-deprivation prohibition (22 December 2026)

- Rechecked the pinned source at `en/02.md` line 109 and the existing conditional `CitizenshipNonDeprivation` model.
- Added `Section20UniversalCitizenshipProtection (Person)` with a person-indexed citizen predicate and an explicit prohibition on deprivation for every person satisfying that predicate. Added a direct theorem for an arbitrary citizen.
- Preserved the source's precise holder boundary: section 20 protects citizens; no parallel protection is inferred for non-citizens.
- Updated unnumbered-text record U009 and the existing section 20 review entry. The record remains MODEL_SCOPE_RECONCILED / HISTORICAL_SOURCE_ONLY; citizenship legislation, acquisition/loss/restoration rules, precedent, current-law reconciliation and factual application remain open.
- Final Lean and repository verification is pending.


## Section 21 — universal movement and citizen-specific residence rights (22 December 2026)

- Rechecked `en/02.md` lines 113–116 and the existing section-level `MovementAndResidenceRight` model.
- Added `Section21UniversalMovementAndResidenceEntitlement (Person)`, explicitly quantifying freedom of movement and the right to leave the Republic over every person, while retaining the citizen condition for entry, remaining, residence anywhere in the Republic and the right to a passport.
- Added six direct projection theorems covering each distinct entitlement. No citizenship condition is imposed on subsections (1) and (2), and no section 21 entry/residence/passport entitlement is inferred for non-citizens.
- Updated all four Chapter 2 audit and remediation rows and the existing section 21 review entry. All four remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining work includes statutory and doctrinal treatment of border control, immigration, residence and passports; lawful restrictions, section 36, binding precedent, current-law/amendment reconciliation and fact-specific application. Final verification is pending.


## Section 22 — universal citizen choice of trade, occupation or profession (22 December 2026)

- Rechecked the pinned source at `en/02.md` line 120 and the existing `TradeOccupationProfessionRight` and `TradeOccupationProfessionRegulation` structures.
- Added `Section22UniversalTradeOccupationProfessionRight (Person)` and a direct theorem establishing the free-choice entitlement for an arbitrary citizen.
- Preserved the distinction between the citizen's free-choice right and the separate permissive constitutional authority to regulate professional practice by law. The model does not infer that every regulation is valid or that a particular person may practise without satisfying applicable law.
- Updated unnumbered-text record U010 and the existing section 22 review entry. The record remains MODEL_SCOPE_RECONCILED / HISTORICAL_SOURCE_ONLY; detailed statutory/professional regulation, precedent, current-law reconciliation and factual application remain open.
- Final Lean and repository verification is pending.


## Section 23(1) — universal fair-labour-practices entitlement (22 December 2026)

- Rechecked the pinned source at `en/02.md` line 124 and the existing section 23 right catalogue.
- Added `Section23UniversalFairLabourPracticesEntitlement (Person)` and a direct theorem establishing the section 23(1) entitlement for an arbitrary person.
- The model captures the word “everyone” without inventing a substantive test for fair labour practices. Worker, employer and organisation-specific rights in subsections (2)–(4), and the permissive legislative powers in subsections (5)–(6), remain separate.
- Updated the section 23 declaration inventory and its section 23(1) audit/queue record. All fourteen section 23 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining work includes the substantive legal content of fair labour practices, labour legislation, collective-agreement facts, labour-court precedent, section 36, current-law/amendment reconciliation and factual application. Verification is pending.


## Section 23(2) — worker and trade-union rights (22 December 2026)

- Rechecked `en/02.md` lines 125–128 and the existing section 23 right catalogue.
- Added `Section23WorkerRightsEntitlement (Person)` with a worker predicate and three separately represented entitlements: forming/joining a trade union, participating in its activities and programmes, and striking.
- Added three direct projection theorems. The model does not treat the rights as cumulative conditions, define worker status, or invent a test for lawful industrial action.
- Updated all four subsection (2) audit/remediation records and the full section 23 declaration inventory. All fourteen section 23 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining work includes worker-status doctrine, union registration, strike regulation, labour legislation, collective-agreement facts, labour-court precedent, section 36, current-law reconciliation and factual application. Verification is pending.


## Section 23(3) — employer and employers' organisation rights (22 December 2026)

- Rechecked `en/02.md` lines 129–131 and the existing section 23 right catalogue.
- Added `Section23EmployerRightsEntitlement (Person)` with an employer predicate and two separate entitlements: forming/joining an employers' organisation and participating in its activities and programmes.
- Added two direct projection theorems. The model does not infer employer status, registration eligibility or a substantive test for participation.
- Updated all three subsection (3) audit/remediation records and the full section 23 declaration inventory. All fourteen section 23 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining work includes employer-status doctrine, registration rules, labour legislation, collective-agreement facts, labour-court precedent, section 36, current-law reconciliation and factual application. Verification is pending.


## Section 23(4) — trade union and employers' organisation rights (22 December 2026)

- Rechecked `en/02.md` lines 132–135 and the existing section 23 right catalogue.
- Added `Section23OrganisationRightsEntitlement (Organisation)` with separate predicates for trade unions and employers' organisations, and three distinct entitlements: determining administration/programmes/activities, organising, and forming/joining a federation.
- Added three direct projection theorems. The model uses an organisation domain distinct from the natural-person worker and employer models and does not invent legal definitions or registration criteria.
- Updated all four subsection (4) audit/remediation records and the full section 23 declaration inventory. All fourteen section 23 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining work includes organisational-status and autonomy doctrine, labour legislation, collective-agreement facts, labour-court precedent, section 36, current-law reconciliation and factual application. Verification is pending.


## Section 23(5)–(6) — permissive legislative powers and limitation conditions (22 December 2026)

- Rechecked `en/02.md` lines 136–137 and the existing collective-bargaining and union-security structures.
- Added direct proof anchors for the permissive national-legislation route and the conditional section 36(1) requirement in subsection (5), and for the collective-agreement/legislation conditions and conditional section 36(1) requirement in subsection (6).
- Preserved the constitutional text's permissive character: neither subsection compels Parliament to enact legislation or recognises a particular arrangement automatically. No enactment, validity, adequacy or factual compliance is inferred.
- Updated the two audit/remediation records and the full section 23 declaration inventory. All fourteen Chapter 2 records for section 23 remain PARTIAL / HISTORICAL_SOURCE_ONLY; the model and proof anchors are source-bounded only.
- Remaining work includes primary labour legislation, collective-agreement evidence, labour-court precedent, current-law reconciliation and case-specific section 36 application. Verification is pending.


## Section 24 — universal environmental rights and clause-specific measure model (22 December 2026)

- Rechecked the pinned English source at `en/02.md` lines 139–146 and the existing `EnvironmentalMeasure`, `EnvironmentalRight` and express implementation-duty inventory.
- Added `Section24UniversalEnvironmentalEntitlement (Person)`: both the right to an environment not harmful to health or well-being and the right to have the environment protected for present and future generations are explicitly held by everyone, with separate projection theorems and no citizenship predicate.
- Refined the existing `EnvironmentalRight` rather than creating a duplicate environmental framework. Reasonable legislative measures and other measures are now distinct; both forms are represented, all three enumerated aims must be addressed across them, and the justifiable economic/social development qualification remains explicit.
- Added direct proof projections for the two measure forms, coverage of all three constitutional aims and the development qualification. Preserved the separate mandatory section 24(b) entry in the express implementation-duty inventory; did not import an 'within available resources' limitation absent from section 24(b).
- Reconciled all six section 24 clause-audit and remediation records to clause-specific declarations and operative assessments. Corrected the review-log description: section 24 has paragraphs (a) and (b), not numbered subsections (1) and (2). The six clause records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Outstanding: authoritative tests for harmfulness and reasonableness; relevant environmental legislation and binding environmental/climate precedent; amendment/commencement and current-law reconciliation; evidential application to actual measures and environmental facts. The model does not establish actual implementation, adequacy or compliance. Final CI is required before this increment is considered verified.


## Section 25 — clause audit reconciled to existing property model (22 December 2026)

- Reconciled all 18 Section 25 source records (subsections 1–9 and the operative nested paragraphs) against the existing detailed Lean model rather than creating duplicate property abstractions.
- Replaced misleading section-level-only audit descriptions with clause-specific mappings for deprivation/non-arbitrariness; expropriation authority, purpose/public interest and compensation route; just-and-equitable compensation and its five listed circumstances; the section-wide property/public-interest meanings; land access; tenure security; restitution/redress; land/water reform and section 36(1); and Parliament's distinct subsection (9) enactment duty.
- Preserved the legal distinctions in the model: deprivation is not equated with expropriation; compensation payable is not represented as payment already made; listed subsection (3) circumstances are considered when relevant rather than presumed universally relevant; the subsection (5) resource qualifier remains local to that clause; and subsection (9) is not a precondition to subsections (5)–(8).
- Kept all 19 audit and remediation records PARTIAL / HISTORICAL_SOURCE_ONLY. This is deliberate: model traceability does not settle case-specific facts, the evaluative reasonableness/compensation standards, binding authority, implementing legislation, amendment currency or current-law effect.
- The existing property model includes `PropertyDeprivation`, `PropertyExpropriation`, `CompensationCircumstance`, `Section25PropertyAndPublicInterestScope` and `LandReformObligation`; existing theorem anchors include the relevant-circumstance rule, the five-factor inventory, the subsection (5) measure duty and the separate subsection (9) legislative duty. No unsupported new proof claim is made in this audit-only reconciliation.
- Validation pending: run the Chapter 2 audit/queue validators and full Lean CI before treating this ledger reconciliation as verified.


## Section 26 — housing clause audit reconciled to detailed model (22 December 2026)

- Reconciled all three Section 26 clause records against the existing `HousingRight` model and its direct theorem anchors.
- Section 26(1) now maps to the universal right of access to adequate housing; subsection (2) maps to reasonable legislative and other measures, the available-resources qualifier and progressive realisation; subsection (3) separately maps the court-order requirement, prior consideration of all relevant circumstances, and prohibition on legislation permitting arbitrary evictions.
- Preserved the trigger distinction: the court-order and circumstances safeguards apply when eviction or demolition occurs; the ban on legislation permitting arbitrary evictions is a separate rule. The model does not assert actual housing adequacy, programme reasonableness, resource sufficiency or the facts/legal character of an eviction.
- All three records remain PARTIAL / HISTORICAL_SOURCE_ONLY pending doctrinal and authority review, implementation evidence, amendment/current-law concordance and fact-specific application. The existing Grootboom programme model is a separate bounded authority proposition, not a substitute for the text model.
- Section 26 ledger reconciliation is documented; see the subsequent validation entry for the verified CI result.

## Validation — Section 25/26 audit reconciliation (22 December 2026)

- The first validator attempts correctly exposed two ledger-contract defects: the Chapter 2 audit requires the section-wide declaration inventory and an explicit disclosure that clause links remain section-level; the remediation queue additionally requires exact source-span and audit-field parity. The queue source-line-end column was restored, and both ledgers now preserve the existing review-log declaration inventory while giving clause-specific operative assessments and unresolved gaps.
- Rechecked exact source-key parity for all 18 Section 25 records and all 3 Section 26 records; all 21 audit rows have matching queue entries and all queue rows retain the 14-column schema.
- Full Lean build and repository validators passed on commit `35830f7419f21c9e5872047ded19e67bf4ba6197`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50993080070). Deployment passed: [deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50993081346).
- These are audit/traceability corrections only. Section 25 and Section 26 remain PARTIAL / HISTORICAL_SOURCE_ONLY; neither the successful build nor the reconciled ledger resolves legal doctrine, current-law currency or factual application.


## Section 27 — social-rights clause audit reconciled to detailed model (22 December 2026)

- Reconciled all six Section 27 source records (subsection (1), its three listed access categories, subsection (2) and subsection (3)) against the existing `SocialRightsGuarantee` model.
- The audit now distinguishes the four general access-right categories, including reproductive health care, sufficient food, sufficient water and social security; the conditional appropriate-social-assistance limb for persons unable to support themselves and their dependants; the State's reasonable-measures/available-resources/progressive-realisation duty; and the separate prohibition on refusing emergency medical treatment.
- The distinction between social-security access and conditional social assistance is retained. Emergency medical treatment is not reduced to a progressive-realisation limb. The model does not assert actual access, resource sufficiency, programme reasonableness or factual compliance.
- All six records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Binding authority, implementing legislation, amendment/current-law concordance and evidence-based application remain open.
- Exact source-key and declaration/gap/currency parity passed between the six audit records and six remediation rows. Full Lean build and repository validators passed on commit `a0111734d1d4943a4e5f288d518e9663390070e5`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50993427029). Deployment passed: [deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50993428091).
- Validation confirms the ledger and build only; it does not upgrade any Section 27 record from PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 28 — children clause audit reconciled to detailed model (22 December 2026)

- Reconciled all 16 Section 28 source records (the subsection (1) introduction, its enumerated rights and nested work/detention clauses, subsection (2) and subsection (3)) against the existing child-rights model in `Rights/Detailed.lean`.
- Replaced section-level-only descriptions with clause-specific mappings. Preserved the 13 distinct right categories; the two independent work/service prohibition grounds; the detention trigger, last-resort and shortest-period conditions, retained sections 12 and 35 rights, and separate age/separation safeguards; the conditional State-funded legal-practitioner requirement; both armed-conflict limbs; the general best-interests rule; and the under-18 definition.
- Kept paragraph (e)'s protection from exploitative labour distinct from paragraph (f)'s work/service prohibition. Kept the paragraph (f)(i) age-inappropriateness and (ii) specified-risk grounds independent. Kept the paragraph (g) detention safeguards conditional on detention and the paragraph (j) assignment/expense duties conditional on civil proceedings affecting the child and substantial injustice otherwise resulting.
- No duplicate Lean abstraction or unsupported legal test was introduced. The existing model's age predicate continues to carry its explicit completed-years limitation; date-of-birth arithmetic is required for production applications.
- All 16 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Implementing legislation, authoritative interpretation, amendment/current-law reconciliation, evidentiary standards and fact-specific application remain open. The model and audit do not establish actual child-protection compliance.
- Exact source-key, declaration, operative-assessment and unresolved-gap parity has been aligned between the Chapter 2 audit and remediation queue. Full Lean build and repository validators are required before validation is claimed.


## Section 28 — validator correction and successful repository verification (22 December 2026)

- The first post-reconciliation Lean build compiled all 37 Lean jobs, but the Chapter 2 audit validator rejected Section 28 because it required every clause row's declaration list to equal the section-level declaration inventory. That requirement incorrectly prohibited clause-level constructor references.
- Updated the validator to check clause-level references and section-level review declarations independently against their Lean source files. Qualified constructor references are resolved by checking the owning inductive type and constructor name. Section 28 is permitted to carry clause-specific operative assessments while retaining the mandatory disclosure of its unresolved clause-specific semantic gap.
- Made the clause-specific semantic gap explicit in all 16 Section 28 audit rows and mirrored the same gap text in all 16 remediation rows. Rechecked source-key, declaration, operative-assessment, gap and currency parity: 16/16 exact matches.
- Full Lean build and repository validators passed on commit `e5f22da03459312c014d20d0d66fc32836686273`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50996120563). Deployment pre-check passed; the deploy stage was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50996123109).
- Section 28 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Successful formal compilation and ledger validation do not establish statutory compliance, legal currency or factual application.

## Section 29 — education clause audit reconciled to existing model (22 December 2026)

- Reconciled all 12 Section 29 source records against the existing education model in `Rights.lean` and `Rights/Detailed.lean`; no duplicate Lean abstraction was introduced.
- Distinguished the immediate basic-education guarantee, including adult basic education, from the progressively available and accessible further-education guarantee and the State's reasonable-measures duty.
- Preserved the public-educational-institution trigger and reasonable-practicability qualification for language-of-choice provision. Separately recorded the mandatory duty to consider all reasonable educational alternatives, including single-medium institutions, and each of the three distinct factors: equity, practicability, and redress of past racially discriminatory laws and practices. The practicability factor is not conflated with the separate reasonable-practicability threshold.
- Preserved the independent-institution conditions as separate requirements: non-discrimination on grounds of race, State registration, and standards not inferior to comparable public institutions. Section 29(4) is treated as permissive non-preclusion of State subsidies, not a duty to subsidise or an entitlement to funding.
- Recorded the model's limits: no determination of the adequacy or reasonableness of education measures, actual provision, a particular language-policy decision, registration or standards compliance, or any subsidy decision. The precise scope of the establishment/maintenance entitlement and the detailed statutory and evidentiary tests remain open.
- All 12 audit and remediation records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact source-key, declaration, operative-assessment, unresolved-gap and legal-currency parity was verified across the 12 rows. Full CI for the combined Section 28/29 ledger and validator changes is pending.


## Section 30 — language and cultural-life rights review confirmed (22 December 2026)

- Confirmed the existing Section 30 source-to-model reconciliation in unnumbered-text register entry U011 and the section review log.
- The existing model represents use of a language of choice and participation in cultural life of choice as two independent activities. Separate proof theorems establish that neither entitlement depends on exercising the other.
- The Bill of Rights consistency qualification remains attached to the exercise of each right. No numbered clause-audit record is added because Section 30 is an unnumbered operative source span already classified in the unnumbered-text register.
- No new Lean changes were required. Case-specific conflicts, authoritative interpretation, current-law concordance and factual application remain open; the record remains historical-source-only.

## Section 31 — community non-denial entitlement formalised (22 December 2026)

- Reviewed the existing five-activity model and identified a material omission: it enumerated protected activities and represented the subsection (2) consistency qualification, but did not model subsection (1)'s operative non-denial guarantee for persons belonging to a cultural, religious or linguistic community.
- Added `CommunityCulturalEntitlement`, which separately represents community membership, non-denial and availability of the right with other members, together with a direct theorem proving the entitlement for a member of the relevant community.
- Kept the five activities distinct: enjoying culture, practising religion, using language, forming/joining/maintaining community associations, and forming/joining/maintaining other organs of civil society.
- Refined the subsection (2) model so the Bill of Rights consistency qualification is conditional on exercise; it does not extinguish or condition the underlying non-denial entitlement.
- Updated the Section 31 review log and all four Chapter 2 audit/remediation records. Audit/queue source-key, declaration, operative-assessment, gap and currency parity is exact (4/4).
- The new model does not determine whether a particular person belongs to a protected community, the scope of collective exercise, the identity of duty-bearers, or the outcome of a conflict with another Bill of Rights provision. All four records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full CI and independent legal review remain pending.


## Section 31 — non-denial and exercise-qualification verification (22 December 2026)

- The revised Section 31 Lean model and four-row audit/remediation reconciliation compiled and passed the full repository validator workflow on commit `2ceabcfdc026a096f1468fec6d17567fa31a6f5c`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50996578976). Deployment pre-check passed; the deploy stage was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50996581074).
- The section review log was subsequently updated to include the new declaration inventory and to state the outstanding legal questions. The current documentation-only commit is undergoing a further full workflow run.
- Section 31 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Formal proof of the abstract rule is not a finding about an actual person's community membership or a particular exercise of the right.

## Section 32 — access-to-information claim and implementation duty separated (22 December 2026)

- Reviewed the existing Section 32 model and corrected a structural inconsistency: the individual section 32(1) access-claim structure contained a subsection (2) national-legislation field even though its comment and operative predicate said the implementation duty was separate.
- Removed the implementation field from `AccessToInformationClaim` and introduced `AccessToInformationImplementation` as a separate model. The individual access claim therefore no longer depends structurally on enactment of implementing legislation.
- The implementation model requires national legislation and treats burden-alleviation measures as optional; if provided, they must be reasonable. Added direct proof anchors for the mandatory legislation duty and the conditional reasonableness requirement.
- Preserved the two section 32(1) access limbs: State-held information does not require a rights-purpose nexus; information held by another person must be required for the exercise or protection of rights. The existing theorems continue to prove these distinct conditions.
- Updated the Section 32 review log and all four Chapter 2 audit/remediation rows. Audit/queue source-key, declaration, operative-assessment, gap and currency parity is exact (4/4); all new declaration references were independently checked against the Lean source.
- All four records remain PARTIAL / HISTORICAL_SOURCE_ONLY. The content and adequacy of implementing legislation, scope of information held, third-party rights-purpose threshold, exclusions, privacy/confidentiality interaction, statutory remedies, current-law concordance and factual application remain open. Full CI for the Section 32 model and combined repository state is pending.


## Section 32 — successful build and repository validation (22 December 2026)

- Full Lean build and repository validators passed for the Section 32 model and audit/queue changes on commit `278fc1a6af9f25ee591547cf2198e731e3826651`.
- The subsequent combined Section 28–32 documentation state also passed full Lean build and repository validators on commit `143f47fb8fb5c25d5411b45942ad71a2b47b05a8`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997010507). Deployment workflow completed successfully; the deploy stage was skipped by its conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997011738).
- The Section 32 model remains a source-text abstraction. Successful validation does not establish the adequacy of implementing legislation, the validity of a particular refusal, or factual compliance. All four records remain PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 33 — administrative-action rights and implementation framework separated (22 December 2026)

- Reviewed the existing model and identified the same structural conflation previously corrected in Section 32: individual administrative-action conditions and the State's legislative implementation duty were fields in one structure, despite being distinct constitutional obligations.
- Refactored `AdministrativeActionRight` to contain only the conditional standards for a particular action: lawfulness, reasonableness and procedural fairness, with written reasons additionally conditional on adverse effect on rights.
- Introduced a separate `AdministrativeJusticeImplementation` structure for the mandatory national legislative framework. It separately records review by a court or, where appropriate, an independent and impartial tribunal; a State duty to give effect to subsections (1) and (2); and promotion of efficient administration.
- Added direct proof anchors for each of the four implementation requirements. The no-action theorem now establishes that action-specific conditions are not engaged when no administrative action occurs; it no longer derives legislative duties from the action-right structure.
- Updated the Section 33 review log and all six Chapter 2 audit/remediation rows. Exact source-key, declaration, operative-assessment, gap and currency parity is verified (6/6); all new declaration references were checked against the Lean source files.
- All six records remain PARTIAL / HISTORICAL_SOURCE_ONLY. The definition and scope of administrative action, PAJA and other implementing law, substantive review standards, adverse-effect threshold, tribunal appropriateness/independence, remedies, current-law concordance and factual application remain open. Full CI for the Section 33 changes is pending.


## Section 33 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the separated Section 33 action-right and implementation models, the six reconciled audit/queue records and the updated review log on commit `674c1004472e4953ea518d92bafd9fc9ee4057c0`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997312711).
- Deployment workflow completed successfully; its deployment stage was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997314064).
- Section 33 remains PARTIAL / HISTORICAL_SOURCE_ONLY. This verifies the formal model and traceability controls, not the legal adequacy of PAJA or any particular administrative act.

## Section 34 — access-to-courts source/model reconciliation confirmed (22 December 2026)

- Confirmed the existing unnumbered-text register entry U012 and section review record against the source text and `AccessToCourtsRight` model.
- The model preserves the trigger (a dispute capable of resolution by application of law), the fair-public-hearing requirement, and the court or, where appropriate, independent and impartial tribunal/forum alternative.
- Section 34 is a single unnumbered operative source span; no numbered clause-audit row or duplicate Lean declaration is required. No further model change was justified in this review.
- Court-access doctrine, tribunal/forum appropriateness, independence and impartiality, fair-hearing standards, remedies, current-law concordance and case-specific application remain open. The record remains historical-source-only.

## Section 35 — next Chapter 2 review task

- Review the existing arrest, detention and accused-person models against the detailed source clauses before changing them. Preserve the separate procedural stages and do not duplicate existing declarations.


## Section 35 — clause-level procedural guarantees formalised and reconciled (22 December 2026)

- Reviewed the full Section 35 source span and the existing arrest, detention, legal-assistance, fair-trial, procedural-language and evidence-exclusion models before changing declarations.
- Preserved the separate arrested-person, detained-person and accused-person stages. Existing arrest-time computation and conditional legal-assistance models were retained rather than duplicated.
- Added `ArrestFirstAppearanceOutcome`: at the first court appearance, charge, reasons for continued detention, or release are represented as alternative outcomes.
- Added `PretrialReleaseEntitlement`: release is required when the interests of justice permit; any conditions imposed must be reasonable.
- Added `DetentionLawfulnessChallenge`: a detained person must be able personally to challenge lawfulness before a court, and unlawful detention entails release.
- Added `DignifiedDetentionConditions`: the overarching human-dignity requirement is cumulative with the five specified minimum conditions (exercise, adequate accommodation, nutrition, reading material and medical treatment at State expense).
- Split paragraph 35(3)(h) into three distinct fair-trial categories: presumption of innocence, right to remain silent, and protection against being required to testify. The inventory now contains 17 categories rather than 16.
- Added `AccusedTrialLanguage` to preserve the primary understood-language guarantee and the interpretation alternative where trial in that language is not practicable.
- Refined `EvidenceExclusionRule`: violation of a Bill of Rights right plus either an unfair trial OR detriment to the administration of justice triggers exclusion. Added a separate proof anchor for each alternative ground.
- Reconciled all 40 Section 35 clause records in both the Chapter 2 audit and remediation queue. Each record now has clause-specific model references, operative assessment and explicit unresolved questions. The Section 35 review log records the same model inventory and limitations.
- Outstanding matters include interpretation of constitutional standards, time computation and court calendars, statutory implementation, current-law concordance, binding precedent, remedies and factual application. No conclusion is made about any actual arrest, detention, prosecution or trial.
- All 40 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean build and repository validators are pending; Section 35 is not marked verified until those checks pass.


## Section 35 — validator correction and re-run (22 December 2026)

- The first full Lean workflow compiled all 37 Lean build jobs successfully, including `Rights.Detailed`. It then failed in the Chapter 2 audit validator because the newly clause-specific records did not also retain the validator-required explicit section-level provenance phrase. This was an audit metadata contract failure, not a Lean compilation failure.
- Restored the explicit section-level provenance marker on all 40 Section 35 audit and queue rows while retaining the clause-specific constructor/predicate references and semantic gaps. Updated every gap to disclose that clause-specific semantic questions remain open.
- Removed an unused theorem hypothesis identified by Lean's linter. The fair-trial count theorem was renamed to match the 17-category inventory.
- The corrected audit/queue ledgers have exact parity (40/40), and the review-log declarations all resolve to Lean source. Full Lean build and all repository validators passed for the combined Section 35–36 state on commit `b9b02c238c05163b644868fbe96956e8d3eb4195`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51000686900). Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51000688093).

## Section 36 — limitation-of-rights model and source reconciliation (22 December 2026)

- Reviewed the existing `LimitationAssessment` and `LimitationRule` models before making changes. The model already preserves the law-of-general-application threshold, the open-and-democratic-society and human-dignity/equality/freedom standard, reasonable-and-justifiable assessment, relevance filtering, all five listed factors and the possibility of additional relevant factors.
- Confirmed that the five listed factors are not five automatic hurdles in every case: only factors found relevant must be considered. The existing negative proof for omission of a relevant factor and witness showing an irrelevant listed factor need not be considered were retained.
- Added `section36_2_no_limitation_without_authorised_route`, an explicit proof that a law cannot limit a Bill of Rights right where neither a subsection (1) justification nor other constitutional authority is available.
- Reconciled all seven Section 36 clause records in the audit and remediation queue. Each listed factor has its own model reference and operative assessment; subsection (2) is recorded as a distinct residual prohibition. Audit/queue parity is exact (7/7), and all review-log declaration references resolve to the Lean source.
- Preserved the original source transcription's duplicated `26. Limitation of rights` heading. The source-mapping register and coverage validator intentionally map that source span (lines 292–301) to constitutional Section 36, while Section 26 remains Housing. An attempted heading relabel triggered the regression guard and was reverted; the original pinned blob identifier was restored and verified.
- The model does not decide the weight of factors, proportionality methodology, evidential burden, right-specific limitation rules, current precedent or factual application. All seven records remain PARTIAL / HISTORICAL_SOURCE_ONLY. The combined Section 35–36 Lean build and repository validators passed on commit `b9b02c238c05163b644868fbe96956e8d3eb4195` (links recorded under Section 35 above).


## Section 37 — emergency powers and emergency-detention safeguards strengthened (22 December 2026)

- Reviewed the existing emergency declaration, extension, derogation, non-derogable-rights and detention-safeguard models. Preserved the existing 21-day initial cap, three-month extension cap, first-extension majority threshold, later 60 per cent threshold, public-debate requirement, strict-necessity rule, international-law condition, Gazette publication condition, seven non-derogable table entries and 20 protected extents.
- Added an explicit requirement that each extension be adopted by National Assembly resolution; the extension validity predicate and a direct theorem now expose that condition.
- Added `EmergencyJudicialReview` to represent the competent-court route for determining the validity of a declaration, extension, or consequential legislation/action.
- Strengthened initial emergency-detention review to require review as soon as reasonably possible as well as within ten days. Clarified that the two-day reasons period concerns delivery of a copy to the detainee.
- Strengthened repeated-review modelling: it now includes the detainee's express right to apply for further review after ten days, personal appearance, legal representation, representations against continued detention, State written reasons, and delivery of a copy at least two days before review. Added a proof anchor for the further-review application right.
- Reconciled all 31 Section 37 clause records in the audit and remediation queue. Each row now identifies the specific operative model element or condition and its unresolved legal questions. Exact audit/queue parity is verified (31/31); every declaration in the review log resolves to Lean source.
- Section 37 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not determine emergency-law validity in an actual event, complete international humanitarian-law obligations, proportionality or strict-necessity evidence, statutory implementation, judicial-review doctrine or case-specific remedies. Full Lean build and repository validators are pending.


## Section 37 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the strengthened extension and emergency-detention safeguards, 31 reconciled audit/queue rows and updated section review log on commit `6a8e79d35a036e8f1841491ddf4121819ed94d20`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51001285533).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51001286567).
- Section 37 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Formal validation does not establish the lawfulness of any actual emergency, detention or derogation.

## Section 38 — standing inventory and permissive remedial power clarified (22 December 2026)

- Reviewed the five standing categories and existing approach-to-court and remedial models.
- Identified a logical overstatement in `Section38RemedialPower.withinSection38`: it required both appropriate relief and a declaration of rights, despite the source making a declaration merely one possible form of relief.
- Corrected the predicate so the availability of appropriate relief is independent of whether a declaration is granted. Added a witness theorem proving that appropriate relief may be available without a declaration of rights.
- Added a completeness theorem proving that every constructor in the five-way `StandingBasis` type appears in the enumerated standing list.
- Reconciled all six Section 38 audit/remediation rows with clause-specific standing references and remedial semantics; updated the review log. Audit/queue parity is exact (6/6), and all review-log declarations resolve to Lean source.
- Section 38 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Standing thresholds, competent-court doctrine, costs, procedure, current remedial jurisprudence and case-specific application remain open. Full CI for the Section 38 changes is pending.


## Section 38 — successful full verification (22 December 2026)

- The first Lean run exposed a misplaced proof tactic in an unrelated human-rights commission witness, while the intended Section 38 witness still lacked its simplification proof. The unrelated proof was restored, and the Section 38 theorem was corrected at its own declaration.
- Full Lean build and repository validators then passed for the corrected Section 38 remedial predicate, five standing-basis completeness proof, six reconciled audit/queue rows and updated review log on commit `f6c06fd61c39d714cf6ba81857fb82f66565bfaf`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002046554).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002046678).
- Section 38 remains PARTIAL / HISTORICAL_SOURCE_ONLY. This verifies the model's logical structure and traceability, not standing in an actual proceeding or the appropriateness of a particular remedy.

## Section 39 — interpretive duties and preserved additional rights formalised (22 December 2026)

- Reviewed the existing interpretation model. Preserved the distinction between mandatory promotion of the underlying values and consideration of international law, and the permissive option to consider foreign law.
- Added completeness proofs for the three interpretive instructions and the three founding values. Added a witness proving the mandatory Section 39(1)(a)–(b) duties can be discharged without considering foreign law.
- Added an explicit inventory and completeness proof for the three Section 39(2) tasks: interpreting legislation, developing common law and developing customary law. Added a proof anchor that each task requires promotion of the spirit, purport and objects of the Bill of Rights.
- Added an explicit inventory and completeness proof for the three Section 39(3) sources of additional rights: common law, customary law and legislation. Retained the condition that an additional right is preserved only to the extent it is consistent with the Bill of Rights.
- Reconciled all six Section 39 audit/remediation records with clause-specific references and updated the review log. Audit/queue parity is exact (6/6), and all review-log declaration references resolve to Lean source.
- Section 39 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The meaning and weight of interpretive values, international-law hierarchy, foreign-law methodology, doctrinal development, additional-right recognition/consistency, binding precedent and fact-specific application remain open. Full CI for the Section 39 changes is pending.


## Section 39 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the Section 39 interpretive-duty distinctions, completeness proofs, six reconciled audit/queue rows and updated review log on commit `405b598468fb53154e29789441765607c68e73d0`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002487020).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002488393).
- Section 39 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Compilation and category proofs do not settle interpretive doctrine or the weight of particular authorities.

## Section 40 — three-sphere constitutional structure reviewed (22 December 2026)

- Reviewed the existing Section 40 model before changing it. The three sphere constructors, the distinctiveness/interdependence/interrelationship predicate, and per-sphere Chapter 3 compliance model were already present; no duplicate structures were added.
- Added `government_every_constitutional_sphere_is_listed`, proving that every member of the three-way `Sphere` type appears in the canonical `spheres` list.
- Reconciled both Section 40 audit and remediation records to the completeness proof and existing operative predicates. The subsection (2) record retains the distinction between observing Chapter 3 principles and conducting activities within Chapter 3 parameters.
- Audit/queue parity is exact (2/2). The Chapter 3 audit file is updated; no separate Chapter 3 section-review-log artifact exists in the repository, so the review is recorded here and in the project milestone.
- Section 40 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The legal content of distinctiveness, interdependence and interrelationship, competence allocation, institutional attribution, remedies and factual compliance remain open. Full CI for Section 40 is pending.


## Section 40 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the three-sphere completeness theorem and reconciled Section 40 audit/queue records on commit `2449ed2070773fb59817a1fdccd4827c112412bc`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002971147).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002972477).
- Section 40 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Formal completeness of the sphere inventory does not settle the substantive meaning of the relational principles or disputed competence.

## Section 41 — co-operative-government inventories completeness-proved (22 December 2026)

- Reviewed the existing eight principal duties, six co-operation mechanisms, two distinct information actions in paragraph (h)(iii), three integrity dimensions, national-legislation requirements, dispute-settlement gate and permissive remittal model. No duplicate substantive structures were added.
- Added completeness proofs for all eight principal duties, all six co-operation mechanisms, both information/consultation actions and all three integrity dimensions.
- Preserved the separate duty to inform and the duty to consult; preserved the three geographical, functional and institutional integrity dimensions; and retained the requirement that both reasonable settlement efforts and exhaustion of all other remedies precede court proceedings.
- Reconciled all 20 Section 41 clause records in the Chapter 3 audit and remediation queue. Each record now maps to its specific model constructor, field or proof anchor. Exact audit/queue parity is verified (20/20), and every Lean declaration reference resolves to the Government module.
- Section 41 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The content and weight of co-operative duties, what counts as reasonable settlement effort, remedy exhaustion, urgent exceptions, statutory implementation, judicial remittal discretion and factual application remain open. Full CI for the Section 41 changes is pending.


## Section 41 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the Section 41 completeness proofs and 20 reconciled Chapter 3 audit/queue records on commit `f09bfbc2b0da76faa54d6c2aa23af0ba4e43f790`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003444261).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003445603).
- Section 41 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The formal inventories and proofs do not determine the substantive content of co-operative duties or compliance in a real intergovernmental dispute.


## Section 41 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the four Section 41 inventory-completeness proofs and 20 reconciled Chapter 3 audit/queue records on commit `f09bfbc2b0da76faa54d6c2aa23af0ba4e43f790`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003444261).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003445603).
- Section 41 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 42 — House-composition mapping corrected and completeness-proved (22 December 2026)

- Reviewed the existing Parliament model and identified a traceability defect in the Section 42(1) audit: the three composition records pointed to mandate/seat models rather than to the actual two-House inventory.
- Added `parliament_every_house_is_listed`, proving both constructors in the `House` type occur in the canonical `houses` list; retained the existing two-House count theorem.
- Corrected the Section 42(1), (1)(a) and (1)(b) audit mappings to the House type, canonical list and completeness proof. The other Section 42 models already separately capture both-House legislative participation, National Assembly purposes and means, NCOP representation and its non-exhaustive “mainly” qualifier, permissive extraordinary summoning, and the Cape Town seat/default alternative statutory route.
- Updated the corresponding remediation records. Exact audit/queue parity is verified (8/8), and all Section 42 declaration references resolve to the Parliament module.
- Section 42 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Detailed House powers, electoral/representation procedures, legislative-process cross-references, statutory seat changes and current-law application remain open. Full CI for the Section 42 change is pending.


## Section 42 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the corrected two-House source mapping, House-inventory completeness theorem and reconciled Section 42 audit/queue records on commit `476fb2738d75a86d176dc90c8f052af0c67a0509`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003930884).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003932020).
- Section 42 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 43 — three-sphere legislative-authority allocation completeness-proved (22 December 2026)

- Reviewed the existing Section 43 allocation model. It already records the national/Parliament, provincial/provincial-legislatures and local/municipal-councils pairs, with separate projection theorems for each vesting statement and its cross-reference.
- Added two completeness proofs: every legislative sphere has a corresponding institution in the allocation, and every listed legislative institution is assigned to a sphere.
- Reconciled all four Section 43 audit/remediation records to the parent allocation and the three individual sphere/institution pairs. Exact audit/queue parity is verified (4/4), and all Lean declaration references resolve to the Parliament module.
- Section 43 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The scope of powers under sections 44, 104 and 156, cross-sphere competence, amendments/current law and factual application remain open. Full CI for the Section 43 changes is pending.


## Section 43 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the Section 43 legislative-authority allocation completeness proofs and four reconciled audit/queue records on commit `9f127c68b1e602685831d5b35990c4a7bceb2e70`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51004303947).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51004305118).
- Section 43 remains PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 44 — National Assembly Schedule 4/5 scope and intervention grounds separated (22 December 2026)

- Reviewed the existing National Assembly and NCOP powers, Schedule 5 intervention, Schedule 4 incidental-legislation and constitutional-constraint models.
- Refined the National Assembly's Section 44(1)(a)(ii) power so three propositions are explicit rather than compressed into one field: power to legislate on any matter, inclusion of Schedule 4 functional areas, and exclusion of Schedule 5 matters subject to the subsection (2) intervention route. Added direct proof anchors for Schedule 4 inclusion and the qualified Schedule 5 exclusion.
- Added an explicit five-ground Schedule 5 intervention inventory, a count theorem and a completeness proof. Preserved the fifth ground's two cumulative conditions: provincial action must be unreasonable AND prejudicial to another province or the country as a whole.
- Retained the existing distinctions between National Assembly and NCOP powers, constitutional-amendment non-assignment, permissive intervention modality, section 76(1) route, necessity, Schedule 4 incidental-legislation alternatives, and Parliament's constitutional constraints.
- Reconciled all 17 Section 44 audit/remediation records with clause-specific model declarations. Exact audit/queue parity is verified (17/17), and every declaration reference resolves to the Parliament module.
- Section 44 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not expand Schedules 4/5, sections 74–76, or resolve functional-area boundaries, necessity in a real intervention, assignment scope, or current-law competence. Full CI for the Section 44 changes is pending.


## Section 44 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the refined National Assembly Schedule 4/5 scope, five-ground intervention inventory, 17 reconciled audit/queue records and Parliament module on commit `67abaa6dd015b1fa0e7ebb9aab859287de43e0e5`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005022772).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005024052).
- Section 44 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 45 — joint rules, committees and privileges model review confirmed (22 December 2026)

- Reviewed the existing ten clause records against the source and the Section 45 structures in the Parliament module.
- Confirmed the model already separates the mandatory joint rules committee, legislative-process/time-limit procedures, joint committees for referred sections 74/75 Bills, annual constitutional review, regulation of the four specified committee bodies, and equal privileges/immunities for Cabinet members, Assembly members and NCOP delegates before a joint committee.
- The operative predicates and direct proof anchors already cover the source's mandatory and permissive modalities. No duplicate Lean structures or redundant proof declarations were added.
- Audit/queue parity is exact (10/10), and all declaration references resolve to the Parliament module.
- Section 45 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not establish adequacy of actual parliamentary rules, the scope of privileges/immunities in a particular proceeding, current procedural law or factual compliance. This review did not require a code change.


## Section 44 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the refined National Assembly Schedule 4/5 scope, five-ground intervention inventory and 17 reconciled audit/queue records on commit `67abaa6dd015b1fa0e7ebb9aab859287de43e0e5`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005022772).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005024052).
- Section 44 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 45 — existing joint-committee model confirmed

- The ten clause records and model references were checked against the source. The existing model already distinguishes the mandatory joint rules committee, legislative-process procedures and time limits, joint committees for referred sections 74/75 Bills, annual constitutional review, regulation of the four committee bodies, and the three classes of participants entitled to the same privileges and immunities.
- Exact audit/queue parity is verified (10/10), and every declaration reference resolves to the Parliament module. No duplicate model or proof was added.
- Section 45 remains PARTIAL / HISTORICAL_SOURCE_ONLY; actual rule adequacy, privilege scope and factual compliance remain open.

## Section 46 — National Assembly composition and electoral-system model confirmed (22 December 2026)

- Reviewed the six source records and existing models. `Section46NationalAssemblyComposition` preserves the 350–400 membership range, women-and-men wording, national legislation, national common voters roll, minimum voting age of 18 and the qualifier that proportional representation is required “in general”. `Section46MembershipDeterminationFormula` separately models the subsection (2) Act/formula duty.
- Marked the older `NationalAssemblyElection` aggregate as legacy compatibility-only because it conflated subsection (1) composition requirements with the subsection (2) statutory-formula duty and omitted the express women-and-men wording. The clause audit continues to use the two operative structures.
- Audit/queue parity is exact (6/6), and all Section 46 declarations resolve to the Parliament module. No duplicate formalisation was warranted.
- Section 46 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Electoral-system design, current legislation, voter-roll administration, formula contents and factual application remain open. Full Lean build and repository validators passed on commit `61e4a4df55fd390ae2146c9f11e5f8044756262b`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005759908). Deployment workflow completed successfully: [deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005760609).


## Section 47 — National Assembly eligibility exceptions and membership-loss triggers refined (22 December 2026)

- Reviewed the existing clause-specific models for membership eligibility, candidacy permission, membership loss and vacancy filling.
- Added direct proofs for both express exceptions to the remunerated-State-service disqualification: the President, Deputy President, Ministers and Deputy Ministers; and other office bearers whose functions are compatible with Assembly membership and who are declared compatible by national legislation.
- Reconciled all 14 Section 47 audit/remediation records with the specific eligibility fields, exception proofs, criminal-disqualification conditions, candidacy exception, three membership-loss triggers and statutory vacancy-filling requirement.
- Exact audit/queue parity is verified (14/14), and every declaration reference resolves to the Parliament module.
- Section 47 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Qualification/voting rules, State-service classification, office compatibility, criminal-sentence computation, candidacy conditions, absence rules, party membership status, vacancy formula and current-law application remain open. Full Lean build and repository validators passed on commit `3055fe11d52438a38e8cbca1fa32b7aae7ff62f1`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006411001). Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006412267).


## Section 48 — oath/affirmation source mapping corrected (22 December 2026)

- Reviewed the unnumbered operative Section 48 source span and its existing oath models.
- Identified that register entry U016 pointed to the older `AssemblyMemberOath` aggregate, which did not separately represent the oath/affirmation modality, faithfulness to the Republic, obedience to the Constitution, Schedule 2 conformity and timing before functions begin.
- Marked that older aggregate legacy compatibility-only. Corrected U016 to point to the operative `Section48AssemblyMemberOath` structure and its direct proof theorem; updated the register's assessment accordingly.
- Section 48 is an unnumbered operative source span and therefore remains in the unnumbered-text register rather than receiving an invented numbered clause-audit row. The entry remains MODEL_SCOPE_RECONCILED, not a claim of current-law or factual compliance.
- Full CI for the Section 48 source-mapping correction is pending. The scope of Schedule 2, oath administration and consequences of non-compliance remain open.


## Section 47 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the two Section 47 remunerated-State-service exception proofs and 14 reconciled audit/queue records on commit `3055fe11d52438a38e8cbca1fa32b7aae7ff62f1`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006411001).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006412267).
- Section 47 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 48 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the corrected U016 unnumbered-text mapping and legacy-oath-model clarification on commit `95c597303aa19438ca6409793f12825e6ea78061`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006844653).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006845851).
- Section 48 remains MODEL_SCOPE_RECONCILED / HISTORICAL_SOURCE_ONLY. The source-to-model link is corrected; Schedule 2 content and administration, consequences of non-compliance and current-law application remain open.

## Section 49 — Assembly term, election deadlines and caretaker competence model review confirmed (22 December 2026)

- Reviewed the four Section 49 clause records and existing models for the five-year Assembly term, election after dissolution/expiry, repeat election after delayed declaration or court-set-aside, and continuity of Assembly competence until the day before polling.
- Confirmed the models preserve the two alternative proclamation timing possibilities under subsection (2), the 90-day deadline from the applicable trigger, the separate section 190 trigger for subsection (3), and the caretaker-period end boundary.
- No duplicate model or proof was warranted. Exact audit/queue parity is verified (4/4), and all declaration references resolve to the Parliament module.
- Section 49 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Calendar computation, section 190 period, legal effect of dissolution/court orders, interaction with section 50 and factual election dates remain open.


## Section 50 — pre-term dissolution triggers reconciled (22 December 2026)

- Reviewed the existing `Section50PresidentialDissolution` and `Section50ActingPresidentDissolution` models against the source.
- Confirmed that subsection (1) requires both a resolution supported by a majority of the Assembly's total membership AND at least three years since election; neither condition is an alternative to the other.
- Confirmed that subsection (2) imposes a distinct mandatory duty on the Acting President where a presidential vacancy exists AND the Assembly fails to elect a new President within 30 days after that vacancy.
- No new Lean structure was required. Rewrote all six Section 50 audit/remediation records to identify the separate triggers, vote denominator, office-holder and mandatory consequences, with explicit unresolved questions.
- Exact audit/queue parity is verified (6/6), and all declaration references resolve to the Parliament module. Section 50 remains PARTIAL / HISTORICAL_SOURCE_ONLY; date computation, vote denominator, vacancy timing, election procedure and factual application remain open.


## Section 50 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the six clause-specific Section 50 dissolution records on commit `227c5aed3ef6233e05f0d770cb63551b3ce688c6`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51007421298).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51007422739).
- Section 50 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 51 — mandatory first sitting and alternative-venue grounds formalised (22 December 2026)

- Reviewed the existing Section 51 models and found a material logical omission: `Section51FirstSitting.valid` only constrained the first sitting if one occurred; it did not require a first sitting after an election.
- Refined the model to include the election trigger and an explicit mandatory first-sitting duty. Where an election occurs, the first sitting must take place, within 14 days after the result is declared, at a time/date determined by the Chief Justice. The Assembly's separate authority over later sittings, their duration and recess periods remains distinct.
- Added an explicit inventory and completeness proof for the three permitted alternative-venue grounds: public interest, security and convenience. The requirement that the venue also be provided for in Assembly rules and orders remains cumulative.
- Marked the older `AssemblySittings` aggregate legacy compatibility-only; the operative source mapping uses the three clause-specific Section 51 structures.
- Reconciled all three Section 51 audit/remediation records. Exact parity is verified (3/3), and every declaration reference resolves to the Parliament module.
- Section 51 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Calendar computation, election-result disputes, meaning/evidence of alternative-venue grounds, parliamentary scheduling and current procedural law remain open. Full CI for the Section 51 changes is pending.


## Section 51 — successful full verification (22 December 2026)

- Full Lean build and all repository validators passed for the mandatory first-sitting trigger, three-ground alternative-venue inventory and three reconciled audit/queue rows on commit `448d219bfc11c3f597022edd633653dd4e62b585`: [Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51007911081).
- Deployment pre-check passed; deployment was skipped by workflow conditions: [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51007912820).
- Section 51 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 52 — Speaker and Deputy Speaker model review confirmed (22 December 2026)

- Reviewed all five Section 52 clause records against the source and the operative Parliament models.
- Confirmed separate treatment of the mandatory election at the first sitting or when a vacancy requires filling; the Chief Justice/designated-judge and Speaker presiding roles; Schedule 3 Part A procedure; permissive removal by resolution subject to majority presence; and permissive election of additional presiding officers under Assembly rules.
- Confirmed that the removal model does not invent a majority-vote threshold: the source requires a majority of members to be present when the resolution is adopted.
- Exact audit/queue parity is verified (5/5), and all declaration references resolve to the Parliament module. No duplicate model or proof was warranted.
- The source transcription labels the Speaker/Deputy Speaker heading “53”; the audit correctly maps that span to constitutional Section 52. The original source heading is preserved rather than silently rewritten.
- Section 52 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Schedule 3 procedure, actual parliamentary rules, vacancy circumstances, privileges and factual application remain open.


## Sections 54–55 — source-to-model reconciliation tightened (22 December 2026)

- Section 54 is an unnumbered operative provision, so it remains in `UNNUMBERED_TEXT_REGISTER.tsv` and receives no synthetic subsection audit row. Corrected U020 to point to the detailed `Section54NonMemberExecutiveParticipation.valid` structure and `section54_non_member_executive_participation` theorem. This model separately represents the President, non-member Cabinet members and non-member Deputy Ministers, the Assembly-rules qualification, and the prohibition on voting.
- Marked the older `NonMemberExecutiveAssemblyParticipation` aggregate compatibility-only; it omitted the President as a distinct beneficiary class.
- Reviewed the eight Section 55 clause records against the operative Parliament models. Confirmed the four permissive legislative dispositions, the money-Bill exclusion on legislative initiation/preparation, the mandatory national-sphere executive-accountability mechanism, and the distinct oversight objects (national executive authority, including implementation of legislation, and any organ of state).
- Marked the older `NationalAssemblyOversightAndEvidence` aggregate compatibility-only because it combines Sections 55–56 and narrows the unqualified Section 55 phrase "any organ of state" to a national organ. The source mapping continues to use the separate Section 55 and Section 56 structures.
- Section 55 audit/queue parity is exact (8/8); all clause-level declaration references resolve to the Parliament module. Section 54 U020 now resolves to the detailed operative declaration and theorem.
- Sections 54–55 remain PARTIAL / HISTORICAL_SOURCE_ONLY (Section 54's source-to-model scope is reconciled). This work does not determine what qualifies as a money Bill, the adequacy of accountability/oversight mechanisms, or the application of these powers in a real parliamentary matter. Full Lean build and all repository validators passed on commit `6ebb7bceddfe1b1df9a8fdd895390dc901970486` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024434206)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024435653)).


## Section 56 — compulsion target class made explicit (22 December 2026)

- Reviewed the four distinct powers in Section 56(1): summons for evidence/documents, reporting requirements, bounded compulsion and receipt of petitions/representations/submissions.
- Identified one missing source element in the existing compulsion model: the text authorises compulsion of "any person or institution", but the predicate previously represented only the authority source and the subject matter of compulsion.
- Added `Section56Compulsion.anyPersonOrInstitution` and made it a cumulative condition whenever the compulsion power is exercised. The proof theorem now exposes the target class alongside the national-legislation/Assembly-rules authority and the required link to a paragraph (a) or (b) summons/report.
- Updated the aggregate and subsection (1)(c) audit/queue references and description. Exact Section 56 audit/queue parity is verified (5/5); declaration references resolve to the Parliament module.
- Section 56 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not specify the content of national legislation or Assembly rules, privileges/immunities, proportionality, procedural safeguards or remedies. Full Lean build and all repository validators passed on commit `6ebb7bceddfe1b1df9a8fdd895390dc901970486` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024434206)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024435653)).


## Sections 57–58 — targeted parliamentary procedure and privilege review (22 December 2026)

- Reviewed Section 57's eight audit records and existing models. Confirmed the distinction between permissive internal control and rules-making; the four due-regard values; all six committee-framework attributes; minority participation; proportional financial/administrative party assistance; and recognition of the largest opposition party's leader. No duplicate model or proof was warranted.
- Reviewed Section 58's seven audit records and identified a scope omission in `Section58ProceedingsImmunity`: the model listed protected acts and resulting revelations but did not separately constrain the acts to material said in, produced before or submitted to the Assembly or its committees.
- Added `withinOrBeforeAssemblyOrCommitteeProceedings` as a cumulative condition in the immunity model and its theorem. Marked the older `NationalAssemblyPrivilege` aggregate compatibility-only because it conflated distinct Section 58 subjects.
- Updated the aggregate and clause-level Section 58 audit/queue descriptions to expose the parliamentary/committee location condition and preserve the separate causal extension for material revealed as a result.
- Section 57's eight and Section 58's seven audit/queue records retain exact parity; all declaration references resolve to the Parliament module. Section 58 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The exact boundary of parliamentary proceedings, other privileges under national law, and case-specific immunity application remain open. Full CI for the Section 58 refinement is pending.


## Sections 58–59 — validation and public-access review (22 December 2026)

- Full Lean build and all repository validators passed for the Section 58 parliamentary-proceedings scope refinement, compatibility-only aggregate marking and reconciled audit/queue records on commit `020971b2d5e2868afd1a7fc1d67abea2ec6cb3cb` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025004270)). Deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025005921)).
- Reviewed all six Section 59 audit records against the source and the operative models. Confirmed the distinct duty to facilitate public involvement in Assembly and committee processes; the duty to conduct business openly and hold public sittings; the conditional reasonable-measures regime for regulating access, searching persons and refusing entry/removing persons; and the separate reasonable-and-justifiable threshold for excluding the public or media from committee sittings.
- No additional Section 59 model was required. Exact Section 59 audit/queue parity is verified (6/6), and all declaration references resolve to the Parliament module.
- Section 59 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The adequacy of public-involvement mechanisms, the reasonableness of access/security measures, the constitutional test for committee exclusion and case-specific remedies remain open.


## Sections 60–62 — NCOP composition, party allocation and permanent-delegate rules verified (22 December 2026)

- Rechecked the seven Section 60, eight Section 61 and thirteen Section 62 audit/queue records against the operative Parliament models. All three sections have exact audit/queue parity (7/7, 8/8 and 13/13 respectively), and every referenced Lean declaration resolves.
- Confirmed that Section 61(2)(b) is explicitly marked omitted in the pinned English source. `Section61ParagraphBSourceRecord` and `section61_2b_pinned_source_records_omission` record that source state only; no missing operative text has been reconstructed or treated as law.
- Confirmed that the Section 60 special-delegate fallback (Premier, then a provincial-legislature member designated by the Premier) remains distinct from the separate delegation-head fallback. The six permanent delegates retain their express Section 61(2) appointment dependency.
- Confirmed Section 61's Schedule 3 Part B entitlement dependency, 30-day post-election allocation, national-legislation split, party-nominated permanent appointments, minority participation in both components and special-delegate concurrence requirements. Section 62's eligibility, cessation of provincial membership on appointment, term, cessation grounds, vacancy and oath models remain separately represented.
- Full Lean build and all repository validators passed on commit `fe055e5cfb8a0b10b8bf2914cdbedc8331dc5d6a` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025384219)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025385907)).
- Sections 60–62 remain PARTIAL / HISTORICAL_SOURCE_ONLY. Schedule 3 Part B calculations, current national implementing legislation, amendment commencement, actual delegate appointments, eligibility evidence and independent legal review remain open.


## Sections 77–82 — money Bills, mediation, assent, constitutional challenges and Acts (22 December 2026)

- Reviewed the existing Section 77–82 models and their source mappings. Section 77 retains four money-Bill classification subjects, four permitted ancillary-matter categories, the section 214 direct-charge exception and the section 75/pre-Parliament amendment-procedure requirements.
- Strengthened Section 78: Assembly representatives must be selected under a procedure prescribed by Assembly rules and orders, with parties represented in substantially the same proportion as in the Assembly. Mediation support thresholds now require at least five, while also bounding each group's supporting count to its nine members.
- Added the missing Section 79(2) model requiring joint rules and orders to provide both the National Assembly reconsideration procedure and NCOP participation in that process. Existing Section 79(3)–(5) presidential/NCOP/Constitutional Court routes remain separate.
- Strengthened Section 80: applicants must be National Assembly members; the total-membership denominator must be positive; supporting members cannot exceed total membership; the one-third threshold and 30-day deadline remain explicit. Interim suspension now separately preserves the interests-of-justice and reasonable-prospect conditions, limits the order to all or part of the challenged Act, and confines its duration to the period until the Court decides the application.
- Strengthened unnumbered Section 81 by making prompt publication an express condition in `ActCommencement.effective`; updated U032 to the prompt-publication proof. U033 continues to record Section 82's conclusive signed-copy evidence and Constitutional Court custody rule. Neither standalone section receives synthetic numbered audit rows.
- Sections 77–80 have exact audit/queue parity (11/11, 6/6, 9/9 and 8/8), and all declarations resolve. The source-to-model register now points U032 to the new prompt-publication theorem.
- Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)).
- Sections 77–82 remain PARTIAL / HISTORICAL_SOURCE_ONLY. Money-Bill classification doctrine, parliamentary rules, the meaning of substantial proportionality, presidential constitutional-reservation practice, standing and interim-relief applications, prompt-publication timing and current-law reconciliation remain open.


## Amendment-status baseline — official-source recheck (22 December 2026)

- Rechecked the Department of Justice constitutional-amendments page. It continues to list eighteen enacted constitutional amendment Acts and separately lists B13-2026 and B37-2026 as Bills; no nineteenth or later enacted Amendment Act appears in that official index.
- B13-2026 remains listed by Justice as a Bill. Parliament's bill page displays a “Sent for Assent” stage label, but the 11 December 2026 Bills Before Parliament list places B13-2026 among bills before National Assembly committees. The discrepancy is recorded as unresolved; no final passage, assent or enactment is inferred from the stage graphic.
- B37-2026 remains listed by Justice as a Bill introduced on 2 December 2026. Parliament's 10 December 2026 Order Paper lists it among Bills referred to the Joint Tagging Mechanism. No Gazette enactment or commencement instrument was identified for either Bill. Neither proposal is applied as operative law.
- Updated `AMENDMENT_REGISTER.md` and `SOURCE_BASELINE.md` with the 22 December status snapshot and primary links to the official Justice page, Parliament's 10–11 December records and the B37-2026 text.
- The Eighteenth Amendment commencement discrepancy remains open: the Justice Acts index records 26 March 2026, while the proclamation's Gazette publication is 26 June 2026. The register preserves both dates and the interpretive issue.
- This closes the dated enacted-versus-proposed status recheck, not the wider amendment audit. Chronological replay of all eighteen amendments against every affected Lean declaration, amendment/Gazette hash verification, and independent interpretation of commencement/savings effects remain open.


## Full repository verification baseline (22 December 2026)

- The latest full Lean workflow passed on commit `2711700dd7879ef19760fcf0d40093427a868d8f` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51028815832)); the deployment workflow's pre-check passed and the deployment stage was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51028818452)).
- All 37 Lean build jobs completed successfully. The review-log validator accepted 33 section entries, all explicitly historical-source-only.
- All fourteen chapter audit validators passed: Chapter 1 (24), Chapter 2 (239), Chapter 3 (22), Chapter 4 (320), Chapter 5 (97), Chapter 6 (288), Chapter 7 (103), Chapter 8 (124), Chapter 9 (84), Chapter 10 (63), Chapter 11 (72), Chapter 12 (7), Chapter 13 (112) and Chapter 14 (24).
- All fourteen schedule/annexure source files passed bounded audit validation. Schedule 6 has 28 modelled items; Schedules 6A/6B remain lifecycle-only because their substantive text is absent. The all-eighteen amendment source-audit register passed its consistency guard.
- Repository guards also passed for the 243-section index, the 121 classified unnumbered source spans, the 33-entry Bill of Rights review log, 13-entry Chapter 14 review log, the 21-record Constitutional Court case-law register, the nine-province section 161 enactment inventory, and the separate health-consent/research source register.
- This is a technical build and traceability baseline, not a finding of complete law, current legal accuracy, factual compliance or independent legal review. All clause records retain PARTIAL / HISTORICAL_SOURCE_ONLY unless separately documented otherwise.


## Chronological amendment replay — First to Fifth Amendment Acts (22 December 2026)

- Created `lean/AMENDMENT_REPLAY.tsv` as a provision/effect-level chronological replay matrix, separate from the existing instrument inventory. The first tranche contains 17 ordered effects across Acts 35 of 1997, 65 of 1998, 87 of 1998, 3 of 1999 and 2 of 1999. Each row records Gazette/effective dates, target, amendment operation, subsequent history, current Lean anchor, replay disposition, remaining work and the official primary Act PDF.
- Verified the First to Fifth Act texts against the published Gazette PDFs. The First Amendment's 4 February 1997 deemed commencement is explicitly distinguished from its 29 August 1997 Gazette publication. The Second to Fifth Acts have no separate commencement clause identified in their texts; the Gazette publication date is recorded as the effective-date baseline, subject to the usual legal qualification.
- Fixed a Section 196(4)(g) modelling omission: `PublicServiceCommissionFunctions.valid` now includes the additional-powers-by-Act route, and `section196_additional_statutory_powers_require_act_route` proves that it is part of the represented function set. The model does not invent the contents of any empowering Act.
- Strengthened Section 178(1)(k): the JSC composition model now separately represents participation by the Division Judge President or that officeholder's designated alternate, participation by the provincial Premier or that officeholder's designated alternate, and designation by each corresponding officeholder. Added `section178_one_k_allows_each_officeholder_to_designate_alternate`. The 2001 and 2012 textual substitutions remain in the later replay queue.
- Aligned Chapter 9 model identifiers with the statutory name “South African Human Rights Commission”, including the institution-specific function structure and cross-reference property. A scan of the Lean module set found no remaining legacy expression as a model identifier.
- The replay matrix distinguishes historical effects from present rules: the First Amendment's amnesty date and Second Amendment's Schedule 6 item 26 are historical; the Third Amendment's cross-boundary framework and ward restriction are superseded by the Twelfth Amendment; the independent ward-delimitation limb remains; the Fourth Amendment's Schedule 3 tie-break is superseded by the later Fourteenth Amendment rule; and the Fifth Amendment's removal of the FFC full-time requirement is not reintroduced into the current model.
- Updated `check-amendment-register.py` to validate the exact ordered 17-row first-tranche matrix, required fields, HTTPS primary-source references and explicit treatment of partial model gaps. It also guards the new Section 178, Section 196 and institutional-naming proof anchors.
- The first five Acts are not marked legally complete. The remaining replay work includes full lineage through later amendments, historical effective-date reconstruction, statutory implementation, subsequent case law, and independent legal review. Amendments Six through Eighteen remain queued for chronological model replay; the Eighteenth Amendment commencement interpretation remains separately unresolved.

- Verification: the first build exposed a shifted tuple projection in an existing Section 178 composition theorem after the new alternate fields were added. The projection was corrected, then the full Lean workflow passed on commit `b56eb0dab9bb504175be86eec730db6766d463cf` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51039583949)). All 37 Lean build jobs passed; the amendment-register guard validated all 18 instrument rows and the 17-row replay tranche. The deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51039585562)).
22 December 2026 — Seventh Amendment chronological replay

- Continued the effect-level replay from the verified First–Sixth Amendment tranche; no amendment inventory was recreated. Added ten ordered rows (A07-01–A07-10) for all ten operative amending sections of the Seventh Amendment Act 61 of 2001, covering Constitution ss 73, 77, 120, 163, 216, 217, 221, 226, 228 and 230.
- Verified the signed Act against Government Gazette 22932, published 14 December 2001. The Act’s s 11 delegates commencement to presidential proclamation. Proclamation R32 of 2002 commenced ss 1, 2, 3, 5, 6, 8, 9 and 10 on 26 April 2002; Proclamation 77 of 2003 commenced ss 4 and 7 on 1 December 2003. The replay records those separate effective dates, not the Gazette publication date.
- Mapped the amendments to existing Lean structures: National and provincial Money-Bill classification/scope/procedure; organised-local-government participation; Treasury transfer-stop safeguards; mandatory preferential-procurement framework; FFC composition and list-participation routes; provincial Revenue Fund framework; provincial surcharge restrictions; and provincial borrowing separately from municipal borrowing under s 230A.
- The s 230 replay explicitly records removal of the former 12-month repayment requirement and the removal of municipal borrowing from s 230, which remains separately governed by s 230A. The s 163 and s 221 replay rows preserve their later 1 December 2003 commencement.
- Extended `check-amendment-register.py` to require the ordered 47-effect replay through Amendment Seven, assert the eight 26 April 2002 commencement dates and two 1 December 2003 dates, and check the corresponding Lean anchors.
- Primary sources: [Seventh Amendment Act 61 of 2001, Government Gazette 22932](https://www.ocj.gov.za/legislation/acts/const7th-2001gg.pdf); [Proclamation R32 of 2002](https://www.polity.org.za/polity/govdocs/proclamations/2002/proc32.html); [Proclamation 77 of 2003, Government Gazette 25792](https://en.wikisource.org/wiki/Page:Government_Gazette_25792.djvu/2).
- This is a source-linked replay against existing model anchors, not a certification that every predicate exhausts the law or that all later statutory and case-law effects have been reconciled. Amendments Eight to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps remain explicitly open.

22 December 2026 — Eighth Amendment chronological replay

- Continued the chronological effect replay from Amendments One through Seven. Added seven ordered effects (A08-01–A08-07) for the two operative amending sections and the complete nine-item municipal Schedule 6A, bringing the matrix to 54 effects across the First to Eighth Amendment Acts.
- Verified Act 18 of 2002 in Government Gazette 23542, published 20 June 2002 and assented to 19 June 2002. The Act contains no separate commencement provision; the effective date is publication day under the Interpretation Act default. The Cape High Court suspended operation on publication day, followed by the Constitutional Court interim order of 4 July 2002.
- Recorded the Constitutional Court's final order in United Democratic Movement v President (No 2), CCT 23/02, [2002] ZACC 21 (4 October 2002): the Eighth Amendment survived the challenge; Act 22 of 2002 alone was invalidated; the Schedule 6A initial 15-day window was deemed to commence on 8 October 2002, with interim protections continuing through that window. The judicial overlay is kept distinct from the Act's 20 June commencement date.
- Modelled the historical regime in LocalGovernment.lean: default loss of Council membership; route-specific party-change retention; the conditional 10% threshold (not imposed on the independent ward-candidate route); party merger/subdivision with the 10% threshold only for subdivision; second/fourth-year September windows; one-change and party-discipline constraints; post-window Council continuity and 15-/30-day reconstitution; the judicially adjusted initial window without the 10% threshold; vacancy filling; the section 76(1) schedule-amendment route; and the Schedule 6A → Schedule 6B → repeal lineage.
- Mapped s 157(1)'s temporary Schedule 6A qualification as historical and later removed by the Fifteenth Amendment. Mapped the s 157(3) in-general proportional-representation standard as a continuing current rule. The Constitutional Court's harmonising interpretation is recorded: s 157(3) concerns the electoral system, not post-election conduct of councillors.
- Preserved the distinction between the Eighth Amendment's municipal Schedule 6A (renumbered Schedule 6B by the Tenth Amendment and repealed by the Fifteenth) and the separate Schedule 6A inserted by the Tenth Amendment for national/provincial floor-crossing and repealed by the Fourteenth.
- Extended check-amendment-register.py to require 54 ordered effects, validate the 20 June 2002 Gazette/effective date, preserve the Court-ordered 8 October 2002 initial-window date and the Schedule 6B repeal lineage, and require the new Lean historical-rule anchors.
- Primary sources: [Eighth Amendment Act 18 of 2002, Government Gazette 23542](https://justice.gov.za/legislation/acts/const8th-2002gg.pdf); [UDM v President (No 2), [2002] ZACC 21](https://www3.saflii.org/za/cases/ZACC/2002/21.html); [Constitutional Court order, Government Notice R.138, Gazette 24301](https://www.gov.za/sites/default/files/gcis_document/201409/24301a0.pdf); [current official Constitution, Schedule 6B annotation](https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf).
- This is an explicit historical replay, not a claim that floor crossing remains lawful today. The temporary Schedule 6B was repealed by the Fifteenth Amendment; the current s 157 model does not revive it. Full Lean CI for this tranche is pending its workflow run; no deployment is claimed.
- Amendments Nine to Eighteen remain for chronological replay. The three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, instrument hash verification and independent legal review remain open.

22 December 2026 — Eighth Amendment verification closure

- The first Lean build exposed two proof scripts that projected the second conjunct from conditional propositions without supplying their antecedents. Corrected both the party-change and party-subdivision theorems to introduce the route condition before extracting the 10% result. This preserves the conditional nature of the statutory thresholds rather than weakening the model.
- Full Lean formalization workflow passed on commit `2920a79d6dc1f70affc43795bfe2c50ac5ba6f1f`: [run 51043909914](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51043909914). The build job completed successfully.
- The amendment validator passed in the deployment pre-check on the same commit. Deployment itself was skipped; no deployment is claimed. [Deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51043911553).
- Commencement reasoning is grounded in Interpretation Act 33 of 1957, s 13(1): absent a different date fixed by or under the Act, commencement is the date first published in the Gazette. The Eighth Amendment contains no separate commencement clause and was published on 20 June 2002. [Official Interpretation Act](https://www.gov.za/sites/default/files/gcis_document/201505/act-33-1957.pdf).

Refinement after initial CI review: the 10% calculation now expressly requires the counted councillors to have left the original party during the same qualifying window; the party-reorganisation threshold likewise ties the departing subdivision count to departures during that window. The validator checks both fields. The A08 rows now cite the official Interpretation Act 33 of 1957, s 13(1), as the commencement default supporting 20 June 2002. The final build after this refinement is tracked separately from the earlier successful build.

 
22 December 2026 — Ninth Amendment chronological replay

- Continued the existing effect-level replay; no new amendment inventory was created. Added three ordered rows (A09-01–A09-03) for the Ninth Amendment Act 21 of 2002, extending the matrix to 57 effects across Amendments One to Nine.
- Verified the official Government Gazette 23544 text: the Act was assented to on 19 June 2002 and published on 20 June 2002. It contains no separate commencement clause; Interpretation Act 33 of 1957, s 13(1), therefore supplies 20 June 2002 as the commencement date. The 2005 Citation of Constitutional Laws Act standardised the Act's short title as the Ninth Amendment Act; the original Gazette heading calls it the Second Amendment Act.
- Modelled the historical s 61(2)(b) route: party-membership changes, mergers, subdivisions, and subdivision-and-merger events triggered a 30-day recalculation of permanent/special NCOP delegate allocations under national legislation and appointment of permanent delegates on party nominations.
- Modelled the linked s 62(3)(b) endpoint exactly: the incumbent permanent delegate's term expired on the day before the replacement appointments under s 61(2)(b)(ii) took effect.
- Modelled Schedule 3 Part B item 3's Ninth Amendment form: equal competing surpluses were ordinarily resolved by descending last-election vote totals, using combined votes for a merged party; where a tied party arose from party-membership changes or subdivision and had not contested the last provincial election, the legislature had to allocate the residual delegates in a manner consistent with democracy.
- Recorded the Constitutional Court outcome in UDM v President (No 2), [2002] ZACC 21: the challenge to the constitutional amendments was dismissed; Act 22 of 2002 alone was declared invalid. The Ninth Amendment's validity is not conflated with the invalidated Membership Act.
- Preserved the subsequent Fourteenth Amendment lineage. With effect from 17 April 2009, it removed s 61(2)(b), removed the linked s 62(3)(b) term endpoint, replaced Schedule 3 Part B item 3, and added item 4 for equal vote totals. The current consolidated Constitution marks both paragraphs as omitted and contains the later Schedule 3 rule. The Ninth Amendment predicates are explicitly historical.
- Added historical Lean structures and proof anchors in `Parliament.lean`; extended the replay matrix, commencement audit, amendment register and validator. The validator now requires all 57 ordered effects, Ninth Amendment date/lineage metadata, and the historical NCOP model anchors.
- Primary sources: [Ninth Amendment Act 21 of 2002, Gazette 23544](https://www.justice.gov.za/legislation/acts/const9th-2002gg.pdf); [Interpretation Act 33 of 1957, s 13(1)](https://www.gov.za/sites/default/files/gcis_document/201505/act-33-1957.pdf); [UDM v President (No 2), [2002] ZACC 21](https://www3.saflii.org/za/cases/ZACC/2002/21.html); [Fourteenth Amendment Act, Gazette 31791](https://justice.gov.za/legislation/acts/const14th_2008gg.pdf); [Proclamation R21 of 2009, Gazette 32130](https://www.gov.za/sites/default/files/gcis_document/201409/3213021rg9071.pdf); [current official Constitution, ss 61–62 and Schedule 3](https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf).
- Final verification: CI exposed validator-only mismatches while all 37 Lean build jobs compiled: first, the A09-03 expected phrase did not match the Act's wording; then the strengthened lineage guard exposed that A09-03 lacked the Fourteenth Amendment's effective date. Corrected the wording, added the 17 April 2009 commencement date to A09-03, and required all three Ninth Amendment rows to cite Proclamation R21 of 2009. Full Lean CI then passed on commit `43fa287d4f362538bc10394a79212d1fb9e387f2` ([run 51046522937](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51046522937)). All 37 build jobs, the 18-instrument source-audit coverage check and the 57-effect replay validator passed. Deployment pre-check passed; deployment was skipped ([run 51046524555](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51046524555)); no deployment is claimed. Amendments Ten to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps, wider current-law/precedent reconciliation, source hash verification and independent legal review remain open.

 
22 December 2026 — Tenth Amendment chronological replay

- Continued the existing effect-level replay; no amendment inventory was recreated. Added six ordered rows (A10-01–A10-06), extending the chronological matrix to 63 effects across Amendments One to Ten.
- Verified the official Gazette text, Government Gazette 24597, dated 19 March 2003; the Act was assented to on 19 March 2003. Section 10 delegates commencement to presidential proclamation. Proclamation R22 of 2003, Gazette 24698, fixed commencement at 20 March 2003; the Department of Justice's official amendment chronology records that date. The Citation of Constitutional Laws Act 5 of 2005 standardised the instrument's short title as the Tenth Amendment Act.
- Modelled the Tenth Amendment's distinct national/provincial framework: sections 46(1) and 105(1) made composition subject to Schedule 6A; sections 47(3) and 106(3) created the conditional retention exception for qualifying party changes.
- Modelled Schedule 6A item 2's 10% threshold for members changing party, counting members who left the nominating party during the same window. Modelled item 3 separately: ordinary merger had no 10% threshold, whereas subdivision and subdivision-and-merger did.
- Modelled item 4's ordinary windows (1–15 September in the second and fourth 365-day years after election), once-per-window restrictions, written Speaker/party confirmations, prohibition on involuntary party discipline without written consent, and four-month registration consequence for an unregistered new party.
- Modelled item 5's continuing composition, seven-day party candidate-list submission and seven-day Speaker Gazette notice. Modelled item 6's once-off first 15 days after Schedule commencement without the 10% threshold; calculated the initial window as 21 March–4 April 2003, distinct from the ordinary September windows.
- Preserved the judicial chronology: UDM v President (No 2), [2002] ZACC 21, declared the predecessor ordinary Membership Act 22 of 2002 invalid on 4 October 2002. The Tenth Amendment was enacted later as a constitutional amendment and repealed Act 22; the UDM judgment did not decide the validity of the later Tenth Amendment.
- Recorded the consequential transition in the previous Constitution's Schedule 2: the party represented by the vacating member fills the vacancy from the original list or, where applicable, the new Schedule 6A item 5(2) list; seats vacated after party dissolution are treated as forfeited and reallocated under item 7 or 14; and item 23A is replaced with the rule permitting a party to change its name at any time despite ss 47(3)(c) and 106(3)(c). Also recorded repeal of Act 22 of 2002, municipal-law reference changes from Schedule 6A to Schedule 6B, and deletion of item 9 from the former municipal Schedule 6A. Extended the existing Schedule 6 Annexure A model and validator to require these precise vacancy, forfeiture and party-name effects.
- Preserved the two schedule lineages. The Tenth Amendment's new national/provincial Schedule 6A was repealed by the Fourteenth Amendment, effective 17 April 2009. The Eighth Amendment's municipal Schedule 6A was amended and renumbered Schedule 6B by the Tenth Amendment, then separately repealed by the Fifteenth Amendment, also effective 17 April 2009. Current official Constitution annotations confirm both lineages.
- Added historical Lean structures and proof anchors in Parliament.lean; updated the chronological replay, amendment register, commencement audit and validator. The validator now requires 63 ordered effects, Tenth Amendment commencement and supersession metadata, the 10%/merger distinction, the initial transition dates and the historical model anchors.
- Primary sources: [Tenth Amendment Act 2 of 2003, Gazette 24597](https://justice.gov.za/legislation/acts/const10th-2003gg.pdf); [official Department of Justice amendment chronology](https://www.justice.gov.za/legislation/constitution/amendments.html); [Citation of Constitutional Laws Act 5 of 2005](https://www.gov.za/documents/citation-constitutional-laws-act); [Fourteenth Amendment Act](https://justice.gov.za/legislation/acts/const14th_2008gg.pdf); [Fifteenth Amendment Act](https://justice.gov.za/legislation/acts/const15th_2008gg.pdf); [Proclamation R21 of 2009, Gazette 32130](https://www.gov.za/sites/default/files/gcis_document/201409/3213021rg9071.pdf); [current official Constitution](https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf).
- Final verification on commit `5bef527970ffcaa5b1df0950771ab728df430e41`: all 37 Lean build jobs passed; the validator passed source-audit coverage for all 18 enacted amendment instruments and the 63-effect replay through Amendment Ten ([CI run 51141842651](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51141842651)). CI initially exposed a Lean projection error in the reorganisation-threshold theorem and a validator requirement for explicit initial-window dates in A10-05; both were corrected. The final validator also requires the official Justice commencement chronology, UDM v President (No 2) context, and the extended Schedule 6 Annexure A transition model. Deployment pre-check passed; deployment was skipped ([run 51141845765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51141845765)); no deployment is claimed. Amendments Eleven to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source hash verification and independent legal review remain open.


22 December 2026 — Eleventh Amendment chronological replay

- Continued the existing effect-level replay; no new instrument inventory was created. Added four ordered effects (A11-01–A11-04), extending the matrix to 67 effects across Amendments One to Eleven.
- Verified the official Gazette text: Constitution of the Republic of South Africa Second Amendment Act, 2003 (Act 3 of 2003), Government Gazette 24744, published 11 April 2003 and assented to 9 April 2003. Section 5 required presidential proclamation. Proclamation R53 of 2003, Gazette 25206, fixed commencement at 11 July 2003; the Department of Justice amendment chronology records the same date. The Citation of Constitutional Laws Act 5 of 2005 standardised the short title as the Eleventh Amendment Act.
- Replayed section 76(4)(b): a Chapter 13 Bill falls within section 76(1) where it includes any provision affecting the financial interests of the provincial sphere. The existing Section76Applicability model already contained the relevant financial-interest category; added a clause-level theorem making the Eleventh Amendment's breadth explicit while preserving the Money Bill exclusion.
- Replayed section 100: the amendment's heading and trigger, written notice to the NCOP within 14 days for subsection (1)(b) interventions, and termination if the NCOP disapproves within 180 days or has not approved by the end of that period. The existing NationalProvincialIntervention model already represented the operative procedure; added direct proof anchors for the 14-day notice and the 180-day approval condition. The notice/approval process remains limited to assumed-responsibility interventions under subsection (1)(b), not directive-only intervention under subsection (1)(a).
- Replayed section 103(1)(g): “Northern Province” became “Limpopo”. The current nine-province enumeration already used Limpopo; added a compact historical name-lineage type and proofs, without treating the former name as a current or additional province.
- Reconciled the substituted section 139(1)–(8) model against its separate ordinary, exceptional-dissolution, budget-failure and financial-recovery pathways. Wired the existing 14-day dissolution set-aside field into the validity predicate. Corrected the national fallback trigger so that it also covers the subsection (5) route where a municipality admits inability to meet its obligations and the provincial executive cannot, does not, or inadequately exercises the relevant powers. Added the amended trigger to the proof anchor.
- Updated the replay matrix and validator for all four effects, Gazette and commencement dates, the section 76 “includes any provision” scope, section 100 notice/approval periods, Limpopo lineage and section 139 admitted-inability fallback.
- Primary sources: [Eleventh Amendment Act 3 of 2003, Gazette 24744](https://justice.gov.za/legislation/acts/const11th-2003gg.pdf); [Department of Justice amendment chronology](https://www.justice.gov.za/legislation/constitution/amendments.html); [Proclamation R53 of 2003, Gazette 25206](https://en.wikisource.org/wiki/Commencement_of_the_Constitution_of_the_Republic_of_South_Africa_Second_Amendment_Act%2C_2003); [Citation of Constitutional Laws Act 5 of 2005](https://www.gov.za/documents/citation-constitutional-laws-act).
- The first Lean run exposed one proof-script tactic unavailable in the repository's Lean environment; replaced it with an explicit `by_cases` proof. The final Lean workflow passed on commit `76de0d71222556b2d3861585057d63b34288bf73` ([run 51143788978](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51143788978)): all 37 build jobs passed, all 18 instrument source-audit checks passed, and the 67-effect replay validator passed. The deployment pre-check passed and deployment was skipped ([run 51143789980](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51143789980)); no deployment is claimed. Amendments Twelve to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, instrument hash verification and independent legal review remain open.


22 December 2026 — Twelfth Amendment chronological replay

- Added five ordered effects (A12-01–A12-05), extending the replay matrix to 72 effects across the First to Twelfth Amendment Acts. The provision-level source audit inventory was already complete for all 18 enacted instruments; this work continues the effect-level replay and does not recreate that inventory.
- Verified the official Act: Constitution Twelfth Amendment Act of 2005, Act 5 of 2005, Government Gazette 28364, published 23 December 2005 and assented to 22 December 2005. Section 5(2) made section 103(3) effective on publication. Proclamation R8 of 2006 fixed 1 March 2006 for the rest of the Act, expressly excluding section 1 insofar as it inserted section 103(3). The replay matrix and validator preserve this split.
- Replayed section 103(1)–(2): the nine-province list and the new geographical-area rule based on the aggregate municipal-area maps referenced in Schedule 1A. The model continues to treat the map corpus as a source dependency rather than inventing geographic polygons.
- Corrected the Schedule 1A map-reference model. The previous notice1998Schedule1Map3Referenced flag could represent only Map 3 and therefore failed to record the Act's Map 4 reference for Gauteng and Map 5 reference for North West. Replaced it with an optional Schedule 1 map number and explicitly recorded Map 3 (Eastern Cape), Map 4 (Gauteng) and Map 5 (North West); added a proof that all three references are present. The Schedule 2 map-number lists remain separately recorded.
- Replayed section 103(3)(a)–(b), effective 23 December 2005: Parliament may legislate for legal, practical and other consequences of constitutional provincial-area redetermination within a reasonable time; the implementing Act may be enacted and implemented before the constitutional amendment takes effect, but transfers of provincial functions, assets, rights, obligations, duties or liabilities under it may occur only after the amendment takes effect. Added an explicit split-commencement model and proof anchor while retaining the existing transfer-timing theorem.
- Replayed deletion of section 155(6A), which removed the constitutional route for a municipal boundary to extend across provincial boundaries subject to provincial concurrence and national legislative authorisation. Replayed deletion of section 157(4)(b), the related rule prohibiting a ward within such a municipality from crossing the provincial boundary. Added historical-only models for both former rules. The companion Cross-boundary Municipalities Laws Repeal and Related Matters Act 23 of 2005 separately repealed statutory mechanisms and dealt with consequential municipal realignment; its effects are not misattributed to the constitutional Act.
- Judicial treatment is recorded precisely. Matatiele Municipality v President (No 1), [2006] ZACC 2, rejected the claim that Parliament had usurped the Municipal Demarcation Board's boundary function, but left the procedural validity question open. Matatiele Municipality v President (No 2), [2006] ZACC 12, later invalidated only the part of the Twelfth Amendment transferring the former Matatiele Local Municipality from KwaZulu-Natal to the Eastern Cape, because KwaZulu-Natal had failed to facilitate public involvement under sections 118(1)(a) and 74(8). The order was suspended for 18 months. The Thirteenth Amendment subsequently corrected the Eastern Cape/KwaZulu-Natal Schedule 1A determination after a renewed process. The Twelfth Amendment as a whole and its general map-based framework were not invalidated.
- Updated the replay matrix and validator for the five effects, exact commencement split, deleted former interprovincial municipal routes, Schedule 1A map references, and narrow Matatiele judicial history.
- Primary sources: [Twelfth Amendment Act 5 of 2005, Gazette 28364](https://justice.gov.za/legislation/acts/const12th-2005gg.pdf); [Proclamation R8 of 2006](https://en.wikisource.org/wiki/Commencement_of_the_Constitution_Twelfth_Amendment_Act_of_2005); [Matatiele (No 1), [2006] ZACC 2](https://www3.saflii.org/za/cases/ZACC/2006/2.html); [Matatiele (No 2), [2006] ZACC 12](https://www3.saflii.org/za/cases/ZACC/2006/12.html); [Thirteenth Amendment Act 23 of 2007](https://justice.gov.za/legislation/acts/const13th-2007gg.pdf); [Cross-boundary Municipalities Laws Repeal and Related Matters Act 23 of 2005](https://www.cogta.gov.za/cgta_2016/wp-content/uploads/2022/08/Cross-boundary-Municipalities-Laws-Repeal-and-Related-Matters-Act-No-23-of-2005.pdf).
- Final Lean CI passed on commit `1b8755cfe47105082afc651af82937fe17d6989d` ([run 51145832938](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51145832938)): all 37 build jobs passed, all 18 instrument source-audit checks passed, and the 72-effect chronological replay validator passed. Deployment pre-check passed and deployment was skipped ([run 51145838417](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51145838417)); no deployment is claimed. Amendments Thirteen to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, source hash verification and independent legal review remain open.


22 December 2026 — Thirteenth Amendment chronological replay

- Added two ordered effects (A13-01 and A13-02), extending the chronological replay to 74 effects across the First to Thirteenth Amendment Acts. The existing provision-level source audit coverage for all 18 enacted instruments remains unchanged; this is the next effect-level replay tranche.
- Verified the official Constitution Thirteenth Amendment Act 23 of 2007, Government Gazette 30597, published 14 December 2007 and assented to 13 December 2007. The Act contains no separate delayed commencement clause; the official Department of Justice amendment chronology records commencement on publication, 14 December 2007.
- Replayed section 1's two Schedule 1A substitutions separately: the Eastern Cape determination (Map 3 of Schedule 1 and Maps 6–11 of Schedule 2 to Notice 1998 of 2005) and the KwaZulu-Natal determination (Maps 22–32 of Schedule 2). The replacement map lists are textually identical to the Twelfth Amendment's original Schedule 1A entries. The Thirteenth Amendment's legal effect is therefore fresh constitutional substitution and re-enactment following the Matatiele procedural defect, not a new cartographic allocation or newly drawn boundary.
- The Bill memorandum (B24-2007, published in Gazette 29910 on 25 May 2007) expressly explains why both provinces' Schedule 1A entries were substituted: although the Matatiele II order was framed around the former Matatiele municipality, the KZN legislature's failure to facilitate public involvement could have knock-on effects for other constitutional boundary changes referring directly to KwaZulu-Natal; those changes also affected the Eastern Cape. The memorandum says the amendment had to be processed afresh, that both provincial legislatures' approval was required under section 74(8), and that both legislatures had to facilitate public involvement under section 118(1)(a) when considering the re-enacted provisions. It also records that the Bill was published for public comment and submitted to provincial legislatures under section 74(5). The model records these as stated process requirements, not as an independently audited transcript of every hearing or vote.
- Formalised the two substitutions and proved that both province entries are replaced while their Schedule 1 / Schedule 2 map references remain unchanged. This avoids a misleading inference that the Thirteenth Amendment changed the cartographic boundary allocation.
- Formalised the Matatiele II judicial chronology: judgment 18 August 2006; the invalidated transfer was the former Matatiele Local Municipality designated KZ5a3; the defect was KwaZulu-Natal's failure to facilitate public involvement under sections 118(1)(a) and 74(8); the invalidity order was suspended for 18 months (to 18 February 2008); the Thirteenth Amendment commenced 14 December 2007, before that suspension expired. The judgment did not invalidate the whole Twelfth Amendment.
- Updated A12-05's subsequent-history statement to distinguish the narrow KZ5a3 invalidity from the later fresh substitutions, and to state that the 2007 map lists reproduce the original Twelfth Amendment map allocations.
- Updated the replay validator for 74 ordered effects, the two 14 December 2007 commencement dates, the exact map lists, the identical-text/re-enactment distinction, and the limited Matatiele remedy.
- Primary sources: [Constitution Thirteenth Amendment Act 23 of 2007, Gazette 30597](https://justice.gov.za/legislation/acts/const13th-2007gg.pdf); [Constitution Thirteenth Amendment Bill B24-2007 and memorandum](https://www.gov.za/sites/default/files/gcis_document/201409/b24-07.pdf); [Matatiele Municipality v President (No 2), [2006] ZACC 12](https://www3.saflii.org/za/cases/ZACC/2006/12.html); [Department of Justice amendment chronology](https://www.justice.gov.za/legislation/constitution/amendments.html); [current Schedule 1A annotations](https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf).
- CI initially exposed an unavailable `Decidable` instance in a quantified proof over propositions; replaced it with concrete proofs for the two substituted province records, with explicit simplification. The first successful Lean workflow passed on commit `eb3013e5d9e78fee6fed91ff7310138d770c9502` ([run 51148825426](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51148825426)): all 37 build jobs passed, all 18 instrument source-audit checks passed, and the 74-effect chronological replay validator passed. CI also identified an unrelated unused section 146 proof binder; renamed it with an underscore to remove the warning. The final current-master Lean workflow passed on commit `029113f2776f87a8253b3cea5e436509f316f18d` ([run 51149335643](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51149335643)): all 37 build jobs, all 18 instrument source-audit checks and the 74-effect replay validator passed without Lean warnings. Deployment pre-check passed and deployment was skipped ([run 51149337565](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51149337565)); no deployment is claimed. Amendments Fourteen to Eighteen remain for chronological replay; the three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, source hash verification and independent legal review remain open.


22 December 2026 — Fifteenth Amendment chronological replay

- Added five ordered replay effects (A15-01–A15-05), extending the chronological matrix to 86 effects across the First to Fifteenth Amendment Acts.
- Verified the Constitution Fifteenth Amendment Act of 2008: assented to 6 January 2009, published in Government Gazette 31792 on 9 January 2009. Section 6 delegates commencement to presidential proclamation; Proclamation R22, published in Gazette 32130 on 16 April 2009, fixed commencement for 17 April 2009.
- Replayed sections 46(1) and 47(3)(c): removed the residual Schedule 6A qualification from National Assembly composition and the remaining party-departure exception from National Assembly membership-loss rules. These are consequential and residual-text changes following the Fourteenth Amendment's repeal of the national/provincial Schedule 6A, not a revival of floor-crossing.
- Replayed section 157(1) exactly as enacted: removed the words "Subject to Schedule 6A" from the Municipal Council composition provision. The Act's wording is preserved even though the municipal schedule had been renumbered Schedule 6B by the Tenth Amendment; the source text is not silently corrected.
- Replayed the insertion of section 158(3): vacancies in a Municipal Council must be filled in terms of national legislation. The model records the constitutional allocation to national legislation and does not invent the contents of the implementing procedure.
- Replayed repeal of Schedule 6B, preserving its lineage as the municipal schedule inserted by the Eighth Amendment and renumbered by the Tenth Amendment. It remains distinct from national/provincial Schedule 6A, repealed by the Fourteenth Amendment; both repeals commenced on 17 April 2009.
- Added source-bounded Lean models and theorem anchors in Parliament.lean, LocalGovernment.lean and Schedules.lean. Extended the replay validator to require all five effects, exact publication/commencement dates, the official Act and Proclamation R22 sources, the statutory Schedule 6A wording in section 157, the national-legislation vacancy rule and distinct schedule lineage. The first validator run caught a wording mismatch in the A15-03 explanatory lineage field; the source-led wording was made explicit as 'renumbered Schedule 6B' rather than weakening the validator.
- Primary sources: [Constitution Fifteenth Amendment Act of 2008, Gazette 31792](https://www.justice.gov.za/legislation/acts/const15th_2008gg.pdf); [Proclamation R22 of 2009, Gazette 32130](https://www.gov.za/documents/notices/constitution-fifteenth-amendment-act-commencement-16-apr-2009); [Department of Justice schedule annotations](https://www.justice.gov.za/legislation/constitution/sch.html).
- Remaining chronological replay: Amendments Sixteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open. No claim of current-law completeness or independent legal validation is made.

22 December 2026 — Sixteenth Amendment chronological replay

- Added A16-01 and A16-02, extending the ordered amendment replay from 86 to 88 effects across the First to Sixteenth Amendment Acts.
- Verified the Constitution Sixteenth Amendment Act of 2009 was assented to on 25 March 2009 and published in Government Gazette 32065 on 26 March 2009. Section 2 required presidential proclamation; Proclamation R20, published in Gazette 32091 on 2 April 2009, fixed commencement for 3 April 2009.
- Replayed section 1's two Schedule 1A substitutions exactly: Gauteng's Map No. 4 reference and North West's Map No. 5 reference now point to the corresponding maps in Notice 1490 of 2008, replacing the prior references to Schedule 1 of Notice 1998 of 2005.
- Kept the model deliberately bounded. The amendment changes the constitutional source references for two map sheets; it does not reproduce the maps, infer their geometry, or model a new province-boundary shape. The underlying Notice 1490 map material remains an external source dependency.
- Added a Lean structure for the two external-reference substitutions and proofs that exactly two Schedule 1A references are changed, that Gauteng and North West are the affected provinces, and that map numbers 4 and 5 are preserved while the notice reference changes.
- Extended the replay validator to require the 88 ordered effects, exact Gazette and commencement dates, official Act and Proclamation R20 sources, the two province-specific substitutions and the Lean proof anchors.
- Primary sources: [Constitution Sixteenth Amendment Act of 2009, Gazette 32065](https://www.justice.gov.za/legislation/acts/const16th_2009gg.pdf); [Proclamation R20 of 2009, Gazette 32091](https://www.gov.za/sites/default/files/gcis_document/201409/3209120rg9065.pdf).
- Remaining chronological replay: Amendments Seventeen and Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open. No claim of current-law completeness or independent legal validation is made.

22 December 2026 — Seventeenth Amendment chronological replay

- Added A17-01 through A17-11, extending the ordered chronological replay from 88 to 99 effects across the First to Seventeenth Amendment Acts.
- Verified the Constitution Seventeenth Amendment Act, 2012 was assented to and published in Government Gazette 36128 on 1 February 2013. Section 11 deferred commencement to presidential proclamation; Proclamation R35, published in Gazette 36774 on 22 August 2013, fixed commencement for 23 August 2013.
- Replayed all eleven distinct constitutional effects: Chief Justice's head-of-judiciary role and judicial norms/standards; court-system categories; Constitutional Court's apex status, broader leave-based jurisdiction and confirmation role; Supreme Court of Appeal jurisdiction; single High Court of South Africa and statutory Divisions/seats; lower-court constitutional limits; specified invalidity-order confirmation; inherent powers of the named superior courts; acting judicial appointments; and the JSC's Division-specific provincial membership.
- Added SeventeenthAmendmentJudicialRestructuring in Judiciary.lean, with eleven separately named propositions and a theorem exposing all eleven effects from a valid change-set. Existing section-level Chapter 8 models remain the detailed constitutional predicates; this instrument-level structure binds the replay to the amendment's discrete changes.
- Preserved the distinction between the constitutional amendment and the Superior Courts Act, 2013. Their commencement coincided, but the latter is separate implementing legislation. The amendment's constitutional framework is not treated as if it itself contained the later Act's detailed institutional machinery.
- The previous Sixteenth Amendment CI attempt exposed a validator defect, not a Lean compilation defect: the A16 check searched for province names in the operative-effect column even though the register correctly stores them in the target column. Corrected the validator to check province in target and map/notice identifiers in operative_effect; the preceding CI log showed all 37 Lean build jobs completed successfully before that validator assertion stopped the workflow.
- Extended the validator to require the 99 ordered effects, all eleven A17 records, exact Gazette/commencement dates, the official Act and Proclamation R35, and the Seventeenth Amendment Lean proof anchor.
- Primary sources: [Constitution Seventeenth Amendment Act, 2012, Gazette 36128](https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf); [Proclamation R35, 2013, Gazette 36774](https://www.justice.gov.za/legislation/notices/2013/20130822-gg36774-nor35-const17th-commence.pdf); [South African Government summary of concurrent Superior Courts Act commencement](https://www.sanews.gov.za/south-africa/superior-courts-act-comes-effect).
- Remaining chronological replay: Eighteenth Amendment only. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open. No claim of complete current-law verification or independent legal validation is made.

22 December 2026 — Eighteenth Amendment and chronological replay closure

- Added A18-01 and A18-02, completing the chronological amendment replay: 101 effects across all eighteen enacted constitutional amendment Acts.
- The two entries record the exact substantive changes made by section 1 of the Constitution Eighteenth Amendment Act 3 of 2023: section 6(1)'s twelve-language list, including South African Sign Language; and section 6(5)(a)'s revised Pan South African Language Board mandate, including deletion of the former separate sign-language limb.
- Added EighteenthAmendmentSection6ChangeSet and a theorem exposing its four linked textual consequences. The existing twelve-language enumeration, South African Sign Language membership theorem, and LanguageBoardDevelopmentDuty remain the underlying semantic representation.
- Added EighteenthAmendmentCommencementEvidence to preserve the assent date (19 July 2023), Act Gazette publication (27 July 2023), Proclamation 321 signature (26 March 2026), its Gazette publication (26 June 2026), and Erratum 324 publication (2 July 2026). The model explicitly records the unresolved commencement interpretation instead of collapsing signature and promulgation into one date.
- Researched Interpretation Act 33 of 1957, section 13(1), and Block v Upington Correctional Supervision and Parole Board and Others [2023] ZANCHC 72, paragraphs 38–39. On that basis, the replay provisionally uses 26 June 2026 (Gazette publication) as the operative date: the proclamation says "immediate effect" but does not expressly fix the earlier signature date. The Department of Justice Acts index records 26 March 2026, so the discrepancy remains explicitly disclosed and requires independent legal review.
- Extended the validator to require 101 ordered effects, both A18 entries, official Act/proclamation/erratum source identifiers, the commencement qualification, and the two new Lean anchors. Also corrected the A18 validator's scope so it loads its own replay rows rather than relying on a local variable from another function.
- The previous Seventeenth Amendment Lean workflow subsequently completed successfully (run 51153301305). Its paired deployment workflow passed pre-check; the actual deploy job was skipped.
- Primary sources: [Eighteenth Amendment Act 3 of 2023, GG 49041](https://justice.gov.za/legislation/acts/2023-003-Constitution18thAmendment-gg49041-GoN3730-27Jul2023.pdf); [Proclamation 321, GG 54901](https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf); [Erratum 324, GG 54933](https://justice.gov.za/legislation/notices/2026/20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf); [Interpretation Act 33 of 1957](https://www.justice.gov.za/legislation/acts/1957-033.pdf); [Block judgment](https://www3.saflii.org/za/cases/ZANCHC/2023/72.html).
- Chronological replay is now closed as an instrument-level sequence. Remaining substantive work: close the three Sixth Amendment partial model gaps, reconcile all current-law/precedent dependencies, verify source hashes, and obtain independent legal review. Replay closure does not mean the constitutional model is doctrinally or legally complete.

22 December 2026 — Sixth Amendment partial model gaps closed (A06-02 to A06-04)

- Re-examined the three remaining Sixth Amendment replay gaps against the official current Chapter 4 text and the 2001 amending instrument.
- Section 52(2): confirmed the existing Section52ElectionPresidingAuthority model captures the Chief Justice presiding route, the alternative designated-judge route and the Speaker's separate role in the Deputy Speaker election.
- Section 54: confirmed the existing Section54NonMemberExecutiveParticipation model separates the President, non-member Cabinet members and non-member Deputy Ministers, and preserves both the Assembly rules-and-orders qualification and the prohibition on voting. Added section54_all_participation_conditions to expose all five predicates in one proof.
- Section 58(1): confirmed the existing Section58FreedomOfSpeech and Section58ProceedingsImmunity models expressly cover Cabinet members, Deputy Ministers and Assembly members, distinguish speech freedom from proceedings immunity, and retain the constitutional forum/subject-matter limits.
- Updated A06-02 through A06-04 to CURRENT_RULE_REPRESENTED, attached exact Lean anchors and the official current Chapter 4 source, and removed the obsolete partial-gap assertions. The validator now requires the models and proofs rather than requiring those gaps to remain open.
- Official current text: https://www.justice.gov.za/legislation/constitution/chp04.html. The official Chapter 4 page confirms the current text of sections 52(2), 54 and 58(1), including the Deputy Minister coverage and the distinct non-voting and privilege rules.
- The Eighteenth Amendment replay remains at 101 effects; the three Sixth Amendment gaps are now closed at the clause-model level. This does not close broader current-law/precedent reconciliation, source-hash verification or independent legal review.

22 December 2026 — Replay and validator follow-through

- Corrected the replay validator's A18-02 history field so it records the 26 March 2026 signature date explicitly, as it already did for A18-01; both rows now carry the same commencement qualification.
- Corrected the validator's final replay diagnostic to report all 101 effects across eighteen enacted amendment Acts. The previous diagnostic still described the Eighteenth Amendment as outstanding.
- The three Sixth Amendment clause-level gaps (A06-02, A06-03 and A06-04) are now marked CURRENT_RULE_REPRESENTED and are enforced by explicit model/proof checks.



## 23 December 2026 — Section 9 subsection architecture and obligation separation

- Began the ordered Section 9 tranche against the pinned English source span in `en/02.md` (lines 24–28) and the official Department of Justice constitutional text.
- Added a five-constructor `Section9Subsection` catalogue, with separate proofs of its five-entry length, duplicate freedom and constructor completeness. The catalogue records the five textual components without collapsing their legal functions.
- Added `Section9ProhibitionRoute` to keep the State prohibition in subsection (3) distinct from the person prohibition in subsection (4). This is a textual route classification, not a final determination of the legal classification of every public or private actor.
- Added `Section9FourCompositeObligation` to make the subsection (4) person-prohibition record and national-legislation duty independently addressable. A concrete logical separation witness proves that the person-level prohibition can hold in the formal inputs while the separate enactment component is false; this demonstrates non-entailment only and is expressly not a factual finding about South African legislation. Enactment and the stated preventive/prohibitory purpose remain separate inputs.
- Added duplicate-free and constructor-completeness proofs for all sixteen expressly listed subsection (3) grounds. The catalogue is expressly non-exhaustive because the constitutional text uses "including".
- Updated all five Section 9 rows in `CHAPTER2_CLAUSE_AUDIT.tsv` and the corresponding five remediation-queue rows with the new Lean anchors and the bounded semantic explanation. All five rows remain PARTIAL / HISTORICAL_SOURCE_ONLY; no doctrinal, current-law or factual closure is claimed.
- The existing models for subsection (1)'s three guarantees, subsection (2)'s permissive advancement measures, subsections (3)–(4)'s separate prohibitions, and subsection (5)'s rebuttable listed-ground presumption were retained.
- Verification limitation: the GitHub Actions run lookup returned no push-triggered workflow for the API-created audit commits. No Lean build or CI pass is claimed for this tranche. A full integrated Lean build and repository guards remain required before treating the code changes as verified.
- Next: execute the full Lean build and audit validators; then review Section 9 authority and model assumptions, especially the meaning of "person", the relationship between listed and analogous grounds, substantive unfairness, multi-ground analysis, section 36 interaction and the legal effect/adequacy of the national legislation.


23 December 2026 — Section 9 foundational equality authority integration

- Reviewed the foundational equality authorities *Harksen v Lane* [1997] ZACC 12, *Minister of Finance v Van Heerden* [2004] ZACC 3 and *National Coalition for Gay and Lesbian Equality v Minister of Justice* [1998] ZACC 15 against their reported judgments and pinpoint paragraphs.
- Added a bounded Harksen sequence: differentiation/rational connection; specified-ground discrimination versus the objective dignity/comparable-serious-impact threshold for an unspecified ground; and the distinct unfairness inquiry, including complainant proof and impact for an unspecified ground. The interim-Constitution origin is explicitly preserved; later section 9 application is separately noted.
- Added the Van Heerden majority's three cumulative section 9(2) requirements: disadvantaged target class; design to protect or advance; and promotion of equality. A diagnostic witness records the majority's rejection of strict necessity as an additional condition. The separate concurrence is not merged into the main judgment.
- Added National Coalition's bounded substantive-equality propositions: equal concern and respect, non-uniformity, and no use of difference as a basis for exclusion, marginalisation, stigma or punishment.
- Added all three authorities to the case-law register with pinpoints, primary-source links, integration status and limitations. Expanded the case-law register validator from 21 to 24 records and added mandatory checks for the three new authority/model links.
- Updated all five Section 9 clause-audit and remediation-queue entries with the relevant authority anchors. The five rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Created `lean/SECTION9_AUTHORITY_REVIEW.md` as the detailed authority and limitation record.
- Audit finding retained as OPEN: the current actor model routes State discrimination to subsection (3) and non-State conduct to subsection (4). The constitutional text's different addressees do not, without further authority, justify assuming those categories are mutually exclusive. The meaning of "person", including juristic persons and organs of state, requires a separate legal review before changing the model.
- Verification limitation: local Lean tooling is absent and a repository clone failed because GitHub network access was unavailable. No `lake build`, repository guard pass or CI pass is claimed. The new code and validator changes remain uncompiled/unexecuted until a workflow run is observed.
- Next: resolve actor overlap and the meaning of "person"; integrate intersectionality and section 36 authority; assess the PEPUDA implementation duty and the legal effect of the Equality Act; then strengthen the model before attempting semantic closure.


23 December 2026 — Section 9 authority verification follow-through

- GitHub Actions run 51183944501 compiled all 37 Lean build targets successfully, including `SouthAfricaConstitution.Rights`; the new Section 9 definitions and proofs are therefore Lean-kernel accepted.
- The first full workflow then stopped at `check-case-law-register.py`, not at Lean compilation or a Section 9 clause-audit check. The validator's record count had been updated to 24, but its aggregate status tuple still expected the prior 13 targeted / 1 lineage / 7 initial distribution. The actual, intentional distribution is 16 / 1 / 7 after adding the three targeted equality authorities.
- Corrected the stale aggregate expectation to 16 / 1 / 7. The complete workflow must rerun from the new commit; no repository-guard pass is yet claimed.


23 December 2026 — Section 9 later-authority integration and rationality-route correction

- Reviewed *Mahlangu v Minister of Labour* [2020] ZACC 24, *Daniels v Scribante* [2017] ZACC 13, *Pillay* [2007] ZACC 21 and *King NO v De Jager* [2021] ZACC 4 against the reported judgments, including the relevant pinpoint passages.
- Corrected a material Harksen-model ambiguity: `HarksenClaimBasis` now distinguishes a combined section 9(1)/(3) claim, for which the preliminary rationality inquiry applies, from a claim confined to section 9(3), for which *Mahlangu* para 157 says that preliminary stage is inapposite.
- Added `MahlanguIntersectionalImpactAssessment` to preserve multiple grounds, their interaction, structural/historical disadvantage and group/person impact. The register separates the para 157 route proposition from the intersectionality discussion at paras 73–93 and explicitly flags opinion-level attribution for further audit.
- Added `DanielsHorizontalEqualityPrinciple` for vertical and horizontal equality, the negative nature of the section 9(4) private-person duty and section 8(2)'s context-dependent natural/juristic-person application.
- Added `PillayEqualityActRoute` and `EqualityActSection14Assessment` to distinguish an Equality Act cause of action from direct constitutional claims and to keep the statutory fairness factors separate from the constitutional Harksen analysis.
- Added `KingSection36Observation` to record the section 9(4)/section 36 caution at paras 140–141 without converting the Court's expressed doubt into a definitive universal holding. *King*'s statement that section 9(4) prohibits every person, including a testator, is recorded separately.
- Added four authorities to `CASE_LAW_REGISTER.tsv`; expanded the register validator to require 28 records and the 20 targeted / 1 interpretive-lineage / 7 initial-reference distribution, with checks for the four new model links.
- Updated all five Section 9 clause audit rows and all five remediation rows with the new authority anchors and revised semantic gaps. The records remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Expanded `SECTION9_AUTHORITY_REVIEW.md` with detailed authority summaries, opinion/holding limitations, statutory currency caveats and the revised actor-scope analysis.
- Statutory currency caveat: the South African Government Act page points to a PEPUDA consolidation updated to 3 April 2024. That does not establish the absence of later amendments or commencement instruments by the present review date. No complete post-April-2024 currency certification is claimed.
- Verification: fresh integrated Lean build and repository guards are required after these commits. No CI pass is claimed until the new workflow run completes successfully.
- Next: complete opinion-level audit of *Mahlangu*; refine actor capacity and section 8(2) applicability for public/juristic persons; verify PEPUDA's current consolidated text and commencement/amendment history; review later treatment of *King* and the boundaries of section 36; then apply the resulting model to clause-specific test cases.


23 December 2026 — CI guard correction

- The integrated Lean build completed successfully across all 37 jobs, including `Rights.lean`.
- The first full guard run then failed only in the newly added Daniels case-law assertion: the validator expected the literal phrase "s 8(2)", while the register correctly used "Section 8(2)". Corrected the validator to match the register's explicit wording; no legal or model condition was relaxed.
- Lean also emitted one unused-parameter warning in the new Pillay theorem. Removed the redundant parameter. The theorem still proves that an unchallenged Equality Act claim is determined within the statutory framework; the implication is represented directly.
- All other guards reached before the Daniels assertion passed, including source baseline, section 7 matrices, case-law register structure, and the Section 9 chapter audit. A fresh workflow run is required to establish the complete guard result after these corrections.


23 December 2026 — Section 9 opinion-attribution and actor-capacity correction

- Audited the complete reported opinions in *Mahlangu* [2020] ZACC 24. Victor AJ's majority is paras 1–131; Jafta J's dissent is paras 132–182; Mhlantla J concurs separately. The intersectionality analysis at paras 73–93 is in the majority. The route-specific rationality formulation at para 157 is Jafta J's dissent, not a majority holding. Renamed the model to `MahlanguJaftaDissentClaimBasis`, rewrote the case-law register pinpoints/proposition/limitations, and updated the validator to enforce opinion attribution.
- Audited *Daniels* [2017] ZACC 13. Madlanga J's majority at paras 38–41 describes a contextual section 8(2) inquiry and does not categorically exclude positive private duties; the nature of the duty is relevant but not dispositive. Jafta J's paras 156–162 are dissenting; paras 158–159's negative-duty-only account must not be attributed to the majority. Split the Lean representation into `DanielsMadlangaMajorityHorizontalApplication` and `DanielsJaftaDissentHorizontalEqualityPrinciple`, and updated the register and guard.
- Corrected the prior mutually exclusive actor enum. `DiscriminationActor` now records State capacity, natural-person status, juristic-person status, section 9(4) person classification and section 8(2) applicability independently. `DiscriminationClaim.prohibitionSources` can represent both section 9(3) and section 9(4) routes where the legal classification supports both. The model does not presume every State entity is necessarily a section 9(4) person.
- Updated all five Section 9 clause-audit rows and corresponding remediation-queue entries to remove the former single-source actor assumption and cite the corrected majority/dissent models. All five remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Checked the official South African Government PEPUDA page. It lists amendments through the Judicial Matters Amendment Act 15 of 2023 and links to a consolidated text updated to 3 April 2024. No later amendment was identified in the official listing checked, but the consolidation is not current through 23 December 2026; no post-April-2024 completeness certification is claimed.
- The preceding Lean workflow (run 51185096334) built all 37 targets successfully, including Rights.lean, but failed at the case-law validator. The failure was the validator's case-sensitive search for lower-case "section 8(2)" while the register uses "Section 8(2)". Corrected the guard to compare the limitations field case-insensitively. A fresh workflow is required; this correction has not yet been CI-verified.
- Next: run the complete Lean build and all guards; continue the opinion-level review of equality authorities; resolve the section 9(4) meaning of "person" and section 8(2) applicability for State/juristic actors; complete PEPUDA amendment/commencement provenance; and formalise representative fact/evidence-sensitive claims. Independent South African legal review remains required.


23 December 2026 — Lean compiler feedback and correction

- The first build after the opinion/actor refactor failed in `Rights.lean`, not in a repository guard. The compiler identified a duplicated consecutive doc-comment before `DiscriminationActor`, and an invalid theorem attempting to use a proposition-valued field as though the proposition itself were a proof.
- Removed the obsolete comment and removed the invalid tautological theorem. The section 8(2) applicability remains an independent proposition-valued field on the actor record; it is not converted into a proved fact by the model.
- Removed the corresponding obsolete theorem anchor from the five Section 9 audit rows and synchronised all five remediation rows.
- A fresh Lean workflow is required for the corrected source. No compile or guard pass is claimed until that run completes.


23 December 2026 — second Lean compiler correction

- The next build isolated one remaining syntax defect: an obsolete comment describing the *Mahlangu* paragraph 157 proposition as a general Court clarification remained immediately before the replacement dissent-specific docstring. Lean rejected the consecutive doc comments.
- Removed the obsolete comment. The dissent-specific declaration and its explicit attribution remain intact. The prior type error is also resolved; no other compiler error was reported in that run.
- A fresh build is now required against the corrected file. The opinion attribution and actor-capacity changes remain unverified until the new workflow passes.


23 December 2026 — Section 9 authority and actor-capacity tranche: verification closure

- Corrected the two opinion-attribution defects identified in *Mahlangu* and *Daniels*. The rationality-route statement at *Mahlangu* para 157 is Jafta J's dissent; its intersectionality analysis at paras 73–93 is Victor AJ's majority. In *Daniels*, Madlanga J's majority at paras 38–41 provides the contextual section 8(2) inquiry; Jafta J's paras 156–162 contain the narrower negative-duty-only dissent.
- Replaced the exclusive State/non-State actor enum with independent State, natural-person, juristic-person, section 9(4) person-status and section 8(2) applicability inputs. The route list can represent section 9(3) and section 9(4) simultaneously where the legal classification supports both; no blanket conclusion is made about every State entity.
- Added separate *King* models: Jafta J's majority common-law public-policy route (para 41), the majority's section 9(4)/section 36 caution (paras 132–141), and Victor AJ's separate concurrence on Equality Act subsidiarity (paras 191–200). The case-law register, validator, Section 9 audit and remediation queue now preserve these distinct opinions.
- PEPUDA source review: the official Justice/Government consolidated record lists the Judicial Matters Amendment Act 15 of 2023 as the latest listed amendment and records commencement on 3 April 2024. No later amendment appears in the official consolidated record checked; that record does not independently certify the absence of every later Gazette or commencement instrument through the present date.
- Verification: Lean formalisation workflow run 51186758027 completed successfully. All 37 Lean targets compiled; the case-law register validated at 28 records (20 targeted proposition models, one interpretive-lineage model, seven initial references); all Chapter 2 audit and remediation guards passed; the broader repository guard suite passed. Deployment pre-check succeeded, but the actual deploy job was skipped; no deployment is claimed. No legal completeness or independent counsel review is implied by CI.
- All five Section 9 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Next work: formalise the PEPUDA/Employment Equity Act boundary under PEPUDA section 5(3), verify current amendments and commencement for both statutes, resolve the precise meaning of "person" for State/juristic actors, review later treatment of *Mahlangu*, *Daniels* and *King*, and construct fact/evidence-sensitive test cases. Independent South African legal review remains necessary.


## Section 9(5) — ground-scoped presumption (23 December 2026)

Implemented a multi-ground Section 9(5) model in `Rights.lean`.
`Section9FiveGroundClaim` requires exact correspondence between pleaded
listed grounds and per-ground assessments. Each assessment derives
discrimination from its matching `HarksenGroundAssessment`; no
independent discrimination Boolean is accepted. The presumption is
calculated per ground from that ground's discrimination finding and its own
unrebutted fairness assessment. A fairness finding on one ground cannot
rebut another ground's presumption. The existing single-event abstraction
is retained for compatibility but is not the multi-ground model.

Added theorem-dependency documentation and CI source guards for the new
proof anchors. This is a structural formalisation milestone only: it does
not establish evidence, causation, substantive fairness, or the outcome of
any real dispute. The Section 9 clause audit remains open and no clause is
being marked complete pending compilation, full CI and independent legal
review.


## Section 9(3)–(5) — integrated ground-specific prohibition route (23 December 2026)

Added `Section9IntegratedGroundAssessment` and `Section9IntegratedClaim` to connect the Section 9(5) ground-scoped listed-ground presumption to the Section 9(3)/(4) prohibition architecture. The integrated model evaluates unfairness separately for each ground: listed grounds use the Section 9(5) discrimination-plus-unrebutted-fairness route; unlisted grounds retain the claimant's separate unfairness burden. It also retains independent State-actor and Section 9(4) person-route inputs, including the possibility that both routes apply.

Added theorem anchors for listed/unlisted route separation, preservation of the unlisted claimant burden, actor-route necessity, and ground-specific unfairness in a prohibited claim. This is a new integrated structural abstraction; existing `Section9ThreeStateClaim` and `Section9FourPersonClaim` compatibility structures have not been silently reinterpreted. The next audit must decide whether to migrate those wrappers or retain them as clause-specific views over the integrated claim.

No clause status is promoted. The five Section 9 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY pending full compilation, validators, authority review and independent legal review.


### Compatibility boundary clarified (23 December 2026)

The older `Section9ThreeStateClaim` and `Section9FourPersonClaim` wrappers are now explicitly documented in source as coarse-grained compatibility views, not ground-sensitive multi-ground models. The integrated claim exposes independent State and Section 9(4) route predicates, with a proof that both can apply concurrently. Added a proof that established fairness defeats the Section 9(5) presumption for the corresponding listed ground. CI theorem-source guards were extended accordingly. These changes do not migrate or delete the compatibility wrappers.


### Migration audit — legacy subsection wrappers (23 December 2026)

The legacy wrappers were inspected against the integrated claim's required data and invariants. Neither admits a semantics-preserving total conversion as currently defined:

- `Section9ThreeStateClaim` has an affected person, ground list, exact Harksen assessment correspondence and a claim-level unfairness proposition. It has no discriminator value or `DiscriminationActor` record. The integrated type requires both. More importantly, its free-standing `unfair` proposition cannot be assigned to any particular ground assessment without adding a new ground-indexed premise. Supplying an arbitrary actor/discriminator or copying `unfair` to every ground would invent facts or strengthen/weaken the claim.
- `Section9FourPersonClaim` has discriminator and target values and a ground list, but no actor-capacity classification, no Harksen assessment list, and independent claim-level `discriminationOccurred`/`unfair` propositions. Exact ground mapping alone cannot prove that the old discrimination proposition is equivalent to any assessment-derived discrimination conclusion, nor can the old unfairness proposition be assigned to the same ground.

Accordingly, no implicit or total adapter is sound. The wrappers remain source-compatible legacy views and are not canonical for multi-ground outcomes. A future migration should introduce clause-specific grounded records (or require explicit caller-supplied evidence/assessment correspondence) and prove one-way preservation theorems before replacing existing constructors. The Section 9(3) and Section 9(4) statutory routes must remain separately visible; the generic integrated claim's route disjunction must not erase their clause-specific scope.

This is a structural type audit, not a conclusion about the legal meaning of "State", "person", or the evidential burdens in a particular case.


### Lean build failure and correction (23 December 2026)

Workflow 3653 reached the Rights module and failed at the two branches of `section9_integrated_claim_requires_actor_route`: `simp` made no progress when asked to contradict the actor's false and true Boolean equalities. Replaced those ineffective simplifier calls with explicit equality elimination. The earlier 3653 failure remains recorded; the corrective commit requires a fresh full workflow.


### Actor-bound Section 9 claim layer (23 December 2026)

Added `Section9ActorBoundGroundedClaim`. Its actor-classification function is keyed by person identity; the discriminator's classification is obtained by applying that function to the actual discriminator. This closes a gap in the earlier integrated abstraction, which carried an actor classification alongside a discriminator but did not bind the two.

Added distinct `Section9ThreeGroundedClaim` and `Section9FourGroundedClaim` wrappers. Each requires its own route proof. Both reuse per-ground Harksen/fairness assessments, while their prohibited predicates remain route-specific. The shared unfair-discrimination condition requires the same assessment to establish discrimination and unfairness.

Proof anchors:
- `section9_3_grounded_claim_uses_discriminator_actor`
- `section9_3_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_4_grounded_claim_uses_discriminator_actor`
- `section9_4_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_grounded_routes_remain_independent`
- `section9_grounded_no_state_route_no_section9_three_prohibition`
- `section9_grounded_no_person_route_no_section9_four_prohibition`

This is an additional grounded layer, not a silent rewrite of the legacy wrappers or earlier integrated abstraction. Actor classification remains an explicit legal input; the model does not decide whether a real actor is the State or a person for subsection (4). This layer does not decide evidential sufficiency, horizontal applicability, or substantive unfairness. The clause-specific wrappers are the preferred representation for new Section 9(3)/(4) claims; the generic integrated type remains useful for comparative route reasoning but does not itself bind actor classification to discriminator identity.

Fresh full CI verification is pending.


### Actor-bound proof correction (23 December 2026)

The first build of the new actor-bound layer exposed the same Lean proof-shape issue previously encountered in the integrated route guard: a Boolean equality hypothesis is a proposition, not a function that can be applied to the opposite route hypothesis. Replaced both ineffective applications with explicit construction and elimination of the contradiction false = true. The failed run is retained in CI history; the corrected source requires a fresh full build.


### Section 9 actor classification and section 8(2) boundary (23 December 2026)

Refined Section9ActorBoundGroundedClaim to store one explicit discriminatorActor record alongside the discriminator, rather than a classifier function over all persons. The generic Section9IntegratedClaim remains unchanged; the actor-bound type is the case-specific representation.

Separated the section 9(4) prohibition route from the section 8(2) horizontal-application inquiry. prohibitedOnPersonRoute requires person status and same-ground unfair discrimination. enforceableOnPersonRoute adds the distinct, case-specific section8TwoHorizontalApplicability proposition. This preserves the distinction between being a person for section 9(4) and whether the relevant right binds that private actor to the relevant extent under section 8(2).

Added proofs that person status alone does not entail section 8(2) applicability and that the enforceability predicate is exactly the conjunction of the prohibition route and the applicable-extent finding. The Lean build and theorem guard must be rerun against this refinement. No case-specific horizontal conclusion or clause-status promotion is claimed.


### Harksen unlisted-ground composition and corrective build (23 December 2026)

The previous Lean run (51257713093) failed in Rights.lean because the section 9 actor-bound route predicates had been duplicated during the section 8(2) refinement. Removed the duplicate declarations and silenced the unused proof parameter. Corrective commit: 7dfae43.

Added HarksenUnspecifiedGroundIntegratedAssessment. It composes the Harksen objective ground qualification with the separate unfairness assessment, and an equality invariant ties the latter's discrimination proposition to the Harksen assessment. The support predicate retains the impact inquiry and the claimant's burden. Added three theorem anchors and extended the theorem-dependency guard.

Important limitation: the new assessment type is not yet wired into Section9IntegratedGroundAssessment or Section9ActorBoundGroundedClaim. The old free-standing unlistedGroundUnfairnessEstablished proposition therefore remains in the current integrated claim path. The next migration must replace that escape hatch with the evidence-bearing type and update constructors/proofs without weakening listed-ground Section 9(5) treatment. CI for the latest commits is pending.

## 23 December 2026 — Section 9 evidence-bearing unlisted-ground path

Added `Section9EvidenceGroundAssessment` and
`Section9EvidenceActorBoundClaim` in `Rights.lean`.

The evidence-bearing ground record now:
- preserves the listed-ground section 9(5) presumption route;
- requires an actual integrated Harksen unlisted-ground assessment for an
  unlisted-ground unfairness finding;
- requires that assessment to refer to the exact same
  `HarksenGroundAssessment` as the parent ground record; and
- derives claimant-borne unfairness from the impact-consideration and
  complainant-established-unfairness fields, rather than accepting an
  unrelated free-standing proposition.

The new actor-bound claim consumes these evidence-bearing assessments and
continues to distinguish the section 9(4) person route from section 8(2)
horizontal applicability.

**Compatibility limitation:** the earlier
`Section9IntegratedGroundAssessment` and
`Section9ActorBoundGroundedClaim` remain in place for compatibility and
still expose the older coarse-grained proposition. They are not the new
canonical evidence-bearing path. Migration of downstream callers and eventual
retirement of the compatibility path remain outstanding.

The theorem-dependency guard is being extended for the new proof anchors.
CI verification for the implementation commit is pending at the time of this
entry; no deployment is claimed.

## 23 December 2026 — Section 9 clause-wrapper migration

Migrated the clause-specific `Section9ThreeGroundedClaim` and
`Section9FourGroundedClaim` wrappers to consume
`Section9EvidenceActorBoundClaim`. The operative clause-specific wrapper
path now uses evidence-bearing per-ground Harksen assessments; it no longer
uses the older coarse-grained actor-bound claim.

Added a ground-scoped claim predicate and theorem showing that a claim-level
unfair-discrimination finding is equivalent to the existence of a particular
ground assessment carrying both discrimination and unfairness for that same
ground. Added explicit wrapper proofs preserving the State route for
section 9(3) and person route for section 9(4). The theorem-dependency guard
now checks these proof anchors.

The older `Section9ActorBoundGroundedClaim` and
`Section9IntegratedGroundAssessment` remain as compatibility structures.
Their eventual retirement requires a repository-wide consumer audit and
migration of any remaining users; they are not used by the migrated
clause-specific wrappers.

The first wrapper-migration build exposed a declaration-order/parser defect;
that defect was corrected in the follow-up source commit. The corrected
implementation passed the full Lean build and configured repository guards
on 23 December 2026 (workflow run
[51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765)).
The deployment workflow is tracked separately; this build result does not
establish deployment.

## 23 December 2026 — Section 9 evidence-boundary cases

Added theorem guards for two unlisted-ground failure conditions: missing
impact consideration and missing complainant-established unfairness each
block the integrated unfair-discrimination proposition. Added a cross-ground
non-transfer theorem recording that fairness on a distinct ground does not
rebut an unfairness finding already established on another ground.

The clause-specific Section 9(3) and 9(4) wrappers have also been migrated
to the evidence-bearing actor-bound claim. The corrected wrapper migration and boundary tranche passed the full Lean
build and configured repository guards in workflow run
[51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765).


## 23 December 2026 — Section 9 migration repair, full verification and consumer audit

The first build of commit `82609b895685e53c731a0afb5363dfe4c697b0ab` failed because two evidence-wrapper theorem declarations preceded the wrapper structures they referenced; an orphaned documentation comment also caused a parser error. Moved the theorem declarations below both structures and attached the section 8(2) comment to its intended theorem. The repair is committed as `8b713c263e16c44b0ad71736b4f0de1783cd5ecc`.

The full Lean workflow passed on the repaired commit: [workflow 51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765). All 37 Lake build jobs completed; the Section 9 `Rights` module compiled. The workflow also ran the theorem-dependency guard, pinned-source checks, chapter/clause audit validators, amendment replay and schedule coverage checks, generated-report reproducibility checks, and the Lean placeholder scan. All configured checks passed.

A repository-wide audit enumerated all 17 Lean source files and searched the 16 modules outside `Rights.lean` for the old actor-bound and integrated claim types and the migrated clause wrappers. No external Lean-module consumers were found. The old `Section9ActorBoundGroundedClaim` and `Section9IntegratedGroundAssessment` remain inside `Rights.lean` as compatibility representations and to preserve their historical theorem anchors; the clause-specific wrappers no longer consume them. Their removal is not required for the canonical wrapper path and is deferred until a separate internal API/declaration audit is complete.

The theorem-dependency map and source comments now describe the migrated path accurately. The three Section 9 clause-wrapper, evidence-boundary and ground-assessment migration items are verified at the Lean/CI level. All five Section 9 clause audit records remain PARTIAL / HISTORICAL_SOURCE_ONLY: formal compilation does not complete authority review, PEPUDA currency, evidential assessment, factual application, section 36 analysis or legal acceptance. No deployment or legal certification is claimed.


## 23 December 2026 — Section 9 wrapper regression guard

Extended `lean/scripts/check-theorem-dependencies.py` to enforce two structural invariants: each clause-specific wrapper declaration must precede theorem signatures that reference it, and both wrappers must consume `Section9EvidenceActorBoundClaim`. This directly guards against the declaration-order failure encountered during migration and prevents accidental reversion to the coarse-grained actor-bound type. The guard passed in full Lean workflow [51260421760](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260421760) on commit `1a54dd8c0521d8a4da7e9a9d8ca499943925e86b`; all 37 build jobs and configured repository checks succeeded.


## 23 December 2026 — Section 9 compatibility declaration retirement

A further internal API audit found that the earlier `Section9ActorBoundGroundedClaim` had only two remaining in-module consumers: the section 8(2) non-entailment and route-separation theorem signatures. Both theorem signatures have now been migrated to `Section9EvidenceActorBoundClaim`. The superseded actor-bound structure and its duplicate route/accessor definitions have been removed from `Rights.lean`; the theorem names and proof obligations are retained.

The coarser `Section9IntegratedGroundAssessment` / `Section9IntegratedClaim` model remains deliberately as a historical compatibility abstraction with its own proof anchors. It is not used by the evidence-bearing clause-specific wrappers. The genuinely legacy `Section9ThreeStateClaim` and `Section9FourPersonClaim` remain because they preserve older public claim shapes; their adapters are not semantics-preserving without additional premises, as recorded in the prior migration audit.

The cross-ground theorem was also renamed and strengthened from a tautological restatement of the first unfairness premise to an explicit compatibility result: unfairness on assessment A and fairness on a distinct assessment B coexist in the model. This is still a logical independence result, not a substantive evidential or legal finding.

The theorem-dependency guard now rejects reintroduction of the retired actor-bound type and checks that both section 8(2) theorems consume the evidence-bearing claim. The Lean build and full repository validators are pending for this change. No Section 9 clause audit status is promoted; all five remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## 23 December 2026 — Section 9 compatibility retirement verified

The final internal cleanup removed `Section9ActorBoundGroundedClaim`. Its two remaining section 8(2) theorem consumers now take `Section9EvidenceActorBoundClaim`; the theorem names and obligations remain intact. The cross-ground theorem now explicitly proves coexistence of unfairness on one assessment and fairness on a distinct assessment. The dependency guard rejects the retired type and checks both migrated theorem signatures.

Full Lean CI passed on cleanup/guard commit `b4b312fc9bb0277f38eb11765895035878ac66a6` in [workflow 51261062863](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261062863). The build job and configured guards completed successfully. The deployment workflow's pre-check succeeded, but its deploy-to-web-server job was skipped. The source and theorem documentation now identify `Section9IntegratedGroundAssessment` / `Section9IntegratedClaim` as historical coarse-grained compatibility abstractions, not the canonical route.

All five Section 9 clause audit rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. This verification establishes compilation and configured structural checks only; it does not establish legal correctness, source currency, factual proof, section 36 justification or constitutional compliance.


The final source-comment correction was committed as `de878a2a7a55551e4e7a34e22071242e6c45d9b0`: the legacy Section 9(3)/(4) wrappers now direct readers to the evidence-bearing clause wrappers, and the intermediate integrated model is explicitly labelled historical compatibility. Full Lean CI passed on that source commit in [workflow 51261225108](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261225108), including the configured theorem-dependency guard and all repository validators. Deployment pre-check passed; deploy job skipped. Subsequent commits update documentation only.


## 23 December 2026 — Section 12 / section 37(5) protected-extent integration

The existing section 12 model already represented the two distinct umbrella rights, five section 12(1) protections, three section 12(2) guarantees and universal person-level entitlements. The next gap was the relationship between those guarantees and the narrower non-derogable extents enumerated in section 37(5).

Added explicit mappings from the section 12(1)(d) torture protection, section 12(1)(e) cruel/inhuman/degrading treatment or punishment protection, and section 12(2)(c) informed-consent experiment protection to their exact `NonDerogableExtent` constructors. Added proofs that the mapping contains exactly those three extents, has no duplicates, and every mapped extent appears in the section 37(5) protected-extent register. The remaining five section 12 guarantees map to no non-derogable extent in this model.

Updated the three corresponding Chapter 2 clause-audit rows and the theorem-dependency guard. No semantic audit status was promoted: all section 12 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. This is a structural cross-reference to the section 37(5) table, not a conclusion that every aspect of section 12 is non-derogable or that the protected guarantees are absolute against every limitation.

Lean and repository validation pending.


The first full run on the new audit rows correctly failed the clause-remediation parity guard because the queue still held the previous declaration/gap traces for clauses 12(1)(d), 12(1)(e) and 12(2)(c). The three queue entries were synchronised with the audit; the guard was not weakened. Full Lean CI then passed on commit `357563d483d1e2e7f388090cd455e4666ae1d2cd` in [workflow 51262231743](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51262231743). This includes the Lake build, source/index checks, all Chapter audits, theorem-dependency guard, clause coverage and exact remediation-queue parity. Deployment pre-check passed, but deploy-to-web-server was skipped.

## 23 December 2026 — Section 12(1)(c) violence-route separation

Added a clause-specific Section 12(1)(c) model. It distinguishes the source of violence from the constitutional duty-bearer; separates State-institution non-infliction under section 8(1) from private-person non-infliction subject to an express section 8(2) applicability determination; and models the State's positive protective duty against third-party violence independently of the perpetrator's duty.

The positive-protection assessment keeps knowledge/foreseeability, available measures, measures taken, the constitutional duty, breach, and delictual wrongfulness, negligence and causation distinct. Proof anchors establish that private violence can be the subject of a State-protection assessment, but that the bare occurrence of private violence does not itself prove a State duty or breach. This is a modelling boundary, not a substitute legal test.

Recorded targeted authority notes for *Van Eeden*, *Carmichele*, *F*, *Booysen* and *Zuma* in `lean/SECTION12_VIOLENCE_AUTHORITY_REVIEW.md`. Updated the Section 12(1)(c) Chapter 2 audit and remediation-queue row in parity. Legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY. Build and repository validation pending.

The first Section 12(1)(c) CI run compiled all 37 Lean targets, including the new Detailed module, but the Chapter 2 audit validator rejected the row because the repository schema requires the operative assessment to disclose that section-level model links remain and the unresolved-gap field to state that clause-specific semantic gaps remain. This was a documentation-schema mismatch, not a Lean error. The audit row and remediation queue have been corrected in exact parity; no validator was weakened. A fresh full run is required.

## 23 December 2026 — Section 12(1)(a)–(b) liberty assessment

Added separate clause-level models for arbitrary/unjustified deprivation of freedom and detention without trial. Section 12(1)(a) records the substantive facet (objectively determinable purpose, rational connection and just cause) separately from procedural fairness, and proves that substantive justification alone is insufficient. Section 12(1)(b) distinguishes detention without trial from the mere temporal fact of pre-trial custody and keeps criminal proceedings, judicial oversight and section 35 safeguards as separate inputs.

Added three proof anchors and theorem-dependency guards. Recorded targeted authority review of *Smit*, *Lawyers for Human Rights*, *De Klerk* and *Zealand* in the Section 12 authority review. Updated Chapter 2 audit and remediation queue for clauses 12(1.1), 12(1.2), and corrected the existing 12(1.5) unresolved-gap field to satisfy the mandatory clause-specific-gap schema. All legal statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full CI pending.

The subsequent CI run compiled all Lean targets successfully but again stopped at the Chapter 2 audit validator on clause 12(1)(e): the unresolved-gap field contained the phrase "clause-specific protected interest" but did not explicitly identify a "clause-specific semantic gap", which is what the validator requires. Corrected that exact field and its remediation-queue mirror. No validator was weakened.

## 23 December 2026 — Section 12(2)(a) reproductive decision-making

Added an authority-sensitive assessment for reproductive decision-making. The model separates the impugned law/conduct, prevention or inhibition of a decision, reproductive subject matter, detrimental psychological effect, the claimant's own reproductive body, a third-party body, any particular outcome, and section 36 justification.

A material doctrinal correction is recorded: in *AB v Minister of Social Development* [2016] ZACC 43, Khampepe J's three-part inquiry is the minority approach; Nkabinde J delivered the majority judgment. The model attributes the three-part test to the minority and separately records the majority's own-body focus and the case-specific surrogacy holding. It does not present the minority formulation as binding majority law.

Added three theorem anchors and dependency guards, a dedicated authority review, and corresponding Chapter 2 audit/remediation entries. Also corrected the 12(1)(c) unresolved-gap disclosure to use the validator's exact lowercase clause-specific phrase. The Section 12(2)(a) clause remains PARTIAL / HISTORICAL_SOURCE_ONLY. Full CI pending.

## 23 December 2026 — Section 12(2)(b) bodily security and control

Added separate bodily-security and bodily-control dimensions. The assessment records whether the claimant's body is the subject, whether there is a bodily intrusion or autonomy interference, consent, capacity/voluntariness, lawful basis and section 36 justification. It expressly avoids treating absence of consent as the entire legal analysis or statutory authority as conclusive constitutional justification.

Added four proof anchors, dependency guards, and matching Chapter 2 audit/remediation entries. The authority notes distinguish *AB*'s majority/minority reasoning and treat *S v Orrie* as a High Court illustration, not Constitutional Court authority. The National Health Act and medical-treatment context remain for further source reconciliation. Clause status remains PARTIAL / HISTORICAL_SOURCE_ONLY. CI pending.

The next Lean CI attempt successfully compiled all 37 targets, including the Section 12(2)(a) and (b) models. The Chapter 2 audit validator then stopped on 12(2)(a) because its required phrase check was case-sensitive and the row began "Clause-specific" with an uppercase C. Normalised that phrase-presence check to lowercase before matching; the requirement itself is unchanged. The earlier proof-constructor errors in the Section 12(2)(a) and (b) witness theorems were corrected, and the current source compiled successfully. A new full CI run is required to verify the validator and remaining repository checks.

The Section 12(2)(a)–(b) tranche now passes the full Lean formalisation workflow on master. Workflow 51269194820 completed successfully: all 37 Lean targets built; the Chapter 2 validator accepted all 239 source records; theorem-dependency checks passed; and the remediation queue validator confirmed 1,555 PARTIAL clauses with exact audit parity. The deployment pre-check in workflow 51269196005 passed, while the deploy-to-web-server job was skipped. No deployment is claimed.

Added a dedicated Section 12(2)(b) authority review, explicitly limiting the use of *S v Orrie* to a High Court statutory bodily-sampling illustration rather than treating it as a definitive section 12(2)(b) holding. Section 12(2)(a) and (b) remain PARTIAL / HISTORICAL_SOURCE_ONLY.

## 23 December 2026 — Section 12(2)(c) informed consent and experimentation

Added `Section12ExperimentConsentAssessment`. The constitutional predicate now keeps the living-person subject, medical/scientific experiment, subjection and absence of informed consent distinct. Separate assessment dimensions record consent specificity, voluntariness, understanding, capacity/representation route and disclosure of objects and possible positive/negative health consequences.

The National Health Act s71 statutory core is separately represented (written consent, disclosure of objects and possible health consequences, prescribed manner). Research ethics approval where required and minor safeguards are separate governance inputs. Five theorem anchors prove that treatment without experimentation is not enough to engage this clause, ethics approval does not substitute for consent, a signed form alone does not establish disclosure, and the statutory/governance records remain distinct.

Source review covered the official NHA text and commencement record, the 2014 Regulations R.719, and the Department of Health's 2024 Ethics in Health Research Guidelines. A dedicated source register and authority review record the provenance and limitations. The current consolidated statutory/amendment position, case-law construction of "medical or scientific experiments", capacity/representation, withdrawal, and minor-specific applications remain open. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY. CI pending.

A further reconciliation against the repository's existing eight-entry `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` identified an additional statutory distinction omitted from the first model pass: National Health Act s11 governs health services provided by a health establishment for experimental or research purposes and requires prior written authorisation by four specified actors. This is distinct from s71's personal written consent for research or experimentation on a living person. Added the four separate s11 authorisation inputs and a theorem showing that s11 authorisation does not substitute for s71 consent. Updated the authority review, dependency map, audit and remediation queue. The existing eight-source register is the canonical register; a duplicate seven-row draft register has been identified for removal. CI rerun pending.

The 2024 NHREC Guidelines PDF was inspected beyond its landing page. The operative source is third edition v3.2, whose document history records a May 2026 update. Sections 3.1.10 and 3.2 describe informed consent as an ongoing, voluntary and information-based process; sections 3.1.10.1–.2 contemplate REC-approved waivers and alternative formats in specified contexts; sections 3.2.2 and 3.2.5 address minors and adults with factual decision-making incapacity. This reveals a material unresolved tension with NHA s71's express written-consent requirement. The model now records REC waiver/alternative-format decisions separately and includes a theorem that such approval is not itself constitutional informed consent. No statutory override or constitutional exception is assumed. Updated the canonical eight-source register, review, audit, remediation queue and dependency map. CI pending.

Section 12(2)(c) verification result: full Lean workflow 51274270506 passed on master after correcting one omitted pair of default fields in the section 11 witness record. All 37 Lean targets compiled. The existing eight-entry health-consent register validated; all 239 Chapter 2 source records validated; theorem dependency checks passed; and the 1,555-entry remediation queue passed exact audit parity. The earlier failures were actual Lean record-construction and audit-schema errors, not validator changes; both were corrected. Deployment pre-check workflow 51274271389 passed, but the deploy-to-web-server job was skipped. No deployment is claimed.

## Section 12(1)(c) — positive State protection (23 December 2026)

Expanded the positive-duty evidence model to record risk specificity, severity/likelihood, immediacy, knowledge, mandate, institutional function, available measures, resources/priorities, actual measures, reasonableness and alternative remedies. The record-completeness predicate is not a substantive duty threshold. Delictual damages now separately require wrongfulness, negligence/fault, damage and causation in addition to the constitutional duty/breach. Added theorem guards, authority review and exact audit/remediation parity. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY; CI pending.

Section 12(1)(c) expanded-model verification: full Lean workflow 51275818243 passed; all 37 targets, 239 Chapter 2 source records, theorem dependencies and 1,555-entry exact-parity remediation queue validated. Removed the new unused simp rule. The temporary queue-parity failure was resolved by synchronising the audit and queue declaration trace; no validator was weakened. Deployment pre-check 51275819321 passed; deployment itself was skipped.

Section 12 cross-clause review — first integration pass: the positive-protection evidence record now requires explicit consideration of section 7(2)'s protect duty, section 205(3)'s police mandate applicability and section 39(2)'s common-law-development relevance. These are applicability assessments, not universal legal conclusions. Cross-clause review document and full CI remain pending.

Section 12 cross-clause review (first pass): added `SECTION12_CROSS_CLAUSE_REVIEW.md` covering sections 7, 8, 35, 36, 37, 38, 39 and 205(3). The positive-protection assessment now records whether section 7(2)'s protect duty, section 205(3)'s applicability and section 39(2) common-law development have been considered. Full CI 51276296156 passed (37 Lean targets, 239 Chapter 2 records, 16 domain boundaries, 1,555 exact-parity queue rows). Deployment pre-check passed; deployment skipped. Clause statuses unchanged.

Section 12 / section 36 typed integration: section 12(2)(a) and (b) now use the shared `LimitationAssessment` structure rather than a free-standing section 36 Boolean. The model carries the section 36 law-of-general-application, constitutional justification and relevant-factor structure into both clause assessments. The cross-clause review now records this integration. CI pending.

Section 12 / section 36 typed integration verified: workflow 51277350922 passed all 37 Lean targets, 239 Chapter 2 source records, theorem dependency checks and 1,555-entry exact-parity remediation queue. Section 12(2)(a) and (b) justification now derives from the shared typed section 36 assessment. Corrected the illustrative witness proofs and removed unused simp arguments. Deployment pre-check 51277352190 passed; deployment skipped.

Section 12 / section 38 remedy integration: added a typed route from positive State-protection breach to the section 38 necessity-and-tailoring assessment. The delictual damages route remains separate; public-law relief does not imply damages. Added two theorem guards and synchronised audit/remediation records. CI pending.

Section 12 / section 38 remedy integration verified: workflow 51277680242 passed (37 Lean targets, 239 Chapter 2 source records, theorem dependencies, 1,555-entry exact-parity remediation queue). Section 12 public-law relief is now linked to section 38 necessity and tailoring; damages remain separate. Deployment pre-check passed; deployment skipped.


## 23 December 2026 — Section 12 section 8(2) private-duty-bearer boundary

Added a Section 12-specific horizontal-application record in
lean/SouthAfricaConstitution/Rights/Detailed.lean. It distinguishes the
natural-person and juristic-person classes named in section 8(2), the nature
of the private duty (non-infliction or affirmative/protective), contextual
assessment of the right and duty, the actor's practical position/capacity,
and the separate finding that the right binds the actor to the applicable
extent.

Added four theorem boundary tests: neither natural-person nor
juristic-person classification alone establishes horizontal applicability;
positive private duties are not categorically excluded merely because they
are affirmative; and neither negative nor positive duty character is an
applicability shortcut. The tests are logical non-entailment/possibility
checks, not substantive findings about any identified actor.

The Section 12 violence authority review now records why the section 9
*Daniels* majority/dissent split is not imported as a universal section 8(2)
rule for section 12. The review also retains the distinction between
perpetrator non-infliction, any applicable private duty, and the State's
independent positive protective duty.

This tranche does not resolve the classification or duty of any real
natural or juristic person, does not establish that section 12 binds every
private actor, and does not promote any Chapter 2 audit status. All Section
12 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Lean CI is required before
this milestone is treated as verified.


The initial build exposed an ambiguous unqualified private-duty-bearer type
name in the new Lean record. The type was explicitly qualified to
`SouthAfricaConstitution.Rights.HorizontalEqualityDutyBearer`; no
proof obligation or validator was weakened. Full Lean formalisation workflow
[51283132866](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283132866)
then passed on commit
`16ddc613c3ce7be6a9e32605794869f75cc3d55d`. The Lake build and the full
configured repository verification summary completed successfully. The
paired deployment workflow [51283134135](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283134135)
passed its pre-check; the actual deploy-to-web-server job was skipped.
\n\n## 23 December 2026 — National Health Act ss 11 and 71 amendment/commencement reconciliation\n\nReviewed the latest Lean CI logs before proceeding. The current `master` Lean run [51283321276](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283321276) passed all 37 Lean targets and the configured repository guards. The preceding failed runs [51283013419](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283013419) and [51283025663](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283025663) failed in `Rights.Detailed` on ambiguous field/constructor notation in the new Section 12 horizontal-applicability witness records; the type qualification correction is present in the successful build. The current build still emits one unused-variable warning (`hDistinct`); it is non-fatal and remains a small code-cleanup item. The deployment workflow [51283323742](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51283323742) passed pre-check but skipped the actual deployment job.\n\nFor Section 12(2)(c), the official South African Government source confirms that NHA sections 11 and 71 commenced on 1 March 2012 under Proclamation 11 of 2012 (Gazette 35081). The signed National Health Amendment Act 12 of 2013 amended NHA sections 1, 21, 25 and 47 and substituted Chapter 10; it did not amend sections 11 or 71. Its commencement was staged: 2 September 2013 except the amendments in its sections 2 and 3, which commenced on 1 September 2014. The National Health Insurance Act 20 of 2023 Schedule includes amendments to the NHA, but the targeted Schedule review found no amendment to sections 11 or 71. Section 59 requires presidential proclamation for commencement; the official Government Act page currently says 'To be proclaimed'. It is therefore recorded as enacted but uncommenced, not as current operative amendment text.\n\nUpdated `lean/HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` from eight to ten records, adding targeted entries for Act 12 of 2013 and Act 20 of 2023. Updated `lean/SECTION12_EXPERIMENT_CONSENT_REVIEW.md` with the source trace, the bounded conclusion and the remaining consolidation limits. No Lean theorem, source validator or clause status was changed. Section 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY; the 1,555-entry remediation queue remains the outstanding work index.\n\nPrimary sources: [NHA 61 of 2003 and commencement record](https://www.gov.za/documents/acts/national-health-act-61-2003-23-jul-2004); [Proclamation 11 of 2012](https://www.gov.za/ve/documents/notices/national-health-act-commencement-sections-11-35-41-42-43-44-45-46-50-51-54-57-58); [National Health Amendment Act 12 of 2013](https://www.gov.za/sites/default/files/gcis_document/201409/36702gon529_0.pdf); [National Health Insurance Act 20 of 2023](https://www.gov.za/sites/default/files/gcis_document/202405/50664nathealthinsuranceact202023.pdf); [official NHI Act status](https://www.gov.za/documents/acts/national-health-insurance-act-20-2023-english-afrikaans-16-may-2024).\n

The first two full CI runs after expanding the health-consent register correctly
built all 37 Lean targets but exposed the validator's stale eight-record
cardinality assumption. Updated
`lean/scripts/check-health-consent-register.py` to require the exact ten
expected authority IDs, validate the two new records' source-scope and
commencement propositions, and permit `TARGETED_SCOPE_REVIEW` only for HC-004
and HC-005. No existing checks were removed or weakened. Full Lean workflow
[51284298967](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51284298967)
then passed: all 37 targets built; the ten-entry register validated; all 239
Chapter 2 records validated; and the 1,555-entry PARTIAL remediation queue
retained exact audit parity. The build retains one non-fatal unused-variable
warning at `Rights.lean:3551`. Deployment pre-check [51284300234](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51284300234)
passed; deployment itself was skipped.


## 23 December 2026 — Section 71 minor research pathways and consent tensions

Reviewed CI before the next tranche. The latest documentation commit 2eb2446118ddbd79482139f116bed665c634cbe6 passed Lean workflow [51284505592](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51284505592): all 37 targets built, the ten-source register validated, all 239 Chapter 2 source records remained PARTIAL/HISTORICAL_SOURCE_ONLY, and the 1,555-entry remediation queue retained exact parity. The paired deployment workflow [51284507037](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51284507037) passed pre-check; deployment was skipped. One non-fatal unused-variable warning remains at Rights.lean:3551.

Primary-source review covered NHA s 71, GN R.719 (Government Gazette 38000, 19 September 2014), the NHREC's official 2015 Operational Guidelines for Ministerial Consent, and the NDoH 2024 Guidelines v3.2. The statutory pathways are distinct: therapeutic minor research under s 71(2) requires best interests, prescribed manner, parent/guardian consent and the minor's consent if capable; non-therapeutic minor research under s 71(3)(a) additionally requires ministerial consent and is subject to the five s 71(3)(b) bars. R.719 reg 7 allows the ministerial decision to be made by an authority validly delegated under s 92(a), following review by a registered HREC. The 2015 Operational Guidelines report that delegation was made to RECs that passed audit and achieved full NHREC registration; the actual delegation instrument and current status of each REC have not yet been verified.

The 2024 Guidelines' sections 3.2.2.2 and 3.2.2.4 describe the child's own decision and a possible REC-approved independent-choice route for older adolescents in carefully justified, generally minimal-risk research, including a possible waiver of written parental permission. That guidance is not treated as an amendment or automatic exception to the express parent/guardian-consent requirements in NHA s 71(2)(c) and s 71(3)(a)(iii). The legal basis and scope of any exception remain open. Similarly, the 2024 Guidelines' waiver/alternative-format provisions are not assumed to override s 71's written-consent language.

Added GUIDE-MINOR-001 to the health-consent authority register for the official 2015 Operational Guidelines. Expanded check-health-consent-register.py to require the new source and check its delegation/legal-status limits. Added separate Lean structures Section71MinorResearchSafeguards and Section71MinorGuidelineDeparture, with theorem checks for the statutory therapeutic/non-therapeutic pathways and the ministerial bars. Updated SECTION12_EXPERIMENT_CONSENT_REVIEW.md with the source analysis, legal tension, model boundaries and revised outstanding tasks. No clause status was promoted; s 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY.

Primary sources: [NHA s 71](https://www.gov.za/sites/default/files/gcis_document/201409/a61-03.pdf); [GN R.719 (2014)](https://www.gov.za/sites/default/files/gcis_document/201409/38000rg10268gon719.pdf); [NHREC 2015 Operational Guidelines](https://www.health.gov.za/wp-content/uploads/2022/05/NHREC-Minors-Ministerial-Consent-Operational-Guidelines-2015-Health-research-with-Minors-Ministerial-Consent-Operational-Guidelines-2015.pdf); [NDoH 2024 Guidelines v3.2](https://www.health.gov.za/wp-content/uploads/2026/06/NDoH-2024-v3.2-master-signed.pdf).


The first CI run for the new Section 71 Lean structures failed on two proof-projection errors in the theorem checks, not on the statutory data model. The log for [51285216690](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285216690) identified the invalid significant-risk projection and an unresolved distinct-pathway goal. The proofs were rewritten using explicit conjunction decomposition and constructor disjointness; no requirement was dropped. The corrected Lean build [51285479749](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285479749) passed all 37 targets. Its configured checks validated eleven health-consent sources, all 239 Chapter 2 records, and exact parity of the 1,555-entry PARTIAL remediation queue. The deployment workflow [51285481448](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285481448) passed pre-check but skipped deployment. The build's only warning was the pre-existing unused hDistinct binder in Rights.lean; it has now been renamed _hDistinct without changing the theorem's type or proof. CI for that warning-only cleanup is pending.


The next refinement separated the R.719 regulation 4.1 minor-research eligibility gate from the NHA s 71 consent pathway. Regulation 4.1 requires adults to be inappropriate participants and permits one of three risk routes: no more than minimal risk; greater than minimal risk with prospect of direct benefit; or minor increase over minimal risk without direct benefit but with anticipated generalisable knowledge about the condition under study. The REG-001 authority record now captures these requirements. Added Lean structure Section71RegulationMinorResearchEligibility and theorem checks for adult-participant suitability, the condition-knowledge requirement on the third route, and the fact that regulation 4.1 eligibility does not itself confer ministerial consent. The possible relationship between reg 4.1(d) and the more specific s 71(3)(b)(ii) significant-benefit wording is expressly left open.


CI verification after the R.719 refinement: [Lean run 51285805493](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285805493) passed all 37 targets and configured guards. It validated the eleven-source register, all 239 Chapter 2 source records (all still PARTIAL/HISTORICAL_SOURCE_ONLY), and exact parity of the 1,555-entry PARTIAL remediation queue. The unused-variable warning was removed by renaming the unused hypothesis binder to _hDistinct; the subsequent full build [51285734495](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285734495) passed without that warning. The validator was then strengthened to assert that REG-001 retains reg 4.1's risk-route coverage and explicitly distinguishes that eligibility gate from section 71 consent. Its CI run is [51285888046](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51285888046) and was still in progress at the time of this entry. Deployment pre-checks have passed; deploy-to-web-server has remained skipped in these runs.


## 23 December 2026 — Constitutional Court authority boundary for section 12(2)(c)

Reviewed AB and Another v Minister of Social Development [2016] ZACC 43 in full enough to separate its judgments. Khampepe J's minority reasons (Cameron, Froneman and Madlanga JJ concurring) at paras 63–69, especially para 66, expressly note that section 12(2)(c) protects against medical or scientific experiments without informed consent and suggest a generous interpretation of section 12(2) to cover bodily or psychological integrity harms. Paras 68–69 discuss non-consensual disclosure of confidential medical information as psychological-integrity harm. Nkabinde J's majority reasons quote section 12(2)(c) at para 307 but decide the case under section 12(2)(a) reproductive autonomy; the majority does not determine the meaning of section 12(2)(c). This is therefore important Constitutional Court context but not a binding test of experimentation or informed consent.

Updated the existing AB entry in CASE_LAW_REGISTER.tsv to identify para 66 expressly and preserve the minority/majority distinction; strengthened its CI checker accordingly. Added CASE-004 to the health-consent authority register as a bounded minority observation, not a majority holding. Expanded the health-consent validator to require that distinction. Updated the Section 12 experiment review to four bounded case-law references. No Lean theorem was inferred from the minority observation and no clause status was promoted.

Source: [AB and Another v Minister of Social Development [2016] ZACC 43](https://www3.saflii.org/za/cases/ZACC/2016/43.html).


Final verification for the twelve-source Section 12 authority tranche: the two intermediate runs [51286258168](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51286258168) and [51286271936](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51286271936) failed while source-register changes reached main before their corresponding validator updates. The first failure was the stale AB pinpoint assertion; the second was the eleven-record cardinality/expected-ID assertion. The corresponding checker updates corrected both without weakening checks. The fully integrated run [51286294416](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51286294416) passed, validating 28 Constitutional Court records, twelve health-consent records, all 239 Chapter 2 records and exact parity of the 1,555-entry PARTIAL queue. The final README/milestone documentation commit also passed in [51286403054](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51286403054), with all 37 Lean targets built and no warning/error output. The earlier hDistinct warning has been removed. No clause status was promoted; deployment jobs continue to pass pre-check and skip the actual deploy step.


## 23 December 2026 — POPIA Regulator-authorisation routes for research data

The targeted statutory review of the official Justice Department POPIA text confirms two distinct Regulator-authorisation mechanisms. Section 27(2) concerns special personal information; s 35(2) concerns personal information of children. Each requires an application by the responsible party, public interest, appropriate safeguards and authorisation by notice in the Gazette. Sections 27(3) and 35(3) permit the Regulator to impose reasonable conditions. The text of s 35(3) gives examples of conditions concerning competent-person review/refusal, notice, discouraging unnecessary disclosure by children, and integrity/confidentiality procedures; those examples are not treated as automatic conditions in every authorisation.

Extended `Rights.Detailed` with separate `Section27SpecialPersonalInformationRegulatorAuthorisation` and `Section35ChildDataRegulatorAuthorisation` structures. Each requires the statutory application/public-interest/safeguards/Gazette-notice/authorisation elements and conditionally requires compliance where reasonable conditions are imposed. Added `Section4_5ChildSpecialPersonalInformationResearchRoutes` so the model can represent either the general research route or the relevant Regulator-authorisation route for each statutory regime while preserving s 4(5)'s requirement that both the s 27 and s 35 regimes be satisfied. Added theorem checks for the Gazette-notice and safeguards requirements. This remains distinct from participant consent under NHA s 71; ordinary Chapter 3 conditions continue to apply as provided by POPIA s 4(5), subject to the Act's exemptions.

Updated HC-008, the health-consent register validator and the Section 12 experiment review. No source or constitutional clause status was promoted. Section 12(2)(c) remains `PARTIAL / HISTORICAL_SOURCE_ONLY`.

The new model and source-register changes were first built successfully in [run 51310305378](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51310305378), including all 37 Lean targets. A later validator run failed because its new literal assertion expected the phrase `s 35(2)` while the correctly recorded source wording was `35(2)` after “Sections 27(2) and”; the statute/model were not at fault. Corrected that wording-only assertion in the checker. Integrated verification then passed in [run 51310553111](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51310553111) on commit `60333da42143e190431d2d185b293bac876269bd`: all 37 Lean targets, the eighteen-record health-consent register, 243 section records, 1,700 clause/text records, the 124-span unnumbered register, and exact 1,555-entry PARTIAL queue parity validated. The six source-heading defects and semantic/legal backlog remain explicit.

The paired deployment workflow [51309594994](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51309594994) passed its pre-check but explicitly reported that branch `master` is not allowed; the deploy-to-web-server job was skipped. Inspection of the pinned reusable workflow at `electricbookworks/electric-book-deploy-workflow-ftp-ssh@v1.2.2` confirms that only branches named `live` or `staging` are accepted. The repository's current working branch is `master`; no `live` or `staging` branch was created and no deployment-policy change was made. This is not a successful publication; no live deployment is claimed.

Primary sources: [POPIA 4 of 2013, official Department of Justice text](https://www.justice.gov.za/legislation/acts/2013-004.pdf), ss 4(3)–(5), 27(2)–(3), 35(2)–(3); [Information Regulator guidance notes](https://inforegulator.org.za/guidance-notes/), including the guidance on special personal information and children's personal information.


## 23 December 2026 — Section 13 / section 37(5)(c) constitutional cross-reference

Continued from the existing Section 13 model and targeted review. No source
or model reconstruction was repeated. The remaining text-level gap was the
precise extent of section 13 protected from emergency derogation by the
Constitution's section 37(5)(c) table.

Added `Section13Prohibition.nonDerogableExtent` and
`section13NonDerogableExtents`. The mapping is exact: slavery maps to
`NonDerogableExtent.section13Slavery`; servitude maps to
`NonDerogableExtent.section13Servitude`; forced labour maps to `none`.
Added theorem anchors proving the exact mapping, the two distinct protected
extents, their membership in the section 37(5) register, and the absence of
a section 37(5)(c) mapping for forced labour. The distinction follows the
Constitution's own table, which protects section 13 "with respect to slavery
and servitude". It does not imply that forced labour is otherwise unregulated
or automatically derogable in every setting.

Updated the Section 13 review-log entry, unnumbered text record U006,
dependency documentation and CI dependency guard. No legal status was
promoted. The 101-effect replay across all eighteen enacted constitutional
amendment Acts contains no direct amendment effect targeting section 13;
indirect/transitional questions remain outside that bounded finding.

The preceding full Lean workflow [51310791727](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51310791727)
passed all 37 targets and repository guards on commit
`b73087f9642590a6175d829b74e989709f2b897d`. The current Section 13 source,
guard and documentation commits require a fresh integrated run.

The next sequential provision is section 14. Its existing universal privacy
model and targeted catalogue review remain intact; the next work will
continue from those records rather than reconstructing them.


## 23 December 2026 — Section 14 privacy / section 36 integration

Continued from the existing Section 14 universal privacy model and targeted
review. The four constitutional privacy protections and their person-level
entitlements were preserved. Added `Section14PrivacyLimitationAssessment`
to connect a prima facie privacy interference to the Constitution's general
limitation clause in section 36.

The model requires the typed `LimitationAssessment.permitted` predicate
where a prima facie interference is established, while a case with no
interference does not require section 36 justification. This deliberately
does not classify every search, seizure or communications interference as
automatically unlawful. Added two theorem anchors, a dependency guard, and
updates to the Section 14 review log and theorem dependency map. No external
statutory or policy material was introduced.

The privacy-interference threshold and fact-specific section 36 evaluation
remain open; Section 14 remains `TARGETED_MODEL_REVIEWED` /
`HISTORICAL_SOURCE_ONLY`. Section 13's separate section 37(5)(c) mapping
and the section 14 limitation integration are now in the sequential
Chapter 2 audit trail.


Verification: integrated Lean workflow
[51312628973](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51312628973)
passed on commit `4103d148f8903532667773ed9cd2970e9496ad5a`, building all
37 targets and passing the configured repository guards. The logs confirm
239 Chapter 2 source records, 243 section records, 1,700 clause/text records
and exact parity of the 1,555-entry PARTIAL remediation queue. The six
source-heading defects remain explicit. Intermediate failures were corrected:
the Section 13 review-log narrative was moved out of the legal-currency status
column, and the Section 14 shared section 36 type/predicate references were
qualified to their defining namespace. No validator or proof obligation was
weakened.

The paired deployment workflow
[51312630336](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51312630336)
passed pre-check but skipped deployment because `master` is not an allowed
deployment branch. No publication is claimed.

## 23 December 2026 — Section 15(1) / section 36 limitation integration

Continued from the existing Section 15 targeted model and audit row. The
five universal freedoms, section 15(2) institutional-observance conditions,
and section 15(3) legislative-recognition routes remain intact.

Added a typed `Section15FreedomLimitationAssessment` that connects a
prima facie interference with a section 15(1) freedom to the shared
section 36 `LimitationAssessment`. The route requires section 36
justification only once such an interference is established. It does not
treat every section 15(2) observance or section 15(3) recognition measure
as automatically interfering with section 15(1).

Added the two theorem anchors, dependency guard entries, theorem-dependency
documentation and a targeted review-log update. No external source or
ordinary legislation was introduced. Section 15 remains
`TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`; the interference
threshold and fact-specific section 36 assessment remain open. CI pending.

Verification — workflow [51315010369](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51315010369) passed on the integrated Section 15 milestone commit `1d2aba23359a6a7e30d5227805621244f3b1287b`. The Lean build and all configured repository guards passed. The log confirms all 37 Lean targets built, all 239 Chapter 2 source records remain PARTIAL / HISTORICAL_SOURCE_ONLY, all 243 section records and 1,700 clause/text records validated, the 1,555-row PARTIAL remediation queue retained exact audit parity, and the chronological replay of 101 effects across all eighteen enacted Constitutional Amendment Acts validated. The six source-heading defects remain explicit. The new Section 15 anchors were included in the successful dependency-guard run. This is formal build and repository validation, not a determination of legal correctness or current-law concordance. The deployment workflow [51314910127](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51314910127) passed pre-check but skipped the actual deploy job because `master` is not an allowed deployment branch; no publication is claimed.

## 23 December 2026 — Section 16(2) exclusion catalogues and section 36 integration

Continued from the existing Section 16 model. The five universal expression
guarantees and the existing distinction between the general right and its
included forms were preserved.

Added an explicit three-entry catalogue for the categories excluded from
section 16(1) protection by subsection 16(2), with proofs of exact cardinality,
duplicate freedom and coverage of every constructor. The hatred limb's four
listed grounds now have a named catalogue, with cardinality, duplicate-free
and completeness proofs; the exclusion predicate uses that shared catalogue
rather than repeating a literal list.

Added `Section16ExpressionLimitationAssessment`, linking an established
prima facie interference with expression protected by section 16(1) to the
shared section 36 assessment. The model expressly keeps subsection 16(2)'s
scope exclusions distinct from section 36 limitations. Added theorem
dependency anchors and synchronised the dependency guard, theorem map and
existing Section 16 review-log row.

No external doctrine, ordinary statute or policy source was introduced.
Section 16 remains `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`.
The substantive tests for the three exclusions, prima facie interference
threshold and fact-specific section 36 assessment remain open. CI pending.

Section 16 verification and correction: initial CI attempts
[51315912134](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51315912134),
[51315923647](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51315923647)
and
[51315957368](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51315957368)
correctly failed the theorem-dependency guard: the new Section 16 anchors had
been placed under `Rights/Detailed.lean` although their declarations reside
in `Rights.lean`. The anchor mapping was corrected; no validator or proof
obligation was weakened. The corrected integrated workflow
[51316150676](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51316150676)
passed on commit `d378a94da8cfed888f5e12117b6c6ddd7e18c110`. All 37 Lean
targets built; all 239 Chapter 2 records, 243 section records, 1,700
clause/text records and the 1,555-entry PARTIAL remediation queue validated;
the 101-effect replay across all eighteen enacted Constitutional Amendment
Acts passed. The six source-heading defects remain explicit. The deployment
workflow passed pre-check but skipped actual deployment on `master`.

## 23 December 2026 — Sections 17 and 18 / section 36 integration

Continued from the existing targeted models for the right to assemble and
the freedom of association. Section 17's four activities and its cumulative
peaceful-and-unarmed conditions were retained; section 18's universal
person-indexed association entitlement was also retained.

Added `Section17AssemblyLimitationAssessment` and
`Section18AssociationLimitationAssessment`. Each separates a prima facie
interference from the shared typed section 36 assessment. For section 17,
the peaceful-and-unarmed conditions remain part of the definition of the
protected exercise and are not conflated with the section 36 test.

Added four theorem anchors and synchronised the dependency guard, theorem
map and existing targeted review-log rows. No case law, ordinary statute,
public-order regime, policy or external doctrine was introduced. Sections
17 and 18 remain `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`;
the prima facie interference thresholds and fact-specific section 36
assessments remain open. CI pending.

Verification — integrated Lean workflow
[51316782250](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51316782250)
passed on commit `126076fcdbfb954077749a2b5f93f378ffd6ea81` after the
Sections 17 and 18 additions. All 37 Lean targets built; the 239 Chapter 2
records, 243 section records, 1,700 clause/text records and 1,555-entry
PARTIAL remediation queue validated; and the 101-effect chronological
replay across all eighteen enacted Constitutional Amendment Acts passed.
The six source-heading defects remain explicit. The deployment workflow
passed pre-check but skipped publication because `master` is not an
allowed deployment branch. No live deployment is claimed.

## 23 December 2026 — Section 19 political-rights audit refinement

Continued from the existing Section 19 model and its citizen/adult-citizen
distinctions. The political-choice activity catalogue and electoral
entitlements were retained.

Added a four-entry catalogue matching the four numbered limbs of section 19:
political choice (19(1)), free, fair and regular elections (19(2)), voting
and secret ballot (19(3)(a)), and standing for/holding public office
(19(3)(b)). Proved exact cardinality, duplicate freedom and constructor
coverage. Added `Section19PoliticalRightsLimitationAssessment`, connecting
prima facie interference with an entitlement in a listed limb to the shared
typed section 36 assessment.

Updated the existing Section 19 review-log row, theorem-dependency map and
guard, and this progress/milestone record. No ordinary electoral legislation,
administrative rules, case law or policy sources were introduced. Section 19
remains `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`; substantive
interference thresholds and fact-specific section 36 assessment remain open.
CI pending.

Verification — integrated Lean workflow
[51318541836](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51318541836)
passed on commit `c64cc56fb2c03e675a92c72c4fc6e6c67acaf930`.
All 37 Lean targets built; the 239 Chapter 2 source records, 243 section
records, 1,700 clause/text records and 1,555-entry PARTIAL remediation queue
validated; the 101-effect chronological replay across all eighteen enacted
Constitutional Amendment Acts passed. The six source-heading defects remain
explicit. The deployment workflow passed pre-check but skipped actual
publication because `master` is not an allowed deployment branch.

## 23 December 2026 — Section 20 / section 36 integration

Continued from the existing universal citizen-specific non-deprivation
model and its compact per-person projection. The section 20 prohibition
itself was not weakened or rewritten.

Added `Section20CitizenshipLimitationAssessment`, separating prima facie
deprivation engaging section 20 from the shared typed section 36 assessment.
The assessment requires the section 36 predicate when such deprivation is
established; it makes no assumption that a particular deprivation can pass
the limitation test.

Updated the existing Section 20 review-log row, theorem-dependency map and
guard, and the progress/milestone records. No citizenship statute, case law
or external doctrine was introduced. Section 20 remains
`TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`; the deprivation
threshold and fact-specific section 36 assessment remain open. CI pending.

Verification — integrated Lean workflow
[51318930235](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51318930235)
passed on commit `5d3c1683634190c3947e253ff400a8b3c966d236`.
All 37 Lean targets built; all 239 Chapter 2 source records, 243 section
records, 1,700 clause/text records and 1,555-entry PARTIAL remediation queue
validated; and the 101-effect chronological replay across all eighteen
enacted Constitutional Amendment Acts passed. Six source-heading defects
remain explicit. Deployment pre-check passed but publication was skipped
because `master` is not an allowed deployment branch.

## 23 December 2026 — Section 21 movement-rights audit refinement

Continued from the existing universal model and compact person-record
projection. Preserved the constitutional distinction between rights held
by everyone (freedom of movement and leaving the Republic) and rights held
by citizens (entry, remaining, residence anywhere in the Republic and a
passport).

Added a four-entry catalogue corresponding to the four numbered limbs of
section 21, with cardinality, duplicate-free and constructor-coverage
proofs. Added `Section21MovementLimitationAssessment` to connect prima
facie interference with a listed section 21 entitlement to the shared
typed section 36 assessment, without changing the holder conditions.

Updated the existing Section 21 review-log row, theorem-dependency map and
guard, and the progress/milestone records. No immigration, border-control,
citizenship or passport legislation, case law or external doctrine was
introduced. Section 21 remains `TARGETED_MODEL_REVIEWED /
HISTORICAL_SOURCE_ONLY`; substantive interference thresholds and
fact-specific section 36 assessment remain open. CI pending.

Verification — integrated Lean workflow
[51319310626](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51319310626)
passed on commit `ca0b7eef4a234d31212e4a80f113e31c894c267f`.
All 37 Lean targets built; all 239 Chapter 2 source records, 243 section
records, 1,700 clause/text records and 1,555-entry PARTIAL remediation queue
validated; and the 101-effect chronological replay across all eighteen
enacted Constitutional Amendment Acts passed. Six source-heading defects
remain explicit. Deployment pre-check passed but publication was skipped
because `master` is not an allowed deployment branch.
undefined

### Section 22 — register parity repair (23 December 2026)

The missing section 22 entry has been added to the Chapter 2 clause audit
and the corresponding open item added to the remediation queue. Both point
to `en/02.md:120` and distinguish citizen freedom of occupational choice
from the permissive regulation of practice by law. The item remains
`PARTIAL / HISTORICAL_SOURCE_ONLY` and `OPEN`; the register repair is not
semantic completion. CI for the register commits is pending.


### Section 22 register classification correction — 23 December 2026

Section 22 is an unnumbered provision and does not belong in the 239-row numbered Chapter 2 clause audit or remediation queue. The attempted extra rows were removed after the exact-count CI guard correctly rejected 240 audit records against 239 indexed clauses. Its semantic review is maintained in [`lean/SECTION22_AUDIT.md`](lean/SECTION22_AUDIT.md), with the existing source-span coverage row retained. The clause remains partial; CI for the corrected register state is pending.


**Verification of corrected section 22 register treatment:** [Lean workflow 51334421429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334421429) passed all 37 build targets and repository guards. Chapter 2 validated exactly 239 numbered records; the remediation queue passed exact parity with 1,555 PARTIAL clauses. Section 22 remains in the separate unnumbered-text audit domain and remains semantically partial.


## 23 December 2026 — Section 22 doctrinal model and current-law reconciliation

The Section 22 review now incorporates the controlling Constitutional Court framework in *Affordable Medicines Trust* [2005] ZACC 3, *South African Diamond Producers Organisation* [2017] ZACC 26, *Rafoneke* [2022] ZACC 29, *One Movement South Africa* [2023] ZACC 42 and *Solidarity Trade Union* [2026] ZACC 19. The model distinguishes occupational choice from practice regulation, requires legal authority, legitimate purpose and rational connection, and routes objectively choice-impairing regulation or interference with another Bill of Rights right through section 36.

Added Section22PracticeRegulationAssessment and three dependent Lean theorems. Updated lean/SECTION22_AUDIT.md with case-law provenance and a current-law note. In particular, the Constitutional Court confirmed the invalidity and severance of National Health Act 61 of 2003 sections 36–40 in *Solidarity Trade Union* [2026] ZACC 19. This is not a finding that the whole NHA or every professional licensing regime is invalid.

Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The numbered Chapter 2 audit and remediation queue remain untouched because section 22 is an unnumbered section-level provision. Integrated Lean verification passed as run [51335328560](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335328560) on code commit d702de9689d451122e5085b21760eb8ce18727c3. All 37 Lean build jobs completed; all 239 Chapter 2 numbered source records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation-queue parity and the 101-effect amendment replay validated. The six source-heading defects remain explicit.


The follow-on choice-impact evidence refinement is also verified: Lean workflow [51335666403](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335666403) passed on commit `e2737a850109bc227bba333179bf11f8d73e0ed2`. The model now distinguishes formal legal barriers from effective limits on occupational choice and requires an explicit objective-assessment premise. All 37 Lean targets and repository guards passed; six source-heading defects remain open.


## 23 December 2026 — Section 22 statutory audit: Health Professions Act

The first bounded occupational-regime audit is now documented in `lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` with an instrument register at `lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`. It identifies HPA training, registration, qualification, suspension/removal, scope and rule-making provisions for further review; logs the conflicting commencement metadata for the principal Act and its 2007 Amendment Act; and records that the NHI Act 20 of 2023 Schedule amendment to HPA s 53 is not treated as operative until the commencement proclamation required by s 59 is located. Five section 22 Constitutional Court authorities have been added to the case-law register with bounded propositions and explicit limitations.

The 2026 HPA subordinate-instrument inventory is a discovery list only. Full Gazette-level instrument verification and the remaining health-profession statutes are outstanding. Section 22 and the HPA statutory review remain PARTIAL. CI verification is pending for this documentation/register increment.


The expanded case-law register and its validator passed integrated Lean workflow [51337674669](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51337674669): 37 Lean jobs; 33 Constitutional Court records (25 targeted propositions, one interpretive-lineage record, seven initial references); 239 Chapter 2 numbered records; 243 section records; 1,700 clause/text records; exact 1,555-item remediation parity; and the 101-effect amendment replay. Six source-heading defects remain explicit. The HPA original commencement has since been reconciled to 21 February 1975 under Proclamation R52 / GG4594; the wider HPA amendment and subordinate-instrument review remains partial.


The Section 22 occupational-regime audit now includes separate initial mappings for the Nursing Act 33 of 2005, Pharmacy Act 53 of 1974 and Allied Health Professions Act 63 of 1982, with their commencement anchors and key registration/scope provisions. The NHI Act 20 of 2023 status was rechecked after *Board of Healthcare Funders* [2026] ZACC 44: the public-participation challenges were dismissed, but the Act remains unproclaimed according to the official government record, and its Schedule amendments to HPA s 53 and Allied Health Professions Act s 38A are not treated as operative.

Integrated CI [51338074704](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338074704) passed: 37 Lean jobs; 33 authority records; all 239 Chapter 2 records; 243 section records; 1,700 clause/text records; exact remediation-queue parity; and 101 amendment-replay effects. Six source-heading defects remain explicit. The statutory reviews remain partial.


The Nursing Act section 31 registration-gate model is verified by integrated Lean workflow [51338487330](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338487330), on code commit `dba81ddddad90ea53762a8d250dda7b84a2d7d5f`. All 37 Lean jobs passed; the 33-authority register, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, 1,555-entry remediation queue and 101 amendment replay also validated. The statutory model is bounded and does not determine the constitutionality of the nursing registration regime.


The Pharmacy Act section 13 registration gate and section 14A first-time pharmacist community-service rules are now represented in Lean and passed integrated CI [51338907646](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338907646). The full 37-job build and repository guards passed; the 33-authority register, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact remediation parity and 101 amendment-replay effects validated. The Pharmacy Act remains only partially reconciled as current law.


The Allied Health Professions Act section 19 internship prerequisite and section 31 unregistered-practice offence (including the statutory savings) are now represented in Lean. The conditional section 22 bridge retains the objective-impact premise. Integrated CI [51339403021](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339403021) passed on code commit `61d3408ba0578968adaf1090324a06ecb79a3573`: 37 Lean jobs, 33 authority records, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay. Six source-heading defects remain open.


The Dental Technicians Act and Traditional Health Practitioners Act source mappings, including the staged commencement and implementation-gap findings, passed the integrated repository gate in [CI run 51339784735](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339784735). All 37 Lean jobs and guards passed; the 33-authority register, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, 1,555-item remediation queue and 101-effect amendment replay validated. The six source-heading defects remain open.


The Dental Technicians Act registration/practice gate and National Higher Diploma condition for independent practice (subject to the 1997 grandfathering) are now formalised in Lean. Integrated CI [51340299195](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340299195) passed on commit `7155c851f246b5b10c546243aac3606afebd861a`: all 37 Lean jobs, 33 case-law records, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact remediation parity and 101 amendment-replay effects validated. Six source-heading defects remain open.


The Dental Technicians Act amendment reconciliation corrects the preliminary 1979-text reading: section 27(6), as substituted by Act 43 of 1997, requires a National Higher Diploma in Dental Technology for independent practice, subject to grandfathering, rather than the original three-year employment condition. The 2004 Act's restricted-registration s 23A is not treated as operative because only ss 3 and 4 are recorded as commenced. The corrected audit/register documentation passed [CI 51340593099](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340593099) with the complete 37-job build and repository guards green.


The final documentation corrections were also verified by [CI 51340942794](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340942794) and [CI 51340965826](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340965826). Both full runs passed: 37 Lean jobs; 33 case-law records; 239 Chapter 2 numbered records; 243 section records; 1,700 clause/text records; exact 1,555-entry remediation parity; and 101 constitutional amendment-replay effects. Six source-heading defects remain open.


## 23 December 2026 — constitutional text and amendment audit scope reset

- Active work is confined to the Constitution and enacted constitutional amendment instruments, including commencement, transitional, savings, repeal and consequential text.
- Excluded judicial decisions, precedent, external interpretation, ordinary implementing legislation, subordinate instruments, occupational regimes and policy analysis from the active acceptance criteria.
- Added `lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md` and aligned `AGENTS.md`.
- Confirmed the pinned 33-file English corpus is historical through the Seventeenth Amendment; the separate amendment replay contains 101 effects across eighteen enacted Acts.
- Retained the six source-heading defects and the 124 unnumbered-span inventory as explicit source-reconciliation tasks.
- Re-recorded the Eighteenth Amendment commencement facts without deciding between the 26 March 2026 signature/index date and the 26 June 2026 Gazette publication date. No case-law or interpretive research is to be used to settle it.
- No constitutional transcription or Lean declaration changed. Full constitutional text concordance, amendment hashes, replay verification and express transitional/savings reconciliation remain open.


## 23 December 2026 — Eighteenth Amendment commencement source-only correction

- Changed replay entries A18-01 and A18-02 to preserve the 26 March 2026 signature date and 26 June 2026 Gazette publication date as separate, unresolved source facts.
- Removed external interpretive material from the active commencement record; the replay validator now enforces source-only treatment.
- Updated the commencement audit, source-baseline note, README, progress log and active audit scope.
- The 101-effect chronological amendment ledger remains intact. No constitutional transcription or Lean declaration changed.
- Integrated CI is required before this increment can be marked verified.


## 23 December 2026 — 2026 consolidated Constitution PDF discrepancy

- Inspected the Department of Justice's 2026 anniversary Constitution PDF.
- Confirmed its amendment list stops at the Seventeenth Amendment and section 6 retains the pre-Eighteenth-Amendment language.
- Recorded that it is a 2026 publication but not a consolidated text incorporating the Eighteenth Amendment.
- Preserved the pinned historical source corpus and the separate amendment replay; no transcription was overwritten.


## 23 December 2026 — constitutional amendment source manifest and section 6 concordance

- Added `lean/AMENDMENT_SOURCE_MANIFEST.tsv` with eighteen ordered amendment-source records, Gazette identities/dates, primary URLs, commencement source fields and explicit hash status.
- Hashes remain `NOT_COMPUTED`; binary source bytes were not available in the working environment. No hash values were fabricated.
- Added `lean/CURRENT_TEXT_SOURCE_RECONCILIATION.md`, documenting that the DOJ amendment index is a chronology, the DOJ chapter 1 HTML is dated 5 July 2021, the anniversary PDF ends at the Seventeenth Amendment, and the Juta annotated text is dated 28 May 2025 and retains the Eighteenth Amendment as pending.
- Added `lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`, reconstructing section 6(1) and 6(5)(a) from the pinned historical source and the exact replacement wording in Act 3 of 2023.
- Updated the amendment validator to check the manifest's row count, order, unique IDs, HTTPS URLs, honest hash status and the separate Eighteenth Amendment source-date facts.
- No constitutional source transcription or Lean declaration changed. Integrated CI is required for this increment.


## 23 December 2026 — source-only commencement and sections 155/157 concordance

- Removed the Ninth Amendment's commencement inference under the Interpretation Act from the active source audit; only the Act's lack of an express commencement clause and Gazette date are recorded.
- Rewrote the Eighteenth Amendment register and source baseline so the signature, Gazette publication and DOJ index dates remain separate source facts.
- Added `lean/SECTION155_157_THIRD_TO_TWELFTH_CONCORDANCE.md`: Third Amendment insertion/substitution followed by the Twelfth Amendment's express deletions, preserving the distinction between deleted section 157(4)(b) and retained section 157(4)(a).
- Updated README links and progress records. No source transcription or Lean declaration changed.
- Integrated CI is pending for the latest documentation and validator increment.


## 23 December 2026 — Fourth and Fifth Amendment text concordance

- Added `lean/SECTION49_108_221_FOURTH_FIFTH_CONCORDANCE.md` for the Fourth Amendment's s 108(2)/Schedule 3 Part B item 3 changes and the Fifth Amendment's s 49(2)/s 221(1)(a) changes.
- Re-opened the official Gazette PDFs for Act 3 of 1999 (GG 19862) and Act 2 of 1999 (GG 19861); updated their manifest source-verification status.
- Recorded that Acts 65/1998, 87/1998, 3/1999 and 2/1999 contain no express commencement clause; their Gazette dates and DOJ chronology dates are recorded as source facts without deriving a date from an external statute.
- Updated the audit plan, source manifest and README links. No Lean declaration or pinned constitutional transcription changed.


## 23 December 2026 — amendment manifest CI verification

- Integrated Lean workflow [51360528533](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51360528533) passed on commit `3360377f2f400dd9a498d078de9deaa19d0d4212`.
- All 37 build targets passed; the new 18-row amendment source manifest validated; the 101-effect chronological amendment replay validated.
- An initial TSV delimiter defect was detected by CI, corrected, and verified by the successful run.
- The validator's final status message was aligned with the text-only audit scope. Follow-on CI is pending.
- Source hashes remain explicitly uncomputed; no source bytes or hashes were fabricated.


## 23 December 2026 — Sixth-to-Eleventh Amendment concordance

- Added lean/SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md, recording the principal textual targets in the Sixth through Eleventh Amendment Acts.
- Identified the Sixth Amendment's Schedule 6 item 16(7) transition/savings text and the Eighth/Tenth Amendment Schedule 6A-to-6B lineage.
- Recorded the Seventh Amendment's staggered commencement and proclamation commencement for the Tenth and Eleventh Acts as outstanding instrument-verification work.
- Flagged the Sixth Act's commencement wording and the Eleventh Act's OCR/section-numbering ambiguity for page-image verification.
- Exact replacement-text concordances, Lean declaration links, mechanical equality tests and PDF hashes remain open. No source transcription or Lean declaration changed.
- The prior commit's Lean and deployment workflows passed; CI for this documentation tranche remains to be run.


### Source-image verification correction — 23 December 2026

- Inspected the Sixth Amendment's final Gazette page image: section 21 contains only the short title; the Act has no express commencement clause despite the compound section heading. Corrected the A06 commencement record accordingly.
- Inspected the Eleventh Amendment page images: confirmed the s 100 amendment is section 2, the s 103 amendment section 3, the s 139 substitution section 4 and proclamation commencement section 5. Removed the OCR-based numbering uncertainty.
- Updated the concordance, source manifest, progress log and audit report. The current documentation increment has not yet been verified by CI.


## 23 December 2026 — Constitutional amendment commencement tranche

**Completed:** commencement evidence was reconciled for the Seventh, Tenth and Eleventh Amendments. The Seventh Amendment is explicitly split: R32/2002 (GG 23364) commenced sections 1–3, 5–6 and 8–10 on 26 April 2002; Proclamation 77/2003 (GG 25792) commenced sections 4 and 7 on 1 December 2003. Proclamation R22/2003 (GG 24698) commenced the entire Tenth Amendment on 20 March 2003. Proclamation R53/2003 (GG 25206) commenced the entire Eleventh Amendment on 11 July 2003.

**Evidence qualification:** exact operative proclamation text and Gazette identity have been cross-checked against Gazette transcriptions linked from the Sixth-to-Eleventh concordance. Those copies are hosted by Wikisource rather than a government domain. Official-domain copies and source-byte hashes remain outstanding; no cryptographic source verification is claimed.

**Next gate:** exact replacement/insertion wording and Gazette page spans for each target, followed by target-to-effect-row-to-Lean-declaration reconciliation and mechanical text-equality tests. Continue the chronological amendment audit with the Thirteenth through Seventeenth Amendments after this tranche's exact-text work is established.


## 23 December 2026 — Eleventh Amendment exact-text reconciliation

- Added the exact Act-section → Gazette page/source span → replay row → Lean declaration mapping for Act 3 of 2003 sections 1–4.
- Corrected the section 139(5)(b) dissolution trigger to require failure to approve necessary legislative measures giving effect to the recovery plan.
- Added the section 139(5)(c) limit that provincial assumption of implementation extends only as far as the municipality cannot or does not otherwise implement the recovery plan.
- Remaining acceptance work: verify the updated Lean build; add positive/negative proofs for the two narrowed predicates; perform exact-text checks for the complete Sixth–Eleventh target set; acquire and hash original commencement Gazette binaries; then continue the Thirteenth–Seventeenth Amendment concordances.
- No branches or pull requests created; work remains on `master`.


The Eleventh Amendment correction now includes theorem anchors for the dissolution follow-on measures and the bounded non-dissolution implementation route; replay row A11-04 is aligned with the corrected predicates. Final acceptance remains conditional on Lean CI.


A first proof-bearing CI run caught an incorrectly applied negation hypothesis in the new section 139(5)(b) theorem. Corrected the proof and verified the replay row's TSV column alignment; the next exact-head CI run is the acceptance gate.


## Verification — 23 December 2026

The corrected model, proof anchors and aligned A11-04 replay row passed the integrated Lean workflow [51368108271](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368108271) on commit `d4e45f6ca40c5d372973189aefb4f6fa129a534a`. All 37 build jobs completed successfully; the repository guards, including the amendment-register and exact remediation-queue checks, passed. The existing unrelated unused-variable warning in `Rights/Detailed.lean` remains non-fatal. Deployment workflow [51368109503](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368109503) passed its pre-check; the deploy job was skipped because `master` is not an authorised deployment branch. No publication is claimed.


## 23 December 2026 — Thirteenth Amendment exact-text tranche

- Reconciled section 1(a)–(b) of Act 23 of 2007 against the official Gazette and the original Schedule 1A enacted by the Twelfth Amendment.
- Confirmed the formal substitution operation and identical map-reference payloads for Eastern Cape and KwaZulu-Natal; no new map allocation or changed map geometry is inferred.
- Added a Lean theorem proving the exact map-reference payloads and a source-to-replay-to-Lean concordance with Gazette page/source spans.
- Removed court-case and explanatory-memorandum references from the A13 replay rows so this constitutional amendment audit remains confined to constitutional and amendment texts.
- Remaining: full source-text equality automation, exact PDF hashes, then Fourteenth and Fifteenth Amendment exact-text audit.


## 23 December 2026 — A13 audit scope correction

The amendment-register guard had been enforcing judicial-history and Bill-memorandum content for the Twelfth/Thirteenth Amendment replay. That conflicted with the defined audit scope of enacted constitutional and amendment texts only. Removed those assertions and the corresponding non-textual auxiliary Lean structures; removed judicial and memorandum references from the A12-05/A13 replay source/history fields. Retained the exact statutory substitution model, map-list comparison, Gazette source spans and Lean theorem. The previous run's Lean build itself succeeded, but the overall run failed at the scope-inconsistent amendment-register guard. Exact-head CI is pending.


## 23 December 2026 — Fourteenth and Fifteenth Amendment source reconciliation

- Added exact section-to-Gazette-span-to-replay-to-Lean mapping for all operative sections in Acts 14 and 15.
- Added official commencement proclamation PDFs R21/2009 and R22/2009 to the source manifest and replay entries; both independently fix 17 April 2009.
- Confirmed separate Schedule 6A and Schedule 6B repeal lineages, and preserved the Fifteenth Amendment's enacted “Schedule 6A” wording in section 157(1).
- Remaining acceptance work: full-text equality automation, source PDF hashes, and deeper review of the Fourteenth/Fifteenth Lean predicates against the complete clause wording.


## 23 December 2026 — Sixteenth Amendment exact-text reconciliation

- Mapped Act section 1(a)–(b) to the Gauteng and North West Schedule 1A map-reference substitutions and replay rows A16-01/A16-02.
- Confirmed the map numbers remain 4 and 5 while the source notice changes to Notice 1490 of 2008.
- Verified commencement under official Proclamation R20/2009, GG 32091, effective 3 April 2009; updated source manifest.
- Added a Lean theorem proving the exact two map-number payloads and a source-span reconciliation document.
- Remaining: exact clause-string equality, source hashes, and external Notice 1490/map-sheet acquisition.


## 23 December 2026 — Seventeenth Amendment exact-text reconciliation

- Mapped all eleven constitutional effects in Act sections 1–10 to official Gazette source spans, replay rows A17-01–A17-11 and the eleven corresponding Lean effect fields.
- Kept section 11 commencement separate; recorded R35/GG36774 and 23 August 2013, while leaving retrieval/hash of the official proclamation binary open.
- Identified that the existing Lean structure is a summary predicate set; sections 166, 167, 168, 169 and 175 need finer-grained modelling before claiming detailed semantic coverage.
- Remaining: exact clause equality, proclamation and Act source hashes, and finer-grained predicates for multi-part replacement clauses.


## 23 December 2026 — Section 167 and Eighteenth Amendment precision tranche

- Added a thirteen-part Seventeenth Amendment section 167 change-set and a theorem exposing each jurisdictional and invalidity-confirmation condition separately.
- Added an exact ordered-list equality theorem for the twelve official languages inserted by the Eighteenth Amendment and a theorem exposing all four section 6(5)(a) Board-duty components.
- Reconciled the Eighteenth Amendment commencement chronology against Proclamation 321/GG54901 and Erratum 324/GG54933. The signature, Gazette publication, Erratum publication, “immediate effect” wording and DOJ index entry are preserved separately; the audit does not infer a calendar commencement date.
- Next: refine sections 166, 168, 169 and 175; exact section 6(5)(a) string equality; source hashes.


## 23 December 2026 — Seventeenth Amendment clause-level refinement

- Added 23 individual propositions for the multi-part sections 166, 168, 169 and 175 replacements, mapped to official Gazette source spans.
- Added a theorem exposing all 23 propositions from the detailed change-set.
- The existing broad eleven-effect change-set is retained as a high-level index; detailed conditions now coexist with it.
- Remaining: literal source equality, semantic review of modal/exception wording, and full CI verification of the refinement.


## 23 December 2026 — Eighteenth Amendment ledger guard correction

- The `f7192ec` Lean build itself succeeded; the amendment-register guard rejected a changed canonical commencement-status field.
- Restored the expected status token while retaining expanded chronology in the explanatory provenance field. No commencement date is selected and no substantive model was changed.
- Exact-head CI rerun required.


## 23 December 2026 — Eighteenth Amendment literal source equality

- Added exact Lean source-payload strings and reflexivity theorems for both section 6(1) and section 6(5)(a) replacements.
- Section 6(5)(a) literal includes the source em dash, line breaks, indentation, punctuation, subparagraphs and bracketed deleted limb.
- Repaired the A18 replay guard wording while retaining the unresolved commencement chronology.
- Hashing of the original Gazette PDFs and independent PDF-text-to-Lean string comparison remain open; no unverified hash is represented as complete.


## 23 December 2026 — Seventeenth Amendment source-payload register

- Added exact authored source-payload strings for eleven distinct replacement/insertion clauses from Act sections 1–10, preserving Gazette deletion markers and line breaks.
- Added a Lean equality theorem and CI guard requirement.
- Independent PDF extraction comparison and original-file hashes remain outstanding.


## 23 December 2026 — Reproducible source hashing

- Added an isolated workflow to retrieve official amendment/commencement PDFs, verify the PDF signature, compute SHA-256, and preserve results as an artifact.
- The workflow is separate from ordinary Lean CI and reports unavailable sources without asserting unverified hashes.
- Next: consume verified results into the manifest and retain explicit unresolved rows where official binaries cannot be retrieved.


## 23 December 2026 — Primary-source hash tranche 1

- Calculated and recorded SHA-256 hashes for all 18 official Amendment Act PDFs.
- Calculated and recorded five official commencement/erratum PDF hashes (A14, A15, A16, A18 proclamation and A18 erratum).
- Corrected the A17 Proclamation R35 official PDF URL after the previous link returned 404; its binary hash is pending rerun.
- Exact-head Lean CI passed all 37 targets and repository guards on `3fd6e6396d1c62990ba07f71efcc7e937bf7756e`.


## 23 December 2026 — A17 commencement source retrieval

- Verified the official DOJ R35/2013 proclamation PDF through the `www.justice.gov.za` host; its text fixes commencement at 23 August 2013.
- Updated the hash register URL after the non-`www` host timed out. The SHA-256 remains pending a successful binary retrieval.


## 23 December 2026 — A14/A15/A16 exact-payload tranche

- Added 16 authored source strings spanning the key A14/A15 substitutions/repeals and A16 map-reference substitutions.
- Added a Lean equality theorem and CI guard requirement.
- Preserved the literal Schedule 6A reference in A15 section 157(1), separate from the Schedule 6B repeal lineage.
- A14 Schedule 3 item 3 payload checked against the Gazette page image because the text layer contains OCR defects.


## 23 December 2026 — Source hash provenance closed for registered instruments

- Hash workflow [51377314203](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51377314203) retrieved and verified 24/24 official PDFs: all 18 Amendment Acts and six commencement/erratum sources.
- A17 Proclamation R35 hash recorded: `a9f8214849e0bf5662615cfdb89f338d0eafb23b1b45f3e09a511a76dce0a6cf`.
- The CI guard now rejects any pending commencement/erratum hash.
- The A14/A15/A16 literal payload theorem covers 16 source entries; exact-head CI is running.


## 23 December 2026 — Exact-head verification closed for this tranche

- Exact-head Lean CI passed all 37 targets and all repository guards on `423a51fe39d97499349fe77f4f8b7a7303d66e9e`.
- Source-hash workflow verified 24/24 registered official PDFs, with zero failures.
- The 16-entry A14/A15/A16 source-payload equality theorem is compiled and CI-guarded.
- The overall amendment audit remains open at the wider provision-by-provision and semantic reconciliation level; this milestone closes the current source-hash and A13–A18 payload tranche, not all 1,555 partial constitutional clauses.


## 23 December 2026 — A03/A06/A08/A12 source reconciliation tranche

- Reviewed the official Gazette text for Act 87 of 1998 and recorded the discrepancy between its own short title (“Second Amendment Act, 1998”) and the later official chronology/cross-reference label “Third Amendment Act of 1998”. The replay retains the chronology label while the source note preserves the Gazette title.
- Reconciled A03's three effects against the Gazette: former section 155(6A), continuing section 157(4)(a), and repealed section 157(4)(b). Kept the separate statutory repeal of the cross-boundary municipal regime distinct from the constitutional deletions in the Twelfth Amendment.
- Reviewed Act 34 of 2001 sections 1–21, including the complete Schedule 2 replacement, Schedule 3 Part A item 9, and Schedule 6 item 16(7). Recorded OCR defects in the DOJ PDF text layer; image-level checking is required before asserting exact source-payload equality for affected passages.
- Reviewed Act 18 of 2002 Schedule 6A items 1–9. Corrected replay A08-06 to represent only enacted item 7 and its once-off 15-day transition. The High Court/Constitutional Court chronology is now quarantined in `AMENDMENT_JUDICIAL_OVERLAYS.tsv`, not treated as amendment text.
- Rechecked the Twelfth Amendment's split commencement and Schedule 1A map-reference list. Section 103(3) commenced on publication; the main amendment had separate proclamation commencement. Map references are verified as printed, but the external map sheets and geometry remain unverified.
- Added `AMENDMENT_A03_A06_A08_A12_RECONCILIATION.md` and `AMENDMENT_JUDICIAL_OVERLAYS.tsv`; indexed both in `lean/README.md`.
- Exact-head Lean CI for this documentation/replay update is pending; no claim of build success is made until the run completes. The 1,555 PARTIAL clause records and the wider semantic audit remain open.

- Follow-up precision correction: A08-06 retains the canonical 20 June 2002 replay date, classifies the amendment operation as insertion only, and expressly notes that the Act has no separate commencement section; court-determined initial-window timing remains in the judicial overlay register.


## 23 December 2026 — A07/A09/A10/A11 source reconciliation tranche

- Reviewed the primary Gazette text for A07, A09, A10 and A11 against their replay summaries and recorded original Gazette titles separately from the ordinal short titles introduced by the Citation of Constitutional Laws Act 5 of 2005.
- Reconfirmed A07's split commencement: sections 1, 2, 3, 5, 6, 8, 9 and 10 from 26 April 2002; sections 4 and 7 from 1 December 2003.
- Reconciled A09's 30-day NCOP delegate reallocation, day-before replacement-delegate term endpoint and exceptional democratic tie allocation for newly formed parties.
- Reconciled A10's distinct municipal Schedule 6A → 6B and national/provincial Schedule 6A lineages; verified 10% threshold distinctions, September windows and consequential repeal/amendment work.
- Inspected the A11 Gazette page image where the OCR text layer rendered “180 days” as “3 days”. The image confirms 180 days for the NCOP route and separately 28 days for the responsible Cabinet member under section 139. The replay's 180-day value is correct; the extraction defect is documented.
- Added `AMENDMENT_A07_A09_A10_A11_RECONCILIATION.md` and indexed it in `lean/README.md`.


## 23 December 2026 — Exact-head verification of A03/A06/A08/A12 replay update

- Lean CI [51384956231](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51384956231) passed on commit `c0c6e49b22490aff8606126391a23fc5ae3d0965`: all 37 build targets completed; amendment source guards verified all 18 Act SHA-256 entries and all six commencement/erratum SHA-256 entries.
- The only build warning remains the existing unused-variable warning at `Rights/Detailed.lean:2535` (`hFirstTime`).
- The exact-head run covers the replay correction and documentation state at that commit. Subsequent A07/A09/A10/A11 documentation additions are not included in that run and require their own exact-head verification.
- Replay annotation added to A11-02 and A11-04: the DOJ OCR text layer is defective, while the Gazette page image confirms the 180-day NCOP and 28-day Cabinet-member periods.


## 23 December 2026 — Exact-head CI passed for A07/A09/A10/A11 reconciliation

- Lean CI [51385463014](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51385463014) passed on commit `983f5f516b381fd0b333378bbb4dfcd2ab2a66d6` after the A11 Gazette-image correction was annotated in the replay.
- All 37 Lean build targets succeeded. Repository amendment guards validated all 18 Amendment Act source hashes and all six commencement/erratum source hashes.
- The only warning remains the pre-existing unused-variable warning at `Rights/Detailed.lean:2535` (`hFirstTime`). No Lean source changed in this tranche.
- This entry itself is a documentation-only append after the tested commit; the tested code/replay/report state is `983f5f516b381fd0b333378bbb4dfcd2ab2a66d6`.


## 23 December 2026 — A01–A12 first-pass Gazette source review completed

- The official Gazette text has now been reviewed against the operative-effect summaries for all 72 replay effects across A01–A12. This is a first-pass source-summary review, not semantic certification or literal extraction equality.
- Added a `gazette_source_review` column to `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.tsv`, preserving separate caveats for A06 OCR/image review, A08 judicial overlay, A11 page-image verification and A12 map geometry.
- Corrected the reconciliation report's reference count to 207 and recorded the full A01–A12 source-review coverage.
- All 72 Lean anchor checks remain `REFERENCE_PRESENT_NOT_SEMANTICALLY_VALIDATED`; source review does not promote them to semantic closure.


## 23 December 2026 — Exact-head CI passed for A01–A12 source-review ledger

- Lean CI [51385872785](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51385872785) passed on commit `54dc5f588fd9a01bd6dfca0b62ce2df8f3657b6b` after the A01–A12 source-review status column and report correction were committed.
- All 37 Lean build targets passed. The amendment guard verified all 18 Act PDF SHA-256 entries and all six commencement/erratum PDF SHA-256 entries.
- The only warning remains the pre-existing unused-variable warning at `Rights/Detailed.lean:2535` (`hFirstTime`).
- This CI result validates the 72-row reconciliation ledger and source-review metadata as well as the compiled Lean project; it does not turn source review or identifier presence into semantic proof.


## 23 December 2026 — Section 18 source-level formalisation

Section 18 now has a minimal Lean representation of its universal freedom-of-association entitlement, indexed by person and association, with a theorem projecting the universal guarantee. The Chapter 2 audit and remediation queue now include section 18. This is textual formalisation only: positive/negative dimensions, scope, permissible regulation, case-law interpretation, remedies, current-law concordance and fact-specific application remain open. The audit row remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY. Exact-head Lean CI has not been verified; no compilation claim is made.


## 23 December 2026 — Section 19 political-rights formalisation

Section 19 now has a clause-specific Lean model that distinguishes citizen political-choice freedoms, citizen election entitlements and adult-citizen voting/candidacy rights. The three political choices are enumerated and proved distinct/source-ordered; theorem projections preserve the holder qualifications and the secret-ballot and office-holding-if-elected elements. The audit and remediation queue record remaining legal-status, electoral-system, doctrinal, current-law and application work. The row remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY. Exact-head Lean CI is pending; no compilation claim is made.


## 23 December 2026 — Section 20 citizenship protection

Section 20 now has a citizen-indexed Lean prohibition on deprivation of citizenship, with a theorem projecting the rule to every citizen. The Chapter 2 clause audit and remediation queue record the provision and its remaining gaps. This is source-level formalisation only; the current Citizenship Act, acquisition/renunciation distinctions, legal meaning of deprivation, precedent, remedies and fact-specific application remain open. The row remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY. Exact-head Lean CI is pending.


## 23 December 2026 — Section 21 movement and residence rights

Section 21 now has a six-component Lean catalogue with proofs of source order and distinctness. The model distinguishes rights held by everyone from those expressly held by citizens, including the right to a passport. The Chapter 2 audit and remediation queue record the provision. The model remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY pending current citizenship, immigration, passport and travel-law reconciliation, doctrinal analysis, limitation rules, remedies and fact-specific application. Exact-head CI is pending.


## 23 December 2026 — Section 22 vocational freedom

Section 22 now has a citizen-indexed free-choice model that distinguishes trade, occupation and profession and separates freedom of choice from the permissive regulation of practice by law. The Chapter 2 audit and remediation queue record the provision. Coverage remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY pending current licensing, labour and professional-regulation law, constitutional limitation analysis, precedent and fact-specific application. Exact-head CI is pending.


## 23 December 2026 — Exact-head CI diagnosis and audit correction

Workflow [51396477259](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51396477259) checked commit `78b01dbeaf5694035f32ace1a311c7f4d40be0c2`. The Lean build passed all 37 targets; the workflow failed in the Chapter 2 audit guard because section 8(3)(a), 8(3)(b) and 8(4) omitted the required disclosure of wider section-level dependencies. The audit and remediation queue have been synchronised to state that limitation. All three rows remain PARTIAL / OPEN / HISTORICAL_SOURCE_ONLY. Exact-head CI on the corrected master head is required; the Constitution remains far from complete.


## 23 December 2026 — Section 8 audit repair and Section 23 legislative-option countermodels

- Rechecked exact-head workflow 51402131939 on `36ab065d6212ccb63a9b4277aaeffefb2d16df15`. The Lean build passed all 37 targets; the Chapter 2 audit still failed because the unresolved-gap fields for section 8(3)(a) and 8(3)(b) lacked the required explicit `clause-specific` disclosure. Corrected those two remaining audit rows and synchronised the remediation queue; section 8(4)'s unresolved-gap disclosure is also explicit. No row was promoted to complete.
- Added `Section23CollectiveBargainingLegislativeOption` and `Section23UnionSecurityLegislativeOption` with explicit countermodels and theorems showing that a permissive legislative power does not entail actual enactment or recognition. Linked the structures and theorems to the section 23(5) and 23(6) audit anchors.
- The new Lean declarations and the latest audit/queue corrections still require exact-head CI. Section 23 remains PARTIAL / OPEN / HISTORICAL_SOURCE_ONLY: substantive labour-law definitions, current legislation, precedent, section 36 merits and factual application are not settled by these structural countermodels.
- The Constitution is not complete. This increment closes no whole-section or whole-instrument completion gate.


## 23 December 2026 — Full clause-remediation inventory and further property-rights proofs

- Expanded `CLAUSE_REMEDIATION_QUEUE.tsv` from the former 239 Chapter 2 entries to **1,555 PARTIAL numbered-clause entries across Chapters 1–13**, matching every PARTIAL audit record exactly. Added 1,316 missing entries and synchronised 21 existing rows with their current audit assessments, Lean anchors, unresolved gaps and legal-currency status. All newly inventoried work remains OPEN; no clause has been marked complete by virtue of being inventoried.
- Corrected the section-level review source paths for sections 19 and 21 so the audit guard resolves their actual declarations in `SouthAfricaConstitution/Rights.lean`, rather than looking only in `Rights/Detailed.lean`.
- Strengthened section 25(2) with a direct theorem projecting every cumulative expropriation condition; strengthened section 25(3) with a direct theorem for just-and-equitable compensation, equitable balance and consideration of each relevant listed circumstance. Linked the proofs to the section 25 clause audit.
- Added section 23(5) and 23(6) countermodels distinguishing permissive legislative authority from actual enactment/recognition. The exact-head Lean workflow for the latest inventory and proof changes is pending; previous failures include stale audit-path references and a 1,316-entry remediation-queue deficit, now corrected in the current master head.
- The 1,555-row queue is a complete work inventory, not completed formalisation. Every entry remains subject to substantive legal analysis, current-source and amendment/commencement reconciliation, proof review, evidence/application boundaries and independent review. The entire Constitution remains incomplete.


## 23 December 2026 — Section 25(2)–(3) proof refinement and exact-head verification

- Added a direct section 25(2) theorem exposing all cumulative expropriation conditions and a section 25(3) theorem for the just-and-equitable standard, equitable balance and consideration of every relevant listed circumstance.
- Added a non-vacuous countermodel in which current use and market value are relevant and considered, while the remaining listed factors are not automatically treated as relevant in that particular case. This preserves the constitutional requirement to consider all relevant circumstances without converting the illustrative list into a mandatory checklist in every case.
- Linked the new theorem and countermodel to the section 25(2) and 25(3) clause audit and synchronised the remediation queue.
- Exact-head Lean workflow [51403429472](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51403429472) passed on `b497ac1d1e9c050e9ba111b0e083ee8ad4a2e828`: all 37 Lean build targets and the repository's source, coverage, audit, remediation-queue and placeholder guards passed. This verifies that increment only; it does not close the outstanding legal-currency, doctrinal, schedule or factual-application gaps.


## 25 December 2026 — Sections 44–45 verified

Sections 44 and 45 are now MODELLED at source-bounded clause scope. Section 45's integrated model composes the parent committee mandate with all four paragraphs and adds negative countermodels for each express duty; subsection (2) separately proves privilege/immunity parity for all three named participant classes. An unused aggregate with an unsupported equal-membership premise was removed.

Exact-head workflow [7197](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51800583922) passed all 37 Lean targets and every repository guard. The canonical register, generated report and remediation queue are synchronised. Chapter 4 now has 39 MODELLED / 281 PARTIAL numbered clauses; global totals are 367 MODELLED / 1,253 PARTIAL / 80 UNASSESSED across 1,700 clause/text records. All are historical-source-only.

Next canonical work: section 46.


## 26 December 2026 — Section 74, constitutional amendment procedure (complete)

- Continued from section 73 into the constitutional amendment procedure in section 74.
- The amendment-vote model distinguishes the 75% threshold for section 1/section 74(1), the two-thirds threshold for Chapter 2 and other constitutional amendments, and the six-of-nine NCOP threshold where required. Exact-threshold witnesses and below-threshold countermodels have been added.
- The subject-matter triggers for other constitutional amendments remain a closed disjunction: effect on the NCOP; provincial boundaries; provincial powers; provincial functions; provincial institutions; or a provision dealing specifically with a provincial matter. The NCOP approval requirement is derived from those triggers rather than supplied as an independent flag.
- The detailed process model covers section 74(4) connected-matters restriction; section 74(5) advance Gazette publication and provincial consultation, with conditional NCOP public debate; section 74(6) tabling of received written comments; section 74(7) distinct sitting/recess 30-day clocks; section 74(8) affected-province approval for a Bill or relevant part; and section 74(9) mandatory referral to the President after the required House passage.
- A semantic review corrected a non-isolating section 74(6)(b) countermodel: the NCOP-required baseline now meets the separate six-province threshold, so omission of Chairperson tabling is the tested defect. Positive witnesses now cover the compliant NCOP and non-NCOP processes, connected amendment content, affected-province approval, and both assent-referral routes.
- The Lean tactic corrections and proof failures are documented in lean/PROGRESS.md. Exact-head verification passed on commit 1d9b18db5d74e34380837e9c3833b846d617f9d9: Lean workflow 7836 and deployment workflow 8166 both succeeded. All 25 Section 74 clause rows are now MODELLED; legal-currency status remains HISTORICAL_SOURCE_ONLY.
- Remaining work: complete the semantic and declaration-guard audit, synchronise the 25 Section 74 clause rows and remediation queue only after the model and exact-head CI are verified, update generated coverage/report baselines, and then proceed to section 75. All status classifications remain HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Section 75, ordinary Bills (complete)

- Completed the section 75 ordinary-Bill process and NCOP voting rules.
- The process model now enforces the two route exclusions, Assembly-to-NCOP referral, all three Council dispositions, the distinct unamended-passage assent route, Assembly reconsideration after rejection/amendments, amendment consideration, exclusive pass-again/discontinue outcomes, and assent after a paragraph (c) passage.
- Added positive route witnesses and isolated countermodels for omitted duties, misrouted assent, missing reconsideration, ignored amendments and conflicting Assembly responses.
- The NCOP vote model now covers one vote per delegate, exact one-third quorum, majority and both tie-break outcomes. A three-province/30-delegate witness proves the section 65 five-province threshold is not imported into section 75(2).
- All 14 section 75 clause records are MODELLED; the remediation queue, source register, declaration guard and coverage report are synchronised.
- Exact-head verification passed on commit `adafd9875c6f12b85eedf60d881d6fbfd879bbb9`: Lean workflow 7857 and deployment workflow 8188 both succeeded.
- Legal-currency status remains HISTORICAL_SOURCE_ONLY. Next sequential provision: section 76.



## 26 December 2026 — Section 76, ordinary Bills affecting provinces (complete)

- Completed all 50 numbered clause records at source-bounded semantic scope.
- Modelled both initial House routes, amendment/rejection/mediation pathways, the three mediation outcomes, 30-day deadline, subsection (1) fallback, subsection (2) lapse rules, assent and subsection (3)–(5) applicability/voting rules.
- Integrated initial referral, originating House, mediated version and assent; added positive witnesses and countermodels for route omissions and misclassification.
- Explicitly excluded subsection (1)'s two-thirds fallback from subsection (2). Council non-passage under subsection (2)(g) blocks assent but is not turned into a lapse rule absent express text.
- All 50 clause rows are MODELLED; all 50 remediation items are closed; the source register, declaration references, Chapter 4 guard and coverage report are synchronised.
- Global baseline: 588 MODELLED, 1,032 PARTIAL and 80 UNASSESSED records. Legal-currency status remains HISTORICAL_SOURCE_ONLY.
- Exact-head verification passed on commit `9e5c9bd480e08e4b2a3f1828349c75f3702a71c6`: Lean workflow 7910 built all 37 targets and passed every guard; deployment workflow 8242 also succeeded. Workflow 7909 had identified missing subsection 76(2)(i) clause 2.9 audit anchors, which were repaired before the passing run.
- Next sequential provision: section 77 — Money Bills.


## 26 December 2026 — Section 77 initial increment (in progress)

- Separated the subsection (1) Money Bill classification from the subsection (2) permitted-content rule.
- Modelled all four classification grounds as an exact disjunction. The section 214 exception now applies only to the direct-charge ground and does not erase another qualifying ground.
- Added positive witnesses for each classification ground, the section 214 exception and its limited scope; added a universal positive witness for all four subsection (2) matter categories and retained the unrelated-matter countermodel.
- Added subsection (3) positive and negative witnesses for the section 75 process and the Act-provided amendment procedure.
- Added an integrated Section77BillCompliance composition linking classification, permitted content and procedure, while applying subsections (2) and (3) only to a Bill classified as a money Bill.
- The eleven Section 77 clause records remain PARTIAL pending full subclause guard coverage and exact-head verification of the integrated composition.
- Next: complete the proof and guard audit, then promote only after CI.


## 26 December 2026 — Sections 77–80 complete at source-bounded semantic scope

- Sections 77–80 promoted: 34 numbered clause audit rows are MODELLED and removed from the remediation queue.
- Exact-head Lean workflow 7952 passed all 37 Lean targets and repository guards on commit `322ae60170f21661dd02cc7ad761647bf10d6d55`.
- Section 77 separates classification, content restrictions and procedural duties; Section 78 integrates committee composition and voting thresholds; Section 79 models assent, reconsideration and Constitutional Court paths; Section 80 models application standing/threshold/deadline, interim suspension and costs.
- Global baseline: 622 MODELLED, 998 PARTIAL, 80 UNASSESSED of 1,700 clause/text records; numbered: 582 MODELLED, 997 PARTIAL. Chapter 4 numbered: 294 MODELLED, 26 PARTIAL.
- Sections 81–82 have received additional models and are awaiting exact-head CI before promotion. Next after close-out: section 83.
- Legal currency remains HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Chapter 4 close-out verified; Section 83 refined

- Sections 73–82 are complete at source-bounded semantic scope. Exact-head Lean workflow 7983 passed all 37 targets and repository guards.
- Reconciled the three unnumbered operative provisions in sections 67, 81 and 82; their audit and canonical unnumbered-register classifications now agree and are MODELLED.
- New aggregate: 623 MODELLED, 997 PARTIAL, 80 UNASSESSED of 1,700 clause/text records. Numbered: 582 MODELLED, 997 PARTIAL. Chapter 4 audit: 297 MODELLED, 26 PARTIAL; numbered clauses: 294 MODELLED, 26 PARTIAL.
- Section 83 now separates the President's two titles and five affirmative duties, with an integrated witness and independent omission countermodels. It remains PARTIAL pending exact-head CI and open-textured interpretive review.
- Next provision: section 84.


## 26 December 2026 — Section 83–84 formalisation increment

- Section 83's two constitutional titles and five separate affirmative duties are now integrated, with a positive witness and independent omission countermodels.
- Section 84's eleven enumerated presidential responsibilities are now proven duplicate-free and exhaustive. A universal positive witness schema covers each function; a countermodel rejects an exercise without constitutional or legislative authority. The Act condition for referenda and the appointment-capacity exclusion remain explicit.
- Section 83's four and Section 84's thirteen clause-audit/remediation rows are synchronised. Both remain PARTIAL pending exact-head CI and their recorded interpretive gaps.
- Exact-head workflow 8002 on commit aa9f4ff3e691133517b209a50251634174beaf3c is running. Legal currency remains HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Section 85 executive-authority refinement (in progress)

- Formalised the five executive-function classes as a duplicate-free, exhaustive enumeration.
- Added an integrated positive witness and independent countermodels for missing presidential vesting, missing Cabinet exercise, and an additional executive function without a constitutional or national-legislation source.
- Scoped the residual-function source requirement conditionally to that function; corrected the conjunction/implication grouping and preservation theorem so exceptions remain local to the default national-legislation implementation duty.
- Section 85's seven numbered audit rows remain PARTIAL pending exact-head verification and audit/queue trace synchronisation.
- Workflow 8010 identified syntax/declaration-order/constructor defects; corrected in a242c7d401622ed7ad23ed98f99e703d92ee787a and 09a82e5951532b8981e2e4c5cbaf9fbd46552a49. Exact-head workflow 8012 is running. No promotion until it passes.
- Legal currency remains HISTORICAL_SOURCE_ONLY. Next source unit: section 86.


## 26 December 2026 — Section 85 function mapping and countermodel completion (verification pending)

- Added a formal mapping from each of the five executive-function classes to its exact predicate and proved the integrated validity equivalence. Exact-head Lean workflow 8015 passed all 37 targets and guards.
- Added independent omission countermodels for the policy, coordination and legislative functions, plus a positive witness proving the residual-function category is optional and its source condition is conditional.
- Updated all seven Section 85 audit rows and remediation-queue rows with the 20 current Lean declaration references and corrected semantic assessment/gap. All seven remain PARTIAL.
- Workflow 8018 is checking the expanded witness suite; deployment 8356 succeeded. Audit/queue trace commits are b894980001bee702c0fe25968347f268fd2490a3 and fc86a7ee2ef00ff5e2a069d87562de7723c8b2ad. Final exact-head verification of the synchronised head remains required.
- Legal currency remains HISTORICAL_SOURCE_ONLY. Next source unit: section 86.


## 26 December 2026 — Section 85 verified; Section 86 active

- Exact-head workflow 8025 passed all 37 Lean targets and repository guards, including the expanded Section 85 witness suite, all 97 Chapter 5 audit records and remediation-queue parity.
- Section 85 remains PARTIAL under the explicit Chapter 5 doctrinal-review gate; no promotion was made.
- Section 86 source audit found two omitted express conditions: candidate eligibility as a woman or man from among Assembly members, and Chief Justice determination of the time/date for a vacancy election, in addition to the thirty-day maximum.
- Added both predicates, updated all six election witnesses/countermodels, and added independent omission countermodels. Section 86 remains PARTIAL pending exact-head CI and audit/queue trace synchronisation.
- Code commit 9ae12f8b5748e3544fa74d00b7d0539d12123b50; exact-head CI pending. Legal currency remains HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Section 86 source refinement (verification pending)

- Exact-head workflow 8034 passed after correcting the Schedule 3 proof projection.
- Added the candidate category from section 86(1) and the Chief Justice's determination of vacancy-election time/date under section 86(3), distinct from the thirty-day maximum.
- Added independent countermodels for both omissions and a positive ordinary first-sitting witness showing that the vacancy-only time/date requirement is not imported into ordinary elections.
- Workflow 8035 is queued on commit 0bfa7b30f26e3a6c35ba6bd4ab59b4a6130ca75c; deployment 8373 is running. Audit/queue declaration traces remain to be synchronised.
- Section 86 remains PARTIAL and HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Section 86 witnesses verified; audit synchronised

- Exact-head workflow 8035 passed all 37 targets, all repository guards, the 97-record Chapter 5 audit and exact remediation-queue parity.
- The source's candidate category and Chief Justice vacancy-election scheduling requirement are now explicit; the ordinary first-sitting witness proves the latter is vacancy-specific.
- All three Section 86 audit/queue rows now reference the new fields, theorems, countermodels and positive ordinary-election witness. They remain PARTIAL under the Chapter 5 doctrinal-review gate.
- Audit/queue commits: 14f48259e44f3502dbb799ca12b1d6ccc5c79f95 and 77ea0b7f7d2e592e0c1d27245443cbffd8058d85. Final exact-head verification of the synchronised head remains pending. Next provision: section 87.


## 26 December 2026 — Section 86 audit guard correction

- Workflow 8046 built all Lean targets but the Chapter 5 audit guard rejected qualified field references that did not appear literally in the Lean source.
- Replaced those two references with the actual field identifiers in the three Section 86 audit rows and remediation entries. No model semantics changed.
- Audit/queue commits 2ec7ffe4585a313bb518ce8fb2e17be19dd36478 and 3cd1ea6ea4252c894cf190742db2cf3a903acd35. Corrected exact-head CI pending.


## 26 December 2026 — Section 86 verified; Section 87 affirmation model added

- Exact-head workflow 8052 passed all 37 targets and guards, including Chapter 5 audit and remediation parity. Section 86's candidate-category and vacancy-only Chief Justice scheduling rules are explicit; ordinary and vacancy witnesses are distinct.
- Section 87 now has positive oath and solemn-affirmation witnesses. The affirmation witness leaves the oath-only “So help me God” condition false and still validates the five-day assumption.
- Exact-head workflow 8053 passed all 37 targets and guards. Updated the single Section 87 audit/queue row with affirmation references and a precise oath/affirmation assessment.
- Audit/queue commits: 989c58ce13c76ed3f1ed95548ee829026d710eca and 33804e509be73aee935a4237cb277a6415b30ec8. Final exact-head verification of the latest synchronised head remains pending. Section 88 is next.


## 26 December 2026 — Section 88 verified; Section 89 next

- Exact-head workflow 8061 passed all 37 targets and guards after correcting the Section 88 vacancy-exclusion theorem projection.
- The term-limit model now ties a counted partial-vacancy interval to an election to fill a vacancy and separately prohibits counting it. Added the corresponding theorem and countermodel.
- Both Section 88 audit and remediation rows now reference the new proof and countermodel. Audit/queue commits 98b3f02de821b98a23bd87bdfa91b58edb79c3c9 and d9d16e282b3f22b23f1c574dbf40617ca579136d.
- Section 88 remains PARTIAL under the Chapter 5 doctrinal-review gate. Final exact-head verification of the synchronised head pending. Next provision: section 89.


## 26 December 2026 — Section 89 vote-count integrity refinement (in progress)

- Existing Section 89 semantics cover the three exhaustive removal grounds, National Assembly resolution, two-thirds supporting threshold, permissive “may”, and subsection (1)(a)/(b)-specific benefits/public-office consequences.
- Added the structural invariant that supporting votes cannot exceed Assembly membership, with a derived theorem and a countermodel for an impossible vote count.
- Preserved the original threshold theorem's public interface through explicit projections.
- Commits 68a69b33916741b9216d1010e04743ab2a3fdda0 and 28b2405c5e53edf2286baeac2800e9f857c27420. Exact-head verification pending; synchronise Section 89 audit/queue references after the build.


## 26 December 2026 — Section 89 audit/queue synchronised

- All five Section 89 clause audit and remediation rows now reference the new vote-count invariant theorem and countermodel, with updated operative assessment and external gap.
- Audit/queue commits d141f1e8ed6eade98b1e2b51eb0d4461bc21a65c and cfa5e0527bae2d1bfbf205373ec7b6858e34b083.
- Exact-head workflow 8074 is queued; workflow 8072 remains in progress on the prior synchronised head. Final exact-head verification pending.


## 26 December 2026 — Section 89 verified; Section 90 active

- Exact-head Lean workflow 8082 passed all 37 targets and guards on `eaff9779e15feb92d9d46361728d73ffcbbac7b5`; deployment workflow 8420 succeeded.
- The vote-count bound, theorem and impossible-vote countermodel are included with all five Section 89 audit and remediation rows synchronised.
- Section 89 remains PARTIAL under the Chapter 5 doctrinal-review gate; status remains HISTORICAL_SOURCE_ONLY.
- Next: audit and complete section 90 — Acting President.


## 26 December 2026 — Section 90 semantic refinement

- Added positive witnesses for all four constitutional succession tiers and a countermodel rejecting acting authority without a trigger.
- Changed subsection (4)'s prior-service predicate to cover both prior swearing and prior solemn affirmation.
- Added a valid Schedule 2 solemn-affirmation witness, with the oath-only closing words false, and a same-period affirmation/non-repetition witness.
- Lean workflow 8087 passed all 37 targets and repository guards on the code commit. All eight Section 90 audit rows and remediation entries are synchronised.
- Exact-head CI after documentation updates remains required. Section 90 remains PARTIAL under the Chapter 5 doctrinal-review gate; status remains HISTORICAL_SOURCE_ONLY.


## 26 December 2026 — Section 90 remediation-queue correction

- Workflow 8093 compiled the Lean model and passed all checks through coverage, then found a queue-column alignment error in the eight Section 90 remediation rows.
- Restored each row's line range, summary and declaration-reference field from its matching Chapter 5 audit row; preserved evidence gaps, currency and OPEN status. Correction commit `01766deae69775cc89fd4d18be4f3e60d5fc673a`.
- Exact-head CI on the corrected queue and documentation head remains required.


## 26 December 2026 — Section 90 queue trace repair (exact-head verification pending)

- Workflow 8099 built all 37 Lean targets and passed source, coverage, amendment, schedule, chapter-audit and generated-report checks.
- The only failure was remediation-queue parity: the evidence-gap field for Section 90 clause 90(1) did not match its Chapter 5 audit row.
- Corrected that single queue field from the audit record verbatim in commit `b34defa8b90908cd5c1ac212ea33c01df89efaab`; no model or status changes were made.
- Exact-head CI on the corrected commit is still required. Section 90 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Section 91 is next only after the correction passes.


## 26 December 2026 — Section 90 remediation trace: column-level correction

- Exact-head workflow 8105 built all 37 Lean targets and passed source, coverage, amendment, schedule, unnumbered-source, chapter-audit and report-reproducibility checks. It still failed the remediation parity guard for Section 90(1)(1), because the queue's evidence-gap field (queue column 10) did not equal the corresponding audit evidence-gap field (audit column 9).
- The earlier correction had targeted the wrong queue field; the mismatch was therefore not resolved. Corrected the precise queue field by copying the Section 90(1)(1) audit evidence-gap value verbatim, preserving the queue summary, declaration references, legal-currency status, task, evidence and OPEN status. Commit `355233e2b37a8e55ddc84abf36d534473ab2705f`.
- This is a trace-data correction only; no Lean semantics or audit classifications changed. The next push-triggered exact-head workflow must pass before Section 90 can be closed or Section 91 model code is committed.
- Section 91 source audit is prepared from `en/05.md`: Cabinet membership; presidential appointment, allocation of powers/functions and dismissal; Deputy President selection restricted to Assembly members; any number of Ministers from Assembly; maximum two Ministers from outside Assembly; appointment of a Cabinet member as leader of government business in the Assembly; and the Deputy President's duty to assist the President. These are separate constraints, not a single undifferentiated Cabinet predicate.


## 26 December 2026 — Section 90 full parity repair

- Exact-head workflow 8113 confirmed that the prior one-row correction was insufficient: six further Section 90 evidence-gap fields (subclauses 1.2, 1.3, 1.4, 2, 3 and 4) still differed between `CHAPTER5_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`.
- Corrected all six in one deterministic pass by matching each Section 90 queue row to its audit row and copying the audit's evidence-gap field verbatim. No legal status, Lean declaration, queue task, source range or classification was changed. Commit `6a1b0b0ac827dbebbeb0f1d251e5ca50ddb4a211`.
- The same workflow built all 37 Lean targets and passed all other source, coverage, amendment, schedule and report checks; remediation parity was the sole reported failure. The next exact-head run is the gate for this repair.
- This does not complete the constitutional formalisation. CI itself reports 623 MODELLED, 997 PARTIAL and 80 UNASSESSED clause/text records, with six source-heading defects, and explicitly classifies these as source-bounded formalisation counts rather than legal-currency findings. Chapter 5 currently has 97 PARTIAL clause records; Sections 91 onward therefore remain a substantive workstream, not a documentation-only exercise.

## 26 December 2026 — Section 91 formalisation strengthened

- Verified the Section 90 parity repair with workflow 8118.
- Added a separate Section 91 operative model distinguishing Cabinet membership, presidential appointment, assignment of powers/functions and dismissal; Deputy President eligibility; Minister count partition; leader-of-government-business membership; and the Deputy President's assistance duty.
- Proved that any natural-number count of Assembly-selected Ministers is permitted, exactly two outside-Assembly Ministers is valid, and three is invalid. Total Minister count is reconciled with the two selection categories.
- Lean workflow 8122 passed all 37 targets and repository guards on b42354793699de7997097e8118b8496b19330959.
- Updated the eight Section 91 clause-audit rows and eight remediation rows. Audit 9833e5930087abfdb37f2eb3e398eee8471d8d88; queue 4882d77c86efd768c5ee66f22205ece7ccd21059.
- Section 91 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending exact-head verification of the synchronised records and separate evidential, doctrinal and current-law review. Overall constitutional formalisation remains incomplete.

## 26 December 2026 — Section 100 permissive powers added

- Re-audited the existing intervention model and identified omitted express permissions in subsections (2)(c) and (3).
- Added separate formal models for NCOP recommendations and national legislation regulating the section 100 process. Both distinguish a constitutional power from a duty to exercise it; witnesses and countermodels capture the boundaries.
- Workflow 8129 passed all 37 Lean targets and repository guards on 906804097b26c7437f4cb09fcf55c8bf28e8cd99.
- Updated all 12 Section 100 audit rows and 12 remediation rows: audit 1e5f3026ced98731a89c05c19540d21f00f9a235; queue b521c6acb440645ce5f946d56d6ffbf4cfdc3aba.
- Section 100 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending exact-head verification and separate factual, doctrinal and current-law review.

## 26 December 2026 — Section 93 Deputy Minister model refined

- Added explicit presidential appointment authority and the assistance-to-Cabinet purpose to the Section 93 model, without turning a permissive appointment power into a duty to appoint.
- Proved every natural-number count of Assembly-selected Deputy Ministers is permitted; exactly two outside-Assembly appointees is valid; the existing three-person countermodel remains invalid.
- Lean workflow 8137 passed all 37 targets and repository guards on ff76d69a2115884ad105f525c0dce5d0464d7255.
- Updated all four Section 93 clause-audit and remediation rows (audit 812aaead60c917671713ed4c0b775a4e51115dc1; queue 2e674f00c845e79c1c174f0fc9cdae49dfda97a1).
- Section 93 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending exact-head verification and factual, doctrinal and current-law review.

## 26 December 2026 — Section 100 appropriateness condition

- Added the requirement that intervention steps be appropriate and directed to ensuring fulfilment of the provincial executive obligation, plus a theorem and countermodel.
- Updated all NationalProvincialIntervention records and preserved the existing intervention trigger, directive, necessity, NCOP notice and 180-day safeguards.
- Lean workflow 8144 passed all 37 targets and repository guards on 1862580b4e99d997030ae80e55241693cd94e58f.
- Updated all 12 Section 100 audit and remediation rows (audit f63ef89d68342f4665b98c07da755ca8ce451303; queue 07ac5ba6188954f87ded3a8126dafb8f9728a50e).
- Section 100 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending exact-head CI and factual, doctrinal and current-law review.

## 26 December 2026 — Section 103 transfer-gate correction

- Closed a loophole that allowed an actual provincial transfer to bypass the old transfer-in-terms-of-the-Act condition.
- Any transfer now requires the redetermining constitutional amendment, the envisaged Act, its enactment and implementation, transfer under its terms, and amendment effectiveness.
- Distinguished advance enactment from advance implementation; early implementation requires prior enactment. Added a valid advance-Act witness and countermodels for premature and out-of-Act transfers.
- Lean workflow 8154 passed all 37 targets and repository guards on c91048b8042368cd85e1c531d566f9eeb496c27e.
- Updated all 14 Section 103 audit and remediation rows (audit 92496339ab329d8038cd78a42e619bd275169fff; queue bbd3b1d765c9a7838f22168857a64cb905476a34).
- Section 103 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending exact-head CI and source/evidential review.

## 26 December 2026 — Section 106 membership-loss rule

- Strengthened Section 106(3) from one-way sufficiency to an iff: membership is lost exactly on one of the three listed grounds.
- Added a theorem proving loss requires a listed ground and a countermodel for unlisted termination; preserved the rule-dependent unauthorised-absence condition.
- Updated all 14 Section 106 audit and remediation rows; the four subsection (3) rows cite the new proofs (audit 0f59c191a4a38a721c609953f0fb1f0e3184d8e4; queue 035176a3da7eb41575d5995efd3d8fd88285348a).
- Code commit d45de1dd23adbb0bcd26a9364b38ae36b2afe11c initially failed on reversed Iff proof directions in workflow 8161; corrected in 35b989cec8d3bc54ee9aefc5c20b445899110729; workflow 8168 is queued.
- Section 106 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending build verification and external factual/current-law review.


## 26 December 2026 — Section 107 Schedule 2 event binding

- Strengthened the section 107 model so a provincial legislator cannot begin legislative functions without a completed oath or solemn affirmation beforehand.
- Bound the oath to a valid `Schedule2OathEvent` in the precise legislative-member office category, inheriting office-specific commitments, oath/affirmation form and administering-authority constraints.
- Added theorem projections for office/commitment matching and compliance with the Schedule 2 commitment record.
- Synchronized the single section 107 Chapter 6 audit row and remediation record (audit 8702862583f5bf0f1304417cc820409a26bf0eae; queue 74173c9a0e3f089ce497cebcde15eb3b3d9b58a2).
- Code commit b92390167630087fec63bb47b046494bbb97ec4f. Exact-head CI after documentation synchronisation is pending. Section 107 remains PARTIAL / HISTORICAL_SOURCE_ONLY for event evidence and legal-currency review.

## 26 December 2026 — Section 109 mandatory dissolution routes

- Made the Premier and Acting Premier dissolution rules biconditional, not merely one-way precondition checks.
- Premier route: a resolution, strict majority of the full legislature and at least three elapsed years are jointly necessary and sufficient.
- Acting Premier route: a Premier-office vacancy, expiry of 30 days and failure to elect a successor within that period are jointly necessary and sufficient.
- Added exact-half, day-29 and day-30 witnesses to test the principal numerical boundaries.
- Updated all six Section 109 audit and remediation records (audit f762210c430cec306d4882b93d8e659049dde81b; queue 151d80cab4b35e61511079a1828c1347434493c3).
- Code commit 58805118afaa01d3e5ae70c7ca4d5a485547ce84. Workflow 51953763433 was in progress; final exact-head CI is pending. Section 109 remains PARTIAL / HISTORICAL_SOURCE_ONLY for factual and legal-currency review.

## 26 December 2026 — Section 111 removal quorum boundary

- Strengthened the Speaker/Deputy Speaker removal quorum to require a positive full membership, attendance not exceeding the full membership, and strictly more than half the full membership present.
- Added an exact-half countermodel; retained the distinction between the attendance quorum and the vote required to pass a removal resolution.
- Updated the section 111(4) audit and remediation rows (audit b722d5901c8d5c1b4e132e7801fc6cf60250aae0; queue ab5be59fe4d3964317f0d3956b93c8db4907c79a).
- Code commit 1de0694acc7f7f8010a68d1aba8d4b5ec370c98e. Workflow 51953960788 was in progress; exact-head verification remains pending.

## 26 December 2026 — Section 112 voting-count invariants

- Added positive full-membership, attendance-bound and votes-cast-bound invariants to the provincial legislature decision model.
- Added a count-invariant projection and a theorem rejecting an exact-half Bill/amendment quorum.
- Preserved constitutional exceptions to subsection (1), the deciding vote for equal votes, and the distinct permissive two-thirds deliberative-vote route.
- Updated all seven Section 112 audit and remediation rows (audit 2519d5fccd9074664c11ac5bf73e270745644316; queue 20d608cff9e5d65891efd304ab4eadf6419cccf5).
- Code commit 5ad65e130de6d33914d093a947408d729c3579b0, with theorem-order correction 2cd64fb7d09ee6a4a7f46179a2b7200b391cd1a7. Exact-head CI remains pending.

## 26 December 2026 — Section 113 permanent delegate participation

- Separated permanent delegates' attendance and speaking permissions for the provincial legislature and its committees.
- Expressly prohibited voting in each forum and represented separately the legislature's power to require attendance at either forum.
- Updated the section 113 audit and remediation row (audit 930bbf4f614aff42e81a74e948575fa01d2b2f45; queue 362532f0bd4fef41712133a841e2ee1761ce8200).
- Code commit 17b1e1e087c0187f8ba59fde434788df68f3608c. Exact-head CI remains pending; Section 113 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## 26 December 2026 — Sections 114–115 powers and oversight

- Preserved the separate mandatory section 114 accountability and oversight duties and its permissive legislative powers.
- Split section 115 summons purposes (evidence on oath/affirmation versus document production), retained report requirements, and made actual compulsion conditional on provincial legislation/rules authority and the paragraph (a)/(b) target restriction.
- Split petitions, representations and submissions into separate reception permissions.
- Updated all 13 Section 114–115 audit and remediation records (audit 11ffe2276b7a6aa51b1a727387a597cc4410c840; queue 03a346da3e727bcd520c166637c1e1a1207a5189).
- Code commit 7c37114f3f10f5c3ec8d4eaaef67762dd7c624a4. Exact-head CI remains pending.

## 26 December 2026 — Section 115 proof projection repair

- Workflow 51954514399 exposed two incorrect tuple projections in the conditional compulsion proofs.
- Corrected the proofs in d9df6d4a43ad5dcaf1dbd58a971313a42eca9916. The original semantic change remains as documented; exact-head CI after this correction is required.

## 26 December 2026 — Section 116 constitutional constraints and due regard

- Made the Constitution's supremacy/constraint on internal arrangements and rules explicit in the model.
- Replaced two over-broad "respect" predicates with five separate due-regard considerations: representative democracy, participatory democracy, accountability, transparency and public involvement.
- Retained the six committee attributes, minority-party participation, proportional party assistance and largest-opposition-leader recognition.
- Updated all eight Section 116 audit and remediation rows (audit f5febe50c2670300c2a518cd4c6c5a4d93b5cdd3; queue 7cd7d8c0507d8aa705e3570f78574c8a5e5e7c9d).
- Code commit be05b98c77d44105d8cd21b7ab53e8181f479b8a. Exact-head CI remains pending.

## 26 December 2026 — Section 117 protected-material scope

- Separated immunity for things said in, produced before, and submitted to the provincial legislature or its committees.
- Retained the derivative-disclosure extension and four distinct liability protections, together with the national-law additional-privileges route and direct remuneration charge.
- Updated all seven Section 117 audit and remediation rows (audit 440271e60f6e0ef033b9c1ea458a1c6f69baf2ab; queue 8b85d1e133d9af704b8033e01da92cd1bf902dc7).
- Code commit 311a267f2ed871d0aff5410dab4787085a81931a. Exact-head CI remains pending.

## 26 December 2026 — Section 118 public access and participation

- Corrected the open-sittings rule to cover legislature and committee sittings, including the media, without overstating it as a rule that all business outside sittings must be public.
- Preserved the reasonable access/security measures and the qualified committee-exclusion exception.
- Separated section 118(2)'s enacted facilitation duty from the Doctors for Life meaningful-opportunity/enabling-measures procedural floor.
- Updated affected Section 118 audit and remediation records (audit 943515f1c030f3fc4691792b1a099b052ddd70c3; queue 8bb10b1371322d196363073e3939a5be74cd0f97).
- Code commits c9f96379dcd718740884021556a4bd3cae8dba3d and 1bddb788b2ed399a1aaafd931d372020f1c6b6ed. Exact-head CI remains pending.

## 26 December 2026 — Section 118 open-sitting and exclusion precision

- Clarified that the open-access rule concerns legislature and committee sittings, including media, not all business outside sittings.
- Made committee exclusion require both reasonableness and justification in an open and democratic society.
- Added the section 118(2) public-involvement model to the aggregate Chapter 6 openness predicate.
- Code commit 24c492152ad2940a9568ba873eabb0284b1b70ed; audit 3f246b0bc7e238a35e85195e8c69a7f661dded22; queue ec35f49ac0e78d2961b024a4f5c1f3472535e3fb. Exact-head CI remains pending.

## 26 December 2026 — Sections 119–120 money-Bill controls

- Section 119 now proves the money-Bill finance-MEC restriction without incorrectly applying it to non-money Bills; includes positive non-money/member and negative money-Bill/committee cases.
- Section 120 now represents ancillary matter as a list constrained to the closed four-category catalogue, expressly excludes unlisted matter, and retains the provincial-Act amendment-procedure requirement.
- Updated all 12 Section 119–120 audit and remediation rows (audit 03d426e02761d09226d2db03483f3288eb7e959e; queue af102ecb7f2433899fd82551e9efd37259735493).
- Code commit a44238c8e48bb702debe1db758b8d82b8d10b132. Exact-head CI remains pending.

## 26 December 2026 — Section 120 proof application repair

- Workflow 51955571154 identified one incorrect List.Subset proof application in the new ancillary-matter membership theorem.
- Corrected the implicit-element application in commit 83ef3d5c420a6cb02706acbf7a79ec8666a7be5d. Exact-head CI remains pending.

## 26 December 2026 — Sections 121–122 assent and challenge rules

- Added the Section 121 no-reservations, accommodation, non-accommodation and post-Constitutional-Court theorem projections.
- Section 122 now explicitly models the invalidity/unconstitutionality application, whole-Act or part-Act scope, member status, valid applicant count, 20% threshold and 30-day deadline.
- Added 20%-day-30 positive, 19%-day-30 negative and 20%-day-31 negative cases.
- Distinguished the availability of discretionary suspension/costs powers from their actual exercise and conditions.
- Updated all 13 audit and remediation rows (audit 0a5822ebaf8f80604a2871f2ff97d29cd64f180f; queue 4991f7882b9ba01f339cb9a76088e0832a82e7d0).
- Code commit 75f4d35b137f1cf9cb21fd5228a7917819b074c7. Exact-head CI remains pending.

## 26 December 2026 — Sections 123–124 publication and custody

- Section 123 now models the transition from passed Bill to provincial Act on Premier assent/signature, prompt publication and the publication-day versus Act-specified commencement date.
- Added default and specified-date commencement witnesses.
- Retained section 124's conclusive-evidence and post-publication Constitutional Court custody obligations.
- Updated the section 123 audit/remediation row (audit c08f1f18c74306b5a9328e79e505be356f89aeb3; queue c0b3ab29c95e03fd8aadc87d000a6e4a7b0a4391).
- Code commit f901405c78569b308109ee87f72e814788f2ce2a. Exact-head CI remains pending.

## 26 December 2026 — Section 125 Schedule 4/5 exceptions and capacity support

- Formalised the two express exceptions to section 125(2)(b) (where the Constitution or an Act of Parliament provides otherwise) as exclusions from that specific route, not as a claim that all alternate authority is extinguished.
- Made effective provincial administrative capacity a condition of exercising section 125(2)(b), with positive, statutory-exception and no-capacity witnesses.
- Distinguished national-government legislative measures from other capacity-development measures and tied the duty to all subsection (2) powers and functions.
- Added the seven-function enumeration theorem and synchronised the affected audit/queue rows (audit 4b160c02ef845d24e30baedfbf224b13a35bae8d; queue 709fa392de133c8ae0d6cc94a1f4b3fe31ee1305).
- Code commit 21efd07388458c8d9627346cb344009d59079b1a; exact-head CI remains pending.

## 26 December 2026 — Section 125 executive authority and capacity

- Proved the closed seven-category Section 125(2)(a)–(g) executive-function catalogue.
- Made Schedule 4/5 implementation conditional on the functional area, absence of a constitutional/statutory exception and provincial administrative capacity.
- Added valid capacity-positive and invalid exception-present cases; retained no-capacity, day-30/day-31 and no-referral countermodels.
- Preserved the separate out-of-schedule national-legislation assignment route under an Act of Parliament.
- Updated all 15 Section 125 audit/remediation rows (audit 07afbc80b31273ac81a71400ab4ea65cf1a31ff6; queue 5cf0b80505b138e1b5dc30c198126c81873fb1d6).
- Code commits 7c72793f8a9b6929f7340ad03839693e08fc0893 and 91f048691bfce970e696b525de1d68ab83bcaac2. Exact-head CI remains pending.

## 26 December 2026 — Section 126 assignment safeguards

- Completed the negative-case matrix for the statutory Municipal Council assignment: invalid where the enabling Act is absent or the assignment conflicts with it, in addition to the existing actor, recipient, agreement and proclamation cases.
- Updated all four Section 126 audit/remediation rows (audit 27c4d215a80d4624df890220048ff654266bbd73; queue bf949d9c69f4ec4aed76a8b84385dfee465f817f).
- Code commit 67e8d2aa53decf58c3667097cd12d533086f76b0. Exact-head CI remains pending.

## 26 December 2026 — Section 131 ordered Acting Premier succession

- Enforced the eligibility and availability conditions for each succession tier: Premier-designated available Executive Council member; Council-designated available Executive Council member only after first-tier unavailability; Speaker only after both earlier tiers are unavailable.
- Added positive and negative witnesses, including invalid bypass of an available earlier designee.
- Corrected the 131(1)(b) audit theorem link and synchronised all six audit/remediation rows (audit 080882464a3cdc5ffd448f4ff7c7c5924054cf00; queue 2e7186686f476b7886a6a3951614b0b935df31d0).
- Code commits 99c4e17d705d2d68624b32d7ddf69bb93ffb3929 and b42d05b5d1dc07d1b56047e61184a0e4aabdc0c3. Exact-head CI remains pending.

## 26 December 2026 — Sections 127–128 Premier powers and election

- Proved the six Section 127(2) Premier function classes form a closed, distinct catalogue, without treating that list as exhaustive of all constitutional/statutory powers.
- Added Section 128 vacancy-election boundary cases: day 30 valid, day 31 invalid, and no Chief Justice date invalid; retained full Schedule 3 Part A forum and process checks.
- Updated all 11 audit and remediation rows (audit 51377d5d8f4893a73c4fcd5e86d0ee2769ff8d39; queue 1bd605f4e465eab7ea38cfda966227424c8074a8).
- Code commit e13eaf9332261921eb0d17e1885db75f3e1b62ef. Exact-head CI remains pending.

## 26 December 2026 — Section 135 Schedule 2 oath-event binding

- Replaced reliance on an unverified Boolean oath assertion with an actual Schedule 2 event record for each commenced MEC.
- Bound the event to the provincial Executive Council member office, executive-office commitments, valid oath/affirmation invocation and Chief Justice/designated-judge administration.
- Added an invalid administering-authority countermodel and synchronised the Section 135 audit/remediation row (audit 97279d390b505fd0ba815e0f6ef3172348d81d0a; queue d8f26115fe25efcb9cb91a6d6962593a4d6f7704).
- Code commits 8b4b0d9079305f5c09055822a27052bccba8e9e5 and ab943f3b71ad8f581adc0285e97a9bca865efee7. Exact-head CI remains pending.

## 26 December 2026 — Section 127/128 theorem-reference repair

- Workflow 51956939583 found an unsimplified Schedule 3 equality in the day-30 witness and a Premier catalogue namespace reference.
- Corrected both in commit edcc1c1a5158cbd59fa14ac90ef3ba0e9c2a9568. Exact-head CI remains pending.

## 26 December 2026 — Sections 132–136 individual MEC duties

- Bound Premier portfolio assignment and Section 136 ethics restrictions to each MEC, not merely aggregate council-level status.
- Added theorem anchors and negative witnesses for an unassigned MEC and a MEC undertaking other paid work.
- Section 135 also now binds each commenced MEC to a valid Schedule 2 oath event with the correct office and administering authority.
- Updated affected audit/queue rows (audit 90f2445b9b04979b6f238533b223d8b361f4870d; queue fb82dbce510d797ea143392c9a4157e533cdfad0). Code commits 8b4b0d9079305f5c09055822a27052bccba8e9e5, ab943f3b71ad8f581adc0285e97a9bca865efee7, 6d3c781d0bd2fe7f7bf235488d8025ec0d079de0 and 5d3e8d5789ead562d1b9151c09b048af105d53f7. Exact-head CI remains pending.

## 26 December 2026 — Provincial executive transfers, intervention safeguards and provincial constitution lifecycle

- Sections 137–138 now require both actors to be members of the Executive Council, with distinct proclamation-transfer and temporary-absence/inability routes and negative membership/identity witnesses.
- Section 139 now separates five assumption purposes, enforces the extent-necessary limit, distinguishes all three notice recipients and their deadlines, represents dissolution set-aside correctly, permits budget intervention without automatic dissolution, and models national substitution and permissive regulation.
- Sections 140–145 were reconciled against the source, including Premier decisions, no-confidence thresholds/consequences, provincial constitution adoption/content/competence, dual certification, assent, publication, commencement and custody.
- The complete Chapter 6 audit now has 288/288 declaration references resolving to Lean source and 288/288 matching remediation declarations.
- Latest exact-head Lean workflow for 425630333655b1ee7c006f6209bd2457bd0eff8c remains pending; formal verification is not yet claimed.

## 26 December 2026 — Section 146 national/provincial precedence correction

- Removed the erroneous application of subsection (6)'s NCOP approval gate to provincial legislation prevailing under subsection (5).
- Subsection (5) now depends only on the absence of subsection (2) and (3) substantive grounds. Subsection (6) conditions national delegated legislation on NCOP approval; primary Acts are not gated merely because they are Acts.
- Added an explicit no-precedence state where a substantive national ground applies but the delegated national instrument lacks approval/deemed approval.
- Updated Section 146(5)–(6) audit and remediation entries (audit 2b9a30f8c42a456a97073760ece9ebc40e59b64b; queue 2cd7457c96106853a62f56bbd983214b47dfaf8a). Exact-head Lean CI for d30937058fc5b16a459414d925eb7916472659c3 remains in progress.

## 26 December 2026 — Section 139 amendment-baseline compatibility

- The Lean build succeeded across 37 targets; the workflow then failed only because the amendment-baseline validator expected the historic Section 139 dissolution theorem name.
- Restored that stable theorem name as an alias to the corrected conditional 14-day/set-aside result, preserving the legal correction.
- Commit edf4aae8a0ea141b232b3bb5ac23f243fe52d0cd; exact-head CI pending.


## 26 December 2026 — Chapter 7 local-government model and proof repair

- Section 155's national and provincial establishment duties and service-equity consideration remain separately represented.
- Section 156's conditional assignment rule now requires the agreement of both national and provincial government, the agreement's conditions, and assignment by both spheres when all three constitutional predicates are satisfied. The no-capacity countermodel does not manufacture an assignment duty.
- Section 160's vote model separates majority quorum, ordinary majority-of-votes-cast, alternative constitutional/national thresholds, and the special majority-of-all-members by-law rule. Non-delegability is not conflated with the by-law threshold; the six-present/four-to-two budget-vote witness demonstrates the boundary.
- Section 161's unnumbered operative span U062 now traces both the constitutional national-framework limit and the bounded statutory minimum/interim-default model under Municipal Structures Act 117 of 1998 s 28. The province-by-province enactment/current-validity register remains open.
- Corrected Section 155 proof projections, Section 156 structure-field drift and malformed record syntax, and Section 160 concrete-witness proof reduction. Code commit 28f55e1291b2bf1a8cbd02c28220d5fd26efc8bb passed exact-head Lean workflow 51971957684. U062 register update 37d7e17ffdb04310ea14187d82b65a0b93546106 and subsequent documentation synchronisation require exact-head CI.


## 26 December 2026 — Section 165 judicial safeguards

- Decomposed the non-interference prohibition by actor; the State assistance/protection duty by legislative and other means and five distinct ends; the binding effect of orders by recipient class; and the Chief Justice's headship, establishment/monitoring responsibilities and all-courts scope.
- Added an omission countermodel for accessibility under section 165(4).
- Updated all six Section 165 audit and remediation rows (audit cb82ae034c808265f1670ede3a5c8c9701932b7a; queue 03b0fde9f1bfcbd96c382845bbc5d7333fc12530).
- Code commit 32d03530963b6b6bfd0177b81eb1965a9c231d5a. Exact-head Lean verification is pending.


## 26 December 2026 — Section 166 court catalogue

- Preserved the five source-enumerated categories while separately modelling the high-court-of-appeal subtype in paragraph (c), with its Act-of-Parliament and qualifying appellate-jurisdiction requirements.
- Modelled paragraph (e)'s residual Act-established/recognised court route and preserved similar-status courts as included examples rather than a condition applying to every residual court.
- Added positive and negative boundary witnesses and synchronised all six audit/queue rows (audit 256a1db25ea55eb03d50fdae3a3544a533b37849; queue 71534f49325c1394a9e46473f77526b05274a85e).
- Code commit c7d18242fca93c778aec68713ecdd2a97c75ff3e; exact-head CI pending.


## 26 December 2026 — Chapter 8 Sections 167–172

- Section 167 now separates composition from the four-prior-judges appointment rule in s 174(5), proves the eight-judge boundary, and distinguishes constitutional/non-constitutional jurisdiction, exclusive powers, finality, invalidity confirmation, direct access/appeal and the inclusive constitutional-matter definition.
- Section 168 now separates appeal/connected-issue jurisdiction from statutory referrals and models labour/competition exclusions only to the extent determined by Act.
- Section 169 follows the enacted Seventeenth Amendment wording for Division seats and jurisdictional allocation while preserving the pinned consolidated source transcription. The wording discrepancy is recorded in SOURCE_BASELINE.md and SEVENTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md. The Deputy Judges President rule is modelled as permissive, not mandatory.
- Section 170 covers all courts outside sections 167–169 and separately prohibits lower-status courts from enquiring into legislation constitutionality or ruling on presidential conduct constitutionality. U074 now maps the expanded model. Section 171 retains separate national-law rules for court operation and procedure.
- Section 172 separates the invalidity duty, just-and-equitable discretion, superior-court order permission, mandatory referral legislation, actual referral, optional interim relief/adjournment and direct appeal/application routes. Removed the arbitrary days-based suspension period.
- Exact-head workflow 51974983801 passed all 37 Lean targets and repository integrity checks on commit 7c349f89e95696cbe112be0ea0eafbf47bb604ca. The progress, milestone, status and handoff documentation changes require their own exact-head verification.

## 26 December 2026 — Section 174 appointment-route refinements

- Added exact natural-number semantics for the Constitutional Court nominee list: precisely three more names than appointments, arbitrary-count witness, and under/over-list counterexamples.
- Added explicit presidential capacity and distinct consultation routes for Chief Justice/Deputy Chief Justice versus SCA President/Deputy President appointments.
- Preserved the conditional supplementary-list process and existing requirements for qualification, citizenship, representivity consideration, JSC advice, fair treatment of other judicial officers and the pre-function constitutional oath.
- Updated the Section 174(3) and 174(4)(a) audit and remediation rows. All Section 174 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Code `edd3ca016a38ef2dd3b129df7fe110f241b94382`; audit `516007959842a5978c2ac8db6cfbf36befc00a37`; queue `d7ce81db2fbb05413a003d80597dbd3c0eaa4323`. Exact-head verification is pending.

## 26 December 2026 — Section 175 permissive appointment power

- Corrected the model to represent the President's permissive authority to appoint acting senior-court judges, rather than treating the power as a mandatory appointment.
- Added witnesses for non-exercise of the discretion and an appointment attempted without a vacancy/absence. Preserved the section 174(4) eligibility condition only for an acting Deputy Chief Justice and the separate other-court ministerial consultation route.
- Updated Section 175(1) audit and remediation records. Rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- Repaired two Section 177 arithmetic witness proofs after CI identified unavailable tactic use. Current exact-head verification is pending.

## 26 December 2026 — Sections 176 and 178

- Section 176(3) now has independent positive and negative witnesses for the prohibition on reducing judicial salaries, allowances and benefits; the audit/queue row is synchronised.
- Section 178(1)(d) now has an explicit ministerial alternate model and a counterexample against simultaneous principal/alternate membership.
- Section 178(1)(k) now conditions alternate designation on an alternate actually participating in a Division-specific matter, rather than requiring both alternates unconditionally. Proof projections and the two relevant audit/queue rows were synchronised.
- All Section 176 and 178 records remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact-head CI is pending.

## 26 December 2026 — Section 178 alternate precision and Section 176 remuneration

- Refined Section 178(1)(d) to require the justice Cabinet member to designate any alternate and to distinguish alternate from principal participation.
- Refined Section 178(1)(k) so Judge President/Premier alternates are required only when used for a Division-specific matter, and each alternate must be designated by the relevant officeholder.
- Updated the two affected Section 178 audit/queue rows. Corrected the membership proof projection exposed by CI; exact-head verification pending.
- Section 176(3) now has positive and negative remuneration-protection witnesses and synchronised audit/queue mapping.

## 26 December 2026 — Section 179 NDPP appointment and review

- Added a dedicated NDPP appointment model requiring appointment by the President acting as head of the national executive, with positive and negative witnesses.
- Added a discretionary no-review witness and a countermodel for omitting representations from a party the NDPP considers relevant under subsection (5)(d).
- Updated Section 179(1.1) and (5.4) audit/queue rows. All remain PARTIAL / HISTORICAL_SOURCE_ONLY; exact-head CI pending.

## 26 December 2026 — Section 180 and Chapter 8 review frontier

- Section 180 now models residual national legislative competence as conditional on a matter concerning administration of justice and not dealt with in the Constitution. Added a countermodel for a matter already dealt with, while preserving the distinction between competence and actual enactment.
- The three listed examples remain permissive and non-exhaustive. Updated Section 180(1) audit/queue rows.
- The Section 165–180 Chapter 8 sequence has been reviewed in canonical order. Records remain PARTIAL / HISTORICAL_SOURCE_ONLY; this is not a claim of current-law reconciliation or legal completion.
- Exact-head CI pending. Next sequential target: Chapter 9, Section 181.

## 26 December 2026 — Section 181 universal guarantees and Section 184 verification

- Added a universal Section 181 model applying independence, impartiality, protective measures, non-interference and annual accountability to each of the six institution types.
- Preserved countermodels for missing effectiveness protection and the two separate interference prohibitions. Updated Section 181(2)–(5) audit/queue rows.
- Corrected Section 184's annual-information proof projection and nested request simplification after CI exposed those failures.
- Exact-head CI pending.

## 26 December 2026 — Section 182 statutory regulation

- Added the missing Section 182(1) requirement that the Public Protector's three primary powers be regulated by national legislation.
- Added a countermodel rejecting the primary powers without that statutory regulation; preserved the distinction between powers and actual exercise.
- Updated Section 182(1), (1.1)–(1.3) audit and remediation rows. Exact-head CI pending.

## 26 December 2026 — Section 184 power qualifications

- Added the express requirements that the Human Rights Commission's subsection (2) powers be regulated by national legislation and necessary to perform its functions.
- Added separate negative witnesses for missing statutory regulation and missing functional necessity; preserved the distinction between powers and their actual exercise.
- Updated Section 184(2), (2.1)–(2.4) audit/queue rows. Exact-head CI pending.

## 26 December 2026 — Sections 185–187

- Section 185 now has countermodels for missing statutory regulation and functional necessity of the CRL Commission's powers.
- Section 186 now has positive and negative witnesses for both broad community representation and broad reflection of national gender composition; no numerical quota was invented.
- Section 187 now has countermodels for missing statutory regulation and functional necessity of the Gender Equality Commission's powers; existing no-exercise and missing-monitoring witnesses remain.
- Updated Section 185(2), Section 186(1)–(2.2), and Section 187(2) audit/queue records. Repaired Section 182 proof projections after the statutory-regulation field addition. Exact-head CI pending.

## 26 December 2026 — Chapter 9 formalisation continuation

- Section 184(3): formalised the annual request's seven required subject areas, with a negative witness for omission of the environment category.
- Section 185: separated the CRL Commission's primary objects, constitutional value bases and seven statutory powers; preserved the distinction between possessing powers and exercising them.
- Section 187: separated the Gender Equality Commission's seven powers and made statutory regulation and functional necessity explicit.
- Section 188(2): made discretionary Auditor-General audits subject to legislation and the constitutional funding/public-purpose gateways.
- Repaired the Section 178 amendment-baseline trace theorem and reconciled remediation gap drift in Sections 174(3) and 186(1)–(2.2).
- Updated `lean/PROGRESS.md`, `lean/WORKSTREAM_HANDOFF.md` and `lean/FORMALIZATION_STATUS.md`.
- Exact-head workflow is still the verification gate; deployment success and successful Lean compilation do not establish full CI success or legal completeness.
- The latest inventory remains 623 MODELLED, 997 PARTIAL and 80 UNASSESSED across 1,700 clause/text records. Chapter 9 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Next canonical target: Section 189.

## 26 December 2026 — Section 190 election-result deadline integration

- Integrated the Electoral Commission's obligation to declare results within the statutory period with the separate requirement that the period be as short as reasonably possible.
- Added positive and negative Lean witnesses: a complete compliant election deadline, and a counterexample in which election duties are otherwise satisfied but the prescribed period is not reasonably short.
- Synchronized Section 190(1) and 190(1.3) clause-audit and remediation entries.
- Documentation CI had passed before this code change; exact-head CI for the Section 190 changes remained in progress.

## 26 December 2026 — Section 196 appointment and removal vote integrity

- Actual national and provincial Public Service Commission appointments now require their respective proportional committee recommendation, a positive membership denominator, votes not exceeding membership and a strict majority.
- Added a positive witness for both appointment routes (201/400 and 41/80), plus counterexamples for an overcounted vote and an appointment without the required national committee recommendation.
- Commissioner removal now also rejects zero denominators and vote overcounts; the staged committee, legislature and presidential roles remain distinct.
- Updated the corresponding Section 196 audit and remediation rows. Exact-head CI was retried after a transient HTTP 503 prevented Lean toolchain installation; verify the rerun before declaring this milestone CI-verified.

## 26 December 2026 — Section 196 Lean proof portability correction

- The CI rerun showed that four new concrete witness proofs used `norm_num`, which is not imported by this core-Lean module.
- Replaced the four calls with `decide`, retaining the same arithmetic and proposition checks without introducing a Mathlib dependency.
- Exact-head CI pending on the corrected source and documentation.

- Follow-up: CI caught a malformed tactic token in the first portability replacement. Replaced all four calls with explicit core `simp` proof blocks. Corrected source commit `fb42be71427bc01994472592884cdff018c4fdbc`; exact-head CI pending.

## 26 December 2026 — Section 206 alternative provincial police oversight routes

- Corrected Section 206(5)(a) to represent direct investigation and appointment of a commission of inquiry as alternatives, not cumulative requirements.
- Linked actual exercise of each route to its own permission; retained the mandatory recommendation duty under subsection (5)(b).
- Added a witness in which the investigation route is available without the commission route; updated Section 206(5)/(5.1) audit and remediation rows and repaired the Section 206(6) proof projection.
- Lean build passed on code commit `867f12fdcf70b470941419ad928cf1cbe4a97009`; exact audit/queue documentation CI pending.

## 26 December 2026 — Chapter 11 Sections 207–210

- Section 207: clarified the initial-disagreement trigger for mandatory ministerial mediation in provincial commissioner appointments; eventual concurrence remains required. Added a valid mediated-appointment witness.
- Section 209: made the President-retains-responsibility and Cabinet-designation routes explicit and exclusive for standalone intelligence services; added witnesses and invalid both/neither cases.
- Section 210: made the national-legislation scope and its coordination/civilian-monitoring requirements explicit; retained the inspector's presidential appointment and two-thirds National Assembly approval, and added an overcount counterexample.
- Updated 14 Chapter 11 clause-audit/remediation rows. Exact-head CI for the latest source and documentation head pending; historical-source and legal-review gates remain open.

## 26 December 2026 — Chapter 12 Sections 211–212

- Section 211(2): separated conditional permission to function from actual operation; retained the qualification concerning authorities observing a system of customary law, applicable legislation/customs and amendments/repeal. Proved permission does not compel operation.
- Section 212(2): enumerated all four specified subject-matter categories and added valid house/council witnesses plus invalid provincial-only council and out-of-scope subject-matter counterexamples.
- Updated four Chapter 12 audit and remediation records. Exact-head Lean verification pending after correction of a conjunction-premise projection in the Section 211 temporal-scope theorem.

- Section 212(1) refined to model a permissive local-role power: no role is mandatory, while any role provided by national legislation must concern matters affecting local communities. Added positive and no-role witnesses; audit and remediation row synchronised. Exact-head CI pending.

## 26 December 2026 — Chapter 13 Finance refinement

- Section 215: explicit revenue/expenditure estimates and clause-level budget-content proof.
- Section 216: explicit Treasury discretion to stop transfers for serious/persistent material breach.
- Section 218: annual government guarantee reporting required irrespective of whether guarantees were granted.
- Section 219: recommendation consideration is a precondition to actual legislation/implementation, not an untriggered duty; remuneration scope explicitly includes traditional leadership council and constitutional commission members; FFC member removal limited to specified grounds.
- Section 226(4): optional national framework no longer modelled as mandatory; enacted-framework mechanisms remain separately constrained.
- Updated the relevant Chapter 13 clause audit and remediation records. Code through Section 226 passed CI; subsequent Section 219 refinements require exact-head verification.

- Section 219 follow-up: moved the expanded framework-scope theorem after its type declaration after CI caught the forward-reference ordering error. Corrected code commit `cfd25769e337cdd79b5bac6bf4310be861a22cab`; exact-head verification pending.

## 26 December 2026 — Chapter 11 Section 198 completeness correction

- Added the explicit collective-and-individual character of the South African people's resolve and the constitutional aspiration to seek a better life to the Section 198 national-security principles model.
- Updated the compliance predicate, projection theorem and four substantive Section 198 subclause audit/remediation records.
- Section 198 code: `467a9719e37205a25ac77724d368842183848da8`; audit/queue and handoff documentation synchronised. Exact-head CI pending.

## 26 December 2026 — Chapter 11 Section 199(1) institutional cardinality

- Added explicit model conditions for a single police service and intelligence services established in terms of the Constitution, complementing the existing single lawful defence-force condition.
- Updated the Section 199(1) projection theorem and audit/remediation records. Exact-head CI pending.

- Section 199 follow-up: replaced the single-service booleans with explicit cardinality invariants `defenceForceCount = 1` and `policeServiceCount = 1`; retained the distinct lawful-military-force and constitutional intelligence-service conditions. Updated Section 199(1) audit/remediation trace. Exact-head CI pending.

## 26 December 2026 — Chapter 9 Sections 189, 191 and 192

- Section 189: proved five- and ten-year inclusive Auditor-General tenure boundaries; rejected four-year, eleven-year and renewable terms; added the previously missing audit/remediation trace.
- Section 191: formalised the minimum three-member Electoral Commission and the separate statutory prescriptions for membership number and terms; added positive and negative witnesses.
- Section 192: formalised statutory establishment, independence, public-interest regulation, fairness and broad viewpoint diversity for the broadcasting authority; added one positive and five negative witnesses. Preserved the pinned-source heading defect (misnumbered "193") while retaining canonical Section 192 trace.
- Updated the existing unnumbered source records U087–U089 with the completed proof references; the numbered Chapter 9 audit remains at its expected 84 clauses. Exact-head CI pending.

## 26 December 2026 — Section 193 conditionality refinement

- Additional qualifications under section 193(1) now apply only when prescribed by national legislation; citizenship and fitness remain unconditional. Added positive and negative witnesses.
- Civil-society involvement under section 193(6) is proved permissive, not compulsory, with valid examples both with and without participation.
- Updated the affected Chapter 9 clause-audit and remediation records. Exact-head CI pending.

- Section 194: added positive and negative boundary witnesses for the office-specific National Assembly removal thresholds (267/400 versus 266/400 for the Public Protector/Auditor-General; 201/400 versus 200/400 for a Commission member). Updated the corresponding audit and remediation rows. Exact-head CI pending.

## 26 December 2026 — Chapter 10 conditionality corrections

- Section 195(4): policy appointments remain constitutionally not precluded; actual appointments in the public service trigger the duty of national-law regulation. Added witnesses and a negative countermodel.
- Section 196(6): annual National Assembly reporting remains unconditional; provincial-legislature reporting is conditional on activities in that province. Added positive and negative witnesses.
- Updated corresponding clause audit and remediation records. Exact-head CI pending.

## 26 December 2026 — Section 210 intelligence oversight approval

- Section 210's civilian inspector model now expressly distinguishes presidential appointment from National Assembly approval by resolution.
- The approval threshold is at least two-thirds of actual Assembly membership; the model prevents zero denominators and overcounted affirmative votes.
- Added positive and negative boundary cases (267/400 and 266/400) and a counterexample for appointment without Assembly approval.
- Synchronised the Section 210 audit and remediation records. They remain PARTIAL pending detailed statutory and current-law reconciliation.
- Integrated CI found unrelated Section 195 and Section 196 defects in PublicAdministration.lean; corrected in commit `f97a4aecb6405ac4c2f0157b4f31de3cd940f2df`. Exact-head verification for the subsequent audit/queue head is pending.

## 26 December 2026 — Chapter 11 oversight safeguards

- Section 199(8): formalised the multi-party parliamentary committee form of security-service oversight and its regulation by national legislation or parliamentary rules/orders.
- Section 206(6): formalised the constitutional complaint subject matter and added an out-of-scope complaint countermodel.
- Section 206(9): linked an actual appearance requirement to the legislature's constitutional power and added an unauthorised-demand countermodel.
- Corrected CI-detected theorem projections; integrated Lean workflow passed at `eaea8135de8a7eecdf8865c5accbe1ea138f5a0c`. Exact-head verification of subsequent Section 199/206 updates remains pending.

## 26 December 2026 — Chapter 12 source-bounded formalisation complete

- Added Section 211(3) positive and negative witnesses for applicability, mandatory application and constitutional limits.
- Added a Section 212(1) negative witness for a local institutional role outside matters affecting local communities.
- Reviewed and retained the Section 211 recognition/conditional-functioning model and Section 212 house/council establishment routes.
- Reclassified all seven Chapter 12 clause records as MODELLED at source-bounded textual scope. Their legal-currency status remains HISTORICAL_SOURCE_ONLY; statutory/current-law and factual review remain open.
- Updated the audit, remediation queue, canonical coverage register, generated report and the validator/generator guards to reflect the repository's actual MODELLED semantics.
- Aggregate: 630 MODELLED, 990 PARTIAL and 80 UNASSESSED. Code-only Lean build passed; exact-head integrated CI pending. Next target: Chapter 13, Section 213.

## 26 December 2026 — Finance model refinements

Sections 213 and 226 now condition withdrawal-route requirements on an actual withdrawal. Section 214 separates the Act's required allocation content from consultation and factor preconditions triggered by enactment. Section 217 requires the national procurement-policy framework but does not compel adoption of a preference policy. Positive and negative boundary witnesses were added. Chapter 12's coverage baseline and generated report validator were synchronised to 630 MODELLED, 990 PARTIAL and 80 UNASSESSED. Exact-head integrated verification is pending; Chapter 13 and the wider Constitution remain unfinished.

## 26 December 2026 — Chapter 13 targeted formalisation

Sections 213, 214 and 217 were advanced to MODELLED across 25 numbered clause records. Added conditional withdrawal semantics, Section 214 enactment-triggered consultation/factor preconditions and Section 217's mandatory national framework with optional preference-policy adoption, including boundary witnesses. Audit, canonical coverage register, validator and coverage report are synchronised. Aggregate coverage is 655 MODELLED, 965 PARTIAL and 80 UNASSESSED. Exact-head integrated CI pending; Chapter 13 and Constitution-wide formalisation remain in progress.

## 26 December 2026 — Section 218 source-bounded formalisation

- Modelled national, provincial and municipal government guarantees separately, with per-level statutory-compliance and annual-report duties.
- Added positive/negative witnesses for all three guarantee categories, annual reporting when no guarantees are granted, missing annual report, and the Financial and Fiscal Commission's prior-recommendation condition on national legislation.
- Promoted all three numbered Section 218 records to MODELLED; synchronised the audit and canonical register and removed the completed rows from the PARTIAL remediation queue.
- Refreshed coverage validators and generated-report logic to derive current counts: 680 MODELLED / 940 PARTIAL / 80 UNASSESSED overall; Chapter 13 50 MODELLED / 62 PARTIAL. Legal currency remains HISTORICAL_SOURCE_ONLY.
- Exact-head CI pending. Next target: Section 219.

## 27 December 2026 — Chapter 13 Revenue Fund and municipal borrowing refinement

- Corrected Section 213 and 226 withdrawal rules to be conditional on actual withdrawal.
- Added Section 213 positive and negative witnesses for appropriation/direct-charge routes, no withdrawal and unreasonable exclusion; added a Section 226 unauthorised-withdrawal counterexample.
- Refined the existing distinct Section 230A MunicipalLoan model, including the current-expenditure bridging limit, future-Council purpose limit and prior FFC consideration for enabling national legislation.
- Added one valid Section 230A witness and three counterexamples.
- Updated four Section 230A audit/remediation records, canonical coverage, Chapter 13 generator and coverage report.
- Chapter 13: 61 MODELLED / 51 PARTIAL. Aggregate: 691 MODELLED / 929 PARTIAL / 80 UNASSESSED. All legal-currency classifications remain HISTORICAL_SOURCE_ONLY.
- Integrated exact-head CI pending. Next target: Chapter 13, Section 220.


## 27 December 2026 — Section 219 source-bounded formalisation

- Reviewed all five subsections against the pinned source and confirmed all office-holder categories, upper-limit groups, commission requirements and actor-specific recommendation-consideration conditions.
- Added a counterexample for omission of the broadcasting authority from the subsection (5) framework.
- Repaired brittle actor-specific theorem projections; updated all seven audit and remediation records and the canonical coverage register.
- Updated the Chapter 13 coverage generator and report. Chapter 13 is 61 MODELLED / 51 PARTIAL; aggregate is 691 MODELLED / 929 PARTIAL / 80 UNASSESSED.
- Legal currency remains HISTORICAL_SOURCE_ONLY. Exact-head CI pending. Next target: Section 220.

## 27 December 2026 — Sections 220–221 source-bounded completion

- Section 220: formalised FFC remit and recipients, independence, impartiality, statutory operation and consideration of relevant factors, with three negative boundary cases.
- Section 221: formalised the nine-member composition, Presidential appointment, consultation and list-compilation participation, expertise, statutory tenure and limited removal grounds. Added a positive witness and negative overcount/removal witnesses.
- Updated three Section 220 and nine Section 221 audit/queue records, canonical coverage, Chapter 13 generator and report. The unnumbered Section 221(1A) lead-in remains separately modelled.
- Chapter 13: 73 MODELLED / 39 PARTIAL. Aggregate: 703 MODELLED / 917 PARTIAL / 80 UNASSESSED. Legal currency remains HISTORICAL_SOURCE_ONLY.
- Exact-head CI pending. Next target: Section 222.

## 27 December 2026 — Section 213 withdrawal-trigger refinement

- Section 213 now requires a constitutional withdrawal route only when an actual withdrawal occurs; no withdrawal is compelled.
- Added no-withdrawal, unauthorised-withdrawal, valid appropriation, valid direct-charge and unreasonable-exclusion witnesses.
- Applied the same conditional trigger to section 226(2) and added an unauthorised-withdrawal countermodel.
- Updated the five Section 213 audit records and repaired the stale aggregate guard in the coverage generator.
- Aggregate: 703 MODELLED / 917 PARTIAL / 80 UNASSESSED; numbered clauses: 662 MODELLED / 917 PARTIAL. Legal currency remains HISTORICAL_SOURCE_ONLY.
- Integrated exact-head verification is pending; the preceding build passed but its aggregate guard failed before repair. Next target: Section 222.

## 27 December 2026 — Section 222 source-bounded completion

- Strengthened the Financial and Fiscal Commission reporting model with separate parliamentary and provincial-legislature obligations.
- Added a compliant witness, a joint projection theorem and independent omission countermodels for each required recipient.
- Updated unnumbered-source reconciliation U102; it remains HISTORICAL_SOURCE_ONLY.
- Next target: Section 223. Exact-head integrated CI pending.

## 27 December 2026 — Section 223 source-bounded completion

- Formalised the South African Reserve Bank's identity, status as the Republic's central bank and regulation by Act of Parliament.
- Added a positive witness and three independent negative boundary cases.
- Updated Chapter 13 audit, remediation, canonical coverage, generator and report. Legal currency remains HISTORICAL_SOURCE_ONLY.
- Chapter 13: 74 MODELLED / 38 PARTIAL. Aggregate: 704 MODELLED / 916 PARTIAL / 80 UNASSESSED. Next target: Section 224; exact-head CI pending.

## 27 December 2026 — Section 224 source-bounded completion

- Formalised the Reserve Bank's primary object as currency-value protection in the interest of balanced and sustainable growth.
- Bound independent performance of functions to pursuit of the primary object and separately required regular consultation with the responsible Cabinet member.
- Added a compliant witness and five independent omission/scope countermodels. Updated audit, queue, canonical coverage, generator and report.
- Chapter 13: 76 MODELLED / 36 PARTIAL. Aggregate: 706 MODELLED / 914 PARTIAL / 80 UNASSESSED. Legal currency remains HISTORICAL_SOURCE_ONLY. Next target: Section 225.

## 27 December 2026 — Section 225 source-bounded completion

- Formalised the Bank's powers and functions as those customarily exercised/performed by central banks, determined by Act of Parliament and subject to statutory conditions.
- Added a compliant witness and independent countermodels for each of the three cumulative requirements.
- Updated unnumbered-source reconciliation U103. Current statutory content and actual practice remain external.
- Next target: Section 226 (Provincial Revenue Funds); exact-head CI pending.

## 27 December 2026 — Section 226 source-bounded completion

- Formalised all eight numbered clauses covering Provincial Revenue Funds, receipts, withdrawals, local-government direct charges and the optional national framework.
- Added positive witnesses for no withdrawal, appropriation, direct charge and both framework states; added negative witnesses for omitted receipts, unreasonable exclusion, unauthorised withdrawal, missing direct charge and each omitted framework component.
- Updated audit, remediation, canonical coverage, generator and report. The source heading defect remains explicitly tracked; legal currency remains HISTORICAL_SOURCE_ONLY.
- Chapter 13: 84 MODELLED / 28 PARTIAL. Aggregate: 714 MODELLED / 906 PARTIAL / 80 UNASSESSED. Next target: Section 227; exact-head CI pending.

## 27 December 2026 — Revenue Fund model correction

The National and Provincial Revenue Fund models now make withdrawal-route compliance conditional on an actual withdrawal. This prevents the model from imposing a mandatory spending event while preserving the constitutional requirement that any actual withdrawal be authorised. Added boundary witnesses for s 213 and s 226 and corrected an orphaned Section 228 doc-comment delimiter found by CI. Exact-head Lean verification at `72dce51e1a2684d42c941cbed27a310e8005cf1a` is pending; no green status is claimed.

## 27 December 2026 — Section 227 formalisation milestone

Completed the source-bounded model/audit close-out for all six numbered Section 227 clauses. The audit now links the equitable-share entitlements, purpose, conditional/unconditional allocation permissions, own-revenue non-deduction, no-compensation rules, Section 216 transfer exception and conditional provincial self-funding rule to explicit Finance declarations and witnesses. The six audit and canonical coverage rows are MODELLED; all remain HISTORICAL_SOURCE_ONLY and their remediation entries remain OPEN for current-law, fiscal, statutory and independent review.

Coverage now stands at 720 MODELLED, 900 PARTIAL and 80 UNASSESSED. Chapter 13 stands at 90 MODELLED and 22 PARTIAL. Next sequential target: Section 228. Exact-head integrated verification of the updated coverage generator and documentation is pending.

## 27 December 2026 — Section 228 formalisation milestone

Completed a source-bounded model and clause-audit close-out for all six numbered Section 228 clauses. Provincial own-tax and flat-rate surcharge exclusions are modelled as separate category domains. The surcharge base must be nationally imposed; actual exercise remains optional; all three non-prejudice restrictions are independently represented; the mandatory national Act framework and conditional FFC recommendation consideration are proved with positive and negative witnesses.

All six audit and canonical coverage rows are MODELLED, while remaining HISTORICAL_SOURCE_ONLY. Remediation stays OPEN for operative statutory, FFC, economic-evidence, current-law and independent-review work. Chapter 13 now stands at 96 MODELLED / 16 PARTIAL. Aggregate coverage is 726 MODELLED, 894 PARTIAL and 80 UNASSESSED. Next sequential target: Section 229. Integrated exact-head verification of the updated coverage generator and documentation remains pending.

## 27 December 2026 — Section 229 municipal fiscal power formalisation

Section 229(1)–(5) is now MODELLED at source-bounded textual scope across all fourteen numbered audit records. The model separates the permitted municipal charge categories and their conditions; prohibits all four enumerated tax categories; conditions the material-and-unreasonable-prejudice rule on actual exercise; preserves the permissive national regulation power; formalises the overlap-triggered division and all five criteria; conditions consultation and FFC recommendation consideration on enactment/recommendations; and distinguishes revenue-sharing permission from an obligation to share.

Chapter 13 now stands at 110 MODELLED and two PARTIAL numbered clauses (Section 230). Aggregate canonical coverage is 740 MODELLED, 880 PARTIAL and 80 UNASSESSED. The Chapter 13 audit, canonical register, remediation queue, coverage generator, generated report, formalisation status and Golden Path have been updated. All legal-currency labels remain HISTORICAL_SOURCE_ONLY. Integrated exact-head CI is pending; next target Section 230.


## 27 December 2026 — Section 230 provincial loans formalised

- Formalised both numbered clauses of Section 230 against the pinned English source (`en/13.md:236–237`). The provincial loan model makes borrowing optional; an actual loan must be for capital or current expenditure and comply with national legislation.
- Current-expenditure borrowing has two separate cumulative conditions: it must be necessary for bridging purposes, and the bridging purpose must occur during a fiscal year. Capital borrowing is not subject to the current-expenditure bridging restriction.
- Enactment of the enabling national legislation triggers FFC recommendation consideration only where recommendations have actually been made. Positive witnesses cover no borrowing, capital borrowing and enactment without recommendations; countermodels reject non-bridging current borrowing, an out-of-year bridging purpose and unconsidered recommendations.
- Both Section 230 audit rows are MODELLED. Section 230A remains separately indexed and modelled; the two provisions are not conflated. The Section 230A audit was also aligned with the conditional FFC recommendation model.
- Chapter 13 is now 112 MODELLED / 0 PARTIAL. Aggregate canonical coverage is 742 MODELLED / 878 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; numbered clauses are 701 MODELLED / 878 PARTIAL.
- All legal-currency classifications remain HISTORICAL_SOURCE_ONLY. Operative national legislation, particular borrowing facts, FFC recommendation records and independent legal review remain outside this source-bounded milestone.
- The exact-head workflow for the immediately preceding head compiled all 37 Lean targets and passed the source, ontology, chapter, amendment and schedule guards; its final failure was a stale Chapter 13/aggregate coverage-generator baseline. The generator has been synchronised. Exact-head CI for commit 874b2e9d39caa0418293ea316a5700fb58a1b9fe passed all 37 Lean targets and the source, ontology, chapter-audit, amendment, theorem-dependency, schedule, coverage and generated-report guards.

## 27 December 2026 — Chapter 13 borrowing provisions completed

Section 230 now formalises provincial borrowing permission, the capital/current distinction, both current-expenditure bridging conditions and the conditional FFC recommendation gate. Section 230A uses an explicit conditional FFC recommendation model and projection theorem. No borrowing or legislative-enactment duty is inferred. The Chapter 13 audit, canonical register, remediation queue, coverage generator/report and workstream records are aligned.

Chapter 13: 112 MODELLED / 0 PARTIAL. Aggregate: 742 MODELLED / 878 PARTIAL / 80 UNASSESSED. Next canonical target: Chapter 5, Section 84. All classifications remain HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Section 83 presidential role formalised

- Section 83(1)(a)–(c) is now MODELLED at source-bounded textual scope. Its two constitutional titles and five affirmative duties are separately represented, with a positive witness and independent omission countermodels. The detailed role is proved equivalent to the earlier PresidentialOffice abstraction, and the projection exposes all seven components.
- The targeted EFF v Speaker (2016) propositions are represented separately from constitutional text: the President must comply with binding Public Protector remedial action issued under section 182(1)(c), read with section 181(3); the section 83(c) guideposts are non-exhaustive, require case-specific trigger determination and do not constitute a general test.
- All four Section 83 audit and canonical coverage records are MODELLED / HISTORICAL_SOURCE_ONLY and have been removed from the PARTIAL remediation queue. The remaining 93 Chapter 5 records are PARTIAL.
- Chapter 5: 4 MODELLED / 93 PARTIAL. Aggregate: 746 MODELLED / 874 PARTIAL / 80 UNASSESSED across 1,700 records; numbered clauses: 705 MODELLED / 874 PARTIAL.
- The Chapter 5 audit and queue were advanced before the corresponding guard/report update. Exact-head CI for commit 874b2e9d39caa0418293ea316a5700fb58a1b9fe passed all 37 Lean targets and the source, ontology, chapter-audit, amendment, theorem-dependency, schedule, coverage and generated-report guards.
- Next target: Section 84. All classifications remain HISTORICAL_SOURCE_ONLY.


## 27 December 2026 — Section 84 general presidential power scope formalised

- Separated the broad Section 84(1) power universe from the eleven enumerated Section 84(2) responsibility classes. The general model requires constitutional or legislative entrustment and keeps necessity for Head-of-State and head-of-national-executive functions as distinct, optional assessments; an unassessed value is not treated as false.
- Proved that an enumerated subsection (2) responsibility projects into the broader subsection (1) model, while source-backed but unlisted powers remain valid. Separate witnesses demonstrate necessity in each presidential capacity; a countermodel proves necessity alone cannot create an unentrusted power.
- Preserved the Act-of-Parliament condition for national referenda and the exclusion of appointments made as head of the national executive. The eleven-function enumeration remains exhaustive for subsection (2), but is not misrepresented as exhaustive of subsection (1).
- Promoted all 13 Section 84 audit and canonical coverage records to MODELLED / HISTORICAL_SOURCE_ONLY and removed them from the PARTIAL remediation queue. Chapter 5 now has 17 MODELLED / 80 PARTIAL.
- Aggregate coverage: 759 MODELLED / 861 PARTIAL / 80 UNASSESSED across 1,700 records; numbered clauses: 718 MODELLED / 861 PARTIAL. Exact-head CI for the Section 84 commit is pending; no success is claimed before the workflow completes.
- Next target: Section 85.


## 27 December 2026 — Sections 125–126 and Section 127 scope refinement

- Section 125: all fifteen numbered audit records are closed at clause level. The seven subsection (2) function classes have constructor-level membership proofs and an exhaustive catalogue proof; the Schedule 4/5 capacity-qualified route remains distinct from the out-of-schedule Act-assignment route. Capacity-development measures, assignment, exceptions, NCOP referral and the 30-day dispute limit retain separate positive/negative witnesses. Section 125 remains HISTORICAL_SOURCE_ONLY.
- Section 126: all four numbered records are MODELLED. The model distinguishes the Executive Council member, Municipal Council recipient, enabling Act, agreement, consistency requirement and Premier's proclamation effectiveness trigger. Commits 81d4d0648dee3a5d47c175bd3d17845f449dd4f4 and 8a54d54fdf099a051a174cc22378d12913839ef9.
- Section 126 exact-head workflow 52130567956 built all 37 Lean targets but failed the generated coverage-report freshness check at line 116. This remains a blocking verification defect; no green-CI claim is made.
- Section 127 review identified that the preliminary exercise type improperly restricted subsection (1)'s broader constitutional/statutory authority universe to the six subsection (2) functions. Commit c7f9d41b64ff6ada79cf429650dcbb5fa9abd70c introduces a separate authority type, retains referendum-specific compliance, and adds an exhaustive proof for the six-item subsection (2) catalogue plus a positive witness for another source-backed function.
- Section 127 remains PARTIAL pending clause-level audit/queue/coverage reconciliation and exact-head CI. It is the next sequential source unit; Section 128 must not begin before its eight records are closed.


## 27 December 2026 — Section 127 clause-level model and audit candidate

- Corrected the model's authority boundary: subsection (1) permits all functions entrusted by the Constitution or legislation, while subsection (2) separately enumerates six responsibilities. The exercise model now admits other source-backed functions without adding them to the six-item list.
- The six enumerated function classes each have a membership theorem; the closed catalogue has a constructor-exhaustiveness theorem. The referendum-specific national-legislation condition remains isolated to subsection (2)(f).
- All eight Section 127 audit rows are now MODELLED with clause-specific proof requirements; the remediation queue and canonical coverage register are synchronised. Chapter 6: 161 MODELLED / 127 PARTIAL. Numbered corpus: 959 MODELLED / 620 PARTIAL. Semantic register: 1,000 MODELLED / 620 PARTIAL / 80 UNASSESSED.
- CI caught six omitted membership-theorem declarations in the first model-block replacement; they were restored. A fresh exact-head workflow is required after the subsequent audit and report updates. Section 127 is not considered verified until the complete gate passes.
- Next sequential source unit: Section 128. It is blocked until Section 127's current exact head passes CI.


## 27 December 2026 — Section 127 verified; Section 128 candidate-category refinement

- Section 127's exact-head workflow 52132037862 passed on `3ec28c6640ac76728fdc52d5cdf9f9d85ec533e5`: all 37 Lean targets and all source, audit, amendment, schedule, dependency, generated-report and remediation guards passed. Chapter 6 is 161 MODELLED / 127 PARTIAL; global semantic coverage is 1,000 MODELLED / 620 PARTIAL / 80 UNASSESSED.
- Section 128 reconnaissance found that the preliminary PremierElection structure did not preserve the source's express candidate category. Added the independent woman-or-man predicate, a validity projection and a countermodel demonstrating that membership in the provincial legislature alone is insufficient. Code commit `e0fcc8cbe8d2076eb0c6f0480e6f02eb001e3bc4`; audit update `2a0e3ba19debc19d5772cf82f1b8fcef69555f9e`.
- Section 128 remains PARTIAL. Complete all three clause records, strengthen the Chapter 6 proof-set guard, synchronise coverage and queue records, and pass exact-head CI before moving to Section 129.


## 27 December 2026 — Section 128 clause-level model and audit candidate

- The Section 128 model now preserves the explicit candidate category separately from membership in the provincial legislature, the two distinct election occasions, Chief Justice date determination and 30-day limit, designated-judge presiding, and the provincial Schedule 3 Part A procedure.
- Independent countermodels cover the wrong electing actor, non-member candidate, non-textual candidate category, invalid election occasion, wrong Schedule 3 forum, absent designated judge, day 31 and absent Chief Justice date.
- All three clause records are marked MODELLED, with clause-specific proof requirements enforced by the Chapter 6 validator. The remediation queue and canonical coverage register are synchronised. Chapter 6 is 164 MODELLED / 124 PARTIAL; the numbered corpus is 962 MODELLED / 617 PARTIAL; the semantic register is 1,003 MODELLED / 617 PARTIAL / 80 UNASSESSED.
- Exact-head workflow 9225 (52132689836) is queued. Section 128 is not verified until the current head passes every Lean and repository guard.


## 27 December 2026 — Section 128 verified; Section 129 opened

- Section 128 passed exact-head workflow 9230 / run 52132898302: all 37 Lean targets, all Chapter 6 audit rows, generated coverage, global semantic totals and exact remediation-queue parity passed. Section 128's three numbered records are MODELLED.
- Chapter 6 now stands at 164 MODELLED / 124 PARTIAL. The numbered corpus stands at 962 MODELLED / 617 PARTIAL. The semantic register stands at 1,003 MODELLED / 617 PARTIAL / 80 UNASSESSED.
- Section 129 is next. Its existing model covers the five-day assumption deadline, Premier-specific Schedule 2 office category, oath/affirmation validity and oath-before-assumption order, with late, mismatched-office and pre-oath countermodels. Complete proof-set enforcement and audit/coverage reconciliation before closure.


## 27 December 2026 — Section 129 verified; Section 130 opened

- Section 129 passed exact-head workflow 9247 / run 52133716686: all 37 Lean targets and all repository guards passed. Its one numbered clause is MODELLED with both Schedule 2 oath and solemn-affirmation routes, all six executive-office commitments, correct office category/administering authority, the five-day deadline and oath-before-assumption order.
- Chapter 6 stands at 165 MODELLED / 123 PARTIAL. The numbered corpus stands at 963 MODELLED / 616 PARTIAL. The semantic register stands at 1,004 MODELLED / 616 PARTIAL / 80 UNASSESSED.
- Section 130 is the next active provision. Its preliminary model requires stronger linkage between actual removal under subsection (3) and the subsection (4) consequences, plus an exact two-thirds positive removal witness and an inability-ground consequences witness.


## 27 December 2026 — Section 130 verified; Section 131 opened

- Section 130 passed exact-head workflow 9273 / run 52135556673. All 37 Lean targets, all Chapter 6 source/audit guards, generated report, global semantic totals and exact remediation-queue parity passed.
- Section 130 is closed at clause level: two-term limit and vacancy-period exclusion; adopted resolution and two-thirds threshold; exhaustive three-ground catalogue; subsection (4) consequences directly linked to the same resolution and differentiated by ground.
- Chapter 6: 172 MODELLED / 116 PARTIAL. Numbered corpus: 970 MODELLED / 609 PARTIAL. Semantic register: 1,011 MODELLED / 609 PARTIAL / 80 UNASSESSED.
- Section 131 is the next active provision. Review succession ordering, Speaker fallback, Acting Premier's full powers and both Schedule 2 oath/affirmation forms before closure.


## 27 December 2026 — Section 131 verified; Section 132 opened

- Section 131 passed exact-head workflow 9297 / run 52137195123: all 37 Lean targets and repository guards passed. Six numbered clauses are MODELLED, with the three-tier Acting Premier succession, Speaker endpoint, full powers and Schedule 2 oath/affirmation requirement.
- Chapter 6 now stands at 178 MODELLED / 110 PARTIAL; numbered corpus 976 MODELLED / 603 PARTIAL; semantic register 1,017 MODELLED / 603 PARTIAL / 80 UNASSESSED. Classifications remain HISTORICAL_SOURCE_ONLY.
- Section 132 is the next active provision. Review MEC headcount, member identity, Premier appointment/dismissal and individual allocation of powers/functions; then continue through Sections 133–138.


## 27 December 2026 — Sections 132–138 verified; Section 139 active

- Sections 132–138 passed exact-head workflow 9392 / run 52141081153: all 37 Lean targets and repository guards passed. Eighteen numbered clauses are closed and removed from the remediation queue.
- Chapter 6 now stands at 196 MODELLED / 92 PARTIAL; numbered corpus 994 MODELLED / 585 PARTIAL; semantic register 1,035 MODELLED / 585 PARTIAL / 80 UNASSESSED. All classifications remain HISTORICAL_SOURCE_ONLY.
- Section 139 is the next active provision, with current refinement focused on explicit executive-obligation sources, appropriate budget-intervention steps, and recipient-specific seven-day notice boundaries.


## 27 December 2026 — Section 139 source-fidelity refinement

- Corrected the dissolution-effect clock to measure 14 days from Municipal Council receipt; receipt is now a required event, and set-aside is tied to the responsible Cabinet member or Municipal Council.
- Decomposed the Section 139(5) recovery-plan trigger into its financial-crisis/breach/scope conjunction and a separate, subject-scoped admission-of-inability route. Added positive and negative witnesses.
- Added day-14/day-15 Section 139(2) notice boundaries and a day-180 NCOP approval witness. Audit, validator and remediation-queue traces have been extended. Section 139 remains PARTIAL pending exact-head CI and clause-by-clause review.


### Section 139 route coverage expanded

- Added positive and negative witnesses for both set-aside actors, exceptional-circumstances necessity, budget-intervention dissolution, both recovery-plan response branches, and national substitution after provincial failure. Clause audit, validator and remediation queue now carry the corresponding proof traces. Exact-head CI and full Section 139 clause review remain pending.


### Section 139 writtenness and purpose refinement

- Explicitly modelled written dissolution notices and written subsection (4)/(5) notices, the recovery-plan constitutional aim, and the continued-functioning purposes of temporary/other measures. Added projection theorems and omission countermodels; updated audit, validator and queue. Exact-head CI pending.


### Section 139 explicit-purpose predicates

- Added writtenness as a separate condition for subsection (3) and subsection (6) notices; added the constitutional aim of recovery plans and continued-functioning purposes for temporary measures under subsections (4) and (5)(b). Projection theorems and omission countermodels are traced through the audit and validator. Exact-head CI pending.


### Section 139(1)(b) purpose-specific proof coverage

- Added separate positive witnesses for essential national standards, minimum service standards, prejudice prevention and economic unity, plus a countermodel rejecting assumption without a listed purpose. Audit, validator and queue updated; exact-head CI pending.


### Section 139 final semantic refinement before close-out

- Added separate witnesses for prejudice to another municipality and to the province as a whole; the Section 139(4) validator now requires the non-dissolution as well as dissolution route. Workflow 9462 exposed projection and documentation-placement errors after the latest source-fidelity refinements; these have been corrected and exact-head CI is pending.


### Section 139 validator reconstruction

- Workflow 9473 compiled all 37 Lean targets but the Python clause-audit validator failed on malformed Section 139 proof-set syntax. Rebuilt the guard from the 36 clause-audit rows, pinning 237 declaration references. Exact-head CI pending.


### Section 139 amendment-baseline marker correction

- Workflow 9477 built all 37 Lean targets and passed the clause audit, then correctly caught a stale amendment-register source marker for the decomposed recovery-plan trigger. Updated the guard to track the new trigger and explicit notice/receipt/purpose predicates. Exact-head CI pending.


## 27 December 2026 — Section 139 closed; Section 140 active

- Section 139 passed exact-head workflow 9483 / run 52149475051; all 37 Lean targets and all repository guards passed. Its 36 numbered clause records are MODELLED.
- Chapter 6 now stands at 232 MODELLED / 56 PARTIAL; the numbered corpus at 1,030 MODELLED / 549 PARTIAL; the semantic register at 1,071 MODELLED / 549 PARTIAL / 80 UNASSESSED. Chapters 5–13 retain 502 PARTIAL numbered records.
- Section 140 is the next active formalisation target. All records remain HISTORICAL_SOURCE_ONLY; source defects, including the missing Section 146 heading, remain explicit.


### Section 139 final exact-head verification

- Workflow 9495 / run 52150223035 passed after report reconciliation: all 37 Lean targets, Chapter 6 audit, source register, 243 section records, 1,700 clause/text records, semantic totals, queue parity and report reproducibility passed. Section 139 is closed at 36/36 MODELLED; Section 140 is active.


### Section 140 active refinement

- Corrected the countersignature predicate to require a written decision concerning another MEC's assigned function, matching subsection (2). Added positive witnesses for both writing triggers, the countersigned route and the unwritten/untriggered boundary. Eight audit/validator/queue rows updated; exact-head CI pending.


## 27 December 2026 — Section 140 closed; Section 141 active

- Section 140 passed exact-head workflow 9509 retry / run 52150791080; all 37 Lean targets and repository guards passed. All eight numbered Section 140 records are MODELLED.
- Chapter 6 now stands at 240 MODELLED / 48 PARTIAL; the numbered corpus at 1,038 MODELLED / 541 PARTIAL; the semantic register at 1,079 MODELLED / 541 PARTIAL / 80 UNASSESSED. Chapters 5–13 retain 494 PARTIAL numbered records.
- Section 141 is the next active formalisation target.


### Section 141 no-confidence branch coverage

- Added a Premier-targeted minimum-majority positive witness and a countermodel rejecting Council reconstitution as a substitute for the Premier and all MECs resigning. Audit rows, validator and queue now distinguish both constitutional consequences. Exact-head CI pending.


## 27 December 2026 — Section 141 close-out candidate

- Added both Section 141 no-confidence branches to clause-level MODELLED coverage: Council-excluding-Premier motion and Premier-targeted motion, each with a minimum strict-majority witness and target-specific consequence. The Premier-targeted countermodel rejects Council reconstitution as a substitute for the required resignation of the Premier and all other MECs.
- Expected Chapter 6 count: 242 MODELLED / 46 PARTIAL. Expected global semantic count: 1,081 MODELLED / 539 PARTIAL / 80 UNASSESSED. Exact-head CI is pending.
- Section 142 is the next sequential target. Sections 142–145 already have a shared preliminary Lean structure, but their separate clause audits and proof sets require review before any closure.


## 27 December 2026 — Section 142 adoption model completed

- Formalised both Section 142 instrument forms: a new provincial constitution and an amendment. The two-thirds threshold is measured against all members, with a non-empty membership denominator and bounded votes; exact-boundary positive witnesses cover both forms, and below-threshold/empty-membership countermodels reject invalid adoption.
- Promoted the single Section 142 numbered clause to MODELLED and reconciled the proof validator, remediation queue, canonical coverage and generated report. Exact-head CI pending.
- Expected Chapter 6 totals: 243 MODELLED / 45 PARTIAL. Section 143 is the next unit.


## 27 December 2026 — Section 143 model completed

- Formalised the unconditional consistency requirement and both permitted alternative-content categories. Section 1 values, Chapter 3, Schedules 4/5 competence and other constitutional powers are now four distinct constraints, each independently projected; negative witnesses isolate each failure.
- All eight Section 143 numbered records are MODELLED in the audit and canonical coverage register, removed from the remediation queue, and guarded by per-clause proof requirements. Exact-head CI pending.
- Expected Chapter 6 totals: 251 MODELLED / 37 PARTIAL. Section 144 is next.


## 27 December 2026 — Section 144 model completed

- Formalised Speaker submission and the two independent, cumulative Constitutional Court certifications. Negative witnesses separately reject missing Speaker submission, missing section 142 certification and missing section 143 certification.
- All four Section 144 numbered records are MODELLED in the audit and canonical coverage register, removed from the remediation queue, and guarded by clause-specific proof requirements. Exact-head CI pending.
- Expected Chapter 6 totals: 255 MODELLED / 33 PARTIAL. Section 145 is next.


## 27 December 2026 — Section 145 model completed

- Formalised Premier assent/signature, Gazette publication, commencement at publication or a later specified date, conclusive evidentiary status and post-publication Constitutional Court custody. Added negative witnesses for each omitted/invalid stage and retained positive default/later commencement witnesses.
- All three Section 145 numbered records are MODELLED in the audit and canonical coverage register, removed from the remediation queue, and guarded by clause-specific proof requirements. Exact-head CI pending.
- Expected Chapter 6 totals: 258 MODELLED / 30 PARTIAL. Section 146 is next; its missing heading in the pinned source remains an explicit defect.


## 27 December 2026 — Section 146 model completed

- Formalised the complete Section 146 precedence framework, including all subsection (2) grounds and subsection (2)(c) purposes; typed the three national-uniformity instruments and three protected-interest categories; modelled the two subsection (3) harm routes, NCOP due regard, provincial precedence, delegated-law approval, deemed approval, and the referring-authority reasons duty.
- Added exact 29/30/31-day boundaries and negative witnesses for missing referral, missing approval, wrong recipient, local-only prejudice, missing national uniformity, and out-of-scope Schedule 4 conflicts.
- All 22 numbered Section 146 records are MODELLED, queue-cleared and proof-guarded. The absent source heading remains an explicit provenance defect. Exact-head CI pending.
- Expected Chapter 6 totals: 280 MODELLED / 8 PARTIAL. Section 147 is next.


## 27 December 2026 — Section 147 model completed

- Formalised the separate national-priority routes for provincial-constitution conflicts and Schedule 5 provincial-legislation conflicts, with the Schedule 4 Section 146 cross-reference retained as a mandatory gate.
- All five Section 147 numbered records are MODELLED, queue-cleared and proof-guarded. Exact-head CI pending.
- Expected Chapter 6 totals: 285 MODELLED / 3 PARTIAL. Section 148 is next.


## 27 December 2026 — Chapter 6 clause-level formalisation completed

- Sections 148–150 are formalised with clause-specific proof coverage. Section 148's trigger, Section 149's non-invalidation and temporary inoperability, and Section 150's interpretive preference each have positive/negative witnesses.
- All 288 numbered Chapter 6 records (Sections 103–150) are now MODELLED; zero remain PARTIAL. The Section 146 missing heading remains a documented source defect.
- Exact-head CI pending. Continue at Section 151 in Chapter 7; the rest of the Constitution and schedules remain to be completed.


## 27 December 2026 — Section 151 model completed

- Formalised municipal status, Council authority, self-government on own initiative subject to higher law, and all sixteen national/provincial non-interference combinations. Positive and negative witnesses added.
- All four Section 151 numbered records are MODELLED and queue-cleared; Chapter 7 validator now requires their proof set while retaining the other 99 records as PARTIAL.
- Section 152 is next. Exact-head CI pending.


## 27 December 2026 — Section 152 model completed

- Formalised the five distinct local-government objects, with duplicate-free/source-ordered catalogue and per-object membership proofs. Formalised the municipality's capacity-qualified duty to strive, with separate financial and administrative capacity countermodels.
- All seven Section 152 numbered records are MODELLED and queue-cleared; Chapter 7 validator now requires the clause-specific proof sets.
- Section 153 is next. Exact-head CI pending.


## 27 December 2026 — Section 153 model completed

- Formalised the cumulative developmental duties: planning/administration, priority to basic needs, social/economic development, and participation in both national and provincial programmes. Added a positive witness and a countermodel for omission of each component.
- All three Section 153 numbered records are MODELLED and queue-cleared; Chapter 7 validator now requires the clause-specific proof sets.
- Section 154 is next. Exact-head CI pending.


## 27 December 2026 — Section 154 formalised; Section 155 opened

- Section 154(1) now has a complete cumulative model for national/provincial legislative and other measures supporting all three municipal capacity dimensions, with a positive witness and independent omission countermodels.
- Section 154(2) now has an affected-draft positive witness requiring public-comment publication before introduction and three distinct representation opportunities; an unaffected-draft boundary witness; and countermodels for no/late publication and omission of each opportunity. The model requires the opportunity, not actual submissions.
- Both Section 154 clause records are MODELLED and queue-cleared. Chapter 7 validator requirements now use (section, clause_path) keys, correcting a dictionary-key collision that previously overwrote requirements for repeated clause labels.
- Current Chapter 7 totals: 16 MODELLED / 87 PARTIAL. Aggregate semantic totals: 1,143 MODELLED / 477 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 155 is next.


## 27 December 2026 — Section 155 formalised; Section 156 opened

- Formalised all three municipality-category definitions with positive witnesses and separate countermodels for category A exclusivity, category B shared authority and category C's multi-municipality area.
- Formalised the national/provincial establishment framework: national municipality types, category thresholds, independent boundary authority, B/C power division subject to section 229, equitable/sustainable service consideration, provincial municipality types, establishment under the national framework, monitoring/support and capacity development. Each mandatory limb has a negative witness.
- Formalised Section 155(7) as permissive and bounded regulatory authority; positive and negative witnesses preserve the Schedule 4/5 scope, effective-performance purpose, municipal executive-authority object and national section 44 condition.
- All 15 Section 155 numbered records are MODELLED and queue-cleared. Chapter 7: 31 MODELLED / 72 PARTIAL. Global semantic totals: 1,158 MODELLED / 462 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 156 is next.


## 27 December 2026 — Section 155 verified; Section 156 formalised

- Section 155 passed exact-head workflow 9702 / run 52158454437: all 37 Lean targets and repository guards passed, including Chapter 7 audit, coverage-report reproducibility, global semantic totals and remediation-queue parity.
- Section 156's nine numbered records are now MODELLED. Added four separate competence-basis witnesses and invalid-basis countermodels; explicit permissive by-law authority; both Section 156(3) conflict branches; the three cumulative Section 156(4) triggers with agreement of both spheres and no-trigger boundaries; and the conditional incidental-power boundary.
- Chapter 7 now stands at 40 MODELLED / 63 PARTIAL. Global semantic totals: 1,167 MODELLED / 453 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 157 is next.


## 27 December 2026 — Section 156–157 formalisation

- Section 156 now has separate positive witnesses for all four municipal competence bases, countermodels for missing statutory/schedule authority, explicit permissive by-law authority, both conflict-validity branches and the three conditional assignment triggers with separate no-trigger witnesses. The incidental-power right is separately conditional and permissive. All nine numbered records are MODELLED.
- Section 157's electoral-system model was corrected so voter registration is a person-specific qualification rather than a property of the electoral system. Appointment and fair-representation conditions remain attached to appointed Council members, not the elected electoral system.
- Added elected-only, appointed-only and mixed Council witnesses; ward/non-ward electoral-system witnesses; countermodels for omitted national authority, proportionality, party-list ordering, general proportionality, independent ward delimitation, appointed-member representation and fair representation; and registered/unregistered voter witnesses.
- Twelve Section 157 numbered records are MODELLED. The blank subsection (4) parent and deleted paragraph (b) placeholder remain PARTIAL. Chapter 7: 52 MODELLED / 51 PARTIAL. Global semantic totals: 1,179 MODELLED / 441 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 158 is next.


## 27 December 2026 — Section 158 formalised

- Formalised the baseline eligibility rule and five disqualification classes, preserving the specific national-law exemptions and cross-reference boundaries. Added a positive eligible-member witness and negative/exception witnesses for each class.
- Formalised the subsection (2) candidacy exception for the specified incompatibilities, distinct from membership eligibility; a national-law permission cannot cure section 47 disqualification.
- Formalised subsection (3) vacancy filling under national legislation, with a positive witness, missing-procedure countermodel and no-vacancy boundary.
- All eight Section 158 numbered records are MODELLED and queue-cleared. Chapter 7: 60 MODELLED / 43 PARTIAL. Global semantic totals: 1,187 MODELLED / 433 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 159 is next.


## 27 December 2026 — Sections 156–158 verified; Section 159 formalised

- Sections 156–158 passed exact-head workflow 9739 / run 52159418502: all 37 Lean targets and repository guards passed.
- Section 159 now has positive/negative witnesses for the five-year term cap, 90-day election deadline, and caretaker continuity trigger/exception/endpoint. All three numbered records are MODELLED and queue-cleared.
- Chapter 7: 63 MODELLED / 40 PARTIAL. Global semantic totals: 1,190 MODELLED / 430 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 160 is next.


## 27 December 2026 — Section 159 verified; Section 160 formalised

- Section 159 passed exact-head workflow 9751 / run 52159668674: all 37 Lean targets and repository guards passed.
- Section 160's 29 numbered records are MODELLED. The model separates mandatory governance duties from conditional permissions, enumerates all four non-delegable functions, and formalises quorum/voting/by-law thresholds, notice/publication, criteria and by-law powers, open proceedings and participation rights.
- Added positive and negative witnesses for by-law passage, notice/publication, governance conditions, non-delegation, open/closed proceedings and participation conditions.
- Chapter 7: 92 MODELLED / 11 PARTIAL. Global semantic totals: 1,219 MODELLED / 401 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 161 is next.


## 27 December 2026 — Section 160/161 formalisation

- Section 160's 29 numbered records are MODELLED with separate positive/negative coverage for governance duties, committee/personnel permissions, non-delegable functions, voting/quorum, by-law procedures, criteria/by-law powers, open proceedings and participation rights.
- Section 161's unnumbered paragraph U062 is formally modelled as permissive provincial competence bounded by the national framework. Positive, no-duty and two invalid-scope witnesses are linked from the unnumbered register; the coverage validator enforces their presence.
- Chapter 7 numbered totals remain 92 MODELLED / 11 PARTIAL; global semantic totals remain 1,219 MODELLED / 401 PARTIAL / 80 UNASSESSED. Exact-head CI 9767 pending; Section 162 next.


## 27 December 2026 — Section 160/161 verified; Section 162 formalised

- Section 160's 29 numbered records and unnumbered Section 161 U062 passed exact-head workflow 9767 / run 52160311771. All 37 Lean targets, Chapter 7 audit, coverage report, global totals and queue parity passed.
- Section 162 now has positive/negative witnesses for the Gazette enforcement precondition, publication on municipal request and public accessibility as a separate duty. All three numbered records are MODELLED and queue-cleared.
- Chapter 7: 95 MODELLED / 8 PARTIAL. Global semantic totals: 1,222 MODELLED / 398 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 163 is next.


## 27 December 2026 — Sections 162–163 formalised

- Section 162's three numbered records are MODELLED with separate positive/negative witnesses for Gazette publication before enforcement, publication upon municipal request and public accessibility.
- Section 163's six numbered records are MODELLED with a section 76 national Act witness, national/provincial organisation recognition and three distinct local-government participation procedures; separate countermodels reject omission of each required procedure/recognition.
- Chapter 7: 101 MODELLED / 2 PARTIAL. Global semantic totals: 1,228 MODELLED / 392 PARTIAL / 80 UNASSESSED. Exact-head CI pending; Section 164 is next.


## 27 December 2026 — Chapter 7 source closure; Section 164 formalised

- Closed the two remaining Section 157 records by explicitly modelling subsection (4)'s parent structure and the deleted paragraph (b) as historical/non-operative.
- Chapter 7's 103 source-audit records are all MODELLED; no PARTIAL numbered records remain. The validator retains 112 detailed audit rows.
- Section 164 (U064) has positive witnesses for national and provincial-within-framework residual legislation, plus countermodels for provincial legislation outside the national framework and a matter already dealt with by the Constitution. The unnumbered register and canonical checker now require these proofs.
- Global semantic totals: 1,230 MODELLED / 390 PARTIAL / 80 UNASSESSED. Sections 162–163 and Section 164 await integrated exact-head CI. Chapter 8 Section 165 is next.


## 27 December 2026 — Section 165 formalised; Chapter 7 validator cardinality corrected

- Section 165's six records are MODELLED. Added a fully compliant judicial-authority witness and negative witnesses for missing court vesting, independence, legal subjection, impartiality, non-interference, both State-support means, each distinct support end, court-order binding force and Chief Justice leadership/monitoring.
- Chapter 8 validator now enforces the Section 165 proof set while leaving Sections 166–180 PARTIAL pending their own review. Chapter 8: 6 MODELLED / 118 PARTIAL.
- The first integrated Sections 162–164 CI attempt built all 37 Lean targets but failed on a stale Chapter 7 row count. The correct audit set has 103 records; Section 161 and 164 are unnumbered and separately guarded. Validator and generator constants corrected.
- Global semantic totals: 1,236 MODELLED / 384 PARTIAL / 80 UNASSESSED. Fresh exact-head CI pending; Section 166 next.


## 27 December 2026 — Section 166 formalised

- Added exact five-category membership and completeness proofs, separate statutory high-court-of-appeal requirements and countermodels, and complete residual-court establishment/recognition and similar-status branch witnesses.
- All six Section 166 clause records are provisionally MODELLED; Chapter 8 now 12 MODELLED / 112 PARTIAL. Global semantic totals 1,242 MODELLED / 378 PARTIAL / 80 UNASSESSED.
- Chapter 8 validator, canonical coverage, remediation queue and generated-report source updated. Exact-head CI remains the closure gate; Section 167 follows only after it passes.


### Section 166 CI correction

- The initial integrated run compiled all 37 targets and passed the Chapter 8 audit but exposed a stale aggregate expectation in the report generator. Its baseline is now 1,242 MODELLED / 378 PARTIAL / 80 UNASSESSED; fresh exact-head CI remains the gate.


## 27 December 2026 — Section 166 verified; Section 167 opened

- Section 166 passed exact-head workflow 9844 / run 52164466473. All 37 Lean targets and repository guards passed; generated coverage was reproducible; Chapter 8 stands at 12 MODELLED / 112 PARTIAL; global semantic totals 1,242 MODELLED / 378 PARTIAL / 80 UNASSESSED.
- Section 167 is active. Expanded concrete witnesses for Constitutional Court composition/jurisdiction, exclusive jurisdiction, direct access/appeal conditions, invalidity-order confirmation and the inclusive constitutional-matter definition. Its 17 numbered records remain PARTIAL pending clause-specific audit proof enforcement and exact-head CI.


## 27 December 2026 — Section 167 formalised

- All 20 Section 167 records now have clause-specific positive/negative proof traces. Added witnesses for Constitutional Court composition, minimum panel, jurisdiction routes, all six exclusive categories, direct access/appeal conditions, invalidity-order confirmation and the inclusive constitutional-matter definition.
- Chapter 8 provisional coverage: 32 MODELLED / 92 PARTIAL. Global semantic totals: 1,262 MODELLED / 358 PARTIAL / 80 UNASSESSED. Exact-head CI pending after generated report reconciliation.


## 27 December 2026 — Section 167 verified; Section 168 opened

- Section 167 passed exact-head workflow 9862 / run 52165157126. Chapter 8 now 32 MODELLED / 92 PARTIAL; semantic totals 1,262 MODELLED / 358 PARTIAL / 80 UNASSESSED.
- Section 168 is active with eight provisional MODELLED records. Added SCA composition and statutory-determination countermodels, appeal-source and connected-issue guards, labour/competition statutory exclusion, and the separate statutory-referral route. Exact-head CI pending.


## 27 December 2026 — Section 168 verified; Section 169 opened

- Section 168 passed exact-head workflow 9875 / run 52165702377. Chapter 8 40 MODELLED / 84 PARTIAL; global semantic totals 1,270 MODELLED / 350 PARTIAL / 80 UNASSESSED.
- Section 169 is active. Strengthened High Court jurisdiction and Division structure witnesses, preserving the enacted Seventeenth Amendment text and the explicit pinned-source discrepancy. Its 12 records remain PARTIAL pending proof-set enforcement and exact-head CI.


### Section 169 formalisation increment

- All 12 Section 169 records provisionally MODELLED with jurisdiction and Division-structure positive/negative witnesses. Chapter 8 52 MODELLED / 72 PARTIAL; global semantic totals 1,282 MODELLED / 338 PARTIAL / 80 UNASSESSED. Exact-head CI pending after generated-report reconciliation.


### Section 169 verified; Section 170 unnumbered text opened

- Section 169 passed exact-head workflow 9891 / run 52166244297. Chapter 8 52 MODELLED / 72 PARTIAL; global semantic totals 1,282 MODELLED / 338 PARTIAL / 80 UNASSESSED.
- Section 170 is an unnumbered operative-text provision already classified MODELLED in canonical coverage. Next: strengthen its Act-determined jurisdiction and lower-court constitutional-prohibition witnesses without inventing clause numbering.


### Section 170 unnumbered text proof trace

- Strengthened the already-MODELLED unnumbered Section 170 text with Act-determined jurisdiction and lower-court constitutional-prohibition witnesses, including no-Act, already-covered-court and non-universal-prohibition boundaries. Canonical coverage notes now carry the proof trace. Numbered coverage totals unchanged; Section 171 next.


### Sections 170–171 verified; Section 172 opened

- Workflow 9908 / run 52167375147 passed all 37 targets and repository guards. Sections 170 and 171 are verified as unnumbered MODELLED operative text records U074/U075; Chapter 8 numbered totals remain 52 MODELLED / 72 PARTIAL.
- Section 172 is active for witness strengthening across mandatory invalidity, just-and-equitable relief, retrospective limitation, suspension, confirmation/referral and direct appeal/application routes.


### Section 172 formalisation increment

- All ten Section 172 records provisionally MODELLED with positive/negative witnesses for invalidity, remedial discretion, retrospective limitation, suspension, superior-court validity orders, confirmation/referral and direct appeal/application.
- Chapter 8 62 MODELLED / 62 PARTIAL; semantic totals 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED. Exact-head CI pending after report regeneration.


### Section 172 verified; Section 173 unnumbered text opened

- Section 172 passed exact-head workflow 9924 / run 52168021992. Chapter 8 62 MODELLED / 62 PARTIAL; global semantic totals 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED.
- Section 173 is an unnumbered operative-text record already MODELLED; add explicit court-category, power and interests-of-justice witnesses without fabricating clause numbering.


## 27 December 2026 — Constitution-only scope and Section 173 active

- The controlling workstream is limited to the Constitution, enacted constitutional amendments and their directly relevant commencement, savings and transitional records. Ordinary Acts, subordinate legislation, unrelated instruments and case law are excluded.
- Latest verified baseline: Section 172 closed by exact-head workflow 9924 / run 52168021992; all 37 Lean targets and repository guards passed. Chapter 6 is 288/288 MODELLED; Chapter 7 has 103/103 source-audit records MODELLED; Chapter 8 is 62 MODELLED / 62 PARTIAL; global semantic totals are 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED. Amendment replay records 101 effects across eighteen enacted amendment Acts.
- Section 173 is the current unnumbered text task. Its three named courts, two inherent powers, and interests-of-justice condition now have explicit Lean declarations, positive witnesses and negative witnesses. U077 and the unnumbered-register validator have been updated. Exact-head CI is pending; Section 174 is next only after verification.


## 27 December 2026 — Section 173 closed; Section 174 opened

Exact-head workflow 9940 / run 52168714923 passed all 37 Lean targets and repository guards on commit `08492cb62c98ed5e88198e06364c86354cf10e45`. Section 173 is now verified as unnumbered operative-text record U077. The model separately identifies the Constitutional Court, Supreme Court of Appeal and High Court; both inherent powers; and the interests-of-justice constraint on exercise. The next source unit is Section 174. The active scope remains the Constitution and enacted constitutional amendments only.


## 27 December 2026 — Section 174 formalisation underway

Section 174's eleven numbered source records are provisionally MODELLED with direct proof traces. The model now covers the two Sixth Amendment substitution routes in subsections (3)–(4), exact nominee-list arithmetic, conditional supplementation, the continuous four-judge minimum, JSC advice, each of the five fair-process categories for other judicial officers, and a direct Schedule 2 item 6 oath/affirmation event before functions. The Sixth Amendment's section 13 and section 18 amendment effects have been reconciled in the replay. The first CI run compiled the model but exposed the need to update the documented in-repository import boundary for the Schedule 2 dependency; that boundary and theorem-dependency map are updated. Await exact-head verification before close-out.


## 27 December 2026 — Section 174 close-out; Section 175 opened

Section 174 passed exact-head workflow 9975 / run 52170304194 on commit `35b36d6b6880490d5f7f3c61717d835e154a4072`. All eleven numbered records are MODELLED; the full Lean build, clause-specific validator, amendment replay, canonical coverage, generated report and queue parity passed. Chapter 8 is 73 MODELLED / 51 PARTIAL. Section 175 is now the next constitutional source unit; its current text is the Seventeenth Amendment substitution in section 9.


## 27 December 2026 — Section 175 formalisation underway

Section 175 has been reconciled to the Seventeenth Amendment's section 9 substitution. The model distinguishes the President's permissive senior-court appointment power from subsection (2)'s mandatory appointment duty for other courts. The latter is triggered by the factual need for an acting appointment and requires the justice Cabinet member to appoint after consulting the senior judge. Isolated countermodels test missing recommendation, concurrence, ministerial authority and consultation. Both audit rows are provisionally MODELLED; exact-head CI remains pending.


## 27 December 2026 — Section 175 close-out; Section 176 opened

Section 175 passed exact-head workflow 9999 / run 52171231188 on commit `6edf9d4bf2f23455b81565cdf341e466a49307b5`. Its two clauses are MODELLED, including the Seventeenth Amendment's exact substitution and the mandatory other-court appointment route. Chapter 8 is 75 MODELLED / 49 PARTIAL. Section 176 is the next constitutional source unit.


## 27 December 2026 — Section 176 close-out; Section 177 opened

Section 176 passed exact-head workflow 10016 / run 52171769009 on commit `f8398bdd088c78ec971d99d7974b41d7ca934cf1`. All three clauses are MODELLED, with the Constitutional Court term, statutory discharge and remuneration protection kept distinct. Chapter 8 is 78 MODELLED / 46 PARTIAL. Section 177 is next.


## 27 December 2026 — Section 177 close-out; Section 178 opened

Section 177 passed exact-head workflow 10037 / run 52172386233 on commit `a85191cf65789683f8f10b825a0e379d686d8d42`. All five records are MODELLED; Chapter 8 is 83 MODELLED / 41 PARTIAL. Section 178 is the next source unit, with its Second, Sixth and Seventeenth Amendment lineage to be reconciled.


## 27 December 2026 — Section 178 close-out; Section 179 opened

Section 178 passed exact-head workflow 10059 / run 52173441173 on commit `b8a7607c2e44343dc37de1d20bb2a7f8b0e4ad5d`. All nineteen records are MODELLED; Chapter 8 is 102 MODELLED / 22 PARTIAL. The Second, Sixth and Seventeenth Amendment lineage is reconciled. Section 179 is next.


## 27 December 2026 — Final Chapter 8 provisions active

Sections 179–180 are the remaining Chapter 8 target. The formal model now separates Section 179's mandatory duties from its discretionary powers and gives each review representation class a distinct proof. Section 180's residual competence is gated by both constitutional conditions (administration-of-justice subject matter and absence of constitutional treatment), with each listed permissive subject separately represented. CI verification is pending; no Act or non-constitutional instrument is being formalised.


## 27 December 2026 — Chapter 8 clause audit provisionally complete

Sections 179 and 180 have been added to the clause audit, proof validator, canonical coverage register and remediation-queue accounting. The 124 Chapter 8 numbered records are provisionally MODELLED, with no PARTIAL numbered records. The coverage report's exact reproducibility and current-head CI remain the acceptance gates. The active scope is Constitution plus enacted constitutional amendments only; all other Acts and instruments are excluded.


## 27 December 2026 — Chapter 9 formalisation checkpoint

Sections 181, 182 and 184 have been provisionally formalised with clause-specific proof sets; Section 183 remains a modelled unnumbered provision. Chapter 9 is 30 MODELLED / 54 PARTIAL, and the global semantic register is 1,384 MODELLED / 236 PARTIAL / 80 UNASSESSED. Section 185 is next. External Acts and instruments remain out of scope.


## 28 December 2026 — formalisation scope and schedule completion

- All fourteen constitutional chapter audits classify 1,579 numbered clauses as MODELLED; canonical semantic inventory 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- All fourteen schedule/annexure source units are MODELLED. Schedule 1 now has a concrete witness for the exact 3:2, 1:5, 1:15 and 1:3 flag geometry and all textual colour/orientation constraints.
- Section 179 and Section 180 are closed at clause level. The 101 amendment-effect records are linked to the eighteen enacted constitutional Amendment Acts.
- Amendment-source and CI scope now exclude separate commencement instruments, ordinary Acts, court decisions, notices and errata. Commencement remains unresolved where the Amendment Act text itself does not determine it.
- Next milestone: exact-head CI, then exhaustive amendment-to-Lean concordance and unnumbered-source audit.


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


## 28 December 2026 — final constitutional formalisation documentation reconciled

- Updated README, workstream handoff and Golden Path to agree with the completed source-to-model inventory and maintenance-only boundary.
- Reconfirmed the completed counts: 1,579 numbered clauses MODELLED / 0 PARTIAL; ten schedules; four annexures; eighteen enacted constitutional Amendment Acts; 101 amendment effects; 124 unnumbered source spans; 243 canonical sections; 1,700 canonical clause/text records; semantic inventory 1,620 MODELLED / 0 PARTIAL / 80 non-operative UNASSESSED.
- Preserved explicit residuals: 97 commencement dates not established by Amendment Act text, six pinned English source-heading defects, and 80 non-operative annotation/structure/history records. These are not open operative clause work.
- Exact-head Lean workflow 10552 succeeded on documentation commit `905945f9631dc435058d68e8ace639ff6b147e7f`; workflow 10544 previously passed all 33 build jobs on its exact head.
- Future work is limited to demonstrated constitutional source transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. The scope remains the Constitution and enacted constitutional amendments only.
