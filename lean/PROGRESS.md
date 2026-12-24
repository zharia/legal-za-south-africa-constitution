

## 23 December 2026 — Section 19 political rights

- Added a three-constructor catalogue for the political-choice freedoms in section 19(1), with source order and distinctness proved.
- Added `Section19PoliticalRights` to keep the three constitutional holder/rule groups separate: every citizen's political choices; every citizen's entitlement to free, fair and regular elections for each constitutionally established legislative body; and every adult citizen's vote, secret ballot, candidacy and office-holding-if-elected rights.
- Added projections for each group. Citizenship/adult status, election quality, legislative-body scope, electoral-system detail and candidacy qualifications remain explicit unresolved legal inputs rather than invented definitions.
- Added section 19 to the Chapter 2 audit and remediation queue. It remains PARTIAL/OPEN and HISTORICAL_SOURCE_ONLY pending authoritative doctrinal/current-law analysis, application and CI.
- Source: `en/02.md:96–105`. Lean compilation and CI are not claimed in this increment.


## 23 December 2026 — Section 18 freedom of association

- Added `Section18AssociationFreedom`, indexing the universal holder and the association parameter explicitly; proved the universal entitlement projection.
- Kept the model at the level justified by the enacted sentence. It does not silently decide the positive/negative dimensions, statutory regulation, scope of protected associations, remedies or precedent.
- Added section 18 to the Chapter 2 clause audit and remediation queue. The row remains OPEN and HISTORICAL_SOURCE_ONLY pending doctrinal/current-law analysis, factual application and exact-head CI.
- Source: `en/02.md:92–94`. Lean compilation and CI are not claimed in this increment.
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

## 23 December 2026 — Section 7(2) fourfold duty model and whole-instrument coverage reconciliation

- In `SouthAfricaConstitution/Rights.lean`, added kernel-checked theorems proving that section 7(2)'s duty catalogue contains exactly four distinct duties and preserves the enacted order: respect, protect, promote, fulfil.
- The existing model classifies respect as negative and protect/promote/fulfil as positive, and maps each verb to its own discharge criterion. The 108 right/duty pairs remain a contextual assessment domain; no assumption is made that every duty applies identically to every right or that State compliance has been factually established.
- Updated the section 7(2) clause audit and its queue trace to distinguish the clause-specific duty model from wider section-level review. The checker enforces that scope distinction.
- CI initially rejected the audit update because the audit's required section-level scope disclosure was omitted; the audit wording and queue trace were corrected. Exact-head CI passed on `a1769709973481ec7c3e940b867d05ba76fcf78c`, workflow [51390704436](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51390704436).
- The full coverage validator reports 243 section records and 1,700 clause/text records. It reports 6 source-heading defects still explicit. Chapter-level PARTIAL counts: Ch 1 24; Ch 2 239; Ch 3 22; Ch 4 320; Ch 5 97; Ch 6 288; Ch 7 103; Ch 8 124; Ch 9 84; Ch 10 63; Ch 11 72; Ch 12 7; Ch 13 112; Ch 14 24 MODELLED. Unnumbered text: 40 MODELLED, 1 PARTIAL, 80 UNASSESSED. The numbered remediation queue contains 1,555 PARTIAL records.
- These figures expose the scale of the remaining work; they are not a completion claim. The primary task remains formalising every provision and Schedule, validating each model against its exact source text and amendment state, and only then closing its audit record.

## 23 December 2026 — Founding provisions and audit integrity correction

- Added section 1's explicit typed constitutional identity model and proofs for its four ordered value groups, 3/2/2/7 group sizes and fourteen-value catalogue.
- Added section 2's three distinct supremacy limbs; section 3's common citizenship, equal entitlements, equal duties and acquisition/loss/restoration legislative subject-matter; section 4's presidential proclamation requirement; and section 5's six-colour rule with its separate Schedule 1 specification.
- Corrected Chapter 1's audit classification: sections 2, 4 and 5 are unnumbered operative spans and remain in `UNNUMBERED_TEXT_REGISTER.tsv`, not as extra numbered clause rows. Their Lean links now point to the new declarations and the existing Schedule 1 geometry model.
- CI initially caught a section 2 conjunction-projection error, then a Chapter 1 audit row-count error, then a citizenship clause-mapping error, and finally drift between the clause audit and remediation queue. Each was corrected rather than suppressed.
- Reconciled all 1,555 queue rows against their corresponding Chapter 1–13 audit records for the four trace fields (operative rule, Lean declaration references, unresolved gap and legal-currency status). Exact key match: 1,555/1,555; unmatched: 0. This is inventory integrity, not semantic completion.
- Exact-head CI passed on `70a375dd7aa36e1cec606c356999f4fc473a3b79`, workflow [51389878545](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51389878545). Lean modules and repository validation scripts completed successfully.
- The constitutional formalisation remains incomplete. The numbered-clause remediation queue still contains 1,555 PARTIAL records. No records were bulk-promoted. The next substantive target remains clause-by-clause formalisation, not source-provenance housekeeping.
- Whole-instrument scope: Preamble; sections 1–243 and every subsection, paragraph and subparagraph; all unnumbered operative spans; all seven Schedules; amendment, commencement, transitional and savings effects; and historical/current textual states. Interpretive and factual application questions must be separately recorded, not used as a pretext to leave express textual rules unmodelled.

## 23 December 2026 — Founding chapter formalisation increment

- Section 1: introduced a typed text model for the Republic's three constitutional characterisations and the exact ordered four-group/fourteen-value catalogue. Kernel-checked results preserve the grouping, ordering, distinctness and count.
- Section 2: added a three-limb supremacy rule separating constitutional supremacy, invalidity consequences for inconsistent law and conduct, and fulfilment of constitutional obligations. The consistency relation and the content/discharge of particular obligations remain substantive inputs, not guessed by the generic rule.
- Section 3: added explicit proof projections for the common citizenship framework, equal citizenship entitlements, equal duties and the national legislative triad of acquisition, loss and restoration.
- Section 4: added the two-part rule requiring determination by the President and by proclamation.
- Section 5: added a model that keeps the six named colours distinct from the incorporated Schedule 1 description and sketch. Geometry remains open.
- Updated the Chapter 1 clause audit and remediation queue to include previously absent section 2, 4 and 5 source rows and to link the new section 3–5 declarations. The rows remain PARTIAL because remaining semantic, source or interpretive work is real; no blanket status promotion was made.
- CI found and exposed a bad conjunction projection in the first section 2 build. That defect was corrected in commit `86f24fcaff875de7d4072bd269bbe044e404c4ad`. The subsequent exact-head workflow result has not yet been retrieved; do not treat this increment as CI-verified until it passes.
- Scope remains the complete Constitution: Preamble, sections 1–243 (including all subsections and paragraphs), unnumbered operative text, all Schedules and annexures, and amendment/commencement/transition state. This increment is only the founding chapter's opening provisions.

## 23 December 2026 — Section 1 constitutional-text formalisation

- Added `Section1RepublicText`, a typed representation of the opening constitutional identity rule. It preserves the three distinct predicates (one Republic, sovereign Republic, democratic Republic) and the four founding-value groups as an ordered nested structure.
- Added machine-checked results that a faithful model preserves the four-group ordering, the 3/2/2/7 group sizes, the complete fourteen-value enumeration and the absence of unenumerated values in that catalogue.
- Updated the Chapter 1 audit and remediation queue to point to the new declarations and to distinguish textual formalisation from the remaining interpretive work on open-textured founding values.
- Deliberately did not relabel the five section 1 source rows as complete merely because declarations exist. The wider audit/status system still conflates textual encoding, semantic validation and legal-currency review; that distinction must be corrected before the 1,555-row backlog can be reported honestly.
- This is the first substantive tranche of the required whole-Constitution formalisation, not completion of Chapter 1 and not a claim that the Constitution is fully formalised. The work target remains every operative provision, unnumbered operative span, Preamble element and Schedule, with amendment/commencement state tracked separately.
- Validation: Lean CI is triggered by the code commit; exact-head results will be recorded after the workflow completes.

## 23 December 2026 — A04/A05 Gazette source reconciliation

- Compared all four A04/A05 replay effects with the official Gazette PDFs for Acts 3 and 2 of 1999.
- Confirmed A04 section 1's provincial-election proclamation/90-day rule and section 2's equal-surplus NCOP delegate allocation. The latter remains historical after the Ninth Amendment substitution.
- Confirmed A05 section 1's National Assembly election proclamation/90-day rule and section 2's removal of the full-time membership requirement for the Financial and Fiscal Commission chairperson and deputy chairperson.
- Updated the A01–A12 reconciliation report and TSV. No new Lean declaration was necessary; all 207 A01–A12 module-reference tokens remain present.

## 23 December 2026 — A01/A02 Gazette wording and JSC lineage correction

- Checked the official Gazette text for Amendment Acts 35 of 1997 and 65 of 1998, and the Sixth Amendment Act 34 of 2001 where it changes the A02 s 178(7) office titles.
- Corrected A02-03: the 1998 text names the Deputy President of the Constitutional Court; the Sixth Amendment later substitutes the President and Deputy President of the Supreme Court of Appeal in the relevant route. Added `SecondAmendmentSection178Seven` and two projection theorems to preserve the historical 1998 state separately from the current rule.
- Corrected the s 178(8) category model: replaced the erroneous Judge President category with the President's appointees under s 178(1)(c), retaining practising advocates, practising attorneys and law teachers under (e), (f) and (g).
- Tightened A01-01 to preserve the enacted endpoint: until the person next elected President assumes office.
- Rebuilt the A01–A12 lineage TSV against the updated module text: all 207 declaration/field-leaf references across 72 effects are present. This remains a reference-presence check, not a semantic completeness certificate.
- A08-06 remains open because its current model anchor relies on a court-order proposition outside this audit's declared source scope.

## 23 December 2026 — A01–A12 amendment-to-declaration lineage pass

- Reconciled the 72 non-empty replay effects across A01–A12 against their named Lean modules. The review covers Executive, Schedules, LocalGovernment, Judiciary, Parliament, Provinces, Finance, PublicAdministration and Chapter9.
- Checked 74 identifier/field-leaf references. Corrected the stale A06-08 type anchor from `Section110FirstSitting` to `ProvincialLegislatureSittings`; the 14-day/designated-judge theorem is present. Dotted field references in A02-05, A02-06 and A12-05 resolve to their leaf identifiers.
- Confirmed that A03-01 and A03-03 intentionally have no current operative declaration because A12 superseded those former provisions.
- Flagged A08-06 for scope reconciliation: its replay anchor names a court-order-dependent model, while this audit's declared scope excludes judicial decisions. No judicial proposition is accepted as amendment-text evidence.
- Added `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.md` and `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.tsv`; corrected the A06-08 replay anchor.
- This is reference-integrity work, not semantic completion. Exact historical wording, dated state transitions, savings clauses and independent Gazette extraction comparisons remain open. The 24 registered PDF SHA-256 checks remain complete.

## 23 December 2026 — Legal Practice Act initial occupational source map

- Extended the Section 22 occupational-regime audit beyond health to the Legal Practice Act 28 of 2014. The official Act preamble expressly refers to section 22 and recognises historic entry barriers as a concern; this is contextual legislative purpose, not a finding that the current admission scheme is valid or invalid.
- Reconciled the Act's staged commencement dates: 1 Feb 2015, 31 Oct 2018, 1 Nov 2018, 1 Mar 2022 and 26 May 2023, with the remaining provisions still marked to be proclaimed. Added the 2017 Amendment Act as a separate amendment record, with its s14 commencement on 18 Jan 2018.
- Mapped the principal statutory occupational gates: s24 admission/enrolment and citizenship/permanent-residence/fit-and-proper conditions; s26 academic qualification, foreign-degree recognition, vocational training, community service and competency assessment; ss27–28 training administration and assessment; s29 community service/exemptions; s30 Council enrolment; s31 suspension/cancellation; and s25 superior-court appearance conditions.
- Added LPA-2014 and LPA-AMEND-2017 to the occupational register. Register integrity remains 55 unique IDs, 11 columns per row and no duplicates.
- Outstanding: section-by-section Act 16/2017 effects and savings, current LPC Rules, candidate attorney/pupillage and vocational-training requirements, foreign qualifications, fees, categories and commencement carve-outs. No Lean declaration added; the LPA source map is PARTIAL.

## 23 December 2026 — HPA biokinetics qualification and podiatry scope clauses mapped

- Read GN7878/2026: it adds five named university qualifications (UCT, UFS, Stellenbosch, University of Johannesburg and TUT) to the existing biokineticist registration qualification list. Updated its row to CLAUSE-MAPPED / PARTIAL and distinguished it from GN8101's scope rules.
- Read GN8165/2026 in full: the final podiatry scope replaces/repeals the 1982 scope and includes lower-limb diagnosis/treatment, investigations, wound care, debridement, limited scheduled-medicine prescribing/administration, injection techniques, foot surgery, electrotherapy, gait/manual therapies and orthoses, plus consultancy and medico-legal assessments. Updated the register to CLAUSE-MAPPED / PARTIAL.
- Flagged the medicine-prescribing clauses for separate reconciliation with the Medicines Act schedules, ethical rules, competence requirements and any additional prescribing authorisation. The HPA scope notice alone does not establish all medicine-specific permissions.
- Register integrity retained: 53 unique instrument IDs and 11 fields per row. No Lean declaration added.

## 23 December 2026 — Allied Health acupuncture notice number corrected

- Rechecked the official Gazette PDFs for adjacent notices 7445 and 7446. The official GN7445 PDF is the Medicines and Related Substances Act schedules notice; the official GN7446 PDF is the Allied Health Professions Act acupuncture scope instrument. Several landing-page/index records had transposed the titles.
- Corrected the audit's earlier contrary classifications and changed the occupational register key/source from ALLIED-GN-7445-2026 to ALLIED-GN-7446-2026. GN7445 is excluded from the occupational register.
- The GN7446 scope text still requires detailed clause reconciliation against GN6538/2025; no scope conclusion inferred from the heading.

## 23 December 2026 — THP, Dental Technicians and Pharmacy fee-source corrections

- Corrected a material legal-status error: GN4986 / GG50840 (21 June 2024), titled Traditional Health Practitioners Regulations 2024, is explicitly a proposal. The Gazette says the Minister intends to make the regulations and invites comments; it is not a promulgated final regulation. The draft's proposed THPA1 practitioner registration, student/amathwasa requirements, education categories, training durations, tutor/provider registration, logbooks, transitional registration and fee dispute procedure are recorded as draft content only. This reconciles the instrument with Parliament's May 2026 statement that final regulations remained outstanding and registration/enforcement had not begun.
- Corrected the THP Act status: all substantive provisions were commenced in stages, with final provisions effective 1 October 2018. The implementation gap concerns the absence of final operational machinery and a functional register, not non-commencement of the Act. The 2024 draft is explicitly marked PENDING_PROPOSAL / NOT_OPERATIVE.
- Added GN8247 / GG55841 (4 December 2026) to the Dental Technicians register as a draft proposal. The Gazette text says the Minister intends to make the regulations and invites comments for three months. Its proposed institutional approval, enrolment caps, education/work-integrated learning, assessment, and distinction between technician employee-only practice and technologist employer/supervisor capacity are not current law. Existing operative 2020/2022 training regulations remain the baseline pending a final instrument.
- Completed the substantive 2027 fee extraction for Pharmacy BN1017 / GG55828. Recorded selected initial and annual fees inclusive of VAT and due-date structure; classified it as clause-mapped for the 2027 fee cycle. BN972 remains a proposal and does not govern the 2027 fee schedule.
- Cross-mapped three Pharmacy training layers: GN4937/2024 tutor registration (including three-year pharmacist registration experience for intern tutors, CPD and Council conditions); GN7842/2026 supervision ratios; and BN978/2026 premises approval and tutor linkage. These operate at distinct levels and must remain separate predicates.
- Updated the occupational audit and register. Register integrity check: 53 unique instrument IDs, 11 columns each, no duplicate IDs.
- No Lean declaration added. No constitutional conclusion inferred from draft instruments or from fee amounts alone. Current Lean validation is checked separately against the latest master head.

## 23 December 2026 — Occupational instrument register integrity check

- Ran a structural check across the 57-row occupational instrument register. It identified five duplicate HPA instrument IDs, including stale rows that incorrectly classified GN8166 and GN7950 as made instruments and carried outdated Gazette metadata.
- Removed the superseded duplicate rows, retaining the later, more complete source records. The register now has one row per instrument ID, 11 tab-separated fields on every row, and no duplicate identifiers.
- This was a documentation-integrity correction only; no Lean declarations or constitutional conclusions changed. Latest Lean validation for the current master head remains in progress.

## 23 December 2026 — Pharmacy ownership and GPP training rules expanded

- Located and read GN7854/2026: it proposes that only Council-registered pharmacists may own or hold a beneficial interest in a consultant pharmacy. The proposal is not operative; the comment period has elapsed, but no final instrument has been located.
- Read BN978/2026: GPP training-premises approval now requires sufficient professional exposure, Grade A/B inspection, application by the Responsible Pharmacist and linkage of a registered tutor to approved premises. Approval lapses on a move or ownership change. Recorded as a training-capacity condition, not an individual registration qualification.
- Identified BN977 and BN982 GPP proposals, BN975 disciplinary rules proposal, BN952 anti-fronting standards proposal, BN955 good-standing certificate proposal, BN965/966 cross-professional course proposals, BN972 proposed 2027 fees and BN1017 subsequent published fee instrument. Proposal status is kept separate from operative law; a passed comment deadline does not enact a proposal.
- Updated the audit and register with these Pharmacy instruments. Next Pharmacy task is to retrieve BN1017's exact fee schedule and reconcile BN978/BN956/education regulations, the final status of GN7854 and the proposed GPP/disciplinary rules. No Lean declaration added.

## 23 December 2026 — HPA qualification and scope clauses refined

- Read GN7893/2026 in full: it substitutes optometry qualification regulation 2, requires the listed qualification plus the national Professional Board examination, and names the recognised institutions/qualifications. Updated its ledger row to CLAUSE-MAPPED / PARTIAL and linked it to GN7442 as a separate additional-qualification instrument.
- Read GN8010/2026 in full: it creates a discretionary transitional route for persons who worked as dental assistants before publication to apply for registration and potentially receive exemption from regulation 2(1). Updated the register with the exact rule and kept the key distinction: application plus Board discretion, not automatic registration.
- Read GN7925/2026's proposal schedule: it would expand/define physiotherapy acts across assessment, clinical reasoning, rehabilitation, manual therapy, devices, airway clearance, electrotherapy, pain management and multiple systems, and repeal the 1976 scope regulations. It remains a proposal after the 18 December comment deadline; no final notice identified. Updated the register to preserve that non-operative status.
- Located the official gov.za GN7781/2026 notice page, but the page currently exposes no attachment. Its exact text is marked pending rather than inferred from its title or confused with the 2023 draft and 2024 Arts Therapy scope instrument.
- Remaining HPA clause-map priorities: GN7878 biokineticist qualification amendment, GN7447 fine schedule, GN7448 protected names, GN8165 podiatry scope, GN7445 acupuncture scope against GN6538/2025, GN8101 biokinetics scope against GN7878, and GN7949/GN7950/GN8166 proposal tracking. No Lean declaration added.
- Validation: documentation only; latest integrated Lean workflows remain queued/in progress and no full-gate success is claimed.

## 23 December 2026 — Section 22 HPA/Dental/Allied Health Gazette inventory correction and expansion

- Expanded the source register with the complete identified 8 May 2026 health tranche: HPA GN7441/7442/7447/7448; Allied Health GN7445; Dental Technicians Act GN7443/7444. The source register distinguishes draft consultation notices from made regulations and separates individual qualifications, scope, protected titles, disciplinary fines, laboratory business registration and trader/supplier permits.
- Corrected the 7445/7446 index defect using the Gazette's own contents and page 32: GN7445 is the Allied Health acupuncture scope regulation under s38(1)(i); GN7446 is a Medicines and Related Substances Act schedules notice. The prior entry's exclusion of GN7446 remains correct, but GN7445 is now expressly included.
- Recorded GN7443's 2026 dental-laboratory registration/transfer/relocation/annual fee changes and GN7444's trader/supplier permit fees. These are business-level cost and continuity controls, not individual dental-technician qualifications.
- Added the wider HPA 2026 instrument chronology: GN7781 (drama arts-therapy intern registration); GN7878 (biokineticist qualification amendment); GN7893 (optometrist qualification amendment); GN7925 (proposed physiotherapy scope, comment deadline 18 Dec 2026, no final instrument found yet); GN7949 (proposed medical-technology scope); GN7950 (proposed Radiography and Clinical Technology Board constitution); GN8010 (dental-assistant qualification amendment); GN8165 (final podiatry scope); GN8166 (proposed medical-laboratory scientist qualifications). Existing GN8101 biokinetics scope and prior HPA notices remain in the chronology.
- GN7441, GN7925, GN7949, GN7950 and GN8166 are marked proposals only; no proposal has been modelled as operative law. GN7442 is a made additional-qualification regulation and repeals the 1984 predecessor. GN7447 is disciplinary, GN7448 is a protected-name control, and neither is a general entry qualification.
- The expanded inventory confirms that HPA must be modelled as separate qualification, scope, additional-qualification, title, discipline and board-governance instruments. This source tranche remains partial because several qualification amendments and the detailed operative schedules have not yet been clause-mapped.
- No Lean declaration added. No constitutional conclusion drawn from the mere existence of occupational regulation.
- Validation: source/audit documentation only; integrated Lean runs triggered by the preceding documentation commits remain queued/in progress. No CI success is claimed for this tranche.

## 23 December 2026 — Pharmacy regulation 14 consolidated-text reconstruction

- Completed the previously outstanding reconstruction of regulation 14 of the Practice of Pharmacy Regulations. Read the full GN7842/2026 substitution against the SAPC-hosted 2024 consolidated regulations and recorded the exact supervision ratios for community/institutional, wholesale/manufacturing, approved-provider internship and PHC settings.
- Updated the instrument register to mark GN7842's regulation 14 text RECONSTRUCTED / PARTIAL, with its operative ratios and the remaining work on Council guidelines, mixed teams, work-based-learning ratios and actual training/service-capacity effects.
- This resolves the immediate question raised by BN1026: pharmacy-personnel scope remains in the Practice Regulations; BN1026's Annexure A deletion is a GPP document-structure change, not a demonstrated repeal of those scope rules. Supervision ratios are a distinct workforce-capacity rule, not a general qualification gate.
- The complete Pharmacy Act audit remains partial: all regulations, registration categories, education rules, foreign-qualification routes, ownership/licensing, discipline/removal and post-2005 amending Acts still require a joined-up current-law ledger. No Lean declaration added.
- Validation: the documentation commits have triggered Lean workflows; the latest runs are still in progress at the time of this note. No full-gate success is claimed.

## 23 December 2026 — Section 22 occupational-regime audit: pharmacy, allied health and THP implementation

- Completed a second source tranche after the HPA/Pharmacy Gazette review. The detailed occupational-regime audit now distinguishes operative practice regulations from GPP guidance, records the 2026 Pharmacy Council notices, adds Allied Health BN1014, and records the THP Council's implementation gap. Updated the instrument register with four additional pharmacy/allied-health instruments.
- Corrected the interpretation of Pharmacy BN1026 / GG55920: deleting GPP Annexure A does **not**, on the located text, delete the substantive scope of pharmacy personnel. Amended GPP rule 3.1 points to the Pharmacy Act's Regulations relating to the Practice of Pharmacy as the source of scope. The 2024 SAPC consolidated Practice Regulations separately enumerate the categories and scope; GN7842/2026 amends regulation 14. The current consolidated regulation 14 still needs to be reconstructed from the 2024 copy plus GN7842.
- Reconciled BN976 / GG55252 at a high level as the responsible-pharmacist Annexure A amendment, including supervision, staff-registration and absence conditions. Because BN1026 later deletes Annexure A and the exact official BN976 Gazette copy has not yet been independently captured in the source pack, this remains a partial historical amendment node, not a current standalone scope source.
- Added BN880 / GG54105 (10 Feb 2026): pharmacy premises' annual-fee arrears threshold for removal of registration/recording changes from more than 12 months to more than six months. Kept this distinct from individual professional registration.
- Added BN926 / GG54772 (3 Jun 2026): accredited course pathway for foreign-qualified pharmacy technicians, including Council application/decision, a 330-notional-hour course and external integrated summative assessment. Added BN956 / GG54952 (3 Jul 2026): tutor-registration criteria with one-, two- and three-year post-registration experience thresholds by supervised category and approved-facility requirements.
- Added Allied Health BN1014 / GG55756 (20 Nov 2026): revokes BN10/2018 and establishes a transitional competency-assessment route for specified graduates; two attempts normally, with a possible third/final attempt only on Board recommendation and Council approval. This is a direct registration-pathway change.
- Corrected a gov.za index false positive: Notice 7446 / GG54627 (8 May 2026), listed under the Allied Health Professions Act, is actually a Medicines and Related Substances Act schedule update under ss 22A(2) and 37A. It is excluded from the Allied Health scope-instrument ledger.
- Recorded Parliament's 26 May 2026 implementation finding for the Traditional Health Practitioners Act: regulations and a functional national register remained absent, registration had not begun, and enforcement systems were unavailable. This is implementation evidence, not repeal or suspension of the Act. The statutory rule and practical enforceability remain distinct.
- No Lean declaration was added. The source nodes are not yet reconciled into a complete current-law chain, and source existence alone does not prove a section 22 limitation. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Remaining priorities: reconstruct Pharmacy Practice Regulations reg 14 after GN7842; reconcile BN976 with BN1026 and official source copies; complete Pharmacy Act post-2005 amendment/current-law ledger; map Allied Health BN1014 against each affected profession's registration criteria; complete HPA notices 7429/7442/7447/7950; reconcile Nursing and Dental Technicians subordinate instruments; establish THP regs/register/section 51 transition status; then extend beyond health occupations.
- Validation: this increment changes source/audit documentation only. No integrated Lean workflow result is yet available for these commits; do not claim the full 37-target gate has passed for this increment. Prior verified Lean results remain historical evidence only.
- Work remains on master; no branches or pull requests created.

## 23 December 2026 — HPA and Pharmacy Act Gazette-level source audit

- Advanced the Section 22 occupational-regime review from a discovery list to a bounded Gazette-level review of selected 2026 HPA and Pharmacy Act instruments. Updated `SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and added seven instrument records to `SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`.
- HPA Notice 8101 / GG55638 (30 October 2026) is a made regulation under s 33(1), defining biokinetics acts specially pertaining to the profession and expressly repealing the 1994 biokinetics scope regulations. It is treated as operative, subject to later amendment and profession-overlap review.
- HPA Notice 8166 / GG55718 (13 November 2026) is a proposal under s 24 inviting comment, not a final regulation. It is explicitly classified PENDING / NOT OPERATIVE; no medical-laboratory-scientist qualification gate is added to current law from this proposal.
- Corrected the Pharmacy consolidation provenance: SAFLII now labels its Pharmacy Act text updated to 22 August 2025, rather than the previously recorded 1 July 2005. It remains a finite consolidation, not a December 2026 currency certification.
- Reconciled Pharmacy Notice 7842 / GG55226 (21 August 2026): regulation 14 supervision ratios for pharmacy support personnel and pharmacist interns. Added BN976 / GG55252 (26 August 2026) as an identified but not yet clause-reconciled GPP amendment.
- Added official BN1026, BN1027 and BN1028 / GG55920 (14 December 2026). BN1026 corrects Good Pharmacy Practice rules and deletes Annexure A; the effect of that deletion and its relationship to BN976 remain open. BN1027 replaces BN868 (2025) and regulates fee-bearing services, competence/authorisation and patient fee disclosure. BN1028 applies specified CPD recording duties to registered pharmacist assistants and pharmacy technicians from 1 July 2027, with a minimum of four activities annually; the delayed date is preserved.
- No Lean declaration was added: these instruments have not yet been fully reconciled into stable clause-level operative rules, and a proposed notice must not be modelled as law. The existing Section 22 impact bridge remains the required separate evidential step; source identification alone does not establish a constitutional limitation.
- Remaining Section 22 work: complete HPA amendment/savings chronology and all 2026 notices; resolve GPP Annexure A's deletion and pharmacy personnel scope; reconcile all Pharmacy Act post-2005 amendments and rules; then continue Allied Health profession declarations/scope notices, THP implementation, Dental Technicians subordinate rules and non-health occupational regimes. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- This is a documentation/register increment. The documentation push produced deployment workflow [51347080481](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51347080481): the deploy pre-check passed, while the actual deployment job was skipped. No integrated Lean-validation run was returned for this documentation-only commit, so the full repository gate remains unverified for this increment.

## 23 December 2026 — Final audit documentation verification

- The corrected progress record, milestone and README updates are now committed. The updated progress record explicitly marks the earlier three-year employment reading for dental independent practice as superseded by the operative National Higher Diploma rule in the 1997 amendment.
- Integrated CI [51340942794](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340942794) passed on commit `b785b596901f62fdf2085ea9c9cbaf14cd51597d`; milestone documentation CI [51340965826](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340965826) also passed. Both confirm 37 Lean jobs, 33 case-law authority records, 239 Chapter 2 numbered records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay. Six source-heading defects remain explicit.

## 23 December 2026 — Dental Technicians Act amendment reconciliation and formalisation

- Reconciled Dental Technicians Amendment Act 43 of 1997 (commenced 3 October 1997) and Act 24 of 2004. The 1997 Act substituted ss 16, 17, 18 and 27. Crucially, the operative s 27(6) independent-practice condition is a National Higher Diploma in Dental Technology, not the original 1979 Act's three-year employment condition; the 1997 amendment includes grandfathering.
- Act 24 of 2004 is only partially commenced on the official record: ss 3 and 4 commenced 28 February 2007. Its insertion of s 23A for informally trained persons (s 2) and related provisions are not treated as operative without commencement evidence.
- Added `DentalTechniciansActSection27RegistrationGate`, `DentalTechniciansActSection27IndependentPracticeGate` and `DentalTechniciansIndependentPracticeImpactAssessment` to `Rights/Detailed.lean`. The model preserves s 27(9) exceptions and the independent-practice diploma/grandfathering condition. The section 22 evidence bridge requires an explicit objective impact premise and actual intention to practise independently.
- This is a bounded transcription; the current rules, remaining amendments, full registration criteria and constitutionality of the independent-practice condition remain open.
- Integrated Lean workflow [51340299195](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340299195) passed on code commit `7155c851f246b5b10c546243aac3606afebd861a`. All 37 Lean jobs completed; 33 Constitutional Court authority records, all 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay validated. Six source-heading defects remain explicit. The subsequent corrected instrument register and audit documentation passed [workflow 51340593099](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340593099) on commit `776b702c07d81b2c2c255456dff58ec59e1d50d3` with the same full gate green.

## 23 December 2026 — Dental technology and traditional health practitioner regimes mapped

- Added the Dental Technicians Act 19 of 1979 and Traditional Health Practitioners Act 22 of 2007 to the Section 22 occupational-regime audit and instrument register.
- Dental Technicians Act: the initial screen mapped ss 16–18, 27 and 29–30 from the 1979 base text. Its preliminary reading of a three-year employment condition before independent practice is **superseded** by the subsequent amendment reconciliation below: Act 43 of 1997 replaced that condition with a National Higher Diploma in Dental Technology, subject to grandfathering. Act 24 of 2004 is partially commenced; its s 23A restricted-registration route is not treated as operative.
- Traditional Health Practitioners Act: reconciled phased commencement dates in 2008, 2014 and 2018. Section 49 creates offences for specified unregistered practice and holding out; section 51's one-year transition commenced on 1 May 2014 and is not a permanent exemption.
- Recorded Parliament's 26 May 2026 implementation finding: no final regulations, no functional national register, registration had not begun and enforcement remained impossible in practice. This is an implementation gap, not a judicial suspension or invalidity ruling. Draft 2024 regulations are not treated as final.
- Cross-checked NHI Act 20 of 2023: section 55(4)(h) identifies these Acts as future legislative-reform objectives, but neither is amended in the enacted section 58 Schedule. Policy objectives are not treated as operative amendments.
- Both regimes remain SOURCE-MAPPED / PARTIAL. No Lean declarations added in this increment because the amendment/current-law text and implementation prerequisites require further verification. The documentation/register increment passed integrated Lean workflow [51339784735](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339784735): all 37 Lean jobs and repository guards passed; the 33-authority register, 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and 101-effect amendment replay validated. Six source-heading defects remain explicit.

## 23 December 2026 — Allied Health Professions Act registration and practice gates formalised

- Reviewed the official Act 50 of 2000 amendment and Proclamation R16 / Gazette 22052. Act 50 of 2000 commenced on 12 February 2001 and materially recast the Allied Health Professions Act.
- The source audit now maps sections 15–16, 16A–16C, 19 and 31: practitioner applications/registration, profession coverage and scope, training approval, qualification routes, internship and offences by unregistered persons.
- Added `AlliedHealthSection19PractitionerRegistrationGate` and `AlliedHealthSection31UnregisteredPracticeGate` to `Rights/Detailed.lean`. Added a section 22 evidence bridge that requires the person to seek practice for gain, lack registration in the particular profession, have no section 31(2) exception or section 41 saving, and have an explicit objective impact assessment.
- The model does not yet encode the detailed section 15/16 registration and scope process, the section 16A education-provider gate, or every qualification/temporary-registration route. It also does not decide the validity of any profession-specific scope notice.
- Added Act 50 of 2000 as a separate instrument entry. Integrated Lean workflow [51339403021](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339403021) passed on code commit `61d3408ba0578968adaf1090324a06ecb79a3573`. All 37 Lean jobs completed; 33 Constitutional Court authority records, all 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay validated. Six source-heading defects remain explicit.

## 23 December 2026 — Pharmacy Act registration and community-service rules formalised

- Reviewed the official Pharmacy Amendment Act 88 of 1997 and Pharmacy Amendment Act 1 of 2000. Section 13 of the 1997 Act substituted the registration gate for pharmacy services and required registration of the speciality for specialist practice; the official commencement record gives 20 November 2000 for the relevant provisions. Act 1 of 2000 inserted section 14A, requiring first-time pharmacist registrants to perform one year of remunerated pharmaceutical community service, with registration entitlement on completion; it commenced on the same date.
- Added `PharmacyActSection13RegistrationGate` and `PharmacyActSection14ACommunityService` to `Rights/Detailed.lean`, with bounded theorems for the ordinary registration gate, specialist-category registration, first-time community-service duty and completion condition.
- These declarations transcribe identified provisions; they do not certify the full current Pharmacy Act text or the constitutional validity of the restrictions. The linked SAFLII consolidation is only updated to 1 July 2005; current subordinate rules and later amendments remain open.
- Integrated Lean workflow [51338907646](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338907646) passed on code commit `49a12e23256dbb54822a9d7aac3bba86f93568f9`. All 37 Lean jobs completed; 33 Constitutional Court authority records, all 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay validated. Six source-heading defects remain explicit.

## 23 December 2026 — Nursing Act section 31 formalised

- Reviewed the official Nursing Act 33 of 2005 Gazette PDF, including section 31. Added `NursingActSection31RegistrationGate` and `NursingActSection31ChoiceImpactAssessment` to `Rights/Detailed.lean`.
- The Lean model records the section 31(1)–(2) registration prerequisite, including Gazette-created registration categories and the section 37 exception. A second theorem bridges the statutory gate to the section 22 legal-barrier evidence route only where the person seeks to practise, lacks recognised registration, has no section 37 exception, and an objective assessment supports negative impact.
- This is a bounded statutory transcription, not a finding that the registration gate is unconstitutional. The employer, protected-title, registration-criteria, removal/restoration, CPD, community-service, discipline and appeal provisions remain outside this increment.
- Integrated CI for code commit `dba81ddddad90ea53762a8d250dda7b84a2d7d5f` passed in [workflow 51338487330](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338487330). All 37 Lean jobs completed; the log also confirms 33 Constitutional Court authority records, all 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay. Six source-heading defects remain explicit.

## 23 December 2026 — Separate health-profession statutes and NHI commencement update

- Mapped the Nursing Act 33 of 2005, Pharmacy Act 53 of 1974 and Allied Health Professions Act 63 of 1982 as distinct regimes in `SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and its instrument register. Identified nursing s 31, pharmacy s 13 and allied-health ss 15–16 as key registration/scope provisions.
- Reconciled nursing's staged commencement dates from the official Act record and Proclamation R6 / Gazette 30866; recorded pharmacy commencement on 21 February 1975 and allied-health commencement on 1 August 1982. The amendment and subordinate-instrument chains remain open.
- Updated the NHI commencement analysis after *Board of Healthcare Funders* [2026] ZACC 44 (27 November 2026). The public-participation challenges were dismissed, but the judgment did not commence the Act or decide its substantive constitutional validity. The official gov.za Act record still says “To be proclaimed”; NHI Schedule changes to HPA s 53 and Allied Health Professions Act s 38A remain pending commencement on the evidence located.
- Integrated Lean workflow [51338074704](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338074704) passed on commit `242060831385b567b0a6857e3230cfb50cf18974`: all 37 Lean jobs; 33 Constitutional Court records (25 targeted, one lineage, seven initial references); 239 Chapter 2 records; 243 section records; 1,700 clause/text records; exact 1,555-item remediation parity; and the 101-effect amendment replay. Six source-heading defects remain explicit.
- Statutory status remains SOURCE-MAPPED / PARTIAL. No conclusion is made that any of the identified registration or scope rules is valid or invalid under section 22.

## 23 December 2026 — Separate health-profession statutes mapped

- Extended the Section 22 statutory screen beyond the HPA, without conflating the regimes. Added initial mappings for the Nursing Act 33 of 2005, Pharmacy Act 53 of 1974 and Allied Health Professions Act 63 of 1982 to the audit and instrument register.
- Nursing Act: recorded phased commencement (15 December 2006 and 17 March 2008) and section 31's express registration prerequisite, including the employer and title restrictions. Proclamation R6 / Gazette 30866 verifies the March 2008 tranche.
- Pharmacy Act: recorded commencement on 21 February 1975 and the section 13 registration gate introduced by the 1997 Amendment Act. The SAFLII consolidated text is updated only to 1 July 2005 and is not treated as current.
- Allied Health Professions Act: recorded commencement on 1 August 1982; sections 15–16 govern practitioner registration and the profession/scope perimeter. 2026 Gazette notices show that profession-specific scope instruments remain active and need individual source review.
- The NHI Act Schedule also contains a future amendment to Allied Health Professions Act s 38A. As with the HPA s 53 amendment, it is not incorporated into operative text while NHI Act s 59's commencement proclamation remains unlocated and the official Act record says “To be proclaimed”.
- All three regimes remain SOURCE-MAPPED / PARTIAL. No constitutional validity conclusion or complete current-law reconciliation is claimed.

## 23 December 2026 — HPA original commencement reconciled

- Located Proclamation R52 of 1975 in Government Gazette 4594, dated 21 February 1975. It expressly brings the Health Professions Act 56 of 1974 into operation on the date of publication. The gov.za Act landing page's 16 October 1974 field is the original Act's Gazette publication date, not its commencement date.
- Updated the occupational-regime audit and instrument register. The original commencement uncertainty is closed; the amendment ledger and subordinate-instrument audit remain open.
- Primary Gazette reproduction: https://www.lac.org.na/laws/GGsa/rsagg4594.pdf.

## 23 December 2026 — Case-law register validator correction

- The first CI run after adding five Section 22 Constitutional Court authorities failed for a stale hard-coded register cardinality: `check-case-law-register.py` expected 28 records and the expanded register correctly contained 33. The Lean build itself completed successfully (37 jobs); the guard then stopped at the record-count assertion.
- Updated the validator to expect 33 records, the resulting bounded integration counts (25 targeted, one interpretive-lineage, seven initial references), and explicit presence/model-link checks for the five Section 22 authorities. No authority rows were removed and no validation was disabled.
- Re-running integrated CI on validator commit `cc3fb4e092ed99f3a0c6ecc14aaa375a418dbeae`; result pending.

## 23 December 2026 — Section 22 statutory-regime audit: Health Professions Act

- Began the statutory reconciliation identified in the previous checkpoint, using the Health Professions Act 56 of 1974 as the first bounded occupational regime. Added `lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and `lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`.
- Identified HPA provisions requiring separate entry, continuation and scope analysis: ss 16–17, 19/19A, 24–25, 33, 42–44, 53 and 61A. This is a scope inventory, not a finding that every registration or training condition limits section 22.
- Recorded two source/commencement discrepancies instead of papering them over: (a) the HPA commencement date appears as 16 October 1974 on the gov.za landing page but as 21 February 1975 under Proc R52 / GG4594 in a reproduced consolidated text; the original proclamation still needs retrieval; (b) the gov.za landing page for Act 29 of 2007 says 1 August 2018, but Proclamation 30 of 2008 / GG31252 fixes 1 August 2008 for the specified provisions. The proclamation is the stronger commencement source.
- Reconciled the NHI Act 20 of 2023 amendment dependency: s 59 requires commencement by presidential proclamation and the official gov.za record says “To be proclaimed”. Its Schedule amendment to HPA s 53 is therefore not incorporated into the operative HPA text on the evidence currently located.
- Identified a 2026 subordinate-instrument discovery list: biokinetics scope (Notice 8101 / GG55638), medical laboratory scientist registration qualifications (Notice 8166 / GG55178), radiography/clinical technology board constitution (Notice 7950 / GG55438), and May 2026 notices concerning optometrists' additional qualifications and disciplinary fines. Full Gazette text, effective dates and amendment/repeal histories remain open.
- Added five section 22 Constitutional Court authorities to `lean/CASE_LAW_REGISTER.tsv`: *Affordable Medicines Trust*, *South African Diamond Producers Organisation*, *Rafoneke*, *One Movement South Africa* and *Solidarity Trade Union*. Each row is explicitly bounded and states what is not modelled.
- Updated `lean/SECTION22_AUDIT.md` and `lean/CURRENT_LAW_SOURCE_AUDIT.md`. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY; HPA current-law reconciliation remains PARTIAL. No general conclusion is made about validity of professional registration schemes.
- Integrated Lean workflow [51337674669](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51337674669) passed on validator commit cc3fb4e092ed99f3a0c6ecc14aaa375a418dbeae. The log confirms 37 Lean build jobs, 33 Constitutional Court authority records (25 targeted propositions, one interpretive-lineage record, seven initial references), all 239 Chapter 2 records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation parity and the 101-effect amendment replay. Six source-heading defects remain explicit.

## 23 December 2026 — Section 22 choice-impact evidence routes

- Continued the Section 22 doctrinal refinement using *South African Diamond Producers Organisation* [2017] ZACC 26, paras 66–71, and *One Movement South Africa* [2023] ZACC 42, para 244.
- Added Section22ChoiceImpactEvidence with separate legal-barrier and effective-limit predicates plus an explicit objective-assessment premise. Added one theorem for each route and connected this evidence type to Section22PracticeRegulationAssessment, so the section 36 dependency is not triggered by the mere existence of regulation.
- A legal barrier covers prohibition of entry or exclusion from continued practice. An effective limit captures a measure that makes practice so undesirable, difficult or unprofitable that occupational choice is constrained. Whether either condition is established remains a fact-and-evidence question; the model does not decide it.
- Updated lean/SECTION22_AUDIT.md and lean/CURRENT_LAW_SOURCE_AUDIT.md. The latter records the final severance of NHA sections 36–40 in *Solidarity Trade Union* [2026] ZACC 19 and expressly limits the finding to those provisions; no broader NHA or profession-wide invalidity is inferred. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Integrated CI [51335666403](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335666403) passed on code commit e2737a850109bc227bba333179bf11f8d73e0ed2. The log confirms all 37 Lean build jobs, all 239 Chapter 2 numbered records, 243 section records, 1,700 clause/text records, exact 1,555-entry remediation-queue parity, and the 101-effect amendment replay. Six source-heading defects remain explicit.

## 23 December 2026 — Section 22 doctrinal model and current-law reconciliation

- Continued the existing Section 22 audit rather than restarting the constitutional formalisation review. Confirmed the provision's unnumbered status and retained it in the separate section-level source coverage; the 239-row numbered Chapter 2 audit and its remediation queue were not altered.
- Reviewed the controlling Constitutional Court framework: *Affordable Medicines Trust* [2005] ZACC 3 (paras 62–80, 92–94); *South African Diamond Producers Organisation* [2017] ZACC 26 (para 65); *Rafoneke* [2022] ZACC 29 (paras 72–73); *One Movement South Africa* [2023] ZACC 42 (paras 113–122, 243–244); and *Solidarity Trade Union* [2026] ZACC 19 (paras 79–90 and order).
- The doctrinal distinction is now explicit: Section 22 protects occupational choice and practice; regulation of practice requires legal authority, legitimate purpose and objective rationality; where regulation objectively negatively affects occupational choice or limits another Bill of Rights right, the section 36 justification route is engaged. The citizen-only holder class is retained.
- Added Section22PracticeRegulationAssessment and three Lean theorems to Rights/Detailed.lean: choice-impact requires section 36; interference with another Bill of Rights right requires section 36; and the practice-regulation route still requires legal authority, legitimate purpose and rationality. This is an assessment schema, not a finding about a specific regulation.
- Current-law correction: Solidarity Trade Union [2026] ZACC 19 confirmed the invalidity and severance of National Health Act 61 of 2003 sections 36–40. The audit now records that these provisions are not operative certificate-of-need powers. The judgment does not invalidate the NHA as a whole or automatically invalidate unrelated professional licensing regimes.
- Updated lean/SECTION22_AUDIT.md with case-law findings, primary judgment links, the new model and remaining statutory-reconciliation tasks. Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Verification: integrated Lean workflow [51335328560](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335328560) passed on code commit d702de9689d451122e5085b21760eb8ce18727c3. The log confirms all 37 Lean build jobs completed successfully; all 239 Chapter 2 numbered source records validated; 243 section records and 1,700 clause/text records validated; the 1,555-entry PARTIAL remediation queue passed exact audit parity; the 101-effect amendment replay passed; and the six source-heading defects remain explicit. The build also validated the 28-record Constitutional Court case-law register and existing repository guards. Deployment workflow [51335329714](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335329714) completed successfully.
- Next: inspect the Lean result and logs; if green, proceed to source-backed current-law reconciliation and formalise objective choice-impact indicators without turning evidential questions into automatic rules.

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

## 23 December 2026 — Section 12(1)(c) positive-protection evidence model

Expanded the positive State-protection assessment beyond a single knowledge/foreseeability and measures pair. The model now separately records risk specificity, severity/likelihood, timing, State knowledge assessment, constitutional/statutory mandate, institutional control, available measures, resources/priorities, measures taken, reasonableness and alternative remedies. A record-completeness predicate is explicitly evidential, not a legal threshold; a theorem shows that completing the contextual review does not automatically establish a positive duty.

Corrected the delictual route to require the distinct elements of wrongfulness, negligence/fault, damage and causation in addition to the public-law duty/breach. Added a witness proving that a constitutional duty/breach alone does not establish damages liability. Added dependency guards and synchronised the Chapter 2 audit and remediation queue. Authority review now includes Rail Commuters Action Group, Mashongwa, AK (with majority/concurrence/dissent attribution), Van Duivenboden and F. Clause status remains PARTIAL / HISTORICAL_SOURCE_ONLY. CI pending.

Section 12(1)(c) expanded-model verification: full Lean workflow 51275818243 passed on master. All 37 Lean targets compiled; all 239 Chapter 2 source records validated; theorem dependency checks passed; and the 1,555-entry remediation queue passed exact audit parity. The newly introduced unused simplification rule was removed. A prior queue validation failure was caused by the audit and queue being committed in separate sequential updates; the declaration trace was synchronised and the complete workflow passed. The deployment pre-check in workflow 51275819321 passed, but the deploy-to-web-server job was skipped. No deployment is claimed.

Cross-clause refinement: the Section 12(1)(c) positive-protection contextual record now explicitly requires assessment of the section 7(2) protect duty, section 205(3) police mandate applicability, and section 39(2) common-law-development relevance. These are review flags, not substantive assumptions. Updated audit and queue declarations in parity; full cross-clause review is being documented separately. CI pending.

Section 12(1)(c) and cross-clause verification: workflow 51276296156 passed after the contextual record was explicitly linked to consideration of sections 7(2), 205(3) and 39(2). All 37 Lean targets compiled; all 239 Chapter 2 source records validated; 16 domain-module import boundaries and selected theorem dependency chains passed; the 1,555-entry remediation queue passed exact audit parity. Deployment pre-check 51276297328 passed; actual deployment was skipped. Added `SECTION12_CROSS_CLAUSE_REVIEW.md`, recording the interfaces with sections 7, 8, 35, 36, 37, 38, 39 and 205(3), and the remaining typed-link work. No Section 12 clause status was promoted.

Section 12 cross-clause refinement: replaced the free-standing section 36 justification Boolean in the section 12(2)(a) and (b) assessments with a typed `LimitationAssessment` value from the shared section 36 model. The justification predicates now depend on `LimitationAssessment.permitted`, which includes law of general application, open-and-democratic-society justification and relevant-factor assessment. Illustrative witness assessments are expressly not factual legal conclusions. Audit and remediation declarations synchronised. CI pending.

Section 12 / section 36 typed integration verification: workflow 51277350922 passed. All 37 Lean targets compiled; all 239 Chapter 2 source records validated; theorem dependency checks and the 1,555-entry exact-parity remediation queue passed. The typed limitation assessments in sections 12(2)(a) and (b) now use the shared `LimitationAssessment.permitted` predicate rather than independent Boolean assertions. An initial witness proof failure was corrected by unfolding the illustrative section 36 assessment records; unused simp arguments were then removed. The deployment pre-check in workflow 51277352190 passed; deployment was skipped. No deployment is claimed.

Section 12 / section 38 integration: added `Section12PositiveProtectionRemedyAssessment`, linking public-law relief to the section 38 necessity-and-tailoring assessment. Delictual damages remain separate and require wrongfulness, negligence/fault, damage and causation. Added theorem guards proving the public-law remedy gate and that appropriate public-law relief does not itself imply damages liability. Audit and queue declarations synchronised. CI pending.

Section 12 / section 38 remedy integration verified: workflow 51277680242 passed all 37 Lean targets, 239 Chapter 2 source records, theorem dependency checks and the 1,555-entry exact-parity remediation queue. The new public-law remedy route requires section 38 necessity and tailoring; a theorem witness confirms that such relief does not itself imply delictual damages. Deployment pre-check 51277681197 passed; deployment was skipped. No deployment is claimed.


## Section 13 — section 37(5)(c) protected-extent audit

Resumed from the existing Section 13 targeted review rather than repeating its
source/model work. The existing model already represented the three distinct
section 13 categories and their universal person-level prohibitions. The
remaining constitutional-text gap was the relationship to the section 37(5)
non-derogation table.

Added an exact mapping from section 13 slavery and servitude to the two
protected extents named in section 37(5)(c). Forced labour is deliberately
mapped to no section 37(5)(c) protected extent: the constitutional table says
"slavery and servitude", not all three section 13 categories. Added proofs for
the exact mapping, the two-entry distinct list, membership in the section 37
protected-extent register, and the absence of a forced-labour mapping.

Updated the Section 13 targeted review row, unnumbered operative-text record
U006, theorem dependency map and dependency guard. This is strictly a
Constitution-to-Constitution cross-reference. It does not assert that forced
labour is otherwise unregulated or automatically derogable in every setting.
The 101-effect replay of all eighteen enacted Constitutional Amendment Acts
contains no direct amendment effect targeting section 13; this is not an
exhaustive finding about indirect or transitional effects.

Section 13 remains `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`;
its substantive category boundaries and fact-specific classification remain
open. The next sequential Chapter 2 provision is section 14 (privacy); its
existing model and targeted review are retained as completed work, and only
the remaining source-text, amendment and cross-clause gaps are to be advanced.


## Section 14 — privacy and section 36 limitation integration

Continued from the existing Section 14 targeted model and review; the
universal privacy entitlement and its four express included protections were
not reconstructed. The remaining Constitution-only structural gap was the
connection between a prima facie privacy interference and section 36's
general limitation test.

Added `Section14PrivacyLimitationAssessment`, which keeps the existence of a
prima facie privacy interference separate from the typed shared
`LimitationAssessment`. The permitted route requires section 36 justification
when an interference is established; where no interference is established,
section 36 justification is not a prerequisite. This avoids treating every
search, seizure or communications interference as automatically unlawful.

Added two theorem anchors and the dependency guard, and updated the existing
Section 14 review-log row and theorem dependency map. No source outside the
Constitution was used for this cross-clause refinement. The substantive
privacy-interference threshold and fact-specific section 36 assessment remain
open. Section 14 remains `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`.


Verification — the integrated Lean formalisation workflow
[51312628973](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51312628973)
passed on commit `4103d148f8903532667773ed9cd2970e9496ad5a`. All 37 Lean
targets built. The configured repository guards validated all 239 Chapter 2
source records (still PARTIAL / HISTORICAL_SOURCE_ONLY), all 243 section
records and 1,700 clause/text records, and exact parity for the 1,555-row
PARTIAL remediation queue. The six source-heading defects remain explicit.
The Section 13 and Section 14 theorem-dependency anchors were included in
this successful run.

The initial Section 13 integrated run compiled all 37 Lean targets but failed
the review-log validator because the new narrative had accidentally been
appended to the legal-currency status column. The status was restored to
`HISTORICAL_SOURCE_ONLY` and the narrative moved to the review-scope field.
The first Section 14 runs also exposed an unqualified reference to the shared
`LimitationAssessment` type outside its local namespace scope. The type and
predicate were explicitly qualified to
`SouthAfricaConstitution.Rights.LimitationAssessment`; no proof obligation
or validator was weakened. The subsequent full run above passed.

The paired deployment workflow
[51312630336](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51312630336)
passed its pre-check but skipped the actual deploy job because the reusable
workflow rejects branch `master`. No live deployment is claimed.

## 23 December 2026 — Section 15(1) / section 36 limitation integration

Continued from the existing Section 15 targeted model. The five freedoms,
the permissive structure and three cumulative conditions in section 15(2),
and the two distinct legislative-recognition subjects plus constitutional
consistency condition in section 15(3) were retained; none was rebuilt.

Added `Section15FreedomLimitationAssessment`, linking a prima facie
interference with a section 15(1) freedom to the shared typed section 36
`LimitationAssessment`. The permitted route requires the section 36
predicate when such an interference is established; where no interference
is established, section 36 justification is not a prerequisite. This does
not presume that every section 15(2) observance or section 15(3) recognition
arrangement is itself an interference with section 15(1).

Added two theorem dependency anchors and synchronised the dependency guard,
the theorem-dependency map and the existing Section 15 review-log row.
Section 15 remains `TARGETED_MODEL_REVIEWED / HISTORICAL_SOURCE_ONLY`.
The prima facie interference threshold and fact-specific section 36
assessment remain open. This refinement uses only the Constitution's own
sections 15 and 36; no ordinary statute, policy or external doctrine has
been introduced. CI verification pending.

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


## 23 December 2026 — Section 22 audit reconnaissance and queue discrepancy

Continued from the verified Section 21 checkpoint; no audit restart was
performed. The pinned English source has section 22 at `en/02.md` lines
118–121, with its operative sentence at line 120: every citizen may choose
a trade, occupation or profession freely, while practice may be regulated
by law.

The existing Lean representation is in
`SouthAfricaConstitution/Rights/Detailed.lean`:
`TradeOccupationProfessionRight`,
`Section22UniversalTradeOccupationProfessionRight`,
`section22_every_citizen_may_choose_trade_occupation_or_profession_freely`,
`section22_universal_model_instantiates_compact_person_record`, and
`TradeOccupationProfessionRegulation.permitted`. The model preserves the
citizen-only holder class and separates free choice from regulation of
practice. The regulation predicate currently expresses that any represented
regulation must be authorised by law; the audit must still test whether the
constitutional permission, modality and scope are represented without
turning the permissive power into a duty or treating every professional
qualification as automatically valid.

A register reconciliation found a concrete documentation gap: the generated
`CLAUSE_COVERAGE.tsv` contains section 22's source row as
`MODEL_SCOPE_RECONCILED / MODELLED`, but
`CHAPTER2_CLAUSE_AUDIT.tsv` has no section 22 row and
`CLAUSE_REMEDIATION_QUEUE.tsv` has no section 22 item. This is not evidence
that the Lean model is absent; it is an audit/queue parity and status
classification question that must be resolved before section 22 can be
reported as reviewed. No row was fabricated and no queue validator was
weakened.

**Next work:** reconcile the section 22 coverage row with the Chapter 2
audit and remediation-queue generation rules; then audit the exact source
modality, citizen holder condition, free-choice entitlement, practice-only
regulation, law-authorisation requirement, and the boundary between
constitutional permission and case-specific validity. Add source-linked
negative and positive proofs only where they expose a genuine rule or
boundary. Keep section 22 `PARTIAL / HISTORICAL_SOURCE_ONLY` until the
audit row, queue parity, Lean proofs and CI all agree.

The preceding Section 21 verification remains
[51319310626](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51319310626)
on `ca0b7eef4a234d31212e4a80f113e31c894c267f`; the paired deployment
pre-check passed but the deployment job was skipped. No publication is
claimed for that run.


## 23 December 2026 — Section 22 register reconciliation completed

The earlier discrepancy is now corrected in the canonical working registers.
Added a section 22 clause row to `CHAPTER2_CLAUSE_AUDIT.tsv` and a matching
open remediation item to `CLAUSE_REMEDIATION_QUEUE.tsv`. Both entries use
the pinned English source `en/02.md`, line 120, and identify the existing
citizen-indexed choice and separate practice-regulation declarations.

The audit records the constitutional distinction: the right is the
citizen's freedom to choose a trade, occupation or profession; the separate
regulatory limb permits regulation of practice by law. It explicitly avoids
treating the existence of a law as proof that a particular regulation is
valid. Unresolved matters include the exact scope of freedom, occupational
qualification regimes, applicable limitation analysis, current-law and
commencement concordance, precedent, and factual application.

**Status:** the missing register/queue entries are repaired, but section 22
remains `PARTIAL / HISTORICAL_SOURCE_ONLY` and its remediation item remains
`OPEN`. This is not a declaration of semantic closure. The earlier
documentation-only commits have successful Lean builds in runs
[51333763829](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51333763829)
and
[51333795964](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51333795964).
The later audit-register commits are awaiting their own CI verification.


### Correction to section 22 register treatment — 23 December 2026

The first attempt to insert section 22 into the Chapter 2 numbered-clause
audit/queue was incorrect. The validator establishes that those registers
cover exactly 239 indexed numbered records; section 22 is an unnumbered
section-level provision and must not be added as a 240th numbered record.
The added rows have been removed. No validator was weakened. The standalone
[`SECTION22_AUDIT.md`](SECTION22_AUDIT.md) now records its semantic
assessment and remaining work. The existing section-heading row and
separate section-22 text row in `CLAUSE_COVERAGE.tsv` are the appropriate
source-coverage representation. Section 22 remains PARTIAL and
historical-source-only.


**Corrected-state verification:** Lean workflow [51334421429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334421429) passed after both extra numbered-register rows were removed. The build completed all 37 targets; the validator confirmed all 239 Chapter 2 records and exact remediation-queue parity (1,555 PARTIAL clauses). The source coverage index reports 243 section records and 1,700 clause/text records; unnumbered text remains separately classified (40 MODELLED, 1 PARTIAL, 80 UNASSESSED). Six source-heading defects remain explicit. No current-law or semantic completeness is inferred.


## 23 December 2026 — Section 22 permissive-regulation proof increment

Added `TradeOccupationProfessionRegulation.noRegulation` and two theorems:
`section22_regulation_is_not_mandatory` and
`section22_no_regulation_satisfies_regulatory_legality_condition`. These
provide a countermodel demonstrating that the existing legality predicate
does not impose a universal duty to regulate practice. This is a narrow
formal boundary, not a ruling on any particular regulatory scheme or the
full scope of occupational freedom. Lean workflow
[51334781191](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334781191)
is running against the code commit; the build job remains in progress.
Section 22 stays PARTIAL / HISTORICAL_SOURCE_ONLY until verification and
further doctrinal/current-law work are complete.

**Verification result:** workflow [51334781191](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334781191) completed successfully. All 37 Lean targets built; all 239 Chapter 2 numbered records validated; the 1,555-item remediation queue passed exact audit parity; and the wider source index validated 243 sections and 1,700 clause/text records. The six source-heading defects remain explicitly reported. The two section 22 countermodel theorems are now CI-verified.


## 23 December 2026 — constitutional-text-only audit resumed

The active workstream is now expressly restricted to the Constitution of the Republic of South Africa, 1996, and enacted constitutional amendment instruments. Judicial decisions, precedent, external interpretation, ordinary implementing statutes, subordinate legislation and occupational regimes are excluded. The repository's older material on those subjects remains historical and is not counted toward this audit's acceptance criteria.

Created `lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md` as the active scope and ordered work plan. Updated `AGENTS.md` so future work follows the same boundary.

The source-only reconnaissance establishes:
- the pinned English Markdown corpus comprises 33 files at baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49` and reflects a historical text through the Seventeenth Amendment;
- the amendment replay records 101 effects across eighteen enacted Amendment Acts;
- the source indexes separately record 243 section headings, 1,700 clause/text spans, 124 unnumbered spans and an 11-entry Preamble audit;
- six source-heading defects remain explicitly tracked (sections 36, 52, 95, 146, 192 and 226); and
- the existence of 101 replay effects does not itself establish complete reconstruction of every final constitutional provision.

The Eighteenth Amendment commencement record was narrowed to primary-source facts only. Act 3 of 2023 was assented to on 19 July 2023 and published on 27 July 2023; Proclamation 321 was published on 26 June 2026 and says "with immediate effect"; Erratum 324 records signature on 26 March 2026; and the Department of Justice Acts index records 26 March 2026. The active audit will not resolve this date discrepancy through case law or external interpretation. Both dates and their documentary basis remain visible pending an unambiguous source-level resolution.

No constitutional source transcription was changed. No new Lean declaration was added. The next execution tranche is a source-hash inventory and provision-by-provision reconstruction of the 101 amendment effects, including all commencement and express transitional/savings text. CI for this documentation-only scope reset is pending.


## 23 December 2026 — Eighteenth Amendment commencement record made source-only

Reworked the two Eighteenth Amendment replay entries (A18-01 and A18-02). Their effective-date field now preserves both documentary dates as unresolved: signature on 26 March 2026 and Gazette publication on 26 June 2026. The rows record the proclamation's "with immediate effect" wording and the Department of Justice index date without selecting a legal commencement date.

Updated `check-amendment-register.py` to enforce that source-only treatment and to reject judicial or external interpretive reasoning in the two Eighteenth Amendment replay rows. Revised `AMENDMENT_COMMENCEMENT_AUDIT.md` and `SOURCE_BASELINE.md` to remove the earlier external interpretive analysis from the active commencement record. Added the audit scope link to README.

The replay remains 101 ordered effects across eighteen enacted Acts; the 101st count is confirmed by the validator's explicit ordered ID list. The 33-file historical English corpus remains pinned and unchanged. No Lean declaration or constitutional transcription was changed. The new documentation and validator changes require integrated CI; no CI pass is claimed yet.


## 23 December 2026 — 2026 consolidated-text source check

Inspected the Department of Justice's 2026 anniversary Constitution PDF. Its amendment list ends at the Seventeenth Amendment, and its section 6 still contains the former eleven-language list and separate sign-language limb. It is therefore a 2026 publication of a pre-Eighteenth-Amendment text, not the final consolidated constitutional text after Act 3 of 2023 commenced. Recorded this finding and the primary PDF source in `lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md`.

This confirms the correct source-control treatment: preserve the pinned historical corpus, then derive the amended text through the enacted amendment chain. Do not overwrite the source corpus with the stale commemorative PDF or label it current. No judicial or external interpretive material was consulted for this comparison.


## 23 December 2026 — amendment source manifest and section 6 concordance

Created `lean/AMENDMENT_SOURCE_MANIFEST.tsv` with 18 ordered instrument records. It records Gazette identifiers/dates, official source URLs, source-verification status, commencement-source references and explicit hash status. The source manifest does not invent Act numbers where the Gazette title block does not print one. Hashes are all marked `NOT_COMPUTED`; the PDF binaries could not be acquired in the current working environment.

Created `lean/CURRENT_TEXT_SOURCE_RECONCILIATION.md`. The official DOJ amendment index lists eighteen enacted Amendment Acts and is dated 3 December 2026, but it is an index rather than a consolidated text. The DOJ chapter 1 HTML expressly says text as at 5 July 2021 and retains the old section 6 wording. The 2026 anniversary PDF ends at the Seventeenth Amendment. The Juta annotated Constitution PDF bears a 28 May 2025 download stamp and still marks the Eighteenth Amendment as pending proclamation. None of these is a demonstrated consolidated text incorporating the 2026 commencement record.

Created `lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`. It records the pinned historical wording, the two exact substitution instructions in Act 3 of 2023, and the resulting section 6(1) and 6(5)(a) text. The historical source remains unchanged.

Updated `check-amendment-register.py` to validate the 18-row source manifest, ordered unique IDs, HTTPS source URLs, honest hash status, and the distinct Eighteenth Amendment date facts. README now links to the manifest and concordances.

No Lean declaration or constitutional source transcription changed. The next audit tranche is exact binary source acquisition/hash recording, completion of commencement-instrument references, and provision-level concordance for the remaining 99 replay effects.


## 23 December 2026 — commencement scope cleanup and sections 155/157 lineage

Removed the remaining external commencement inference from the active amendment commencement audit: the Ninth Amendment Act has no express commencement clause, and its Gazette publication date is recorded without deriving an effective date from the Interpretation Act. Replaced the earlier Eighteenth Amendment legal-construction narrative with the distinct source facts only. Updated `SOURCE_BASELINE.md` so the post-Eighteenth-Amendment section 6 wording is treated as a textual state, not an independently reasoned current-law conclusion. The amendment register's Eighteenth Amendment entry now follows the same source-only method.

Added `lean/SECTION155_157_THIRD_TO_TWELFTH_CONCORDANCE.md`. It traces the Third Amendment's insertion of section 155(6A) and substitution of section 157(4), then the Twelfth Amendment's express deletion of section 155(6A) and section 157(4)(b), while keeping section 157(4)(a) distinct. This is a provision-level historical text chain, not an interpretive analysis.

README now links all three concordance/source-reconciliation documents. No source transcription or Lean declaration changed. Integrated CI remains pending.


## 23 December 2026 — Fourth and Fifth Amendment concordance

Added `lean/SECTION49_108_221_FOURTH_FIFTH_CONCORDANCE.md`. It maps the Fourth Amendment's substitution of s 108(2) and insertion of Schedule 3 Part B item 3, and the Fifth Amendment's substitution of s 49(2) and s 221(1)(a). The concordance records the 90-day election timing, express before/after-expiry proclamation wording, the equal-surplus NCOP delegate allocation rule, and deletion of the full-time membership requirement for the FFC chair and deputy chair.

Re-opened the official Gazette PDFs for Act 3 of 1999 (GG 19862) and Act 2 of 1999 (GG 19861). The source manifest now marks both URLs and document identities verified. Both Acts contain short-title sections but no express commencement clause; the manifest records Gazette publication and the DOJ historical chronology separately without deriving a commencement date from external legislation. The same no-express-commencement treatment is recorded for the Second and Third Amendment Acts.

Updated the audit plan and README links. No Lean declarations or pinned source transcriptions changed. The next tranche remains exact text-to-Lean alignment and the remaining amendment-effect concordances.


## 23 December 2026 — validator verification

The amendment source-manifest validator initially failed because its CSV delimiter was emitted as a two-character escaped string rather than a tab. The failure was caught in integrated CI, corrected, and rerun. Integrated Lean workflow [51360528533](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51360528533) passed on commit `3360377f2f400dd9a498d078de9deaa19d0d4212`: all 37 build targets passed; the new 18-row source manifest validated; and the existing 101-effect amendment replay validated.

A final validator status message was then aligned with the text-only scope. Its follow-on CI is pending on commit `17d9fa8c84d15f26e8b64eb5b696deb8417e6270`. The manifest's source hashes remain explicitly uncomputed.


## 23 December 2026 — Sixth-to-Eleventh Amendment concordance tranche

Added lean/SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md after opening the six official DOJ Gazette PDFs for Acts 34/2001, 61/2001, 18/2002, 21/2002, 2/2003 and 3/2003. The instrument-target inventory covers the Sixth Amendment's sections 51, 52, 54, 58, 64, 86, 93, 110, 111, 128, 167, 168, 174, 175, 176, 178 and 230A, plus Schedules 2, 3 and 6; the Seventh Amendment's financial/Bill provisions in sections 73, 77, 120, 163, 216, 217, 221, 226, 228 and 230; the Eighth Amendment's sections 157 and Schedule 6A; the Ninth Amendment's sections 61, 62 and Schedule 3 Part B item 3; the Tenth Amendment's sections 46, 47, 105 and 106, Schedule 6A/Schedule 6B lineage and 1993 Constitution Schedule 2; and the Eleventh Amendment's sections 76, 100, 103 and 139.

The concordance explicitly records two important historical-text dependencies: (1) Sixth Amendment Schedule 6 item 16(7) contains office-holder transition, continuation of specified rules and a reference rule; (2) the Eighth Amendment's municipal Schedule 6A becomes Schedule 6B when the Tenth Amendment inserts a distinct Schedule 6A for national/provincial legislatures. The Seventh Act's staggered commencement and the Tenth/Eleventh Acts' proclamation-based commencement remain open for instrument-level verification. The Sixth Act's commencement sentence and the Eleventh Act OCR/section-numbering issue are flagged for page-image verification.

No exact-text equality tests or Lean declarations were added; no pinned source text was modified. Source hashes remain NOT_COMPUTED. The audit document and README were updated to link the new concordance. Latest known CI on the prior milestone commit 55765b1b275c5e8602e27b4aa353ae253d185af7 passed: Lean run 51360821770 and deployment run 51360823105. This new documentation commit still requires CI.


### Source-image verification correction — Sixth and Eleventh Amendments

Inspected the final page image of the Sixth Amendment Gazette. Section 21 contains only the short title; despite the compound heading “Short title and commencement”, no commencement sentence appears. Corrected A06 in AMENDMENT_SOURCE_MANIFEST.tsv to record no express commencement clause and to keep the Gazette publication date and DOJ chronology entry separate. This supersedes the earlier provisional note that a commencement sentence still needed checking.

Inspected the Eleventh Amendment Gazette page images. The s 100 amendment is expressly section 2; the OCR omission of the numeral is corrected in the concordance. The section 139 substitution is section 4 and the Act's proclamation clause is section 5. These page-image checks remove the earlier numbering uncertainty. No external commencement inference has been introduced.


## 23 December 2026 — Seventh, Tenth and Eleventh Amendment commencement instruments reconciled

- Located the two Seventh Amendment commencement instruments and recorded their distinct section coverage: Proclamation R32 of 2002, GG 23364 (26 April 2002), for sections 1–3, 5–6 and 8–10; Proclamation 77 of 2003, GG 25792 (1 December 2003), for sections 4 and 7.
- Located Proclamation R22 of 2003, GG 24698 (20 March 2003), fixing commencement of the entire Tenth Amendment on 20 March 2003.
- Located Proclamation R53 of 2003, GG 25206 (11 July 2003), fixing commencement of the entire Eleventh Amendment on 11 July 2003.
- Updated the amendment source manifest with proclamation references, exact commencement scope and Gazette identities. Updated the Sixth-to-Eleventh concordance and the governing Constitution text/amendment audit.
- Source limitation: the exact proclamation texts were cross-checked in Gazette transcriptions hosted by Wikisource. These are not official-domain hosted copies; original Gazette identifiers and operative words are recorded. Official-domain copies and binary source hashes remain open.
- No Lean declarations or pinned constitutional transcriptions changed. No judicial decisions, legal commentary or ordinary implementing legislation were consulted.
- Integrated Lean and deployment workflows for the preceding source-image tranche passed on commit `249eb9b872f20263d257a5198143b0b801e1f318`: runs [51364278849](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51364278849) and [51364280064](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51364280064). These runs predate this documentation update and do not verify the present commit.
- Next: expand the concordance to exact amendment instruction wording and source spans, then reconcile each target against the 101-effect replay and Lean declarations. Preserve the distinction between source transcription, amendment provenance, model coverage and proof status.


## 23 December 2026 — Eleventh Amendment exact-text and section 139 model correction

- Reconciled Act 3 of 2003 sections 1–4 against official Gazette 24744, printed pages 3–8, and replay effects A11-01 through A11-04.
- Added `lean/ELEVENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md` with Act-section, source-page/source-line, replay-row and Lean-declaration mapping.
- Found and corrected a semantic overbreadth in the section 139(5) model: dissolution now uses the exact trigger of inability/failure to approve necessary legislative measures; the non-dissolution implementation fallback now carries the constitutional extent limitation.
- Preserved the existing separate section 139 routes for ordinary intervention, exceptional dissolution, budget failure, financial crisis/admitted inability, seven-day notice and national fallback.
- No historical source transcription or replay row was rewritten. The correction changes the Lean model only; exact text-equality automation remains outstanding.
- Official Gazette source: https://www.justice.gov.za/legislation/acts/const11th-2003gg.pdf. Source hashes remain uncomputed.
- CI verification is required before this correction is marked verified.


The s 139(5)(b) and (c) predicates now have dedicated theorem anchors, and replay row A11-04 has been tightened to state the exact statutory trigger and extent limitation. The first corrective commit also contained a duplicate field declaration, detected during diff review and removed in the immediate follow-up commit before relying on CI. Final verification is against the latest `master` head only.


**CI correction note:** the first proof-bearing build identified an incorrectly applied negation hypothesis in the new section 139(5)(b) theorem. The contradiction branch has been corrected to apply the branch's negation to the supplied dissolution proof. The replay-row operation/status columns were also checked and restored to their canonical TSV positions before this final verification run.


## Verification — 23 December 2026

The corrected model, proof anchors and aligned A11-04 replay row passed the integrated Lean workflow [51368108271](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368108271) on commit `d4e45f6ca40c5d372973189aefb4f6fa129a534a`. All 37 build jobs completed successfully; the repository guards, including the amendment-register and exact remediation-queue checks, passed. The existing unrelated unused-variable warning in `Rights/Detailed.lean` remains non-fatal. Deployment workflow [51368109503](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368109503) passed its pre-check; the deploy job was skipped because `master` is not an authorised deployment branch. No publication is claimed.


## 23 December 2026 — Thirteenth Amendment exact-text tranche

- Audited Act 23 of 2007, section 1(a)–(b), against official Gazette 30597, printed page 2, and the original Schedule 1A inserted by section 4 of the Twelfth Amendment Act.
- Confirmed the two formal substitutions and compared their exact map-reference payloads: Eastern Cape = Schedule 1 Map 3 plus Schedule 2 Maps 6–11; KwaZulu-Natal = Schedule 2 Maps 22–32, with no Schedule 1 map reference. Both lists are identical to the Twelfth Amendment originals.
- Added `lean/ELEVENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md` in the previous tranche; this increment adds `lean/THIRTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md` with Gazette page/source spans and replay/Lean mapping.
- Added `thirteenth_amendment_exact_schedule1a_replacement_payload` to prove the exact map-reference payload.
- Tightened A13-01/A13-02 replay descriptions and source references to the two official Gazette instruments. This amendment-text audit does not use judicial decisions or explanatory memoranda as sources.
- The official PDF's text extraction contains an OCR artefact (“Ma” for “Map”) at the Eastern Cape Map 11 entry; the official page image confirms “Map No. 11”.
- Full clause-level text equality and source-binary hashes remain outstanding. Exact-head Lean CI is required before this increment is marked verified.


**Scope correction following CI review — 23 December 2026:** the A13 amendment-register guard was found to require judicial-history and Bill-memorandum material even though the formalisation audit is restricted to constitutional and amendment texts. Removed those ancillary requirements from `check-amendment-register.py`, removed the corresponding non-textual auxiliary structures from `Schedules.lean`, and cleaned the A12-05/A13 replay history and source references. The statutory map-reference comparison remains fully checked against the Twelfth and Thirteenth Amendment Acts. The failed run [51369291144](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51369291144) had a successful 37-target Lean build; its failure occurred in the amendment-register guard after that build, because of the out-of-scope assertions. Exact-head CI must rerun after this scope correction.


## 23 December 2026 — Fourteenth/Fifteenth Amendment exact-text tranche

- Reconciled Fourteenth Amendment Act sections 1–7 and Fifteenth Amendment Act sections 1–6 against their official Gazette PDFs, mapping every operative section to source line spans, replay rows and existing Lean declarations.
- Verified official Proclamation R21/2009 (GG 32130) and R22/2009 (GG 32130) independently fix 17 April 2009 as the commencement date for the respective entire Acts; added direct official proclamation PDF URLs to the source manifest and replay rows.
- Preserved the distinction between national/provincial Schedule 6A (repealed by the Fourteenth Amendment) and municipal Schedule 6B (repealed by the Fifteenth Amendment), despite their same-day commencement.
- Preserved the Fifteenth Amendment's literal removal of the “Subject to Schedule 6A” qualification in section 157(1); did not silently correct it to Schedule 6B.
- Added `lean/FOURTEENTH_FIFTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md` with complete Act-section/source-span/replay/Lean mapping.
- Existing Lean predicates remain structural abstractions; exact clause equality and source-binary SHA-256 checks remain outstanding.


## 23 December 2026 — Sixteenth Amendment exact-text tranche

- Reconciled section 1(a)–(b) of the Sixteenth Amendment Act against official Gazette 32065, PDF page 1, lines 19–30. It substitutes only two Schedule 1A map references: Gauteng Map 4 and North West Map 5, both from Notice 1998 of 2005 to Notice 1490 of 2008.
- Confirmed the map numbers remain unchanged; the constitutional amendment changes the external notice reference and does not itself contain map geometry.
- Verified commencement from official Proclamation R20/2009, Gazette 32091 of 2 April 2009: 3 April 2009 for the entire Act. Added the official proclamation PDF to the source manifest.
- Added sixteenth_amendment_exact_map_reference_payload and lean/SIXTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md.
- The preceding A13 scope-correction/A14–A15 tranche passed exact-head CI: [run 51370405783](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51370405783) on commit a4e40705988ca200a4e0729dea0b94b476890927. The Lean build and amendment-register/source checks passed. This run does not verify the present A16 increment.
- Full Schedule 1A clause equality and source hashes remain outstanding.


## 23 December 2026 — Seventeenth Amendment exact-text tranche

- Reconciled Act sections 1–10 against official Gazette 36128 and mapped all eleven replay effects A17-01–A17-11 to printed Gazette PDF source spans and the corresponding field in SeventeenthAmendmentJudicialRestructuring.
- Section 11 is recorded separately as short-title and proclamation-based commencement. The DOJ consolidated amendment table identifies Proclamation R35 in GG 36774 (22 August 2013) and records 23 August 2013 commencement; the official proclamation binary remains to be retrieved and hashed.
- Added `lean/SEVENTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`. The existing Lean structure is a summary predicate set, not a verbatim transcription; multi-part sections 166, 167, 168, 169 and 175 require finer-grained predicates and exact text tests.
- The Sixteenth Amendment increment passed exact-head Lean CI: [run 51370984406](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51370984406) on commit `45fa3c120681fa2c73220d773bad8ed73e0c99e6`. All 37 build targets and repository amendment/source guards passed. Deployment workflow [51370986249](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51370986249) is subject to its own pre-check and deployment gating; no deployment claim is made here.


## 23 December 2026 — Seventeenth Amendment section 167 refinement and Eighteenth Amendment exact-text checks

- Confirmed the previous Seventeenth Amendment commit `77ce33e32398f80b0b39061c4499a2079639d4a2` passed exact-head CI: [run 51371382206](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51371382206), including the complete 37-target Lean build and repository guards.
- Added `SeventeenthAmendmentSection167`, separating highest-court status, constitutional-matter jurisdiction, leave threshold elements, final jurisdiction determination, the three constitutional-validity categories, and the three originating-court invalidity-confirmation categories. Added theorem `seventeenth_amendment_section167_exact_conditions` exposing all thirteen propositions.
- Added `official_languages_exact_eighteenth_amendment_order`, proving the complete twelve-language list exactly as ordered in Act 3 of 2023, and `eighteenth_amendment_section6_5_a_exact_duty_groups`, exposing promotion and condition-creation duties for both language groups.
- Reworked the Eighteenth Amendment commencement ledger to distinguish signature (26 March 2026), Gazette publication (26 June 2026), Erratum publication (2 July 2026), the proclamation's words “with immediate effect”, and the DOJ index's 26 March entry. No effective date is inferred where the proclamation does not print a calendar date.
- Added source-specific details to `lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`.
- Remaining: exact string/punctuation equality for section 6(5)(a), source PDF hashes, and finer-grained models for Seventeenth Amendment sections 166, 168, 169 and 175.


## 23 December 2026 — Seventeenth Amendment clauses 166, 168, 169 and 175 refined

- Added `SeventeenthAmendmentSections166168169175`, separating 23 conditions across the four remaining multi-part replacements.
- Added `seventeenth_amendment_sections166_168_169_175_conditions`, which exposes every proposition in the change-set.
- Source mapping is recorded in `lean/SEVENTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`, with official Gazette line spans 35–40, 59–65, 66–88 and 106–113 respectively.
- This refinement increases structural granularity but does not claim verbatim text or complete semantic formalisation. Exact source-string checks and review of modal terms/exceptions remain outstanding.


## 23 December 2026 — Eighteenth Amendment guard compatibility correction

- Exact-head Lean compilation for commit `f7192ec747b8de378167ad776d567ea57db97221` succeeded across all 37 targets, including the new Eighteenth Amendment exact-list/duty theorems and the Seventeenth Amendment section 167 refinement. The overall workflow failed only in the amendment-register guard because the commencement status field was expanded beyond its stable canonical value.
- Restored the guard's required canonical commencement-status field while retaining the additional signature/publication/erratum/immediate-effect detail in the separate provenance field. Preserved the replay's canonical unresolved date token and added the no-external-interpretation boundary to the remaining-work field.
- This is a metadata compatibility correction, not a change to the legal evidence or Lean model. A fresh exact-head run is required.


## 23 December 2026 — Eighteenth Amendment literal payload equality and replay guard repair

- Fixed the exact-head failure in the amendment replay guard: A18 `remaining_work` now explicitly records that commencement remains unresolved, while preserving the required prohibition on judicial/external interpretation. The previous wording had the word `judicial` but omitted the guard's required word `commencement`.
- Added literal Lean `String` payloads and reflexivity theorems for both Eighteenth Amendment replacement clauses: `eighteenth_amendment_section6_1_exact_source_text` and `eighteenth_amendment_section6_5_a_exact_source_text`.
- The section 6(5)(a) payload preserves the em dash, line breaks, source indentation, punctuation, subparagraph markers and square-bracketed deletion marker as printed in GG 49041. The source's outer quotation marks are excluded by definition.
- Extended the amendment-register guard to require both exact-source theorem names.
- Updated the Eighteenth Amendment concordance and replay rows. Exact-head CI rerun is pending.
- Remaining provenance work: original Gazette binary SHA-256 values, plus independent automated comparison of the authored Lean payloads against text extracted from the official PDF. The execution environment could not retrieve binary PDFs directly, so no hash has been invented or marked verified.


## 23 December 2026 — Seventeenth Amendment exact replacement-payload register

- Added an ordered Lean `List String` covering eleven replacement/insertion payloads across Act sections 1–10: s165(6); s166(c),(e); s167(3),(5); s168(3); s169; s170; s172(2)(a); s173; s175; and s178(1)(k).
- Added theorem `seventeenth_amendment_exact_replacement_payloads` proving exact equality with the authored ordered literal list.
- Retained square-bracketed deletion text and internal line breaks from the Gazette. Outer quotation delimiters and layout indentation are excluded and documented.
- Added the theorem to the amendment-register CI guard.
- Independent extraction comparison against the official PDF and SHA-256 acquisition remain outstanding; no claim of binary verification is made.


## 23 December 2026 — Reproducible official-source hash retrieval

- Added `lean/scripts/hash-amendment-sources.py` to retrieve official Act PDFs and official commencement PDFs linked in the source manifest, reject non-PDF responses, calculate SHA-256 and emit a tab-separated result file.
- Added `.github/workflows/amendment-source-hashes.yml`, triggered only when the hash utility, workflow or source manifest changes (or manually), and configured it to preserve the result file as a workflow artifact.
- The hash workflow will report inaccessible sources without inventing hashes or failing the ordinary Lean build. Manifest hashes will only be populated from verified PDF results.


## 23 December 2026 — Primary-source SHA-256 tranche 1

- The dedicated GitHub Actions hash workflow retrieved and PDF-signature-verified all 18 official Amendment Act PDFs. SHA-256 values are now populated in `AMENDMENT_SOURCE_MANIFEST.tsv` with status `SHA256_VERIFIED_2026-12-23`.
- It also retrieved and hashed five commencement/erratum PDFs: A14 Proclamation R21; A15 Proclamation R22; A16 Proclamation R20; A18 Proclamation 321; and A18 Erratum 324. Values are recorded in `AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv`.
- The A17 Proclamation R35 URL previously recorded in the manifest returned HTTP 404. The DOJ notice index exposed the correct official PDF URL; the manifest and A17 concordance now use that corrected URL. Its hash remains pending the next hash workflow run.
- Hash workflow run [51375827484](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51375827484) reported 23 verified PDFs and one failed retrieval (the obsolete A17 URL). No hash is recorded for the failed URL.
- Exact-head Lean CI for `3fd6e6396d1c62990ba07f71efcc7e937bf7756e` passed all 37 build targets and all repository guards: [run 51375827696](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51375827696).


## 23 December 2026 — Hash-register validation guard

- Extended `check-amendment-register.py` to require all 18 Act PDF SHA-256 entries to be present and well-formed.
- Added validation of the six-row commencement/erratum hash register, including source-kind identity, PDF URLs, 64-character hexadecimal hashes and explicit pending status where a hash has not yet been retrieved.
- The A17 R35 official PDF URL is corrected; its hash is awaiting the follow-up retrieval workflow.


## 23 December 2026 — A17 Proclamation R35 source URL refinement

- The corrected DOJ R35 PDF is readable through the `www.justice.gov.za` host variant and confirms the operative commencement date of 23 August 2013 in GG 36774.
- The non-`www` host timed out in the hash runner; updated the source manifest and commencement hash register to the `www` URL for the next retrieval attempt.
- No commencement-date change; only the source URL host variant changed.


## 23 December 2026 — Fourteenth to Sixteenth Amendment literal payload tranche

- Added a 16-entry Lean source-payload register for selected A14, A15 and A16 replacement/insertion/repeal text.
- A14 coverage: sections 61(2), 62(3), 105(1), 106(3), Schedule 3 Part B items 3 and 4, and Schedule 6A repeal.
- A15 coverage: sections 46(1), 47(3), 157(1), 158(3), and Schedule 6B repeal. The A15 section 157 text deliberately preserves its printed Schedule 6A reference.
- A16 coverage: old/new map reference strings for Gauteng Map 4 and North West Map 5.
- Added theorem `fourteenth_fifteenth_sixteenth_exact_source_payloads` and made the amendment-register CI guard require it.
- The A14 Schedule 3 item 3 text was checked against the official Gazette page image to resolve OCR punctuation. The theorem proves equality to the authored literal register; independent PDF extraction automation remains outstanding.


## 23 December 2026 — Complete official amendment PDF hash tranche

- The follow-up hash workflow [51377314203](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51377314203) retrieved and verified **24 of 24 official PDFs**, with zero retrieval failures: all 18 Amendment Acts plus six commencement/erratum instruments (A14 R21, A15 R22, A16 R20, A17 R35, A18 R321 and A18 Erratum 324).
- A17 Proclamation R35 SHA-256: `a9f8214849e0bf5662615cfdb89f338d0eafb23b1b45f3e09a511a76dce0a6cf`. Its hash is now recorded in `AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv`.
- Upgraded the CI guard so no pending commencement/erratum hash is accepted.
- The A14/A15/A16 exact-payload register contains 16 entries; the Lean equality theorem is included in the current build tranche.


## 23 December 2026 — Exact-head audit verification

- Exact-head Lean workflow [51378343625](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51378343625) passed: all 37 build targets and every repository guard succeeded on commit `423a51fe39d97499349fe77f4f8b7a7303d66e9e`.
- The amendment-register guard verified all 18 Act PDF hashes and all six commencement/erratum PDF hashes. The dedicated source-hash workflow [51378343706](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51378343706) independently reported 24 verified, zero failed.
- The new A14/A15/A16 16-entry payload theorem compiled and is required by the amendment-register guard.
- Corrected the checker success message so it reports all six commencement/erratum hashes verified rather than suggesting unresolved hashes remain.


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


## 23 December 2026 — Section 20 citizenship protection

- Added a citizen-indexed Lean prohibition separating existing citizenship status from the prohibited deprivation act, with a theorem projecting the prohibition for every citizen.
- Added the section 20 clause audit and remediation-queue entry, sourced to `en/02.md:109`.
- Coverage remains PARTIAL/OPEN/HISTORICAL_SOURCE_ONLY. Acquisition, renunciation, statutory loss/deprivation, current Citizenship Act reconciliation, precedent, remedies and application remain outstanding.
- Exact-head Lean CI is pending; no build-success claim is made.


## 23 December 2026 — Section 21 movement and residence rights

- Added a six-component Lean catalogue preserving source order and proving distinctness.
- Modelled the holder distinction: movement and departure rights for everyone; entry, remaining, residence within the Republic and passport rights for citizens.
- Added the Chapter 2 audit and remediation-queue entries against `en/02.md:113–116`.
- Coverage remains PARTIAL/OPEN/HISTORICAL_SOURCE_ONLY pending citizenship, immigration, passport and travel-law reconciliation, doctrine, limitations, remedies and application. Exact-head CI is pending.


## 23 December 2026 — Section 22 vocational freedom

- Added a citizen-indexed free-choice guarantee for an open vocation type, with trade, occupation and profession represented as three distinct categories.
- Kept the permissive legal-regulation limb for practice separate from the constitutional freedom to choose.
- Added Chapter 2 audit and remediation-queue entries against `en/02.md:120`.
- Coverage remains PARTIAL/OPEN/HISTORICAL_SOURCE_ONLY pending current licensing, labour and professional-regulation law, constitutional limitation analysis, precedent and application. Exact-head CI is pending.


## 23 December 2026 — Exact-head CI failure diagnosis and correction

- Retrieved workflow 51396477259 and its complete job log for commit `78b01dbeaf5694035f32ace1a311c7f4d40be0c2`.
- The Lean build itself **succeeded across all 37 targets**, including `SouthAfricaConstitution.Rights`; the Section 17 proof errors described in the preceding hand-off were not present in this run.
- The workflow failed afterwards in `check-chapter2-clause-audit.py`: three clause rows (section 8(3)(a), 8(3)(b) and 8(4)) described their clause-specific models but omitted the mandatory disclosure that wider section-level dependencies remain. The first reported failure was the section 8(3)(a) row.
- Corrected those three operative-assessment entries in both `CHAPTER2_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`. No coverage status was promoted; all remain PARTIAL / OPEN / HISTORICAL_SOURCE_ONLY.
- Exact-head CI must be rerun against the resulting master head. This documentation/guard correction does not complete the substantive Section 8 analysis or the Constitution.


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


## 23 December 2026 — Schedules 4–5 constitutional-character formalisation

- Added a four-way typed classification distinguishing Schedule 4 Part A concurrent national/provincial competence, Schedule 4 Part B local-government matters under section 155, Schedule 5 Part A exclusive provincial competence subject to section 44(2), and Schedule 5 Part B local-government matters within the provincial framework.
- Added machine-checked classification theorems and a pairwise-distinctness proof; the four Schedule parts can no longer be treated as interchangeable catalogues in the formal model.
- Added the five enumerated section 44(2) Schedule 5 national-intervention grounds, a duplicate-free five-element list, and a gateway structure requiring a Schedule 5 matter, enacted national legislation and an established constitutional ground before the model accepts the intervention.
- Linked all 83 Schedule 4/5 Part A/B audit entries to the relevant classification theorem; Schedule 5 Part A entries additionally reference the section 44(2) intervention model.
- **No completion inflation:** these 83 audit entries remain PARTIAL because item-specific scope, exclusions, institutional allocation, statutory interfaces and interpretation are not yet fully modelled. The 1,555 OPEN numbered-clause remediation entries across Chapters 1–13 have not been reduced by this increment; the schedule audit is a separate register. This is substantive formalisation, but not completion of those 83 schedule items or of the Constitution.
- Verification: Lean workflow 51404381703 passed on code commit `10ff166e307d8c9cb6a42d0df8ad6a3d5f631b35`; exact-head Lean workflow 51404443291 passed on audit-linkage commit `a1eb6c45a4c876afba0e615a6d2c62d189e95ca8`.


## 23 December 2026 — Express scope limits in Schedules 4 and 5

- Added a typed catalogue of eleven express scope boundaries appearing in the Schedule 4/5 functional-area descriptions or their incorporated constitutional qualifications: international/national airports; lotteries and sports pools; tertiary education; national archives, libraries and museums; professional veterinary regulation; national shipping; and the Chapter 11, section 192 and Chapter 12 qualifications.
- Added a scope-assessment model separating positive description, express exclusion and the conclusion that a concrete matter falls within a listed competence. The model proves that a matter within an express exclusion cannot simultaneously be treated as within the listed competence.
- Added explicit membership proofs for the airport, gambling, education, cultural-institution, veterinary, harbour, police, provincial-media and traditional-leadership boundaries.
- Linked the relevant Schedule 4/5 audit rows to these declarations. These entries remain subject to further legal interpretation and statutory-interface analysis; the proofs formalise the express textual boundaries, not every possible competence dispute.
- Exact-head Lean verification passed on commit `5c898c0f4adb876f13c2a340e2e1a2fc2de4e3b2`: [workflow 51405319119](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51405319119).


## 23 December 2026 — Chapter 7 section 156(3)–(4) semantic refinement

- Refined section 156(3)'s temporary by-law-validity rule so it applies only where the by-law conflicts with the higher-sphere legislation **and** that legislation is inoperative under section 149. Mere inoperability, without the specified conflict, no longer suffices.
- Added a theorem projecting temporary validity when both constitutional predicates hold, plus a countermodel proving that inoperability without conflict does not entail temporary by-law validity.
- Added a section 156(4) countermodel showing that the mandatory assignment duty is not triggered when municipal administrative capacity is absent. The existing implication is retained: section 156(4) says government **must assign** when all three constitutional conditions are met. No permissive-power interpretation has been introduced.
- The new countermodels preserve the distinction between a conditional constitutional duty and facts that do not satisfy its trigger. No Chapter 7 clause is promoted to complete by this increment.
- Lean verification for the first code commit is in progress; exact-head verification of the subsequent section 156(3) refinement remains pending.


## 23 December 2026 — Section 139(2)–(3): intervention oversight and dissolution safeguards

- Added a separate subsection 139(2) model for the subsection (1)(b) assumption-of-responsibility route. It requires written notice to the responsible Cabinet member, the relevant provincial legislature and the NCOP within 14 days after intervention begins.
- Formalised the two independent termination controls: Cabinet-member disapproval or non-approval by day 28, and NCOP disapproval or non-approval by day 180. Continuing interventions require regular NCOP review; recommendations remain permissive.
- Added a distinct subsection 139(3) dissolution model: immediate written notice to all three recipients; effectiveness only 14 days after the Municipal Council receives notice; and prevention of effectiveness where the Cabinet member or NCOP sets the dissolution aside before expiry.
- Added projection theorems for the notice recipients, deadlines, termination triggers, continuing review and dissolution standstill.
- Corrected the earlier broad section 139 structure only by adding a more exact, independently testable model; its older aggregate predicate remains under review and is not treated as proof of full section 139 coverage.
- Authoritative source: Department of Justice and Constitutional Development, Constitution, section 139(2)–(3), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: `3ecf0019753b4da53b68682fcdc7cbf875a7cbbe`. Exact-head CI result is pending; no successful build is claimed in this entry.


## 23 December 2026 — Section 139(4)–(8): budget and financial intervention safeguards

- Added a mandatory-intervention rule for municipal failure or inability to approve a budget or revenue measures necessary to give effect to it. Dissolution remains a route rather than an unconditional requirement; if used, an administrator and temporary budget/revenue measures are required.
- Added the distinct financial-crisis trigger in section 139(5): a municipal financial crisis plus a serious or persistent material breach concerning basic services or financial commitments, or an admission of inability to meet the relevant obligations/commitments.
- Formalised the mandatory recovery plan, its national-legislation preparation requirement, and the limitation that it binds municipal legislative and executive authority only to the extent necessary to solve the financial crisis.
- Modelled the two alternative implementation paths: failure to approve necessary recovery measures entails dissolution, an administrator and temporary measures; where the Council is not dissolved and the municipality cannot or does not implement the plan, the provincial executive assumes implementation to the necessary extent.
- Added section 139(6)'s seven-day written-notice deadline and all three recipients; section 139(7)'s mandatory national substitution when provincial intervention powers are not or inadequately exercised; and section 139(8)'s permissive national legislative competence.
- These additions are separate clause-level structures; the older aggregate ProvincialMunicipalIntervention predicate is not treated as a substitute for the refined route-specific models.
- Source: Department of Justice and Constitutional Development, Constitution, section 139(4)–(8), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 538d4863fc1c49082fc55643b13f45ee6ac09c9f. Exact-head CI result pending.


## 23 December 2026 — Section 139(8) legislative competence refinement

- Replaced the initial proposition-shaped placeholder with a typed two-subject catalogue: regulation of section 139 implementation generally, and regulation of the processes established by the section.
- Proved both subjects are within the constitutional permission. This models the scope of the power without asserting that Parliament has enacted any particular implementing legislation.
- Code commit: aa9e927434214bce75edab149d149c4662aba38d. Exact-head Lean CI pending.


## 23 December 2026 — Section 139 audit reconciliation and CI repair

- Linked the refined section 139(2)–(8) structures and theorem anchors to the corresponding subsection and paragraph rows in the Chapter 6 clause audit. All affected rows remain PARTIAL; the new models do not claim full doctrinal or application-level completion.
- The first full CI run after the section 139 additions compiled all 37 Lean build targets successfully, including LocalGovernment.lean. The workflow then failed in the independent Chapter 7 audit validator because the section 156(3) row's coverage-class and declaration fields had been transposed.
- Restored the section 156(3) coverage class to PARTIAL and retained its model declarations in the declaration field. This is a data-integrity repair to the audit, not a change to section 156's legal model.
- The exact-head CI after this repair is pending.
- Audit commit: 06b2b3dbe434f3ad9d85eb3020f1f250e99b8c30.


## 23 December 2026 — Chapter 7 section 159: election cycle and continuity

- Added explicit theorem extraction for the five-year maximum Council term.
- Added explicit theorem extraction for the 90-day election deadline when a Council is dissolved or its term expires.
- Added a valid countermodel for the section 139 dissolution exception: the ordinary caretaker-continuity condition does not force a dissolved Council to remain competent until its successor is declared.
- Removed a non-substantive placeholder theorem during review; only the substantive extraction theorems and countermodel remain.
- Updated the three section 159 audit links to point to the actual Lean declarations.
- The clause records remain PARTIAL. These results prove consequences of the encoded predicates; they do not independently establish all statutory triggers, interpretive questions, source currency or factual application.
- Lean verification was initiated for the code changes; the audit-only commit's exact-head workflow status is not yet confirmed.


## 23 December 2026 — Section 139 semantic countermodels

- Added an explicit countermodel in which a municipal budget-approval failure triggers provincial intervention without dissolving the Municipal Council. This demonstrates that dissolution is an available route, not an automatic consequence of every subsection (4) intervention.
- Added a second countermodel with no section 139(5) financial-crisis trigger and no recovery plan, preserving the threshold conditions rather than treating any financial difficulty as sufficient.
- Both countermodels are machine-checked propositions over the route-specific structures; neither asserts facts about a real municipality.
- Code commit: 4b3f1999c7981a43fb009d17843165dee4a56e28. Exact-head CI pending.


## 23 December 2026 — Chapter 7 section 160(3)–(4): voting thresholds

- Added a concrete countermodel with ten Council members, six present, four votes in favour and two against.
- Proved that this vote satisfies quorum, attendance bounds and the ordinary majority-of-votes-cast rule.
- Proved that the same vote cannot validly pass a by-law because four affirmative votes do not constitute a majority of all ten Council members, even where the by-law notice and public-comment predicates are satisfied.
- Linked the countermodel and both proofs to the section 160(3) clause-audit entry. This makes the distinction between ordinary decisions and by-law decisions executable rather than merely descriptive.
- This is a model-level counterexample, not a finding about any actual municipal vote. The clause remains PARTIAL pending full source and legal review.
- Lean verification for the new code commit is pending; no success is claimed until the exact build result is available.


## 23 December 2026 — Chapter 7 section 162: enforceability of municipal by-laws

- Added two countermodels separating the two cumulative constitutional preconditions for enforcement: publication in the relevant provincial official gazette and public accessibility.
- Proved that gazette publication without public accessibility is insufficient for enforceability.
- Proved that public accessibility without gazette publication is likewise insufficient.
- Linked both countermodels to the section 162(1) and 162(3) audit records. The existing municipal-request/publication duty remains separately modelled.
- The clause records remain PARTIAL: the model does not decide the sufficiency of particular publication methods, accessibility in a concrete case, commencement, or the validity of any actual by-law.
- Lean verification for the new code commit is pending.


## 23 December 2026 — Section 146(5) precedence correction

- Corrected the formal meaning of section 146(5): provincial legislation prevails when neither subsection (2) nor subsection (3) applies. It is not simply the negation of national legislation prevailing.
- Separated substantive national-precedence grounds from the additional NCOP approval condition in subsection (6), including the deemed-approval rule after 30 days without a decision.
- Added a countermodel for an Act-based national law with a substantive subsection (2) ground but no NCOP approval and no deemed approval. In that case the model proves neither national precedence nor subsection (5) provincial precedence; lack of approval alone does not manufacture the latter.
- Linked the correction and countermodel to the section 146(5)–(6) audit rows. All rows remain PARTIAL pending full doctrinal and application review.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(2)–(7), https://www.justice.gov.za/legislation/constitution/chp06.html.
- Code commit: da6d21edfb13a02a36a152891a79abc22761de33. The later section 139 countermodel namespace correction is in commit f886caed07c9583fb04e190b25f8ccb1e08d3c27; exact-head CI is pending.


## 23 December 2026 — Chapter 7 verification repair

- The section 160 concrete vote countermodel initially used a tactic not imported by this module; replaced it with kernel reduction using decide over the fully concrete structure.
- CI also exposed an earlier misplaced namespace terminator that left the section 139 countermodels outside the namespace containing their types. Moved the namespace terminator to the end of the module and removed a duplicate terminator.
- Reworked the section 159 countermodel proof to reduce the concrete record directly rather than relying on arithmetic automation over unreduced structure projections.
- Earlier failed CI results remain failures; they are not being relabelled as successful. A fresh exact-head build is required for the repaired source.


## 23 December 2026 — Reconcile both section 146 conflict models

- Applied the corrected subsection (5) distinction to the second, typed-ground conflict model as well: provincial precedence is determined by the absence of both subsection (2) and subsection (3) substantive grounds, not by merely negating national precedence after the NCOP approval test.
- Split that model's substantive grounds into explicit subsection (2) and subsection (3) predicates, preserving the countrywide-uniformity condition for subsection (2) and not imposing it on subsection (3).
- Linked both conflict models to the section 146(5)–(6) audit rows. The clause classifications remain PARTIAL.
- Code commit: 1d48878985099bd88cafcd6030491043b0a1adba; audit commit: 80d5309ca568faa48cd379d6bc74fe75eaea1c2f. Exact-head CI pending.


## 23 December 2026 — Chapter 7 section 158(1)(d): NCOP exception scope

- Reconciled the section 158 membership predicate against the current text published by the Department of Justice.
- Corrected the disqualification logic: the local-government NCOP representative exception applies to the NCOP-delegate disqualification only. It cannot excuse simultaneous membership of the National Assembly or a provincial legislature.
- Added a countermodel in which a person is an NCOP delegate representing local government and is also a National Assembly member; the model now correctly proves that the person remains ineligible for municipal Council membership.
- Linked the countermodel to the section 158(1)(d) audit record. The provision remains PARTIAL because statutory candidate conditions and case-specific eligibility are not exhaustively modelled.
- Authoritative text consulted: Department of Justice, Constitution, Chapter 7, section 158.


## 23 December 2026 — Section 158 membership and candidacy semantics corrected

- Source checked against the Department of Justice's current Chapter 7 text. The section 158(1)(d) proviso exempts only the NCOP-delegate disqualification for a Municipal Council member representing local government; it does not erase simultaneous National Assembly or provincial-legislature membership.
- Corrected the eligibility predicate to represent the three cases separately: National Assembly membership is disqualifying; NCOP delegate status is excused only for the specified local-government representative; provincial-legislature membership remains disqualifying.
- Corrected the section 158(2) candidate exception in parallel. A person still disqualified as a National Assembly member may fall within the permitted candidacy route even if they also represent local government in the NCOP; the previous combined predicate obscured that case.
- Added positive and negative countermodels for the NCOP exception and updated the clause-audit links.
- Updated the dependent section 158 proof projections to match the refined conjunction.
- The section remains PARTIAL: statutory limits/conditions on candidacy and concrete eligibility facts still require further modelling and legal review.
- Exact-head Lean verification for the latest code changes is pending.


## 23 December 2026 — Section 158(2): candidate eligibility boundary

- Added a concrete countermodel in which national legislation purports to permit candidacy, but the person is disqualified under section 47(1)(c), (d) or (e).
- Proved that the section 158(2) candidacy route does not override the section 158(1)(c) exclusion.
- Linked the proof to the section 158(2) audit entry. This distinguishes the four listed candidacy exceptions in subsection (2) from the separate categorical exclusion in subsection (1)(c).
- The model remains PARTIAL pending detailed statutory candidacy limits and conditions.


## 23 December 2026 — Section 139(7) national-substitution scope

- Tightened the national-substitution model: when provincial failure triggers national intervention, the model now requires the national executive to act in the stead of the province specifically under subsection (4) or (5), as the constitutional text directs.
- Added a separate theorem for the statutory route and linked it to the subsection (7) audit row.
- Source: Department of Justice and Constitutional Development, Constitution, section 139(7).
- Code commit: 0fe49ed8ae88d02549813020d43d33c9d74034f5; audit commit: 8eee318f76d85d9f00b5f0d45550b9ac0b855e96. Exact-head CI pending.


## 23 December 2026 — Section 146(6)–(7): referral prerequisite for NCOP approval

- Tightened both section 146 conflict models so approval and deemed approval are available only for a law actually referred to the NCOP.
- The 30-day deemed-approval period now requires referral, no NCOP decision, and expiry of the 30-day period after the Council's first sitting following referral.
- Added a theorem extracting the referral prerequisite and a countermodel showing that the passage of 30 days cannot create deemed approval for an un-referred law.
- Updated the section 146(6)–(7) audit links. The affected rows remain PARTIAL.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(6)–(8).
- Code commits: 9fdd319a9f0b26bd8ef8602146146307b7d77d6c and 75db78b47d119b3abfb47b39ac565598c0352392; audit commit: 38c8c20f6ec9a397a3069b8ecb152c63160f673b. Exact-head CI pending.


## 23 December 2026 — Chapter 7 vote-model correction and Lean repair

- Re-examined section 160(2)–(4) against the current Department of Justice text. Passing a by-law is expressly non-delegable under section 160(2)(a), so a by-law vote must be treated as a subsection (3)(b) matter requiring a supporting vote of a majority of all Council members; it cannot be represented as an ordinary subsection (3)(c) question.
- Corrected the earlier section 160 countermodel, which had incorrectly marked a vote as both passing a by-law and not concerning a non-delegable function. The ordinary-vote example is now explicitly an ordinary question, not a by-law. A separate attempted by-law passage uses the identical 6-present/10-member, 4-for/2-against ballot, correctly classifies it as non-delegable, and proves that it fails the all-members threshold. The notice and public-comment predicates are satisfied in the example, isolating the voting defect.
- Updated the Chapter 7 clause audit to link the separate by-law-attempt record. No completion status was promoted.
- Repaired the prior Chapter 7 Lean build failures: the concrete ordinary-vote proof now unfolds the relevant predicates before arithmetic reasoning; the candidate-eligibility proof supplies an actual proof of the candidacy premise; and the section 158(2) predicate is declared before its use.
- Source: Department of Justice and Constitutional Development, Constitution, sections 158–160, https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code repair commit: 18a4eb5650b5e7f5a08f07316519bf4fd70dfac2. Section 160 semantic correction commit: 30c22e0619caa61f05579825c912c1b7f30e8b11. Audit commit: 43cd224b5556e18fcac4525daf9e61e1a1b5c853. Exact-head Lean CI has not yet been returned; the earlier run 51408000195 failed before these repairs and is not evidence of the current build.


## 23 December 2026 — Section 146(5)–(8): NCOP approval scope and referral discipline

- Re-read the full current Department of Justice text of section 146(1)–(8), rather than relying on the earlier abbreviated model comments.
- Corrected both national/provincial conflict models so the subsection (6) NCOP-approval condition applies to either level's law when that law is made under an Act of Parliament or a provincial Act and seeks to prevail. The previous subsection (5) model had treated provincial precedence as independent of subsection (6); that was too broad for the text's phrase “a law”.
- Added proof anchors extracting the NCOP approval prerequisite for Act-based provincial-law precedence in both models. Subsection (5)'s substantive trigger remains the absence of both subsection (2) and subsection (3) grounds; subsection (6)'s separate approval gate is now also represented.
- Tightened the subsection (8) reasons-timing rule: the 30-day duty is now triggered by a rejected law that was referred to the NCOP, rather than by a free-standing rejection flag with no referral predicate.
- Updated the Chapter 6 audit entries for subsections (5), (6) and (8). These remain PARTIAL; this refinement does not purport to settle every interpretive question about which delegated instruments fall within “a law made in terms of” an Act or the relevant referral authority.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(1)–(8), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commits: 46a1bbd4622feb927db2284518b8cb39ebfdc450, 3b93fb5d6dc2521d342a4f172a76530a771093f8 and 47511e840763812f45be52dd00f684cfbfa7d33e. Audit commit: 4710cc4588ebf63f6c29f550445c0723f8416968. Exact-head Lean CI is not yet available; no successful build is claimed.


## 23 December 2026 — Section 149: encode the legal effect of precedence

- Found a one-sided section 149 model: it stated that inoperability could exist only while a conflict remained and after a court precedence decision, but did not encode the converse legal effect required by the text.
- Strengthened the rule so a court determination that one law prevails both prevents invalidation of the displaced law and, while the conflict remains, entails that the displaced law is inoperative.
- Added a theorem extracting that positive inoperability consequence, while retaining the converse guard that inoperability cannot persist after the conflict ends and cannot be asserted without a precedence decision.
- Updated the section 149 clause-audit link and operative-rule assessment. The clause remains PARTIAL pending case-specific conflict determination and broader legal review.
- Source: Department of Justice and Constitutional Development, Constitution, section 149, https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 39400da17d2460525bcac8cc58da0b6e512ff45f. Audit commit: 90562f2126268ece7298f5f4048c3689eefadc9d. Exact-head Lean CI is not yet available; no successful build is claimed.


## 23 December 2026 — Section 141 motion types and Chapter 7 parser repair

- Tightened section 141 so a no-confidence motion must have exactly one of the two constitutional targets: the Executive Council excluding the Premier, or the Premier. A motion with neither target or both targets is now rejected by the formal predicate.
- Added concrete countermodels for both malformed cases and a theorem extracting the exclusive-target condition. The distinct consequences remain: Council-only no confidence requires reconstitution; Premier no confidence requires the Premier and Executive Council to resign.
- Linked the new model and countermodels to both section 141 audit rows.
- The preceding exact-head Lean run (51409157413) reached the build and compiled the Provinces module, including the section 146 and 149 changes, but failed in LocalGovernment.lean because an obsolete duplicate documentation comment remained immediately before the replacement section 160 comment. Removed that parser defect; a fresh exact-head build is required.
- Code commits: db190a2fd465d84caf4d968dd18aee9241aa5cc5 (section 141 model) and 045c50640a122f1b68b05196dc91037bc2d875fa (Chapter 7 parser repair). Audit commit: 81540035f4633c68fe9af3a1144107fcb7b1a24b. Exact-head CI pending.


## 23 December 2026 — Chapter 6 audit-validator scope correction

- The full Lean build completed successfully with all 37 targets compiled in workflow 51409389224; the pipeline then failed at the Chapter 6 audit validator, not at Lean compilation. The failure identified Section139AssumptionNotice as missing because check-chapter6-clause-audit.py searched only Provinces.lean even though the section 139 notice/continuation structures and theorem anchors are correctly declared in LocalGovernment.lean.
- Corrected the validator to search all Lean source modules under SouthAfricaConstitution, preserving exact declaration-name checks while recognising the repository's cross-module formalisation layout. This avoids falsely treating a valid declaration in another domain module as absent.
- The same validator-scope defect caused the later runs 51409389224 and 51409451190 to fail after successful Lean compilation; those failures are not being reported as green.
- Validator fix commit: 1d0c9e11b0b59da866e278b73fa2e993fc068677. Exact-head Lean run 51409658270 and deployment run 51409659189 were queued when this entry was written.


## 23 December 2026 — Section 146 audit declaration correction

- After widening the Chapter 6 validator to the full Lean source tree, the next check correctly exposed a separate audit error: the section 146(8) row named a structure field as though it were a source-level declaration (`NationalProvincialConflictTest.lawReferredToNCOP`). The field is present in the structure, but Lean source declares it without that qualified string.
- Replaced the non-declaration field reference with the actual referral-prerequisite theorem `section146_ncop_approval_condition_requires_referral`. The subsection (8) reasons-timing theorem remains linked and now has the referral premise in its type.
- The latest run 51409658270 compiled all 37 Lean targets and passed source-baseline, index, ontology and Chapters 1–5 validators before reaching this Chapter 6 audit-reference defect. The corrected audit is committed in 3196a99b8f478388bd06faebfe22a019064ab9af; fresh exact-head CI is pending.


## 23 December 2026 — Section 125(3)–(4): capacity is a limit on authority, not a universal prerequisite

- Corrected an over-strong section 125(3) model that required a province to have administrative capacity for every Schedule 4/5 function. The Constitution limits the province's section 125(2)(b) executive authority to the extent that it has capacity; it does not require capacity to exist for every function.
- The revised predicate makes the exercise of section 125(2)(b) authority imply capacity, while allowing a valid scenario in which capacity is absent and the province does not exercise that authority. Added positive and negative countermodels for those two cases.
- Corrected section 125(4)'s timing model. The previous field described a dispute as being “referred within 30 days”; the constitutional text requires referral to the NCOP for resolution within 30 days after referral. The revised model records referral separately and measures the 30-day period as time to resolution after referral.
- Updated the Chapter 6 section 125 audit links and the operative-rule assessments for subsections (3) and (4). These remain PARTIAL pending further statutory and case-specific review.
- Source: Department of Justice and Constitutional Development, Constitution, section 125(3)–(4), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: ba35352470bdbb2d3ca4076d13c531ba4fef7d85. Audit commit: 5cae602778e4b93567ba59a37233a90db24b7b8f. Exact-head Lean CI pending.


## 23 December 2026 — Section 160(2)–(4): enforce the by-law/non-delegable link

- Tightened the by-law validity predicate so a proposed by-law passage must be classified as a subsection (2) non-delegable function, in addition to satisfying the all-members majority and section 160(4) notice/publication requirements.
- Added a theorem extracting that classification requirement and linked it to the section 160(3)–(4) audit records. This closes the remaining route by which a by-law could have been described as an ordinary question even though the separate validity predicate still imposed the stricter vote threshold.
- The ordinary-question countermodel remains distinct from the attempted by-law vote using the same ballot; no by-law is modelled as an ordinary-majority decision.
- Code commit: 782faf337ded89819ac72373317aed39df17a60c. Audit commit: d4044d075a6a33cc130952692e5aff6f74874f4e. Exact-head Lean CI pending.


## 23 December 2026 — Section 160 by-law classification proof repair

- The first build after strengthening the by-law predicate exposed one dependent proof projection in the concrete countermodel: after adding the explicit non-delegable classification conjunct, the proof still projected the old second conjunct as the numeric vote threshold.
- Corrected the projection to the threshold's new position. The underlying model and all other Lean targets compiled in the preceding run; this was a dependent proof repair, not a change to the constitutional rule.
- Code commit: ea75bce41845808a76ea54b84ee4a77f7de87250. Exact-head CI pending.


## 23 December 2026 — Section 146(6) audit field-reference cleanup

- The Chapter 6 validator now correctly scans the full Lean module tree, and the section 146(8) row no longer contains the invalid qualified-field reference. The next exact-head run exposed the same kind of invalid reference in the section 146(6) row for both conflict-model structures: structure fields are not standalone source declarations with qualified names.
- Removed those two field-name entries and linked the actual `section146_ncop_approval_condition_requires_referral` theorem instead. The model definitions for both NCOP approval conditions remain linked in the row.
- The preceding run compiled all 37 Lean targets and reached the Chapter 6 validator; it failed only on this remaining audit-reference issue. Audit fix commit: ab4f8cc055ebebfd02947aaf580539e142ab03a3. Fresh exact-head CI pending.


## 23 December 2026 — Remediation queue/audit parity restored

- The latest pipeline compiled all 37 Lean targets and passed the Chapter 6 clause-audit validator after the declaration-scope and field-reference corrections. It then found declaration-trace drift in the cross-chapter remediation queue, beginning with section 125.
- Reconciled the queue against the authoritative clause-audit records for all 13 chapters, updating the three fields the queue validator requires to remain exact: existing Lean declarations, unresolved gap and legal-currency status. Preserved each queue item's remediation instructions, completion gate and work status. Forty-seven queue rows were synchronized; the queue remains an inventory, not a completion claim.
- Queue synchronization commit: 1852a5aea94960751622958b42af4800d429b2dc. Fresh exact-head CI pending.


## 23 December 2026 — Section 130(3)–(4): removal threshold applies only to an actual removal

- Corrected the section 130(4) consequences model, which previously required a two-thirds vote even when no removal had occurred. The Constitution attaches the threshold to removal under subsection (3), and attaches the benefits/public-office bars only to an actual removal on serious-violation or serious-misconduct grounds.
- The revised predicate validates the legislature size and vote bounds, then conditionally requires the two-thirds threshold and the subsection (4) consequences only when removal occurs. The inability-to-perform-functions ground remains excluded from the subsection (4) bars.
- Added a valid no-removal countermodel with a below-threshold vote and an invalid actual-removal countermodel with the same vote count. Added a theorem extracting the conditional threshold.
- Updated section 130 audit links and synchronized all seven affected section 130 rows in the remediation queue.
- Source: Department of Justice and Constitutional Development, Constitution, section 130(3)–(4), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: b22da9238d717b79949f999bf3dfb992980406d0. Audit commit: b6c9120ecd91b4845b9ec72ff1883517e61d76d5. Queue commit: 3be897b814f08cd2e23ef8a77652ac40e89ee26e. Exact-head CI pending.


## 23 December 2026 — Section 147(1)(c): bind the provincial-constitution route to section 146

- Found that OtherNationalProvincialConflict carried a section146ConditionsSatisfied field but never used it. The Schedule 4 provincial-constitution conflict rule only required a Boolean assertion that section 146 was applied, allowing the model to accept an application despite the section 146 conditions being unsatisfied.
- Corrected the validity predicate so a Schedule 4 conflict with a provincial constitution requires both satisfaction of the section 146 conditions and application of section 146 as though the affected constitutional provision were provincial legislation.
- Added separate theorem anchors for the conditions and application, plus a countermodel showing that a Schedule 4 conflict cannot validly claim section 146 application while its conditions are false.
- Updated the section 147(1)(c) audit row and synchronized all five section 147 rows in the remediation queue.
- Code commit: 0057dada2dc888745976af0fe70359873f849326. Audit commit: 309e94cd459d90b69b4d356dd1f528163da253ff. Queue commit: e114cbd1f81a293cc5430b6b06b33bd4d5c0144c. Exact-head CI pending.


## 23 December 2026 — Section 91: Minister appointment counts and Assembly status

- Found that CabinetComposition carried a ministersSelectedFromAssembly count but did not use it, while ministersAppointed was only a Boolean. The model therefore capped outside Ministers at two without reconciling the total number appointed against the Assembly/outside categories.
- Replaced the Boolean with an explicit total Minister count and require it to equal Ministers selected from the Assembly plus Ministers appointed from outside. The model also requires a non-empty Minister complement, while retaining the two-outside-Minister cap and Deputy President's Assembly-membership rule.
- Added a valid three-Minister example (two from the Assembly, one from outside), an invalid unreconciled-count countermodel, and an invalid three-outside-Minister countermodel. The section 91 audit now states that the Constitution supplies no total-Minister cap in this section; selection discretion and actual appointment facts remain open.
- Updated all eight section 91 audit rows and synchronized all eight corresponding remediation-queue rows.
- Code commit: 7c74e53d3e7679b417f74f684612ad68e6fd6f44. Audit commit: 1e80c7475bd7cf30a53db5c677ba5bd85c26a667. Queue commit: f7003b83a22eef5be1c999a46385be07f2b2a6b4. Exact-head CI pending.


## 23 December 2026 — Section 93: Deputy Minister appointment count and conditional accountability

- Replaced the section 93 model's incomplete count representation with an explicit total Deputy Minister count reconciled against appointments from the Assembly and appointments from outside it. The outside-Assembly category remains capped at two; zero Deputy Ministers remains a valid configuration because the President's appointment power is permissive.
- Corrected the subsection (2) accountability representation: the Constitution expressly applies that accountability duty to Deputy Ministers appointed from outside the Assembly, not indiscriminately to every Deputy Minister. The model now activates that duty only when the outside-appointment count is positive.
- Added a valid zero-appointment case, a valid mixed appointment case, an invalid count-mismatch countermodel, and an invalid three-outside-Deputy-Minister countermodel. Added the count-partition and conditional-accountability theorems.
- Updated all four section 93 audit rows and synchronized the corresponding remediation-queue rows.
- Source: Department of Justice and Constitutional Development, Constitution, section 93, https://www.justice.gov.za/constitution/chp05.html (accessed 23 December 2026).
- Code commit: 36bee8438cc6ef8e7f2305b5926dc21e83538056. Audit commit: 98e906f7cc81e37217d892107b6302e46693f384. Queue commit: 06232330962d9c3f19a307c10f34724bee29ab2d. Exact-head CI pending.


## 23 December 2026 — Section 100(2)(b): NCOP disapproval terminates intervention

- Found a temporal loophole in the section 100 intervention predicate: it prohibited continuation after NCOP disapproval only while the model's current elapsed-day count was still at or below 180. That allowed a previously disapproved intervention to be represented as continuing after day 180.
- Corrected the predicate so any NCOP disapproval within the 180-day period bars continuation, irrespective of the later elapsed-day count. The separate end-of-period rule still bars continuation after day 180 where approval was not obtained.
- Added a theorem proving termination after disapproval, a valid ended-intervention record, a countermodel for continuation after prior disapproval, and a countermodel for continuation after day 180 without approval.
- Updated section 100(2)(b) audit links and synchronized all twelve section 100 remediation-queue rows.
- Source: Department of Justice and Constitutional Development, Constitution, section 100(2)(b), https://www.justice.gov.za/constitution/chp05.html (accessed 23 December 2026).
- Code commits: fd10d8f77e61f5b97ba07feb2f5ee4a50a743a9a and fca6c596c53ae47ca240e08788f1e37ca6464741. Audit commit: 007bb9ddf0466a84ea16f46435668b592898f365. Queue commit: fc46521e80402807558bfa819b5f4467aca3f6cb. Exact-head CI pending.


## 23 December 2026 — Section 101(3)–(4): instrument duties conditional on existence

- Found that PresidentialDecisionForm.compliant required subordinate instruments to be publicly accessible even when no subordinate instrument existed. It also applied statutory tabling and approval requirements without representing whether there was an instrument to which they could attach.
- Added an explicit subordinateInstrumentsExist predicate. Public accessibility is now required only for an existing instrument; tabling and approval are required only where an instrument exists and national legislation specifies the relevant requirement.
- Added theorem anchors for each conditional duty, a valid no-instrument countermodel with no artificial accessibility/tabling/approval obligation, and an invalid existing-but-inaccessible instrument countermodel.
- Updated all eight section 101 audit rows and synchronized the corresponding remediation-queue rows.
- Source: Department of Justice and Constitutional Development, Constitution, section 101(3)–(4), https://www.justice.gov.za/constitution/chp05.html (accessed 23 December 2026).
- Code commit: 65e327577f0585ad7204fe10079891139b97b6cf. Audit commit: 9d01ea668ab650d87744b08e49393d87ba2d36da. Queue commit: 1f326de20a30ad594526bfb3d44977fc56d61378. Exact-head CI pending.


## 23 December 2026 — Sections 83–84: independent presidential duties and conditional powers

- Section 83: retained the separate predicates for the President's two constitutional titles and two affirmative duties. Added countermodels showing that the titles do not entail either duty, plus proofs that the two affirmative duties do not entail one another. The audit now expressly preserves the interpretive boundary around “national unity” and “that which will advance the Republic” rather than inventing a closed test.
- Section 84: added direct proof anchors for the constitutional/legislative source of presidential power, the Act-of-Parliament condition for a national referendum, and the distinction between appointments made under section 84(2)(e) and appointments made as head of the national executive. Added invalid countermodels for a referendum without an Act and an appointment incorrectly placed in the section 84(2)(e) class.
- Updated all four section 83 audit rows and thirteen section 84 audit rows; synchronized all seventeen corresponding Chapter 5 remediation-queue records.
- Both sections remain PARTIAL. The formalisation does not determine the legality of real-world discretionary exercises or resolve evaluative/interpretive questions without authoritative legal analysis.
- Code commits: 031410e71bd68cacfab8bd47a6690f1aa3393611 and 8c64eb63f4223be368d85d90d3fa77f1a8cac26d. Audit commit: 30a0acf97cefe50a99f76bcef435ca694eb4d644. Queue commit: 51161db427058e7d384395c3640be68d30bee24c. Exact-head CI pending at time of entry.
- Continuation instructions and the explicit next task (section 85) are recorded in lean/WORKSTREAM_HANDOFF.md.


## 23 December 2026 — Section 85: separate constitutional and statutory implementation exceptions

- Replaced the single combined exception flag with two distinct predicates: a constitutional provision may provide otherwise, or an Act of Parliament may provide otherwise. The default national-legislation implementation duty now applies only when neither exception exists.
- Added a theorem deriving the default implementation duty when both exceptions are absent; a theorem proving that the exception is narrow and leaves the other four executive functions, the vesting of authority and exercise with Cabinet intact; separate valid countermodels for the constitutional and statutory exception routes; and an invalid countermodel when neither exception exists and implementation is omitted.
- Updated all seven section 85 audit rows and synchronized the seven corresponding remediation-queue rows. The section remains PARTIAL because the model does not decide whether an exception applies in a real case, exhaustively model the substantive content of each function, or resolve all statutory allocations and case-law questions.
- Code commit: 5b1c5ccd1c0ac1fad2eafb06c1bdbe0657db9a0b. Audit commit: 72fa109200081874abec2f9f24ae40a63fdeda10. Queue commit: 0cd3c18845376f657c8390292f5417c31ec4f895. Exact-head CI pending.
- The explicit next task is section 86 (presidential election), recorded in lean/WORKSTREAM_HANDOFF.md.


## 23 December 2026 — Verification and section 86 election semantics

- Exact-head verification for the section 85 implementation-exception changes succeeded: Lean workflow 51416188470 completed successfully on code commit 5b1c5ccd1c0ac1fad2eafb06c1bdbe0657db9a0b; deployment workflow 51416189790 also succeeded. The later documentation-only commits do not alter the verified Lean code.
- Section 86: corrected the election-occasion predicate so the ordinary first-sitting election and a vacancy election are distinct authorised occasions; the 30-day limit applies only to vacancy elections. Replaced the opaque presiding-authority Boolean with distinct Chief Justice and designated-judge conditions. Schedule 3 Part A remains a separate mandatory condition.
- Added theorem anchors for authorised election occasions and presiding authority, plus valid vacancy-election and invalid countermodels for no authorised occasion, an undesignated judge, missing Schedule 3 procedure, a vacancy election after 30 days, and a candidate who is not an Assembly member.
- Updated all three section 86 audit rows and synchronized the three corresponding remediation-queue rows. Section 86 remains PARTIAL because Schedule 3 Part A's detailed nomination, voting, ballot and result mechanics are not yet itemised in the model.
- Section 86 code commits: 92afeb9be9126f6739dbb5556aa94390add0b784 and f7894e0fd01a719f81e7d324e0903822f8f44e99. Audit commit: da867d84836043abd4981489c6e828f93706c009. Queue commit: 87b6019cb5f19bbfa5cef07b79c0118f8ecb8b9e. Exact-head CI for section 86 pending.


## 23 December 2026 — Section 86 exact-head CI verification

- Lean workflow 51416574626 completed successfully on section 86 code commit f7894e0fd01a719f81e7d324e0903822f8f44e99. All job steps, including the full constitutional-model build and verification summary, passed. Deployment workflow 51416576328 also completed successfully.
- The section 86 handoff now identifies Schedule 3 Part A mechanics as the immediate next task; section 87 follows only after the incorporated election procedure has been substantively formalised.


## 23 December 2026 — Section 86 Schedule 3 Part A integration

- Replaced the former opaque Schedule 3 compliance Boolean in PresidentialElection with a typed Schedule3ElectionProcess tied specifically to the national Assembly presidential-election constructor, plus a valid Schedule3Rulemaking record for item 9.
- Reused the existing Schedule 3 Part A formalisation for the actual process: authorised forum/meeting/presiding person, constitutional candidate eligibility, nomination call, prescribed nomination form, two Assembly-member signatures, written candidate acceptance, announcement without debate, and the single-candidate or contested-election branch. The contested-election model carries secret ballot, one vote per member, majority, elimination, lowest-vote tie resolution, and a further meeting within seven days for a final two-candidate tie.
- Added a malformed process countermodel omitting the required call for nominations, and bound the section 86 theorem to the presidential election process and Chief Justice rulemaking validity. Updated the section 86 audit to point to the Schedule 3 declarations and synchronized its three queue rows.
- The first integration build failed on two proof reductions (forum mapping and constructor equality); those proof scripts were corrected in code commit 8c2766580a207610502c350d6cc5b3c6d2a49c69. Exact-head Lean workflow 51417663960 and deployment workflow 51417670923 were queued at the time of this entry; do not claim success until checked.
- Section 86 remains PARTIAL because the Chief Justice's actual prescribed rules and their factual application require source/current-law and legal review. The immediate next provision is section 87.


## 23 December 2026 — Section 87: assumption of office and Schedule 2 oath

- Added direct proofs that the elected President must cease Assembly membership, assume office within five days, take the prescribed oath/affirmation before assumption, and have it administered by the Chief Justice or a designated judge.
- Added a Schedule 2 proof for the oath-only “So help me God” clause, preserving the distinction from solemn affirmation.
- Added a valid five-day assumption example and invalid countermodels for day-six assumption, continued Assembly membership, oath after assumption, unauthorised administrator, Acting President oath substituted for the elected President's oath, and an incomplete Schedule 2 commitment.
- Updated the section 87 audit row and synchronized its remediation-queue entry. Section 87 remains PARTIAL pending factual timestamp evidence, any disputed day-counting convention and independent current Schedule 2 legal review.
- Code commit: c6bd9f84eb6d280ec860fb14e487e03a505a26ba. Audit commit: 875e2a7f4351644661b54083ce68714ed94634a7. Queue commit: d25354e04389a52b1007f9b36740b89fdcee4a2d. Exact-head Lean workflow 51418092462 was in progress; deployment workflow 51418093513 succeeded. Verify the Lean conclusion before claiming success.


## 23 December 2026 — Sections 86–88 continued

- Section 86 Schedule 3 integration: the former Boolean was replaced with a typed Schedule3ElectionProcess bound to the National Assembly presidential election and a valid Schedule3Rulemaking record. The imported Schedule 3 process captures the prescribed forum, meeting/presiding/eligibility inputs, nomination call and formalities, signatures, written acceptance, no-debate announcement, single-candidate declaration, contested secret ballot, one-vote rule, majority, elimination/tie process and seven-day further meeting. A countermodel omits the nomination call. The first builds exposed a proof reduction issue; the process-validity theorem is now marked simp and the record is no longer unfolded in the dependent proof scripts.
- Section 87: added direct theorem anchors for cessation of Assembly membership, the five-day deadline, oath-before-assumption, authorised administrator, and the Schedule 2 oath-only “So help me God” condition. Added a valid five-day example and invalid countermodels for late assumption, continued Assembly membership, oath after assumption, unauthorised administrator, wrong officeholder and incomplete oath commitment. Audit and queue updated.
- Section 88: added a separate term-lifecycle model requiring commencement on assumption of office and termination exactly on vacancy or the next elected President's assumption. Replaced the opaque vacancy-period-exclusion flag with an explicit predicate that the vacancy-filling interval is not counted as a term. Added valid/invalid examples for term-end events, the two-term maximum and the vacancy-period exclusion. Audit and queue updated.
- Section 88 code commit: 4a1cd4ce6a29d718caf3206b5914c00058811cbb. Section 88 audit commit: fdd3410ebf9ee58970af76a3d406eda3d732e848. Section 88 queue commit: 3b111e85efa7e76b2faaa468ebfd3ab044bbc4c8. Section 87 code/audit/queue commits: c6bd9f84eb6d280ec860fb14e487e03a505a26ba / 875e2a7f4351644661b54083ce68714ed94634a7 / d25354e04389a52b1007f9b36740b89fdcee4a2d.
- Exact-head Lean workflow 51418866685 was in progress for the combined section 86–88 code at the time of this entry; deployment workflow 51418868416 succeeded. Verify Lean CI and repair all errors before claiming success.


## 23 December 2026 — Section 89: removal conditions and differentiated consequences

- Expanded PresidentialRemoval to require an adopted National Assembly resolution, an established enumerated ground, and at least two thirds of all Assembly members whenever removal occurs. The predicate preserves “may”: even when the conditions are met, removal need not occur.
- Linked the existing PresidentialRemovalConsequences record directly to the same removal event and ground, eliminating the previous gap between the removal model and subsection (2). The no-benefits/no-public-office consequences now apply only to removal for serious constitutional/legal violation or serious misconduct; inability to perform functions alone does not trigger them.
- Added countermodels for a below-threshold vote, no resolution, no established ground, a permissive non-exercise despite satisfied conditions, valid inability-based removal without subsection (2) consequences, and invalid retention of benefits/public office after grounds (a) or (b).
- Updated all five section 89 audit rows and synchronized the corresponding remediation-queue rows. Section 89 remains PARTIAL pending evidence-based assessment of the grounds, resolution procedure and application to real persons.
- Code commits: aee02ff3f9dbc359e6f0db9aed941557f02b9792 and 023bc6f5eddac32fd863dee754478ab93f8bdc33. Audit commit: dadcd9da84a018087da535e26c787c5ed1b39ef3. Queue commit: 6e7055632aea450bca96551c61fbbce88b26d21d. A subsequent exact-head CI run on queue commit 2278e1e0d63978d2e595d909bcfc3369322fb8a2 was in progress; verify before claiming success.


## 23 December 2026 — Section 90: strict succession and bounded oath waiver

- Tightened the succession predicate so the selected Acting President must be the highest available source in the constitutional order: Deputy President; President-designated Minister; Cabinet-designated Minister; provisional Speaker. A lower source now requires every higher source to be unavailable, and the selected source must itself be available/duly designated.
- Made the Speaker's endpoint bidirectional: the Speaker continues while the Assembly has not designated another of its members and must stop once that designation occurs.
- Split Schedule 2 oath substantive commitments from the before-assumption timing condition. This fixes a genuine modelling flaw: the previous Acting President model required Schedule2PresidentOath.valid, which itself required a new oath before assumption and therefore made the section 90(4) non-repetition dispensation ineffective. ActingPresidentAuthority now accepts either a new timely oath or a prior oath within the same inter-election period, and the waiver expires when the next elected President assumes office.
- Added positive/negative countermodels for skipping an available Deputy President, Speaker continuing after designation, Speaker stopping before designation, valid prior-oath reliance within the period, expired waiver after the next President assumes, a new oath in the subsequent period, and unnecessary repetition within the same period.
- Updated all eight section 90 audit rows and synchronized all eight remediation-queue entries. Section 90 remains PARTIAL pending factual availability/designation/oath evidence and current-law review.
- Code commits: 62c6e505de957cf1fdbefed12a901b1e369b8587, f8e3b24f5cd4d2a479cefe1aeeedc37fd11b85b0, and 3997af58f0a5f8981908363f3ce185240a8ab80. Audit commit: dd21c3e34f05aabc3ab10dfe722e5f03f09c064c. Queue commit: 615274a0ff0982a79e9aba901cdcc7da1f8eadeb. Exact-head Lean workflow 51421664452 was in progress; deployment workflow 51421665911 succeeded. Verify Lean CI before claiming success.


## 23 December 2026 — Section 92: assigned executive responsibility, dual accountability and reporting

- Replaced the section's undifferentiated accountability sketch with separate predicates for presidential assignment of the Deputy President's functions and Ministers' functions, their respective responsibility for those assignments, collective accountability to Parliament, individual accountability to Parliament, constitutional conduct, and reporting.
- Responsibility is now conditional on the relevant presidential assignment, rather than being represented as a free-standing Boolean. The Deputy President and Ministers have separate implication rules and proof anchors.
- Reporting is decomposed into delivery to Parliament, fullness, regularity and coverage of matters under the reporting members' control. This distinguishes the constitutional requirements and supports separate failure countermodels.
- Added valid and invalid models covering missing individual or collective accountability, Ministers or the Deputy President disclaiming assigned functions, incomplete or irregular reports, reports not made to Parliament/on controlled matters, and unconstitutional conduct.
- Linked all five section 92 clause audit rows to the detailed model and proofs; synchronized all five remediation-queue rows. Section 92 remains PARTIAL because concrete assignment validity, factual discharge, report adequacy and constitutional application require external evidence and legal review.
- Source: repository's pinned English Constitution corpus, `en/05.md`, section 92 (subsections 1–3); current-law reconciliation remains separately tracked.
- Code commit: b37a0813e0d968395b355104b258e4e5ba5101bd. Audit commit: 944465c22d8ddfb3686d74280db88dfd6b58ab91. Queue commit: 5f1166521f66f1ab3706dad1a323e9c69f70e322. Exact-head Lean CI pending.


## 23 December 2026 — Section 92: distinct assignment, accountability and reporting duties

- Replaced the coarse CabinetAccountability record with actor-specific assignment predicates for the Deputy President and Ministers. Responsibility for assigned executive functions is conditional on an assignment by the President; a valid no-assignment model demonstrates that section 92(1) does not itself compel the President to make an assignment.
- Separated collective accountability from individual accountability to Parliament, and proved each as an independent obligation. Added countermodels showing neither form entails the other.
- Split the section 92(3)(b) reporting obligation into reports to Parliament, full reports, regular reports and reports concerning matters under the member's control. Added countermodels for incomplete, irregular and misdirected/out-of-scope reporting, plus a countermodel for unconstitutional conduct.
- Added direct theorem anchors for each limb and a fully compliant example. Updated all five section 92 audit rows and synchronized all five remediation-queue rows.
- Section 92 remains PARTIAL because the model does not determine the validity of a real assignment, assess whether particular conduct is constitutional, or adjudicate the adequacy of a concrete report.
- Code commits: b37a0813e0d968395b355104b258e4e5ba5101bd, 722498c8a31a15a9f9a45e698659a91520033aeb and 1b371baed58e30509f3ea07df9257f8a39b8f7fb. Audit commit: 14b866ce03bc5e0c1ad7b22aa842e49086ee9235. Queue commit: 472e185d4df5712a001d7d219e5851f5637fb110. Exact-head Lean workflow 51422858585 was in progress at time of entry.


## 23 December 2026 — Sections 94–95: executive continuity and Schedule 2 oath binding

- Section 94 now has explicit endpoint semantics: after an Assembly election, the Cabinet, Deputy President, Ministers and Deputy Ministers remain competent until the newly elected President assumes office. Added a valid endpoint model, a no-election non-trigger model, and a countermodel showing that even Deputy Ministers cannot be omitted from the continuation rule.
- Section 95 was strengthened from a generic oath-taken Boolean to a binding against `Schedule2OathEvent`. The office category must match the event; the event must satisfy Schedule 2's office-specific commitment, invocation and administering-authority constraints; and the oath/affirmation must precede the start of functions.
- Added a concrete valid Minister Schedule 2 oath event and a countermodel for beginning functions without first taking the oath. The Schedule 2 event remains separate from evidence that the event actually occurred.
- Updated the section 94 and 95 audit rows and synchronized both remediation-queue entries. Both sections remain PARTIAL pending event-level factual evidence and current-law review.
- Code commit: 7734e4f1e8101267c0e8733ee0cae1778d16c392. Audit commit: 3b6ada2cfef5ad4b45a2dc59d09458f0cb42cbca. Queue commit: be49f6398a346b15bbf7f8061809fd2aacf00f03. Exact-head Lean CI pending.


## 23 December 2026 — Section 96: separate conflict-risk and improper-benefit prohibitions

- Replaced the former combined conflict predicate with separate obligations: do not act inconsistently with office, and do not expose oneself to any situation involving a risk of conflict between official responsibilities and private interests. Added a countermodel in which no inconsistent conduct has yet occurred but the exposure to conflict risk is itself present and invalid.
- Decomposed section 96(2)(c)'s position/information × self-enrichment/third-party-benefit combinations into four separate predicates. Added a countermodel showing that improper benefit to another person through entrusted information is independently prohibited even where self-enrichment is absent.
- Retained the national ethics-code obligation as a separate statutory dependency and the prohibition on other paid work as its own rule. Added direct proof anchors for the separated duties.
- Updated all five section 96 audit rows and synchronized all five remediation-queue rows. Section 96 remains PARTIAL because the detailed national ethics code and fact-specific conflict/enrichment determinations remain external legal/evidential dependencies.
- Code commits: 2e16fc5468da24860bde9844e3b14a5cdc38c48c and 7a7bd12db8e96f1345255762c273e422e4a7ffbf. Audit commit: 29179fb93c2fdca4b3fcdf6df5b4c1a2c3ea5ee8. Queue commit: 674498cd623c0ea4564e3b11c393b351a1379b7f. Lean workflow 51423390826 was running on the proof-fix code commit; exact-head verification remains pending.


## 23 December 2026 — Sections 97–99: transfer routes and inter-sphere assignments

- Section 97's `kind` field was previously unused. The validity predicate now enforces the two legally distinct routes: (a) transfer of administration of legislation entrusted to another Cabinet member; or (b) transfer of a power/function entrusted by legislation to another member. Each route has its own source-entrustment and target-transfer predicates, and both require presidential proclamation.
- Added valid examples for both section 97 routes and countermodels where the relevant source entrustment is absent.
- Corrected section 98 terminology and semantics: absence/inability belongs to the source Cabinet member whose power/function is assigned, not the recipient. The assigned function must belong to that same absent or unable member. Added a valid inability-only case and an invalid convenience-only case where neither condition exists.
- Section 99 now has positive examples for both permitted recipient classes (provincial Executive Council member and Municipal Council) and countermodels for missing agreement or missing presidential proclamation. Existing Act-based scope and consistency requirements remain explicit.
- Updated all eight section 97–99 audit rows and synchronized all eight remediation-queue entries. These provisions remain PARTIAL pending identification of the enabling legislation and validation of concrete proclamations, agreements and factual predicates.
- Code commits: 2e6e013ef0c3d8d0d9e3c7da4ef1f8ae91e6fa58 and 579fe8df74555b1c25a02278f3990f5c5813b468. Audit commit: 154c9aba46d4f143197c0e1b48cf0335fabdb536. Queue commit: 374ca2c45642568c48a84d7796d9217fb1013bf9. Exact-head Lean CI pending.


## 23 December 2026 — Section 102: distinct no-confidence branches and absolute-majority countermodels

- Added concrete valid models for both constitutional branches: a Cabinet-only motion (excluding the President) followed by reconstitution, and a President-targeted motion followed by resignation of the President, other Cabinet members and Deputy Ministers.
- Added negative countermodels for exactly half the Assembly (not a majority), failure to reconstitute after a Cabinet-only motion, failure of Deputy Ministers to resign after a President-targeted motion, and an attempt to classify one motion as both mutually distinct categories.
- The existing natural-number threshold continues to require votes not exceeding Assembly membership and strictly greater than half of all members; abstentions and absences therefore do not reduce the denominator.
- Updated both section 102 audit rows and synchronized both remediation-queue entries. Section 102 remains PARTIAL pending vote-record evidence, sitting-specific membership and confirmation of implementation of the required consequences.
- Code commit: b51e53675fe00508fbf3d1295c036a374a9c79d9. Audit commit: 3c8a024cd4dd744691d7549e8e337cff806416b3. Queue commit: cd9d16e43f75ea0f5aeafbade7a3b3f8f376c476. A subsequent section 95 proof correction was committed as 3aa3fb93a9c20a22f88951f7315537073d190273; exact-head Lean CI pending.


## 23 December 2026 — Section 88(2): reconcile counted terms with full terms and the vacancy period

- Strengthened the term-limit model so `totalCountedTerms` is not an unconnected number: it must equal full terms held plus one only if the partial vacancy-filling period is (impermissibly) counted.
- The model separately enforces the two-term maximum and prohibits counting the partial period when the President was elected to fill a vacancy. The positive vacancy model now explicitly represents two full terms plus the excluded partial period, still yielding two counted terms.
- Added a countermodel for an internally inconsistent term total, alongside the existing countermodel for counting the vacancy period and the three-term limit.
- Updated both section 88 audit rows and synchronized the related queue entries. Section 88 remains PARTIAL pending a person's complete term chronology and factual classification of vacancy-filling elections.
- Code commit: 346192ca9a3540bbbd737a45ae8d5e91fa0c0fe2. Audit commit: 959c41deeb048fd817b5f94191f8397357256aed. Queue commit: fa74241c9f8bc167a33883a64ed4b1d6547b9d41.

## Verification repair — superseded audit identifiers

- The CI audit validator exposed stale section 96 references to the former combined conflict/enrichment predicates, and a stale section 98 proof identifier after the source-member terminology correction. Removed those superseded identifiers from the clause audit and synchronized the affected Chapter 5 queue rows.
- Audit commit: f8814085af09546aec7ef16a0988e30161b1de59. Queue commit: f3553fa49e6f21bac926a149fa526736467df948. The prior exact-head Lean run 51424396305 therefore remains failed; a new exact-head run is required.


## Verification correction — section 88 term-count Boolean

- The first build of the reconciled section 88 term equation exposed that an `if` over a `Prop` required a decidability instance and caused downstream proof elaboration failures. Replaced the partial-period count flag with an explicit `Bool`, retaining the same constitutional rule and term-count equation while making the model computationally decidable.
- Corrected the exclusion theorem to prove the flag is `false` whenever the President was elected to fill a vacancy.
- Code correction: 67cad8d84f05c836b1154580e9e38a95f984b4b5. Lean workflow 51425169127 is running on that exact code commit.


## Verification — section 88 decidability correction and Chapter 5 build

- Lean workflow `51425169127` completed successfully on code commit `67cad8d84f05c836b1154580e9e38a95f984b4b5`. The full default constitutional-model build and verification summary passed, including Chapter 5 audit validation and remediation-queue parity.
- The deploy workflow for that code commit also succeeded (`51425170457`). The workflow summary continues to classify Chapter 5's clause records as PARTIAL/HISTORICAL_SOURCE_ONLY; successful compilation is not being treated as substantive legal completion.


## 23 December 2026 — Section 126: provincial executive assignment to municipalities

- Strengthened `ProvincialFunctionAssignment` to model the actual constitutional actor and recipient explicitly: the assignment decision must be made by a member of the provincial Executive Council and the recipient must be a Municipal Council.
- Retained and made jointly necessary the remaining section 126 conditions: the function must be conferred by an Act of Parliament or provincial Act; there must be an agreement with the Municipal Council; the assignment must be consistent with the enabling Act; and it takes effect on proclamation by the Premier.
- Added direct theorem anchors for the actor and recipient boundaries, a valid municipal assignment, and countermodels for an assignment by a non-MEC, to a non-municipal recipient, without agreement, and without Premier's proclamation.
- Updated all four section 126 clause-audit rows and synchronized all four remediation-queue entries. Section 126 remains PARTIAL pending enabling-Act identification and validation of actual agreements/proclamations and authority evidence.
- Code commit: be74719c92db0108190b838a2f50d5a516a10678. Audit commit: a71eb3a33181e1db2889c22f1584c708c2165d6d. Queue commit: 721f0e7b7124bf84f5f551d13fe5719bcb90a432. Exact-head CI pending.


## 23 December 2026 — Section 125(2)(c) and section 125(3): assigned national administration and capacity disputes

- Added a distinct model for section 125(2)(c), separating it from the Schedule 4/5 implementation route in subsection (2)(b). The route now requires national legislation outside Schedules 4 and 5, assignment of its administration to the provincial executive by an Act of Parliament, and administration within the province.
- Added a valid out-of-schedule assigned-administration model and countermodels for assignment without an Act of Parliament and misclassification of a Schedule 4/5 matter as an out-of-schedule function.
- Deepened section 125(3) with positive and negative capacity-dispute models: resolution on day 30 is valid; resolution on day 31 or failure to refer the dispute to the NCOP is invalid. The existing model continues to require national assistance with capacity development and capacity before exercise of section 125(2)(b) authority.
- Updated the relevant section 125(2)(c) and 125(3) audit rows, all section 126 rows, and synchronized nineteen Chapter 6 remediation-queue rows.
- Code commits: 7615e34631a40fd1fd2ddff83ec62c7509ec7913 and 7cfeb7b088b36cdebc2f1096fedc341cb5777572. Audit commits: a71eb3a33181e1db2889c22f1584c708c2165d6d and 8e21cbe5ad22e75a8378ee03b1abf6a5bf3c8b2d. Queue commits: 721f0e7b7124bf84f5f551d13fe5719bcb90a432 and fcd9c0755601b2cc27051fd66fc11dcc56c7f39b. Exact-head CI pending.


## 23 December 2026 — Section 127: Premier function source and referendum constraint

- Added an exercise-level model for Premier functions. A function must have a source in the Constitution or legislation; the referendum function additionally requires compliance with national legislation governing provincial referendums.
- Added a valid referendum exercise, an invalid referendum contrary to national legislation, a valid commission-of-inquiry exercise showing that the referendum-specific rule is not imposed on unrelated functions, and an invalid exercise without a constitutional/legislative source.
- Updated all eight section 127 audit rows and synchronized all eight corresponding remediation-queue entries. Section 127 remains PARTIAL pending source-instrument and case-specific verification.
- Code commit: 26fb4221e2b0ffd32131415f460a082ef421b15a. Audit commit: f9f91fd92ad161b9cc330547b3484cad65e56ceb. Queue commit: 1f7067e5d86ef36508aef232ee61f5d1f626e67d.

## 23 December 2026 — Section 130(2): reconcile Premier term counts

- Replaced the unconnected `termsCounted` field with a reconciled count: full terms held plus one only if the partial vacancy-filling interval is counted. The latter is explicitly forbidden when the Premier was elected to fill a vacancy; the total remains capped at two.
- Added a positive model of two full terms plus the excluded vacancy period, and countermodels for three full terms, counting the vacancy period, and an internally inconsistent total.
- Updated all seven section 130 audit rows and synchronized all seven remediation-queue entries. Section 130 remains PARTIAL pending the Premier's complete term chronology and factual classification of vacancy elections.
- Code commit: 75ca6181f011f873e04f9a50747223abe5ad96bc. Audit commit: f72c87f41ba70b130dca0c061a033f6cbc5b6f2f. Queue commit: b5ece833c92f42969ef9fe0ccc5907fe2050eebf. Lean workflow 51426583807 was in progress on the term-count code commit; exact-head verification pending.


## 23 December 2026 — Section 129: bind Premier assumption to the Schedule 2 oath event

- Replaced the generic faithfulness/obedience and Schedule 2 Boolean fields with an actual `Schedule2OathEvent` binding. The event must use the Premier/Acting Premier/provincial Executive Council office category and satisfy Schedule 2's executive-office commitments, invocation and administering-authority rules.
- The model separately requires the oath/affirmation to precede assumption and preserves the five-day outer limit. Added a valid Premier oath event and countermodels for late assumption, use of a Minister's otherwise-valid oath event, and assumption before the oath.
- Updated the section 129 audit row, removed superseded field/proof references, and synchronized the remediation-queue entry.
- Code commit: 0a64ae46bf28e7e251f7e6de5c2dfd864e19f970. Audit commits: c2791156e9b351854f0cff9456aff15c3e4beb8c and 0e931b068124ad1de45f55806e5f6e49ab491492. Queue commits: 5d3202506e03d615dbff31dc81fd34330d904991 and 54b43832536515407e081997bb88de01b84e341e. Exact-head CI pending.

## Verification repair — section 127 referendum proof

- The initial section 127 referendum proof attempted dependent elimination over the function enum and failed. Replaced it with elimination on the explicit equality identifying the referendum constructor, so the route-specific national-legislation condition is derived directly from the validity predicate.
- Code correction: 00e6b8839a418f30f59371ba22ecde4c9f928fa8. Lean workflow 51427170728 is queued on that code commit.


## Verification repair — section 127 referendum route proof, second correction

- The first proof correction still attempted dependent elimination on a structure projection. Replaced that with rewriting the explicit equality in the validity hypothesis, then extracting the route-specific referendum predicate. The replacement Lean run is pending.
- Code correction: 1769bcee09f8ff2ee7101bf6e79cfa47a8f41bf3.


## Verification — sections 125–126 provincial executive assignments

- Lean workflow `51425962158` completed successfully on code commit `7cfeb7b088b36cdebc2f1096fedc341cb5777572`; deployment workflow `51425963579` also succeeded. The model compiled with the section 125 capacity-dispute and out-of-schedule administration models and the section 126 actor/recipient/assignment safeguards.
- The workflow's clause-coverage report still classifies Chapter 6 as PARTIAL/HISTORICAL_SOURCE_ONLY. This is a successful build and structural audit, not a declaration of complete legal formalisation.


## 23 December 2026 — Section 128: bind Premier election to Schedule 3 Part A

- Replaced the generic `schedule3PartAProcedureApplied` Boolean with a concrete `Schedule3ElectionProcess` and `Schedule3Rulemaking` record. The process must identify `.provincialLegislaturePremier`, use the provincial Legislature nomination-signature route, validate nominations and written acceptance, and satisfy the Schedule 3 single-candidate or contested-election branch; the Chief Justice's rules must be prescribed and made known.
- Added a complete valid single-candidate Premier-election process and a countermodel showing that a valid National Assembly President Schedule 3 process cannot be substituted for the provincial Premier procedure.
- Updated all three section 128 audit rows, removed the superseded Boolean reference and synchronized all three remediation-queue entries. Section 128 remains PARTIAL pending factual election records and verification of the rules/meeting in a concrete case.
- Code commit: 281c78901de7bf32720217500b76293648af9b8d. Audit commit: 8860e845501325d8ca9924a95757750f5202c79a. Queue commit: 9c67dd29db4f7814158e4dce5104b1fc89b313a5. Exact-head CI pending.

## Verification repair — Provinces/Schedules module boundary

- The build's Lean compilation completed but the module-boundary guard rejected the new direct dependency from `Provinces.lean` to `Schedules.lean` required to bind sections 128–129 to the Schedule 3 and Schedule 2 event types. Updated the explicit import-boundary allow-list in `check-theorem-dependencies.py`; no root aggregation order was changed.
- Guard update commit: 5518ba989b30fce4e692f20bc6f176884d5df319.


## 23 December 2026 — Section 132(1): roster-based provincial Executive Council composition

- Replaced the abstract MEC count plus two aggregate membership/appointment propositions with an explicit `List ProvincialMECAppointment`. The Premier is excluded from the roster; its length is the number of MECs.
- The validity predicate now requires between five and ten MECs inclusive and checks each listed member individually: every MEC must be a member of the provincial legislature and must have been appointed by the Premier.
- Added a valid five-MEC boundary model and countermodels for four MECs, eleven MECs, a non-legislator MEC, and a MEC not appointed by the Premier. Repaired the downstream section 132–136 theorem projections for the narrower roster-based predicate.
- Updated the section 132(1) audit row and synchronized both section 132 remediation-queue records. The section remains PARTIAL pending documentary verification of actual appointments and current-law review.
- Code commits: 29bdd1e7a1e3f89c057a3decbe7548a1503b60ed and 6084e98e8439b7abdf1806fd973c1427b460e70c. Audit commit: aaa1ce0a3afd715e1c2edb6fa9175b11e356c7d1. Queue commit: 01be8b0e6f78da3895d64c900299a35deccac042. Exact-head CI pending.


## 23 December 2026 — Section 131: enforce the ordered Acting Premier availability hierarchy

- Replaced the generic `sourceDulyDesignated` assertion with explicit Premier-designation, Executive Council-designation and provincial-law-compliance predicates. The source-specific validity rule requires a Premier designation for the first tier; a Council designation plus unavailability of the first-tier office-bearer for the second tier; and unavailability of both preceding office-bearer tiers for the Speaker's residual role.
- Corrected an initially over-restrictive interpretation: the second and third tiers do not require the earlier designation never to have been made. They require the earlier designated office-bearer to be unavailable, consistent with the source's ordered succession wording.
- Preserved the rule that the Speaker acts only until the legislature designates another member, and retained the full-Premier-powers and pre-assumption oath conditions.
- Updated all six section 131 audit rows and synchronized all six remediation-queue records. Section 131 remains PARTIAL pending verification of the provincial constitutional/statutory designation instruments and event-specific facts.
- Code commits: 406ba28f32965efdc1f4e6c06e1b40cc58f7ff00, 11e8a8985610d0d26f29d257ee8b427389cac19e and 7ea3360dbdf1e02a44d13b137c889f5a4b53107c. Audit commit: 3c5898a39ac55377d5df025e913d6a93875c0049. Queue commit: c8b92b6c910ebca6399e38f68156b8f4b795f5a1. Lean workflow 51432218167 succeeded on exact code commit 7ea3360dbdf1e02a44d13b137c889f5a4b53107c.

## 23 December 2026 — Section 133: per-MEC responsibility/accountability and conditional provincial-constitution duty

- Extended each MEC record to require individual responsibility for assigned executive functions and individual accountability to the provincial legislature. These are checked for every member in the explicit roster, independently of the Executive Council's collective accountability.
- Split constitutional compliance into an unconditional national-Constitution duty and a provincial-Constitution duty that applies only where a provincial constitution has been passed. This corrects the prior unconditional treatment of the provincial-constitution limb.
- Added countermodels rejecting a council with one MEC who is not responsible for assigned functions and one with an MEC who is not individually accountable. Added a valid model where no provincial constitution has been passed, and an invalid model where one has been passed but the MECs do not act in accordance with it.
- Updated all five section 133 audit rows and synchronized all five remediation-queue records. Section 133 remains PARTIAL pending verification of the enacted provincial constitution status/content, actual member conduct and reporting evidence.
- Code commits: 366590e131abdd64f860b019b918c9c6d0ecfab6, 8e9465e01bacb8b8d08014dbd642d3756c8b0281 and 4a3d6b596101b4976f5b30aa86b42d9283431eac. Audit commit: aa843980e8964a13870a6d1c94819b8db5ec8e89. Queue commit: 6684e1bf00519ea3c799722f41b3dcc89a68bcce. Lean workflow 51432793725 succeeded on exact code commit 4a3d6b596101b4976f5b30aa86b42d9283431eac.


## 23 December 2026 — Sections 134–135: conditional Council continuity and per-MEC oath timing

- Section 134 no longer requires an Executive Council to continue indefinitely as a Boolean. It now requires continuation only during the post-election interval before the newly elected Premier assumes office. Added valid models for the transition interval and post-assumption termination, plus a countermodel rejecting premature cessation.
- Section 135 no longer treats the oath as an unconditional Council-wide property. The per-MEC record now requires the Schedule 2 oath/affirmation before that member begins performing functions. Added a valid not-yet-started/no-oath case and an invalid case where a MEC begins functions without the oath.
- Updated the section 134 and 135 audit rows and synchronized both remediation-queue records. Section 135 remains PARTIAL: the oath is represented as an event-status predicate but is not yet bound per MEC to a fully instantiated Schedule 2 event and administering-authority/wording proof.
- Code commits: d19ab36695bbbdc0c83de745a3af536607ffb277, a7a1432aeab3bedd04c7957f759eb9d050ee3823, 164b279e72cdaf762a84b3d9d82a99aaf1d2e36f and e04c5f370b455bd916a55958b1b508854f4f4a89. Audit commit: 6317948d86dd87e3ab06ae4453cacc509337f00f. Queue commit: b34f99a32c016a8994d552a6826920a922235113. Lean workflow 51433668907 succeeded on exact code commit e04c5f370b455bd916a55958b1b508854f4f4a89.


## 23 December 2026 — Section 136: separate ethics-code and conduct prohibitions

- Added the missing institutional predicate that the national ethics code must be prescribed by national legislation, distinct from MEC compliance with that code.
- Split section 136(2)(b) into two independently represented prohibitions: conduct inconsistent with office, and exposure to any situation involving a risk of conflict between official responsibilities and private interests.
- Split section 136(2)(c) into misuse of position and misuse of entrusted information, each prohibited where used for self-enrichment or improper benefit to another person. The ban on other paid work remains separately represented.
- Added six countermodels: no legislated ethics code, other paid work, inconsistent conduct, conflict-risk exposure, misuse of position, and misuse of entrusted information. Updated all five section 136 audit rows and synchronized all five remediation-queue records.
- Section 136 remains PARTIAL because application to particular conduct requires legal interpretation and evidence; the code's current statutory text and implementation are not yet independently reconciled.
- Code commits: a003b866ff3b1e25bdd73adcc8ab2ea965d73467, 14eb4cfc0ec305ed4bcd692a17d7f3b6e3d6b6b5, eb096dcc7e875660c6fbccb5fc0013dfaae6ef95 and 99be28848b7c9b83d13b513732571a6c0e27cbdd. Audit commits: 01514e33caeaac5f2a0af4990b18a64b70760f93 and f7cfaaebad9b2c1b4762cbd6620d1ee62af9ca9d. Queue commits: d87c654c1ca2eab20d9d2cfbc5eb36faabcefe11 and a6c88c0e2b90999c163c8f7dc62bf8e827c7779e. Lean workflow 51435083720 succeeded on exact latest code commit 99be28848b7c9b83d13b513732571a6c0e27cbdd.


## 23 December 2026 — Sections 137–138: bind transfers to distinct MEC identities

- Replaced the free-standing `transferredToAnotherMEC` Boolean in section 137 with explicit source and recipient MEC identifiers; validity now requires them to differ, alongside the Premier proclamation and one of the two constitutionally specified transfer subjects.
- Section 138 now also records the function-holder and recipient MEC identities and requires them to differ, in addition to absence or inability, ownership of the function by the unavailable MEC, and assignment to an MEC.
- Added valid section 137 models for both administration-of-legislation and legislative-power/function transfers, plus invalid same-MEC and no-proclamation cases. Added valid section 138 absence and inability cases, plus invalid same-MEC and unrelated-function cases.
- Updated all three section 137 audit rows and the section 138 row; synchronized all four remediation-queue records. Both sections remain PARTIAL pending evidence of the actual MEC identities, function/legislation, proclamation or assignment, and factual absence/inability.
- Code commits: d0d762816b4e60b0af968543dcdf74dc7b8a8bb7 and ef6ce44c1c21ca0be04865a630196b3d2f55a824. Audit commit: 822334cb350ec0ad68518965ade231576fe24921. Queue commit: 9f5bf2be9ad394a2f4fb814a035b36eef262d339. Lean workflow 51435467576 succeeded on exact code commit ef6ce44c1c21ca0be04865a630196b3d2f55a824.


## 23 December 2026 — Section 139(1) and (5): correct intervention triggers and recovery-plan branches

- Corrected the general municipal executive-obligation failure condition: it is required for the directive, responsibility-assumption, exceptional-dissolution and budget-failure routes, but is not imposed indiscriminately on the separate financial-crisis/admitted-inability recovery-plan route.
- Corrected section 139(5)(b)/(c): where the Council cannot or does not approve legislative measures necessary to give effect to the recovery plan, dissolution plus an administrator and temporary budget/revenue/other measures is mandatory. The non-dissolution route in subsection (5)(c) is instead triggered when the municipality cannot or does not otherwise implement the recovery plan, and remains limited to that extent.
- Added `municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan` as the distinct subsection (5)(c) trigger and a theorem proving that subsection (5)(c) cannot substitute for mandatory dissolution under subsection (5)(b).
- Updated the section 139(1), 5.2.1, 5.2.2 and 5.3 audit explanations and synchronized all 36 section 139 remediation-queue records. Section 139 remains PARTIAL pending statutory/current-law review and evidence-sensitive application of the separate intervention pathways.
- Code commits: 5784c2a46fb67b3311703463c1919a57859b8587 and 1b29b58ccacce6a729b326c965d5bf7f33626b95. Audit commits: e6c192a695a914e4ee9ac0a7bfca6dd621882aa7 and 6fc6854d9e4f9762c7057367ca36b15032c9d0df. Queue commits: 706682c0a5ae97b79ba37a7161477d376e081693 and a1d88051d9ea0f4ef48007967048c9942d1dd5a9. Lean workflow 51436250996 succeeded on exact code commit 1b29b58ccacce6a729b326c965d5bf7f33626b95.


## 23 December 2026 — Section 96(1): statutory prescription of the executive ethics code

- Identified an omission in ExecutiveEthics: the model required an officeholder to comply with a national ethics code but did not encode the separate constitutional requirement that the code itself be prescribed by national legislation.
- Added `ethicsCodePrescribedByNationalLegislation` as an independent predicate in the compliance model. The section 96(1) theorem now establishes both statutory prescription and officeholder compliance.
- Added a countermodel in which a member purports to comply with a code, but the code has not been prescribed by national legislation; the configuration is constitutionally non-compliant.
- Updated all five section 96 audit rows and synchronized the corresponding remediation-queue rows. The detailed content of the national ethics code and fact-specific compliance remain explicitly outside this constitutional-level model.
- Code commits: 60384e9ee34b9fa322b0bb2b411dfb87f1f4390d and 62b2cbfb5a37249690d4324548a20957794edbd0. Audit commit: 3bcde4435b5c8d063b7ca1dd8e8a69f30b3f9dc1. Queue commit: cd6f175c83e64fe24f54675a91edeb8c7aac1533. Exact-head CI pending.


## 23 December 2026 — Section 91(3)(b): remove an unsupported positive Minister minimum

- Rechecked the section 91 model against the current Department of Justice and Constitutional Development text. The Constitution permits the President to select "any number" of Ministers from among Assembly members and sets a separate maximum of two Ministers from outside the Assembly; it does not state a positive numerical minimum or a total cap.
- The prior model had added `0 < numberOfMinistersAppointed`, which was not grounded in an express numerical condition. Removed that requirement and added a zero-Minister configuration showing that the model does not invent a statutory minimum. The count-partition equation and two-outside-Minister cap remain.
- Updated the section 91 audit and all eight corresponding remediation-queue records. This is a correction to the earlier section 91 milestone: the positive-Minister theorem has been removed, not retained as a constitutional rule.
- Source: Department of Justice and Constitutional Development, Constitution, section 91(1)–(5), https://www.justice.gov.za/legislation/constitution/chp05.html (accessed 23 December 2026).
- Code commit: dd55aa27bd62d4f047fb77080b9d30f171c7610a. Audit commit: bb0813d55e5e30788f31a99fbe5d321ed3dc27b6. Queue commit: e92b219a3556a6e83a9df917de9e90df0de62f3d. Exact-head CI pending.


## 23 December 2026 — Section 98: recipient must be another Cabinet member

- Compared the section 98 model with the current official constitutional text. The model already required the source member to be absent or unable to exercise the relevant function and tied the function to that source member, but it did not constrain the recipient to a Cabinet member.
- Added `assignedToCabinetMember` to the validity predicate and a theorem deriving the recipient restriction. Added a valid example for the absence branch (the earlier positive example covered inability), plus a countermodel showing that an otherwise qualifying temporary assignment to a non-Cabinet recipient is invalid.
- Updated the section 98 clause audit and its remediation-queue record. Factual absence/inability, function identity and proof of recipient membership remain evidential matters for concrete cases.
- Source: Department of Justice and Constitutional Development, Constitution, section 98, https://www.justice.gov.za/legislation/constitution/chp05.html (accessed 23 December 2026).
- Code commits: d911436a2301fad61deecdfad4cf76db89aae615 and 51b30ea13750041b87a93ef8689d5c1d23e54319. Audit commit: 2b583b58c8de36c5c1b9c7db43321204008a58f5. Queue commit: 28d5fc10157aa8d70408e3e61a42f05afacf071e. Exact-head CI pending.


## 23 December 2026 — Section 100(1): identify the constitutional or legislative source of the provincial obligation

- Strengthened the intervention trigger model. Previously, `provinceFailsToFulfilExecutiveObligation` did not separately encode the constitutional text's qualification that the executive obligation must arise under the Constitution or legislation.
- Added independent constitutional-source and legislative-source predicates. A valid section 100 trigger now requires both provincial failure and at least one of those two legal sources. Added a theorem exposing the source condition and a countermodel rejecting a claimed failure with neither source.
- Updated the section 100(1) audit row and synchronized all twelve section 100 remediation-queue rows. Concrete identification of the duty, proof of non-fulfilment and whether intervention is appropriate remain fact- and law-dependent.
- Source: Department of Justice and Constitutional Development, Constitution, section 100(1), https://www.justice.gov.za/legislation/constitution/chp05.html (accessed 23 December 2026).
- Code commit: 3c75931fb8265dca6668f37549f9a2dd81572d26. Audit commit: a9bd47bb14d942f13c29a25c0ce5f0ba87354191. Queue commit: 9c9e42742f714184d65d2d41bbd7fedc2db87df9. Exact-head CI pending.


## 23 December 2026 — Section 139(1): constitutional or legislative source is a jurisdictional precondition

- Strengthened the provincial-municipal intervention model. It previously represented municipal inability/failure and the response, but did not separately encode the requirement that the executive obligation arise under the Constitution or legislation.
- Added distinct constitutional-source and legislative-source predicates. Where municipal inability/failure is asserted, validity now requires at least one source as well as appropriate steps to secure fulfilment. Added a theorem exposing the source requirement and a countermodel in which appropriate steps alone cannot cure the absence of a qualifying legal obligation.
- This distinction is supported by *Premier, Gauteng and Others v Democratic Alliance and Others* [2021] ZACC 34, para 161, which treats the existence of an executive obligation sourced in the Constitution or legislation as a jurisdictional fact. The model does not pretend to identify or prove the underlying obligation in a real intervention.
- Updated the section 139(1) audit row and synchronized all 36 section 139 remediation-queue rows.
- Sources: Department of Justice and Constitutional Development, Constitution, section 139(1), https://www.justice.gov.za/legislation/constitution/chp06.html; *Premier v Democratic Alliance* [2021] ZACC 34, para 161, https://www3.saflii.org/za/cases/ZACC/2021/34.html (accessed 23 December 2026).
- Code commit: 7652c56090f34670246f1e4025fb4da9469f1220. Audit commit: e211a4766795387c638784aac32d8bce6c381438. Queue commit: 3610e3a431b09c450088479efcb91e2cc076cf57. Exact-head CI pending.


## 23 December 2026 — Section 139(1): preserve the permissive character of provincial intervention

- Further review exposed a second semantic defect in the section 139 model: it treated municipal inability/failure as automatically activating a duty to take appropriate steps. The Constitution says the provincial executive *may* intervene under subsection (1); the existence of a municipal failure does not, by itself, compel intervention under that subsection.
- Added an explicit `interventionTaken` condition. Only when intervention is actually taken must the model establish the municipal executive failure, the Constitution/legislation source of the obligation, and appropriate steps to secure fulfilment. The financial-crisis and budget routes under subsections (4) and (5) remain separately modelled.
- Added a valid countermodel in which a municipality has failed to fulfil an obligation but the provincial executive does not invoke subsection (1), so no intervention-step duty is artificially manufactured. Retained the invalid model in which an intervention is taken without a qualifying legal source.
- Updated the section 139(1) audit entry and synchronized all 36 section 139 remediation-queue rows.
- Source: Department of Justice and Constitutional Development, Constitution, section 139(1), https://www.justice.gov.za/legislation/constitution/chp06.html; *Premier, Gauteng and Others v Democratic Alliance and Others* [2021] ZACC 34, paras 161–162, https://www3.saflii.org/za/cases/ZACC/2021/34.html (accessed 23 December 2026).
- Code commit: d513079b1ff6c5ee6c195e17c0a54841cb240660. Audit commit: a9a4143bdd46bc90cb980becb871be01534d3927. Queue commit: d5139d6a3ef8c3f78d6ce367e76b55578ee44616. Exact-head CI pending.


## 23 December 2026 — Section 140(3)–(4): provincial subordinate-instrument duties depend on instrument existence

- Compared the provincial executive-decision model with the official text of section 140. It repeated the earlier section 101 modelling defect: public accessibility was required unconditionally, and tabling/approval requirements were applied without representing whether any subordinate instrument existed.
- Added `subordinateInstrumentsExist`. Public accessibility is now required only for an existing instrument; tabling and approval are required only where an instrument exists and provincial legislation specifies the relevant requirement.
- Added theorem anchors for the conditional duties, a valid no-instrument configuration, and an invalid existing-but-inaccessible instrument countermodel. Updated all eight section 140 audit rows and synchronized all eight corresponding remediation-queue records.
- Source: Department of Justice and Constitutional Development, Constitution, section 140(3)–(4), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 83a9becc22f15612206221b78e57adb47f9bf03a. Audit commit: 944223bc5ea8ee90d4a0676be3438ef7a1635c86. Queue commit: 63470e8734b3a0db7bc37cd8488ecd8ccfd27ec2. Exact-head CI pending.


## 23 December 2026 — Sections 141–142: non-vacuous provincial voting thresholds

- Tightened the section 141 no-confidence vote model. A majority-of-members inequality alone did not independently encode a non-empty membership denominator or prevent a supplied vote count from exceeding the membership total. The model now requires a positive total membership, bounds votes in favour by that total, and retains the strict majority threshold.
- Tightened section 142's two-thirds adoption model in the same way: a positive full-membership denominator, a vote count no greater than membership, and the constitutional two-thirds threshold are all required.
- Added explicit theorem projections for the numerical constraints and countermodels rejecting a zero-member legislature under both sections. This closes a genuine mathematical vacuity in the prior numeric abstractions; it does not purport to validate actual membership rolls or vote records.
- Updated the two section 141 audit rows and the section 142 audit row; synchronized all three corresponding remediation-queue records.
- Source: Department of Justice and Constitutional Development, Constitution, sections 141(1)–(2) and 142, https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 7e98bd17d227ce73c09e6d50863766b92d3f13cd. Audit commit: f9771ea3320dcdf900f2a6c0cd1665c44164bbaf. Queue commit: 343554c4b1cc0d1dde350bd41acaed4caeee4002. Exact-head CI pending.


## 23 December 2026 — Sections 144–145: certification, assent and commencement gates

- Added an explicit `ProvincialConstitutionProcedure.lawHasTakenEffect` predicate. The prior procedure model recorded Constitutional Court certifications, Premier assent/signature, Gazette publication and commencement as separate required fields, but did not expose their cumulative legal-effect gate as a single derived rule.
- The new predicate requires both section 144(2) certifications, Premier assent and signature under section 145(1), Gazette publication under section 145(2), and the applicable commencement condition. Added projection theorems for both certification requirements and for the subsequent assent/publication/commencement sequence.
- Added two countermodels: certification under section 144(2)(a) without certification under 144(2)(b) cannot pass the gate; and a fully certified and signed text that has not been published has not yet taken effect. The model does not treat certification alone as enactment or commencement.
- Updated all four section 144 and all three section 145 audit rows, and synchronized all seven corresponding remediation-queue records.
- Source: Department of Justice and Constitutional Development, Constitution, sections 144–145, https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 5f1025663f100c1c3038043909e615789771f12d. Audit commit: f208a80ac426147e537c08856c7e82f5c1eb8248. Queue commit: a022e379cd44de770755809d254ce3e977ca9497. Exact-head CI pending.


## 23 December 2026 — Section 146(8): actual forwarding of NCOP rejection reasons

- Found a substantive gap in the Schedule 4 conflict model: the existing 30-day predicate constrained only the elapsed-day value. It could therefore treat a zero-day value as compliance even where no reasons had actually been forwarded.
- Added an explicit `rejectionReasonsForwarded` event to `NationalProvincialConflictTest` and `ncopReasonsForwarded` to the parallel `LegislativeConflict` abstraction. Both section 146(8) predicates now require actual forwarding and a duration no greater than 30 days, conditional on a referred law being rejected.
- Added projections for the forwarding event and deadline in both abstractions, plus a counterexample showing that a nominal zero-day duration without transmission does not satisfy section 146(8).
- Updated the section 146(8) audit row and synchronized its corresponding remediation-queue record. The model still does not prove the decision date, destination authority or actual transmission/receipt in a real case.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(8), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commits: 95754b5c92a8a8f29035b85dbef9d43426ea2339 and 77d050fc1348b1df2ffd4884b51f9524ae7e5fec. Audit commit: a3e6f218fb835bf2241bedaae2059ef600b8af70. Queue commit: 051aff475a7ac35517c431780824f4b87872d4d9. Exact-head CI pending.


## 23 December 2026 — Section 146(8) CI correction and verification

- The first build after adding the forwarding-event requirement failed because two new proof blocks were placed before the later declaration of the rejected-law countermodel and before the `LegislativeConflict` structure. The failure was a declaration-order error, not a defect in the revised 30-day predicate.
- Moved those proofs to follow the relevant model and countermodel declarations. The corrected exact-head commit `9748dc4f9885215b893e8d0fde7f45bebe29f418` passed the Lean formalisation workflow 51441947044 and deployment workflow 51441948492. The immediately preceding failed build is retained in the history; it is not represented as a successful run.


## 23 December 2026 — Section 146(3): unreasonable-action purpose is an independent condition

- Reviewed the parallel enumerated-ground `LegislativeConflict` model against section 146(3). Unlike the earlier `NationalProvincialConflictTest`, it encoded the two listed forms of harm but omitted the separate statutory requirement that the national legislation be aimed at preventing unreasonable action by a province.
- Added `aimedAtPreventingUnreasonableProvincialAction` and made it an independent conjunct of `LegislativeConflict.subsection3GroundApplies`. Added theorem projections proving both the purpose condition and one of the two specified harms.
- Corrected the parallel Schedule 4(2)(c) fields so that the grounds are expressed as necessity conditions (national security, economic unity, common-market mobility, cross-boundary economic activity, equal opportunity/service access, and environmental protection), rather than merely desirable outcomes. The first `NationalProvincialConflictTest` model already represented these as necessity predicates.
- Updated the section 146(3), (3)(a) and (3)(b) audit rows and synchronized all three corresponding remediation-queue records. Legal unreasonableness, actual harm and legislative purpose remain case-specific legal/evidential inputs.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(2)–(3), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: 30232371c845d250715db8fb399ca9a972fe013b. Audit commit: 69bc5437554fd1812ca2f6ea5e4e13d32ee518b0. Queue commit: 0854618eb164dbe44ff75da9910cf3f7bfa582b6. Exact-head Lean CI pending.


## 23 December 2026 — Section 146(3) model correction after CI review

- The first section 146(3) refinement build exposed a field-placement mistake: the new unreasonable-action-purpose field had been duplicated in `NationalProvincialConflictTest` rather than added to the parallel `LegislativeConflict` structure. The resulting Lean errors were genuine and the failed run is not counted as verified.
- Corrected the structure: `NationalProvincialConflictTest` now has one purpose field, and `LegislativeConflict` has its own independent `aimedAtPreventingUnreasonableProvincialAction` field. The latter's subsection (3) predicate now explicitly depends on it.
- Corrected code commit: `198b1e4aff4fb347db6437c0d05b00cddc71d48e`. Lean workflow 51442653978 and deployment workflow 51442655799 were still running at the time of this record update. Do not treat this tranche as verified until the exact-head Lean run completes successfully.


## 23 December 2026 — Section 146(3) proof repair and exact-head verification pending

- The first corrected structure build then isolated a remaining proof issue: Lean's case split did not rewrite the dependent `ground` match in the attempted harm projection. Replaced that fragile proof path with an explicit two-branch definition of subsection (3): the unreasonable-prejudice ground carries its prejudice predicate, and the national-economic-policy ground carries its impairment predicate. The theorem now projects the harm directly from those two branches.
- Corrective code commit: `d7ab25aa15099e7b6c41cd9dd1ad8952cc8d5fd9`. Exact-head Lean workflow 51442958254 and deployment workflow 51442959494 were queued at the time of this update. Earlier failures remain recorded and are not counted as successful verification.


## 23 December 2026 — Section 146: explicit Schedule 4 scope in the parallel conflict model

- Review found that the parallel `LegislativeConflict` abstraction did not carry the section 146(1) Schedule 4 functional-area threshold. Its national- and provincial-precedence predicates could therefore be evaluated without establishing that the subject matter fell within Schedule 4, unlike the earlier `NationalProvincialConflictTest` model.
- Added `schedule4FunctionalArea` and made it a precondition for subsection (2), subsection (3), and subsection (5) outcomes. Subsection (2) retains its separate national-uniformity requirement; subsection (3) retains its unreasonable-action purpose and specified-harm requirements without incorrectly importing subsection (2)'s uniformity requirement. Added a theorem showing that either national or provincial precedence under this model entails Schedule 4 scope.
- Updated audit rows 146(1), (2), (3), (3)(a), (3)(b) and (5), and synchronized all six remediation records.
- CI exposed a declaration-order issue in the new scope theorem because it referred to the later `provincialLawPrevails` definition. The theorem was moved after the precedence predicates. The corrected code commit is `c33a4e373de368328943df28688589ff6219a1ab`; exact-head Lean workflow 51443413367 and deployment workflow 51443414595 were queued at the time of this update.
- Source: Department of Justice and Constitutional Development, Constitution, sections 146(1)–(5), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).


## 23 December 2026 — Section 146(3)(a): identify whose interests must be prejudiced

- Further source review found that the two conflict models represented prejudice to economic, health or security interests but did not specify the express territorial beneficiary in section 146(3)(a): another province or the country as a whole.
- Added `prejudiceAffectsAnotherProvinceOrCountry` to both `NationalProvincialConflictTest` and `LegislativeConflict`. The paragraph (a) branch now requires both the prejudice and the affected-interest boundary; the paragraph (b) national-economic-policy impairment remains an independent alternative and does not inherit paragraph (a)'s additional condition.
- Added theorem projections for the affected-interest requirement and updated the section 146(3), (3)(a) and (3)(b) audit records; synchronized all three remediation-queue records. The identity and impact of the affected interest remain factual/legal inputs in an actual dispute.
- Source: Department of Justice and Constitutional Development, Constitution, section 146(3)(a)–(b), https://www.justice.gov.za/legislation/constitution/chp06.html (accessed 23 December 2026).
- Code commit: `5f6df0cf6b3f7a88813cd391103dbb7b59c73d1b`. Audit commit: `5cde4dfa586f03f4f74e7cebc4a82a88d761bdc0`. Queue commit: `4f97b03811e3235d4358559d034fdb2680430542`. Exact-head Lean CI pending.


## 23 December 2026 — Section 154: distinguish intergovernmental support and condition draft-publication duties

- Replaced the single undifferentiated section 154(1) support predicate with separate national/provincial government duties, legislative/other measures, and the three stated municipal capacity dimensions: managing own affairs, exercising powers and performing functions.
- Corrected section 154(2)'s trigger. Publication and representation-opportunity duties now arise only where draft national or provincial legislation affects the status, institutions, powers or functions of local government. For an affected draft, the model requires publication for public comment before introduction and an opportunity for organised local government, municipalities and other interested persons to make representations; it does not require actual representations to be made.
- Added a valid unaffected-draft countermodel with no section 154(2) publication, and an invalid affected-draft countermodel where publication occurs only after introduction. Added direct theorem anchors for the support dimensions and conditional publication/participation duties.
- Updated both section 154 audit rows and synchronized both remediation-queue records. The legal classification of whether a particular draft affects local government remains a case-specific input.
- Source: Department of Justice and Constitutional Development, Constitution, section 154(1)–(2), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code commits: `bbb2e1f4db3a198e758aa71653140c302abf2ba3` and `151b486529e8be74d5fe42e9573db04ecafb9853`. The first Lean build failed because older theorem anchors still referenced the replaced fields; those anchors were updated to the new predicates. Exact-head Lean workflow 51444524788 and deployment workflow 51444526300 were queued at the time of this record update.


## 23 December 2026 — Section 155(4) and (7): correct scope of service-delivery consideration and regulatory competence

- Corrected section 155(4): the equitable-and-sustainable-service consideration applies to the whole body of national legislation required by subsection (3), not merely to the B/C division-of-powers component. Renamed the predicate to `subsection3LegislationTakesIntoAccountEquitableAndSustainableServices` and updated its theorem anchor.
- Removed section 155(7)'s regulatory authority from the mandatory municipality-establishment validity conjunction. Subsection (7) confers legislative and executive authority to regulate the exercise of municipal executive authority for Schedule 4/5 functions; it does not require that every establishment framework actually exercise that authority.
- Added a separate `MunicipalExecutiveAuthorityRegulation` model with national/provincial regulator variants, Schedule 4/5 scope, the section 156(1) executive-authority boundary, both legislative/executive authority dimensions, and the section 44 constraint on national-government exercise. Added direct theorem anchors for the subject-matter and national section 44 limits.
- Updated the section 155(4) and 155(7) audit rows and synchronized both remediation records. The model does not decide whether a real regulatory measure is constitutionally justified or complies with section 44 on the facts.
- Source: Department of Justice and Constitutional Development, Constitution, section 155(4)–(7), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code commits: `fa06f189a61677a166287c011b18ca93de50f93e` and `d8bb59d2e147fc1623ac4bd59fb22a407e2ed0bf`. Audit commit: `797576b5d6d606bdf0a491258ad771c35f2a4eb7`. Queue commit: `92fb88c8b744ab7b9115f3196d2946998b00fdbf`. Exact-head Lean workflow 51445015542 was still running at the time of this record update.


## 23 December 2026 — Section 155(7) purpose refinement and build verification

- The first corrected section 155 build passed on code commit `850c8d692b6edf3360efd7d85f04a1ffe8ac4e93` (Lean workflow 51445321168; deployment workflow 51445322643). The preceding failed build was caused by an incorrect projection in the national-government section 44 proof and was corrected before this successful run.
- Further semantic review refined section 155(7): the separate regulatory-competence model now expressly records that regulation must be directed to ensuring effective municipal performance, in addition to being confined to Schedule 4/5 functions and the exercise of municipal executive authority under section 156(1). National regulation remains subject to section 44.
- Corrected the section 155(4) declaration comment to reflect that equitable/sustainable service considerations apply to all subsection (3) legislation, not only the B/C power-division limb. Updated the section 155(7) audit and queue wording to record the effective-performance purpose.
- Latest code commit: `a81e124af2665b1fd5bb60de7d113f01c833ae19`; comment commit: `f2fc070a2244a330a21561c1434f61c14b8c6c6c`; audit commit: `0d01a41ce8e3910333670a6e1e21047c5c2c9dfa`; queue commit: `b300b16f4817f3c6381a8a912e9c4cc8a913c87f`. Exact-head Lean workflow for the final code/documentation state was still running at the time of this update.


## 23 December 2026 — Section 157(1): every Municipal Council must include elected members

- Review of the composition model found that its former non-empty-total condition admitted a Council made up entirely of appointed members. Section 157(1) requires elected members; appointed members are an additional route available only where national legislation provides for it.
- Changed both `MunicipalCouncilComposition.valid` and `validWithElectoralSystem` to require at least one elected member. The electoral framework is therefore mandatory for the elected route, while the national-law and fair-representation conditions remain conditional on appointed members actually being included.
- Added a theorem exposing the elected-member minimum and a countermodel rejecting an appointed-only Council even where national-law authority and fair representation are asserted. Updated the section 157(1) audit row and synchronized its remediation-queue record.
- CI on the first code commit `67aec11cd5513397d8fc0eb763d55086b215e355` caught stale theorem projections after the validity predicate changed. Those theorem anchors were corrected in `575eae32ef139f4e8cb172f6b8987b8a72991bc7`; exact-head Lean workflow 51446257566 and deployment workflow 51446258716 were queued at the time of this record update.
- Source: Department of Justice and Constitutional Development, Constitution, section 157(1), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).


## 23 December 2026 — Section 146(6): distinguish delegated legislation from primary Acts

- Reviewed the section 146(6) model against the current official constitutional text and the constitutional distinction between primary Acts and laws made under enabling Acts. The previous field name, `lawMadeUnderActOfParliamentOrProvincialAct`, was too ambiguous and could be read as sweeping primary Acts into the NCOP-approval condition.
- Renamed the predicate in both parallel conflict models to `isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct`, documenting that subsection (6) concerns delegated legislation made under an Act, not primary Acts themselves.
- Added two proved equivalences: where the law is not delegated legislation, national precedence depends on the substantive subsection (2)/(3) grounds without an added NCOP approval gate; provincial precedence under subsection (5) likewise does not acquire a subsection (6) approval condition merely because the instrument is a primary provincial Act.
- Updated the section 146(6) audit row and synchronized all 22 section 146 remediation-queue records. The model still takes legal classification of an actual instrument, enabling authority and NCOP process facts as explicit inputs; it does not infer them from an instrument's label.
- Sources: Department of Justice and Constitutional Development, Constitution, section 146(6)–(8), https://www.justice.gov.za/legislation/constitution/chp06.html; National Council of Provinces, *The Role of the NCOP in the Approval of Legislation Made in Terms of Acts of Parliament and Provincial Acts* (supporting distinction between delegated instruments and principal Acts).
- Code commit: 681499c0d57f6948749fa5775102c57cf2f74343. Audit commit: d214c91fbe9201167978fc3566a81e9d277f8440. Queue commit: 280ab1e9b382a08b92837f9be00d0f709df62876. Exact-head CI pending.


## 23 December 2026 — Sections 146(6) and 148: tighten conflict-of-laws triggers

- Section 146(6): clarified that the NCOP approval gate is for delegated legislation made under an Act, not primary Acts. Renamed the predicate in both conflict models and proved that primary national and provincial Acts do not acquire the subsection (6) approval condition merely because they are Acts. Audit row 146(6) updated; all 22 section 146 remediation-queue rows synchronized.
- Section 148: found that the previous model activated national-law precedence whenever any dispute could not be resolved by a court, without requiring that the dispute concern a conflict between the relevant national and provincial law or provincial constitution. Added an explicit qualifying-conflict predicate, gated the precedence rule on both conditions, and added a countermodel for an unrelated unresolvable dispute. Updated the section 148 audit row and synchronized its remediation-queue record.
- Sources: Department of Justice and Constitutional Development, Constitution, sections 146(6)–(8) and 148, https://www.justice.gov.za/legislation/constitution/chp06.html; National Council of Provinces material on approval of legislation made under Acts, distinguishing delegated instruments from primary legislation.
- Section 146 code commit: 681499c0d57f6948749fa5775102c57cf2f74343. Section 148 code commit: d26644710c425877ce42010d74b2543f5f45089e. Audit commits: d214c91fbe9201167978fc3566a81e9d277f8440 and b5ed1257cfe4517ddd8055329a643a9db94a3e8c. Queue commits: 280ab1e9b382a08b92837f9be00d0f709df62876 and d1a751dd991e12539a1e8b1a9e77cfe9185878d4. Exact-head CI pending.


## 23 December 2026 — Section 157(1): correct the alternative appointed-only Council route

- Source review of section 157(1) exposed a substantive error in the existing formalisation. It had treated elected members as mandatory in every Municipal Council and rejected an appointed-only Council. The constitutional text expressly permits a Council consisting of members appointed by other Municipal Councils where national legislation provides for that route.
- Replaced the mandatory-elected-member predicate with the actual alternatives: at least one elected member or at least one appointed member; where appointed members are used, national legislation must authorise the route and the appointment system must provide fair representation. Electoral-system requirements under subsections (2)–(3) are now conditional on elected members being present.
- Added a valid appointed-only example and proof, plus an invalid countermodel where appointed members lack national statutory authority. Removed the earlier false theorem that every Council must include elected members.
- Updated the section 157(1) audit row and synchronized all 14 section 157 remediation-queue records.
- Source: Department of Justice and Constitutional Development, Constitution, section 157(1)–(3) and (6), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code commit: d1592b643d2dcd10a9a7bf1874f467521fe5193e. Audit commit: 2a4167b597cc519df2be4519511e602fe0907237. Queue commit: 804eb1cf19d91344ec7c9b74bc0d3f964bc421a6. Exact-head CI pending.


## 23 December 2026 — Section 157(1)(b)(i): encode the appointing-council representation relationship

- Further clause-level review refined the appointed-only correction: it is not enough that a member is simply appointed under national legislation. Section 157(1)(b)(i) specifies members appointed **by other Municipal Councils to represent those other Councils**.
- Added a separate predicate for that appointing-council representative relationship. The appointment route now requires statutory authority, appointment by another Municipal Council to represent it, and the fair-representation condition. The valid appointed-only example and the invalid no-statutory-authority countermodel were updated accordingly.
- Updated the section 157(1)(b)(i) audit row and synchronized all 14 section 157 remediation-queue records.
- Source: Department of Justice and Constitutional Development, Constitution, section 157(1)(b)(i) and (6), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code commit: e4702157e997d8fc5b237884644830b6bdea348d. Audit commit: 1a6165991fd08edf2d6607cdeb6a7ef4663d1701. Queue commit: 94ccff5e5dc28dbc3bf9eb502da662357f0cd0f2. Exact-head CI pending.


## 23 December 2026 — Section 157(1)(b)(i) and (6): finalise appointment-route proof obligations

- Completed the section 157 appointment-route correction by carrying the appointed-by-other-Municipal-Councils-to-represent-them condition through both the composition predicate and the section 157(6) proof anchor. The appointed-only route is permitted only with national statutory authority, representation by other Municipal Councils of those Councils, and fair representation of the appointing Council's parties and interests.
- The first CI pass exposed a stale section 157(6) theorem conclusion that still returned only statutory authority and fair representation. Corrected the theorem to return the full three-part condition. This was a genuine proof/API mismatch; it is not being reported as verified until the exact-head build completes.
- Latest code commit: ab94a0c3e9bc35b3d17d46f70188518840776230. Lean workflow 51448879656 is running; exact-head CI pending.


## 23 December 2026 — Section 162: separate publication from public accessibility

- Corrected a substantive overstatement in the by-law model. Section 162(1) says a by-law may be enforced only after publication in the relevant provincial official gazette. Section 162(3) separately requires public accessibility; the text does not make accessibility an additional subsection (1) enforcement precondition.
- Changed `MunicipalBylawPublication.enforceable` to depend on gazette publication alone and represented accessibility as a separate duty. The former countermodel—published but inaccessible—now proves both that the subsection (1) publication precondition is met and that the subsection (3) accessibility duty is breached. The accessible-but-unpublished countermodel remains unenforceable.
- Updated the section 162(1) and (3) audit rows and synchronized all three section 162 remediation-queue records. The model does not decide what remedial consequences follow from a breach of subsection (3), nor does it exclude other statutory grounds affecting enforceability.
- Source: Department of Justice and Constitutional Development, Constitution, section 162(1)–(3), https://www.justice.gov.za/legislation/constitution/chp07.html (accessed 23 December 2026).
- Code commit: 80be04e009eae65cd94c4bc172e81b56a84de9ec. Audit commit: 8d15a97d09e3fe9b18baa5f01a47541129f6d69e. Queue commit: f11baf0d9653c5a2501a84fd9644af6b5368fdc3. Exact-head CI pending.


## 23 December 2026 — Section 162 proof correction; restore omitted Chapter 7 coverage rows

- The first section 162 build after separating publication and accessibility exposed two stale theorem projections: the enforcement theorem still projected the former publication/accessibility conjunction, and the accessibility theorem still derived subsection (3) accessibility from enforceability. Corrected the former to return the publication predicate directly and changed the latter to require the separate accessibility-duty predicate. The exact code commit `c9ec674222c0893c49f2232ec3dfb73487ed7e62` passed the Lean formalisation workflow (run 51449565099).
- A coverage check of `CHAPTER7_CLAUSE_AUDIT.tsv` found that sections 161 and 164 had no clause audit records despite having Lean models. Added the missing audit rows, then added matching remediation-queue records for both sections. The Chapter 7 audit now explicitly covers these two previously omitted provisions.
- Section 161 records the permissive constitutional authority and the statutory minimums/interim default under section 28 of the Municipal Structures Act; province-specific implementation and current-law review remain open. Section 164 records both national and framework-constrained provincial prescription routes for residual local-government matters.
- Audit commit: `284410d7001c20baf740f7df705588d667adfbd3`. Queue commits: `2477d8fc13e29beea4b5ee55ad7229e0acf628b1` and `e75a1a7b11d0b9383b74d09c19dfe1499660a4ab`. Latest exact-head CI pending.


## 23 December 2026 — Correct Chapter 7 audit scope for unnumbered sections 161 and 164

- The Chapter 7 source register revealed that sections 161 and 164 are unnumbered operative-text provisions, already reconciled in `UNNUMBERED_TEXT_REGISTER.tsv` and generated into `CLAUSE_COVERAGE.tsv` as `clause_path=text`. They are not part of the 103 numbered clause records governed by `CHAPTER7_CLAUSE_AUDIT.tsv` or the numbered-clause remediation queue.
- An initial attempt to add them as numbered audit/queue rows correctly failed the Chapter 7 validator's exact indexed-clause count. Removed those two misclassified rows. Their substantive Lean models and unnumbered-text reconciliations remain intact: section 161 is `MODEL_SCOPE_RECONCILED` and section 164 is `MODEL_SCOPE_RECONCILED`.
- The dedicated unnumbered-text register is the correct audit surface for these provisions; do not re-add them as numbered clauses. Chapter 7 numbered-clause audit and remediation queue remain aligned at 103 records, while the full Chapter 7 source register also accounts for the two unnumbered operative provisions.
- Cleanup commits: audit `d6fee881ea1ce1936a1b616969322e257f7fbb24`; queue `ef379da1cf18ae63d6511aa79a2f6b7982935584`. Exact-head CI pending.


## 23 December 2026 — Section 162: preserve the distinction between a necessary and sufficient condition

- A further semantic review identified that the first correction still overclaimed: defining `enforceable := published` would turn section 162(1)'s necessary publication precondition into a sufficient condition for enforceability under all law. The Constitution says a by-law may be enforced **only after** publication; it does not say publication alone resolves every other legal condition.
- Replaced that definition with `publicationRuleSatisfied := enforcementOccurs → publishedInRelevantProvincialGazette`. The enforcement event is explicit. A published but inaccessible by-law can satisfy the subsection (1) publication rule while separately breaching subsection (3); this is not a theorem that it is enforceable overall. An attempted enforcement of an accessible but unpublished by-law violates subsection (1).
- Updated the section 162(1) and (3) audit rows and synchronized all three remediation-queue records. This corrects both the earlier overstatement and the earlier mistaken accessibility-as-enforcement-precondition model.
- Code commits: `898d2d1e99a555613a50c03f8d244168fa25aedb` and `22576a399530dc444c2234b9da3cbd93298c0745`. Audit commit: `4a6e45851b82adc6592c0183d8acf2dae5c06953`. Queue commit: `46e834e87e92bed324fb91706e944f9f66b54c40`. Exact-head CI pending.


## 23 December 2026 — Verification closure for current Chapter 6–7 tranche

- Exact-head Lean formalisation workflow passed on commit `524ea536c0b2f57f3f1a7c066dfb6393819717ee` (run 51451059507). This includes the section 146/148 corrections, section 157 alternative composition and appointing-council conditions, section 162 necessary-publication model, and corrected section 157/159/162 proof obligations.
- The earlier Chapter 7 audit-count failure was resolved by restoring the proper division: the 103 numbered clauses belong in `CHAPTER7_CLAUSE_AUDIT.tsv` and the numbered remediation queue; sections 161 and 164 are unnumbered operative text, already reconciled in `UNNUMBERED_TEXT_REGISTER.tsv` and generated `CLAUSE_COVERAGE.tsv`. They are not extra numbered audit rows.
- Chapter 7 numbered audit and queue are again aligned at 103 records. The source register retains the separate unnumbered records for sections 161 and 164. The current Chapter 7 models remain partial pending full doctrinal, current-law and case-law review; a passing Lean build verifies proofs, not exhaustive legal correctness.


## 23 December 2026 — Section 173: distinguish vested inherent power from its exercise

- Review of the Judiciary model found that `InherentJudicialPower.valid` required a listed court to be actively protecting/regulating its process and developing common law in every represented case. Section 173 vests those inherent powers; it does not command both powers to be exercised continuously or in every matter.
- Changed the validity predicate to identify the three constitutional holders (Constitutional Court, Supreme Court of Appeal and High Court of South Africa). Added a separate exercise-compliance predicate: when either aspect is exercised, the interests of justice must be taken into account. Added a countermodel showing that a listed court retains the inherent power even when neither aspect is currently exercised.
- Updated unnumbered-text record U077 with the corrected semantics and new proof anchors. Section 173 remains partial pending deeper case-law analysis of the scope and limits of inherent jurisdiction.
- Code commit: `5c723515c57089cd399b38ed9f366c47c94b2a4c`. Unnumbered-text register commit: `991bb8d2bc5f976eca775c00ae3bd88e644ee24b`. Exact-head CI pending.


## 23 December 2026 — Section 173 theorem alignment

- The first section 173 build exposed one remaining legacy theorem whose conclusion still required both inherent powers to be exercised and the interests of justice to be considered in every represented situation. Updated it to prove the vesting of the power in the three listed superior courts; the separate conditional exercise theorem carries the interests-of-justice constraint.
- Added the retained theorem to unnumbered-text record U077. The prior failed run was a stale theorem conclusion, not a problem with the new holder/exercise distinction.
- Code correction commit: `d2e3ffc625d6fd56f0562696c6532d13accf59d6`. Register commit: `35623dbd47f81da3b0dde17cae6025b2b83075e5`. Exact-head CI pending.


## 23 December 2026 — Section 176(2): preserve judicial tenure until statutory discharge

- Review found that `JudicialTenureAndRemuneration.valid` incorrectly required every non-Constitutional Court judge to have already been discharged from active service under an Act of Parliament. Section 176(2) instead states that other judges hold office **until** such statutory discharge; discharge is a terminating event, not a condition that must already have occurred.
- Added an explicit `otherJudgeStillInOffice` state and modelled the tenure relation as continued office exactly while the statutory discharge event has not occurred. Added a valid countermodel for a judge who has not yet been discharged and remains in office. The section 176 theorem now exposes that relation and continues to protect judicial salaries, allowances and benefits against reduction.
- Updated the section 176(1)–(2) audit rows and synchronized all three section 176 remediation-queue records. Grounds, procedures and retirement rules for statutory discharge remain outside this abstract model and require current-law review.
- Code commits: `9bb7ec4ad150f74af6c69a280e5a93b16829e5fc` and `9e20a921c19d9232f7a2ccd0b525cdb6a086772a`. Audit commit: `54bbdf1e3387401261791f3f93eed7704fd2bd91`. Queue commit: `65c0be57fb070775fade04430d6b0850ca72a487`. Exact-head CI pending.


## 24 December 2026 — Chapter 8: sections 177–179 substantive corrections and formalisation

- **Section 177 — removal and suspension.** Strengthened the removal rule in both directions: an adopted National Assembly removal resolution requires a qualifying JSC finding and support of at least two thirds of all Assembly members, and presidential removal is prohibited unless those same constitutional predicates are satisfied. The President's duty to remove upon adoption of a qualifying resolution remains mandatory. Suspension remains a separate discretionary power, conditional on a pending section 177(1) procedure and JSC advice; a countermodel shows that advice does not compel suspension. The first build exposed a stale conjunction projection in the suspension theorem; corrected it and verified the exact code head.
- **Section 178(6) — majority of Commission members.** Added an arithmetic decision model using total JSC membership as the denominator, with supporting votes bounded by total membership and strictly greater than half. A 5-of-10 countermodel demonstrates that exactly half is not a majority. This is distinct from a majority of votes cast.
- **Section 179 — prosecuting authority.** Refined the NDPP model to separate mandatory policy determination (ministerial concurrence and DPP consultation), mandatory issuance of policy directives, and the distinct obligation that policy/directives be observed in the prosecution process. Separated the NDPP's discretionary intervention power from the occurrence of intervention: intervention is permitted on directive non-compliance but is not compelled in every instance. Added review safeguards requiring consultation with the relevant DPP and representations from the accused and complainant, plus any other party the NDPP considers relevant, within the specified period. The process-observance, intervention, and review rules are represented by separate predicates and countermodels rather than conflated into a single boolean.
- Updated the Chapter 8 clause audit for sections 177, 178(6) and 179, and synchronized all corresponding remediation-queue records. Source basis: Department of Justice, Constitution, Chapter 8, sections 177–179, https://www.justice.gov.za/legislation/constitution/chp08.html (accessed 24 December 2026).
- Exact-head Lean workflow passed on commit `9fc7f027d9d475beac5def2572af7a32c3f32e1c` (run 51462647814) and the subsequent audit/queue head `057b3fd441aaef0e64b49534b3d7d287013f9952` (run 51462769052). Deployment succeeded on both runs. The earlier failed runs were corrected before this verified head; do not treat them as successful.
- Code commits: `0868e84f5b91d7d6412a75a305593651de211523`, `66a103dfa1d73f183d99bd31b40fd8670e22299a`, `2d54b81632841d8b0d847661877e7265147db1bc`, `9c80f4b8521086dc861b1c0841e8d4dc79188436`, `2348efdae687f07fbdb35e89959a6ef5c511d462`, `571314eb4a18172927d015efd28350712c9354a5`, `0cf459095a066c578e85ed3e9273acd363d50b6d`, and `9fc7f027d9d475beac5def2572af7a32c3f32e1c`. Audit commits: `aef474e5f4769c06e85299f8a0ea1bbb1088bafd`, `a11119c91c288d0b0a0f261a1b43634af2d7b8f6`, `87b8b223cffd600e9cabba466e0046acc990f469`, `1df8087975ddb7a214467fb7e891b911940653ee`. Queue commits: `88f913231cc5286ae0d173728c6405c329b2ad21`, `b926ae5a6f335889ef7808593242bcf4cd8cf214`, `1807a1b4bc08a2732ae30833b50bd6d3aa6dfe3d`, `057b3fd441aaef0e64b49534b3d7d287013f9952`.
- These are substantive, CI-verified formalisation increments, not completion of Chapter 8 or the Constitution. Remaining work includes full clause-by-clause semantics, current-law and amendment reconciliation, source-to-model review, and independent legal validation.


## 24 December 2026 — Chapter 8: sections 178(2), 178(8) and audit correction

- **Section 178(2) — professional nominations and vacancies.** Replaced the earlier Boolean-only treatment with separate counts for advocate nominees, advocate vacancies, advocates appointed, attorney nominees, attorney vacancies and attorneys appointed. When nominees equal vacancies, all must be appointed. When nominees exceed vacancies, the model requires consultation, profession-wide representation and appointment of exactly enough nominees to fill the vacancies. Appointments cannot exceed nominees. Added a countermodel rejecting five nominees for three vacancies where only two are appointed.
- **Section 178(8) — alternate categories.** Source review found a category-mapping error in the earlier model/comment: subsection (1)(c) is the Judge President designated by the Judges Presidents, not a President's appointee. Corrected the five routes in subsection (8): the President's subsection (1)(j) designees; the Judge President under (c); advocates under (e); attorneys under (f); and the law teacher under (g). The Justice Minister's alternate under (d) and Division-specific members under (k) are not included in the subsection (8) list.
- Updated the section 178(2) and 178(8) Chapter 8 audit entries and synchronized their remediation-queue records. The exact-head Lean workflow passed on commit `52e1842b19d71a094489173a8b8b7cbdba13ffbb` (run 51463716230); deployment also succeeded (run 51463717587). This exact-head build includes the earlier sections 177–179 corrections and the section 178(6) majority-of-all-members model.
- Code commits for this tranche: `577b090a51d5a948f377927f267c8c08b6c47597`, `830bf5405206688c3a3b9c7b27528b9ed3045f80`, `c92ea27dc7005df36bdd9c64c960ff7fbb522898`, `b88fa87f840d1f637018fc0ca9847e2d68a19f49`, `029bcd943ed67d33fe00efda7cbf59552c1fc4e7`, and `52e1842b19d71a094489173a8b8b7cbdba13ffbb`. Audit commits: `f2a4a706011ace5b075b49e58e8cbfe0dd293bc5`, `8e22620359ccd7c4c2f9fe8b52e32677ede8794c`. Queue commits: `d0de2704f674c4125928033902b018fc919f8d4a`, `da41e5bbde703de7e2bdf988252fa7fbddf3be0f`.
- These are bounded clause-level models, not a claim that section 178 or Chapter 8 is complete. Remaining work includes the substantive procedural framework for JSC decisions, legal interpretation of profession-wide representation, full source/current-law review, and further section-by-section formalisation.


## 24 December 2026 — Chapter 8: section 178(3) tenure and subsection allocation corrections

- **Section 178(3) — member tenure.** Replaced two disconnected compliance flags with an explicit tenure relation. NCOP-designated members remain in service only until joint replacement or a vacancy in their number; other members remain in service until replaced by their designating or nominating authority. Added a valid pre-trigger state and a countermodel rejecting continued NCOP membership after a vacancy.
- **Sections 178(4) and 178(5) — corrected source allocation.** A source-to-model review found that the theorem describing exclusion of Assembly/NCOP designees from non-appointment business had been labelled subsection (4). That rule, together with the Commission's advisory power, belongs to subsection (5). Subsection (4) instead assigns the Commission the powers and functions conferred by the Constitution and national legislation. Added a separate subsection (4) theorem and corrected both audit entries and queue traces.
- The Chapter 8 source register confirms sections 170, 171 and 173 are unnumbered operative provisions and are reconciled in `UNNUMBERED_TEXT_REGISTER.tsv`; they are not missing numbered audit rows. Chapter 8 currently has 124 numbered audit records matched by 124 queue records, plus those separately registered unnumbered operative provisions and amendment-provenance notes.
- Exact-head Lean build passed on code commit `7caef10878e9497672ecad87d1e2e036bd7d8d41` (run 51465105232). The immediately preceding build failed on a stale destructuring pattern after the tenure structure was added; the pattern was corrected before this passing run. Deployment succeeded on the preceding source/audit update.
- Code commits: `1c1c60ba4121d1b4a5a8d56b222af892eb64b2c4`, `27ecc2c2364b33497dd51794c5ae9fb9e535e4e4`, `3c404c6b42a14ae83fd449a35b91621e9598051f`, `7caef10878e9497672ecad87d1e2e036bd7d8d41`, `90c47a164db49d9cd1086464f216ec88e51704c1`. Audit commits: `462d1971aa5ef12c2ab88fa48ca49fc91aac3c81`, `526df339f1bc9df394b61eb09276309ce6e75893`, `af184da066e498714a5a2793f26cbe38f6aa49f4`. Queue commits: `3159ad8e35b4e839efcef2fdebb48a59e5181a93`, `86cbc713668857df685954f9a0785f01996bc51f`, `7d24b1bd4526bffabcf35fd1d73bb579ff36b706`.
- Section 178 remains partial: the model does not yet formalise all Commission procedural rules, the substantive test for profession-wide representation, or all statutory/case-law limits. Passing CI verifies Lean consistency, not exhaustive legal correctness.


## 24 December 2026 — Section 179(7): complete the residual national-legislation reservation

- Re-read the full section 179 source against the prosecuting-authority model. Subsections (1)–(6) had corresponding structural, mandate, policy/directive, intervention/review and ministerial-responsibility predicates, but subsection (7) was absent from `NationalProsecutingAuthority.compliant`: the requirement that all other matters concerning the prosecuting authority be determined by national legislation was not represented in the base compliance model.
- Added `otherMattersDeterminedByNationalLegislation` to `NationalProsecutingAuthority`, incorporated it into the compliance predicate, and extended `section179_national_prosecuting_authority_structure_and_mandate` to expose it. This is a constitutional duty/reservation, not a claim that the model enumerates every statute or residual matter.
- Updated the section 179(7) clause audit and its remediation-queue trace. The remaining gap is statutory completeness: enumerate and verify the current national legislation that determines the residual matters, including amendments and commencement, and assess applicable case law.
- Code commit: `450be6349efe5068e4792f821bc6b506119ce5ae`. Audit commit: `5919afbd5cf304d2d2d8f2885744350d62dd7be3`. Queue commit: `cea23a60ed931f0e61a7c2805762f4b58470bd2e`. Exact-head Lean CI pending.


## 24 December 2026 — Section 179(7) model added; Chapter 8 audit references repaired

- Added the previously absent section 179(7) requirement to the core `NationalProsecutingAuthority.compliant` predicate: all other matters concerning the prosecuting authority must be determined by national legislation. The section 179(7) audit row and queue record now point to the strengthened compliance model and its theorem.
- Exact-head Lean compilation succeeded after correcting two stale section 180 proof scripts. The full workflow then failed at the Chapter 8 audit validator—not at Lean compilation—because three section 180 audit rows referred directly to structure fields as if they were standalone declarations. Repointed those rows to the declared `OtherAdministrationOfJusticeMatters.valid` predicate and `section180_lists_permissive_legislative_subjects` theorem; synchronized the three queue rows. No operative source text was changed.
- Code commits: `450be6349efe5068e4792f821bc6b506119ce5ae` (section 179(7)) and `53367762e10e80d09d2136e2ecc895b3692c4d79` (proof correction). Audit commits: `5919afbd5cf304d2d2d8f2885744350d62dd7be3` and `c82ace60673854514edc8886cf6533576c488b5c`. Queue commits: `cea23a60ed931f0e61a7c2805762f4b58470bd2e` and `87dd7babd66c82122cdfc321ad5b04d967f9dce2`. Exact-head CI for the corrected audit is pending.


## 24 December 2026 — Exact-head verification and Chapter 9 source-coverage review

- Exact-head Lean formalisation and deployment workflows both passed on the current documentation commit `029e2d5a68c9d97a9f7bbfc2480a6d389c8aa442` (Lean run 51475912948; deployment run 51475914155). The successful run includes the section 179(7) national-legislation predicate, the corrected section 180 proof scripts, and the repaired Chapter 8 audit/queue declaration parity.
- The intermediate audit-only commit `c82ace60673854514edc8886cf6533576c488b5c` failed queue validation because it ran before the matching queue update landed. The queue was then synchronized in `87dd7babd66c82122cdfc321ad5b04d967f9dce2`; the subsequent exact-head workflow passed. This was a sequencing mismatch, not a remaining Lean or audit defect.
- Began the Chapter 9 source-to-model pass. The chapter contains 84 numbered audit records across sections 181, 182, 184–188, 190, 193 and 194. Sections 183, 189, 191 and 192 are separately recorded as unnumbered operative text in `UNNUMBERED_TEXT_REGISTER.tsv`; their absence from the numbered audit is intentional. Next review is section 193 appointment/removal semantics and the institutional-specific sections.


## 24 December 2026 — Chapter 9: constrain appointment and removal vote arithmetic

- **Section 193(5).** The appointment threshold model previously checked only the percentage inequality. It could therefore accept an impossible record, such as 100 supporting votes in an Assembly of 10, and did not reject a zero-member denominator. Both appointment categories now require a positive total membership, affirmative votes no greater than membership, and the existing category-specific threshold (at least 60% for Public Protector/Auditor-General; a majority for a Commission member). Added explicit overcount and zero-denominator countermodels. Lean build passed on code commit `fc19556c173c002f372ccdb77507a14880aa7b78` (run 51476374623).
- **Section 194(2).** Applied the same safeguards to removal resolutions: positive Assembly membership, votes bounded by membership, and the distinct two-thirds / majority thresholds. Added countermodels for impossible overcount and zero-member Assembly records. Updated the section 194(2) audit entries and all three matching queue records.
- The model still treats actual membership and vote totals as factual inputs; it does not determine the validity of a real parliamentary division, quorum, or procedural compliance. Those matters remain for evidence and legal review.
- Section 194 code commit: `7c82a3b3775b416506697af1b8bbbc13b23d9fa1`. Audit commit: `7ad24332d987b9ba3247d17c2ee8eee25d7531da`. Queue commit: `82aef4a7b48b81bfd69b1d606db420af0831f7af`. Exact-head CI pending.


## 24 December 2026 — Chapter 9: separate institutional powers from mandatory duties

- **Section 182 — Public Protector.** Recast the investigation, reporting and remedial-action provisions as vested powers rather than mandatory actions in every case. Accessibility, the exclusion of court-decision investigations, and the public-report rule remain separate compliance constraints. Additional statutory powers are conditional on legislation prescribing them. Added a countermodel with all three powers available but none exercised in the represented matter.
- **Section 184 — SAHRC.** Kept the three subsection (1) promotion/monitoring duties and the annual subsection (3) information-request duty mandatory. Recast subsection (2) investigation/report, redress, research and education provisions as powers, with a non-exercise countermodel. Section 184(4) statutory additions are conditional. Added a direct theorem for the annual information duty and retained the seven-category list.
- **Sections 185 and 187 — CRL and Gender Equality Commissions.** Distinguished their primary objects/mandatory equality functions from powers to monitor, investigate, research, educate, lobby, advise and report. Added non-exercise countermodels. The CRL Commission's subsection (3) referral to the SAHRC is discretionary and constrained to matters within its powers/functions. Additional statutory powers are conditional.
- **Sections 188 and 190 — Auditor-General and Electoral Commission.** Removed additional statutory powers from the core compliance predicates; those powers now attach conditionally when national legislation prescribes them. Mandatory audit/reporting and election-management/result duties remain in the core predicates. The Auditor-General's discretionary audit route remains separately modelled.
- Updated Chapter 9 clause audit records and remediation-queue traces for the affected clauses. Exact-head Lean compilation passed on code commit `23285453bfb1a1a6d250efdd9bd61ab242141ef3` (run 51478407134); this includes the power/duty refactor through section 190 and the corrected section 190 theorem projection. The subsequent section 184 annual-duty proof anchor and audit/queue synchronization are undergoing exact-head verification (run 51478599298).
- Code commits: `95915321ee3d576198af25cb2cb2b151fe31c760`, `f2866605ac0e5ae0453f34f5cf224befd87def2b`, `fdc0c39860116aebd3f6d76624025dcca975ddc3`, `fb9e3db8fc2acd8315628247c6d8fd09ba380f6d`, `791d6fc7d4fda656a685c00f4fc784fe1f8525b6`, `de4ba324c39c1a054e5c1f7252a9ee3fb357ab9b`, `23285453bfb1a1a6d250efdd9bd61ab242141ef3`, `b5368987ae4ab504b7556650444fc78ca7e95925`. Audit commits: `89b26e3202367a4408196b993989cd0a765d794a`, `f87b01223802ed2b7502aad9ffd8e3aa06efc77b`, `9b52dc093ff9543160f7ef220b92916816834aea`, `5f93fde8eed5d8f3b42e3c1870dcba9cf1ef2d33`. Queue commits: `16825b48fc5e9fb5ccaf2cf1c081276bb0a37cc4`, `f2007ca7b45ea5dab705d7b69c1ecad50bd93385`, `e17f8ee43aa1ff2bf5241a0d75eeb7abc0e25e1b`, `6a2b796acc94b3c8fd8d7f50bd3915dc0c02b21d`.


## 24 December 2026 — Chapter 9: stage section 194 removal/suspension and condition section 188 reporting

- **Section 194 — staged removal process.** Replaced the former model, which required a committee finding, Assembly resolution and presidential removal in every valid record, with stage-sensitive rules. A committee finding must be on a specified ground; an Assembly resolution requires that finding and the applicable vote threshold; presidential removal is mandatory if and only if the Assembly resolution is adopted. Suspension is a distinct discretionary power available once committee proceedings have begun, including before an Assembly resolution. Added countermodels for pre-resolution suspension and for proceedings in which the President does not suspend.
- **Section 188(3) — conditional recipient.** The Auditor-General must submit reports to an interested legislature and make them public. Submission to another authority is required only if national legislation prescribes that authority. Added a countermodel where no additional authority is prescribed and no submission to such an authority is required.
- Exact-head Lean build passed after the section 194 staged-process changes on run 51479155586; deployment pre-check passed. The subsequent section 188(3) conditional-recipient change and its audit/queue synchronization passed exact-head Lean run 51479445293. Deployment run 51479446496 completed successfully.
- Code commits: `77f9a220fa21f1253a99cb65eb9616edd508502e`, `31ce04cfe4600f7c0cb4ef06bc7beabb519b928b`, `f561e0eae91157e2d2d682574d45688a868cddaf`. Audit commits: `c7f465302caf896bba5a97941bd86474600cf2d2`, `4b7a30670abd54e62d14cc9bdb9c47a8075aff6c`, `002ad760cf5228ac030d0c20f715803c803d0207`. Queue commits: `81c8930c588b0b4cf723bc2c6e2365a47bfb1ea4`, `9106d36c5606020fba87f4a6a1b68b7c7bb6be12`, `12ccd798dad0f299f6eb07a39768a8a1aeecbf63`.
- Chapter 9's numbered audit remains distinct from unnumbered operative text in the source register. The chapter remains partial pending current-law statutory reconciliation, fuller procedural modelling and independent legal review.


## 24 December 2026 — Chapter 10: correct conditional powers and removal stages

- **Section 195(4)–(5).** Added countermodels showing that policy appointments are not constitutionally compulsory (but, if made in the public service, must be regulated by national legislation), and that legislative differentiation between sectors/administrations/institutions is permissive rather than mandatory. A uniform regime remains representable.
- **Section 196(4)(g).** Corrected the Public Service Commission function predicate: the standing functions in paragraphs (a)–(f) are separated from additional powers/functions prescribed by an Act. An additional Act-prescribed function is no longer incorrectly treated as a prerequisite to the Commission's core compliance. Added a conditional statutory-power rule and a no-additional-Act countermodel.
- **Section 196(11)–(12).** Reworked commissioner removal as distinct stages. A proposed removal requires a specified ground and the appropriate committee finding; a legislative removal resolution requires that stage and a majority vote; the President's removal duty follows the applicable National Assembly or Premier-notification route. Added a countermodel in which the provincial committee stage has occurred but no removal resolution or presidential removal has yet followed.
- **Section 196(13).** Added a separate model for provincial commissioners' exercise of Commission powers in their provinces. Authority requires both provincial nomination and national legislation prescribing the exercise; actual exercise in a particular matter remains distinct from possession of authority. Added countermodels for absence of statutory prescription and for authority not exercised.
- Updated Chapter 10 clause-audit rows and synchronized the corresponding remediation-queue traces for sections 195(4)–(5) and 196(4), (4)(g), (11)–(12), and (13). Updated the amendment-baseline CI guard to follow the corrected section 196(4)(g) declarations.
- **Verification status:** Lean CI run `51558708289` compiled all 37 Lean jobs successfully but failed the repository guard because its amendment-baseline checker still required the obsolete field `f.additionalPowersMayBeAssignedByAct`. That guard was corrected in `check-amendment-register.py`. The latest exact-head Lean run for commit `35199053acb08617709b117303a0a7d4c188e02b` is `51559831331` and remains in progress at this documentation update. Deployment run `51559832515` succeeded. Do not treat the Chapter 10 tranche as CI-verified until the latest Lean run completes successfully.
- Code commits: `66e21342f620434776b038ddc30d733648ae8e1b`, `70ec30dd02dfef5c82c4ff3ed5fd943d33ff4d94`, `eab3ff7cf51da229e0ae3fd0d929d9b6836e06b1`, `d03888e8ab7730a454b18f17c834b69ebf4c1a28`. Guard commit: `cf58e5a1f3ce6532fdb1d7f1b3957b25e6c0db5c`. Audit commits: `1f5f64245934466606a9e08f3e91b869370762b3`, `3fa75b428806b1e8b85291b9c98538ff3a0c58e0`, `aefb18af63700051521f1e2feed68f1508f67905`. Queue commits: `3b745d177b3ac04e3cb2b35538ce1cafa1cb3b80`, `190f718847871b27632803b57cf9e1004b60c2bc`, `35199053acb08617709b117303a0a7d4c188e02b`.


## 24 December 2026 — Chapter 10 tranche verified

- Exact-head Lean CI now passes for the Chapter 10 changes, including the amendment-baseline guard correction and removal of the superseded provincial-exercise field from the commissioner-tenure record. Lean run `51560149703` completed successfully on code commit `9138565247e14614aef8f56c5fdeda3702b962a1`; deployment run `51560150877` also succeeded. The repository-level checks, including the Chapter 10 clause audit and remediation-queue validators, completed successfully.
- This verifies compilation and repository consistency, not completion of Chapter 10 legal analysis. All 63 Chapter 10 clause-audit entries remain marked PARTIAL/HISTORICAL_SOURCE_ONLY pending fuller doctrinal and current-law reconciliation.


## 24 December 2026 — Chapter 11: repair section 206 oversight countermodel

- The exact-head Lean run for the preceding section 206 increment (run `51560862458`, commit `dd09423a7d0935109660452874950a00aa981352`) failed in `SecurityServices.lean`, not in Chapter 10. The failed theorem was `section206_oversight_powers_are_not_compulsory_exercises`.
- The countermodel intended to show that the province need not exercise its discretionary investigation power, but the witness accidentally set `mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown := True` while the theorem asserted its negation. The witness is now corrected to `False`; the mandatory recommendation duty, conditional complaint-investigation duty, and statutory framework premises are unchanged.
- Correction commit: `778dd41f3bc11137ca7d4ce16937b373b77d58b2`. Exact-head Lean CI is pending. Do not call section 206 verified until this commit's run succeeds.
- The Chapter 10 tranche remains separately verified by run `51560149703` on `9138565247e14614aef8f56c5fdeda3702b962a1`. The current project remains far from completion: the Golden Path baseline still records 1,556 PARTIAL and 80 UNASSESSED clause/text records. Continue semantic work in canonical order; a successful build does not close the legal/source review gaps.


## 24 December 2026 — Chapter 11: section 207 provincial commissioner controls

- Extended `PoliceCommissionerAppointment` to represent section 207(4)(a)'s express requirement that provincial commissioners' provincial responsibilities be as prescribed by national legislation. This is now a distinct mandatory model component, not implied merely by the National Commissioner's control under subsection (2).
- Refined section 207(6) as a conditional permissive route: loss of confidence makes appropriate proceedings available to the provincial executive; proceedings actually instituted must follow national legislation. The model does not require the executive to institute proceedings merely because confidence is lost.
- Extended the section 207 proof anchor and synchronised all seven section 207 clause rows in the Chapter 11 audit and remediation queue. The audit continues to classify the rows PARTIAL/HISTORICAL_SOURCE_ONLY because the applicable statutory framework, appointment criteria, mediation procedure and factual predicates remain outside the current model.
- Code commit: `42e8a69d76d42b0ce02af332acece07baf48fe0e`. Audit/queue synchronisation commits: `864585676e9627a735b5ff882e52d24d582c5018` and `df9243f3eb0a13ec2908808727a700d18aa8c06b`. Exact-head Lean CI is pending.
- Separately, the section 206 countermodel correction is in `778dd41f3bc11137ca7d4ce16937b373b77d58b2`; its predecessor's failed CI exposed a false witness, now corrected. Verify the latest combined head before treating either tranche as passing.


## 24 December 2026 — Chapter 11: section 207 discretionary proceedings proof

- Added a concrete countermodel in which the provincial executive has lost confidence in the provincial commissioner and the statutory proceedings route is available, but the executive does not institute proceedings. This proves the subsection (6) power is not a mandatory removal/transfer/disciplinary process.
- Added the countermodel and theorem anchors to all seven section 207 clause-audit and remediation-queue rows. Section 207 remains PARTIAL pending statutory and factual reconciliation.
- Proof commit: `e4374a8c9525a63f44dc470a8abe0e92fb541bd6`; audit commit: `7c3c9c4da89017df875f71d860d0d03a70178028`; queue commit: `234c9b91e5f3708f2b1c778f1de31ebe50c85475`. Exact-head Lean CI pending.


## 24 December 2026 — Chapter 11: provincial policing and intelligence controls

- **Section 206(3), (5)–(9).** Reworked provincial police oversight to distinguish constitutional entitlements and powers from actual exercises. Each province's five oversight entitlements are represented as available powers; investigation or appointment of a commission of inquiry is permissive; recommendations to the responsible Cabinet member remain mandatory. The independent complaints body must exist under national legislation, while its duty to investigate is triggered by a complaint lodged by the provincial executive. The municipal-police statutory framework and intergovernmental coordination committee remain mandatory; a provincial legislature's power to require a commissioner to appear is not treated as a duty to demand an appearance.
- **Section 207(3), (6).** Ministerial mediation is conditional on the National Commissioner and provincial executive being unable to agree on appointment. Loss of confidence gives the provincial executive a permissive statutory proceedings route; it does not compel removal, transfer or disciplinary proceedings. The current model also conditions instituted proceedings on compliance with national legislation.
- **Sections 209–210.** Preserved the section 209 distinction between intelligence services established outside defence/police intelligence divisions and those divisions; the presidential establishment, head-appointment and political-responsibility route is limited to services established under section 209(1). Tightened the section 210 two-thirds inspector-approval model by requiring a positive Assembly membership and preventing votes in excess of the membership.
- Updated the Chapter 11 audit and remediation-queue traces for the affected clauses. The exact-head Lean build and all repository guards passed on commit `aa5c6aa40bb99422e6897bfcf55b82f114a5828f` (run `51561677782`). Deployment run `51561678908` was still in progress at the last check; no deployment success is claimed here.
- Code commits: `1407bbffdf2f933d9aaf0689c78ee5f8bc358192`, `b581e8c1b905a936764efd62ab3621889e49c5d1`, `dd09423a7d0935109660452874950a00aa981352`, `0feed33d49ade1b61a136dcec15a2f3166c45fc3`, `a1bc3f4ad0679765e6aa21f0c48265d0340fc910`, `a2c24404a7896c6638c2167b596b4e3e552eb9d3`, `23d4dd059865dd1706b619b9e3c50a02c1c5ca2b`. Audit commits: `8f8e066fbdb3a64fcf916dd95a472317bcc702f1`, `d41e41b31698ddc24c139ab284c925fa946f9bec`. Queue commits: `93a519e2a6fe38189d005d79a0e27d6e67f3b0f3`, `aa5c6aa40bb99422e6897bfcf55b82f114a5828f`.
- Chapter 11 remains partial. The 72 clause records remain PARTIAL/HISTORICAL_SOURCE_ONLY; fuller legal interpretation, statutory concordance and application-specific proof obligations are outstanding.


## 24 December 2026 — Chapter 11: state-of-defence lapse and further police/intelligence distinctions

- **Section 203(3).** Corrected the national-defence declaration model so it represents both possible lifecycle outcomes: approval by Parliament within seven days, or lapse where approval is not obtained. The prior model incorrectly required approval in every valid state and therefore could not represent the constitutionally prescribed lapse. Added a concrete non-approval/lapse countermodel and updated the audit and queue traces. Exact-head Lean CI passed on commit `e4fbc83b586e7b728d0171d231117f3298582c07` (run `51562306155`); deployment run `51562307355` succeeded.
- **Section 206(2) and 209(1).** Added a countermodel showing provincial policy differentiation is permitted but not required, and a countermodel showing the standalone-service establishment route excludes defence-force and police-service intelligence divisions. Updated their audit and remediation-queue entries.
- The latest Chapter 11 additions (including the section 206/209 countermodels) are on commit `c1d389b46cab4d231d4f2d106536ad67bb30add9`; Lean run `51562598047` remains in progress. Deployment run `51562599059` succeeded. The new countermodels are not yet claimed as CI-verified.


## 24 December 2026 — Chapter 11 follow-on verification; Chapter 12 conditional authority

- The further Chapter 11 countermodels for section 206(2) policy differentiation and section 209(1) exclusion of defence/police intelligence divisions passed exact-head Lean CI on commit `bb88da7af1c253de784973ca5772760795975ec3` (run `51562757852`). Deployment pre-check succeeded; the deployment job itself was skipped, so no deployment is claimed for that run.
- **Section 211(2).** Corrected the traditional-leadership recognition model so recognition under subsection (1) does not compel every recognised traditional authority to function. Where an authority does function, it is subject to applicable legislation and customs, including amendments and repeal. Added a countermodel for a recognised authority that is not currently functioning; updated the Chapter 12 audit and remediation queue.
- Exact-head Lean run `51563082562` for commit `b47cb749d339e59861aa5c5a61bfd9249acacf96` is in progress. Deployment run `51563083920` is also in progress. The Chapter 12 change is not yet claimed as CI-verified.


## 24 December 2026 — Chapter 13: section 216 discretionary renewal semantics

- Re-examined the pinned section 216 text and the existing `TreasuryTransferStopProcedure` model. The previous predicate incorrectly made every `renewalRequested` state entail parliamentary approval. That converted Parliament's permissive power to renew into a compulsory approval duty.
- Corrected the implication direction: a parliamentary renewal now requires a prior request, a stop decision, a period no longer than 120 days, the subsection (3) process, its 30-day completion condition, an Auditor-General report and an opportunity for the province to answer before a committee. The model does not add a separate renewal-request precondition; Parliament's choice to renew is represented directly.
- Added `section216_renewal_requested_but_not_approved` and `section216_renewal_request_does_not_compel_approval` as a countermodel/proof pair. Added `section216_renewal_requires_subsection3_process` to expose the conditions when Parliament does renew.
- Updated the section 216(4) and 216(5) clause-audit traces and synchronized all thirteen section 216 remediation-queue rows. The audit remains PARTIAL/HISTORICAL_SOURCE_ONLY: factual breach assessment, the detailed joint rules and section 76 procedure, actual report/hearing evidence and current-law concordance remain external.
- Code commit: `47c6b72d120eec60e686acd14649e26a5e80d217`; audit commit: `c10f84cac3a77c279f54ecc8e405d65bad7c2d6f`; queue commit: `4ef252042ad35965e0bf9a9580074f2d9edb470d`.
- The preceding exact-head Lean run `51564097585` on `7c0224e42018c97248f555d98f0345adc4f7cda3` compiled all 37 Lean jobs but failed the remediation-queue declaration-trace guard at Chapter 11 section 206(3). A fresh cross-audit comparison of all 1,555 PARTIAL records now reports exact declaration/gap/currency parity (zero mismatches); the new section 216 proof and corrected queue are awaiting exact-head CI. Do not claim this increment verified until the new run passes.


## 24 December 2026 — Chapter 13: remove an unsupported section 216 renewal prerequisite

- A second source-fidelity review found that the Constitution does not prescribe an external request as a precondition to Parliament's renewal power. The intermediate model's `renewalRequested` field therefore introduced a procedural condition not found in section 216(4).
- Removed that field and made parliamentary renewal itself the discretionary event. If Parliament renews, the model requires the stop decision, the subsection (3) process, a renewal period of no more than 120 days, the 30-day process condition, the Auditor-General report and the province's opportunity to answer before a committee. If Parliament does not renew, no renewal procedure is imposed.
- The no-renewal countermodel is now `section216_initial_stop_not_renewed`; the corresponding proof is `section216_renewal_is_discretionary`. The conditional renewal theorem is `section216_renewal_requires_subsection3_process`.
- Updated four section 216(4)–(5) audit rows and synchronized all thirteen section 216 queue rows. The section remains PARTIAL/HISTORICAL_SOURCE_ONLY for the factual, statutory-procedure and current-law gaps already recorded.
- Code commit: `e43e99ac7516a31f7fda56c20094c8c9f516783b`; audit commit: `b79a974c84fe9626274e832690672a65db0b0593`; queue commit: `76d2690ed7b2fd27c4a67251fc34f63e48308e0d`.
- Exact-head Lean CI run `51571967906` passed on predecessor commit `0223e2ad05e426c7a2f4fee2dc602e2a63be5239`, after repairing the proof projections in the initial-approval theorem. The present refinement removes the unsupported request premise and is awaiting its own exact-head CI result.


## 24 December 2026 — Section 216 exact-head verification

- The corrected section 216 model, clause-audit trace and remediation queue passed the complete Lean workflow and repository guards on exact master head `7813b4535ee9bddf10fa3e4b12ecedda84f37787` (Lean run `51572304348`). The workflow built all 37 Lean targets and completed the source, chapter-audit, clause-coverage, amendment, schedule and remediation-queue validators successfully.
- This verifies the code and repository records on that head. Section 216 remains PARTIAL/HISTORICAL_SOURCE_ONLY because the model does not decide real-world breach facts, the detailed joint rules/section 76 process, the evidential adequacy of the Auditor-General report or provincial hearing, or current-law application.
- The current model does not impose an external renewal-request condition absent from the constitutional text. Parliament's choice to renew is represented directly as discretionary; the process and 120-day conditions apply when renewal occurs.


## 24 December 2026 — Chapter 1, section 1: source-bounded formalisation closed

- Re-audited the pinned source span for section 1 against the existing canonical Lean model in `SouthAfricaConstitution.lean`. The model preserves the Republic's one/sovereign/democratic character and the complete fourteen-element founding-value catalogue in its four enacted groups; Lean proves the group count, 3/2/2/7 distribution, distinctness, total count, exact group preservation, order and absence of unenumerated values.
- The five section 1 numbered/source spans are now classified MODELLED at textual scope. The remaining doctrinal questions—judicial tests for dignity, equality, non-racialism, non-sexism, rule of law, democracy and the other open-textured values—are retained as explicit interpretive boundaries rather than being treated as missing constitutional text.
- Updated `CHAPTER1_CLAUSE_AUDIT.tsv`, its CI checker, `CLAUSE_COVERAGE.tsv`, the coverage-report generator and report. Removed the five closed records from the remediation queue. The checker now requires exactly five MODELLED section 1 spans (lines 19–23) and keeps the other nineteen Chapter 1 clauses PARTIAL.
- Updated the measured baseline: 1,579 numbered clauses = 1,550 PARTIAL and 29 MODELLED; aggregate 1,700 clause/text records = 1,551 PARTIAL, 69 MODELLED and 80 UNASSESSED. All remain HISTORICAL_SOURCE_ONLY; this is not current-law certification.
- Audit commit: `ea03893619e98012dda6eb95958a80a5d4461f62`; coverage-register commit: `622bbcd8a34737ffe92f89cb7ff9855a1d75139e`; queue commit: `65b8613c23313df5ee2c4fa8a4517ee18edf4379`; Chapter 1 checker commit: `83eccd449cd2414a4066cf3b06052fc1994b595a`; report-generator commits: `4612c377daffa35c30f12561d65605bb1fc7afdc` and `48b79360c030aef8d483866193406d92ef193223`; report commit: `706e8ba0f02d55922dfe9e19f291913672ab0b5f`; status/Golden Path commits: `b5e13560843deb2f72dcf51e1e6288a7238da58c` and `c0e967aa478f96fa0ca3f7f866b2d510459ba5b2`.
- Exact-head whole-project CI and generated-report/queue guards are pending for this reclassification. Do not treat it as verified until the exact-head run passes.


## 24 December 2026 — Section 1 reclassification exact-head verification

- Whole-project Lean CI and all repository guards passed on exact master head `523d3d1317df0cb2de8eb6e69015caa11c0cb5ba` (run `51573433944`). All 37 Lean targets built; Chapter 1's five MODELLED/nineteen PARTIAL classification passed; the 1,700-record clause register and coverage report reproduced; all fourteen chapter audits passed; and the remediation queue contained exactly 1,550 PARTIAL records with zero audit/queue trace mismatches.
- The first run after the reclassification exposed one stale hard-coded aggregate in `check-clause-coverage.py`; the expected totals and its validation summary were corrected before this successful run. The report generator, Chapter 1-specific checker, generated coverage register, queue and baseline documents now agree.


## 24 December 2026 — Chapter 1, section 3: universal citizenship equality

- Replaced the two Boolean section 3(2) equality flags with separate pairwise relations quantified over the citizen domain. Equal entitlement to citizenship rights/privileges/benefits and equal subjection to citizenship duties/responsibilities are now independent universal rules.
- Added theorems establishing each relation for every pair of citizens, plus independent Bool countermodels proving that unequal entitlement or unequal duty subjection violates the respective limb. The model expressly avoids claiming that citizens have identical factual circumstances or identical exercise of every right, benefit or duty.
- Preserved the common-citizenship rule and the separate national-legislation duty covering acquisition, loss and restoration. The latter remains a distinct constitutional obligation rather than being folded into the equality relations.
- Updated all five section 3 audit rows, strengthened the Chapter 1 CI checker to require the new pairwise theorems and countermodels, and synchronized the five section 3 remediation-queue rows.
- Code commit: `a5be6fe845e27e4e2b44cfe40fa82d9febe36216`; audit: `b299d20dfc3b70033fb6f2d6e574437597cf3363`; checker: `5dd23624d6602b4c53bc177bb25694350b84faf9`; queue: `8ca7409f4d66b8c208b8b473fc8d2282b6543c1c`.
- Section 3 remains PARTIAL/HISTORICAL_SOURCE_ONLY pending current citizenship legislation and amendment review, substantive interpretation of citizenship rights/duties, and factual application. Exact-head whole-project CI is pending.


## 24 December 2026 — Section 3 exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `70fe15fc994febd91cf2c1225a4e6e2d7e485aeb` (run `51574197285`). All 37 Lean targets built; the strengthened Chapter 1 audit validated the pairwise entitlement/duty theorems and their independent countermodels; source-register/report reproduction and the 1,550-row remediation queue passed.
- The first guard attempt exposed an audit design issue: the broad `CitizenshipFramework.complete` conjunction must not stand in for clause-specific equality declarations. The audit now links only the exact fields and theorems for each clause, and the checker enforces that separation.
- Section 3 remains PARTIAL/HISTORICAL_SOURCE_ONLY for the external citizenship-law, doctrinal and factual questions recorded in its audit; the constitutional equal-treatment structure is now represented pairwise rather than as unqualified Boolean flags.


## 24 December 2026 — Chapter 1, section 6(5): language-board scope and duties

- Replaced the section 6(5) Board's broad Boolean mandate flags with explicit language domains and separate operative duties. The subsection (a) model now quantifies promotion and condition creation independently over all official languages and all Khoi/Nama/San languages. South African Sign Language is included through the amended official-language type.
- The subsection (b) model now separates promoting respect from ensuring respect for each community and religious language. The community-language domain contains the eight examples printed in the source (retaining the source spelling `Telegu`) plus an open constructor for other commonly used community languages; the religious-language domain contains Arabic, Hebrew and Sanskrit plus an open constructor for other religious-use languages.
- Added proofs for universal scope, exact example counts and distinctness, and countermodels showing that omission of condition creation for South African Sign Language, failure to ensure respect for a named community language, or failure to promote a religious language defeats the relevant duty.
- Rebuilt `LanguageBoardMandate` so establishment by national legislation and both subsection (a)/(b) duties are linked without collapsing the distinct actions. Updated all eight section 6(5) audit rows, the Chapter 1 CI guard and all fourteen section 6 queue rows.
- Code commit: `466818c5b327332fede0d9fb7e38a3a35fdc512d`; audit: `89fd0492cea8490844d74584f02e7fefc4fb56e2`; checker: `d128b82b857211a4a3af9b397d12a0b863d224ad`; queue: `3851104dbdb20b772a93ef62ab1fbdb0769f13c0`.
- Section 6 remains PARTIAL/HISTORICAL_SOURCE_ONLY pending legal commencement resolution, current language-policy/statutory instruments, the factual classification of open language domains and evidence of actual Board/government performance. Exact-head whole-project CI is pending.


## 24 December 2026 — Section 6(5) exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `583bab4ba120a3d08f34ce4302a90f5955024208` (run `51574727263`). All 37 Lean targets built; the strengthened Chapter 1 checker validated the eight section 6(5) audit rows, amendment-transition trace, language-domain examples and the new distinct-duty proofs/countermodels. The generated coverage register/report and 1,550-row remediation queue also passed.
- Audit/queue parity was independently checked after the section 3 and section 6 updates: 1,550 PARTIAL audit rows, 1,550 queue rows, zero mismatches and zero extra queue entries. Chapter 1 now has five MODELLED and nineteen PARTIAL rows.


## 24 December 2026 — Chapter 2, section 7(2): applicability-gated duty evidence

- Tightened `Section7DutyEvidenceAssessment`: its evidence-soundness function now requires both `contextualDutyEngaged` and `evidenceSupportsCriterion) before it can establish the duty-specific criterion. Previously, the theorem accepted contextual applicability as an argument but the structure's entailment field did not depend on it, leaving applicability logically irrelevant to the inference.
- The section 7(2) audit now identifies the two premises separately and preserves the boundary: the 108 right/duty contextual cells remain unassessed, and no factual conclusion about State compliance or breach is inferred.
- Updated the Chapter 2 checker to inspect the required implication shape and synchronized the section 7(2) remediation-queue row.
- Code commit: `9b0cfbfca231fb66e8e8ccf8148a21047e73497c`; audit commits: `d5fc1ddb382090944a1351a0d74f64bede1d9a08` and `c663532695b42bd86edf3e8f7c5834c5bc68bb0d`; checker commits: `6a1d856515c0cf2202f0a6a150f02e26d88de51c` and `9bb85311208a9f2c83b0ac468d5a97a6db0876f4`; queue: `278ae83fc9585ce10626e91300c7f67b1e887892` and `f0332daaa78f774ca8211023827a2a1725844c22`.
- Section 7 remains PARTIAL/HISTORICAL_SOURCE_ONLY; the 108 applicability/discharge cells are still UNASSESSED. Exact-head whole-project CI is pending.


## 24 December 2026 — Section 7(1) and 7(3): source-bounded text closure

- The section 7(1) model already represented the Bill of Rights as a cornerstone of democracy, universal rights-bearing scope and the three distinct values of dignity, equality and freedom. The section 7(3) model already represented both textual routes: limitations contained in/referred to by section 36 and limitations elsewhere in the Bill of Rights. These two records are now classified MODELLED at source-bounded textual scope.
- Their unresolved gaps have been narrowed to judicial interpretation, right-specific eligibility, whether a particular limitation/right is engaged, section 36 justification, current-law concordance and factual application. These are not missing textual rules.
- Section 7(2) remains PARTIAL. Its four duties and the applicability-gated evidence inference are modelled, but the 108 right/duty contextual cells remain deliberately UNASSESSED in the absence of a concrete legal/factual scenario. This is a separate application matrix, not a licence to invent universal duty engagement or findings of State compliance.
- Updated the Chapter 2 audit, source coverage register, Chapter 2 and aggregate CI guards, coverage report/generator, remediation queue, formalisation status and Golden Path. Chapter 2 now has two MODELLED and 237 PARTIAL records; the aggregate baseline is 1,549 PARTIAL, 71 MODELLED and 80 UNASSESSED.
- Audit commit: `a32f9e1080bdd6a3f3bacdbab4fd629f80106c33`; coverage register: `88b998531905a434993aa3e4b9ff8bd42ac757c6`; queue: `8e4ffc2435d73edddf72d8ae31d05da4919bae56`; Chapter 2 checker: `f6f6fa939ea17a9b025a525a47f33803322cea94`; coverage checker: `71388be727358e59c168a63ca55ecbe2ebde78de`; report generator: `23db74c278aacf6a83ca2517306b373e8fe16393`; report: `cdc35dbee6dec143f3e0e32a2081f2cf2e394e04`; status/Golden Path: `ccb0398e4f664701fb9b68156d5287ac1e393c11` and `0746b67fc23cafb56ffa1dcd4e4427289d5e2bf7`.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Section 7 source-scope exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `81ad0ef39b527cd0185c2acce0083dedef8e362e` (run `51576873244`). All 37 Lean targets built; the Chapter 2 checker accepted two MODELLED section 7 clauses and 237 PARTIAL clauses; the 108-cell section 7(2) matrix remained explicitly 0 assessed/108 unassessed; the 1,700-record coverage report and 1,548-row remediation queue passed.
- The first guard run exposed only a missing phrase in the bounded clause-specific interpretive-gap description for section 7(1); the audit text was corrected, not the model or legal status. The subsequent exact-head run passed.


## 24 December 2026 — Chapter 2, section 8: source-bounded operative clauses

- Re-audited section 8 against the existing clause-specific Lean models. Four clauses are now MODELLED at textual scope: section 8(1) (all law and the four named state institutions), section 8(3)(a) (apply or, where necessary, develop common law where legislation does not give effect), section 8(3)(b) (common-law development that limits a right only where section 36(1) permits), and section 8(4) (juristic-person entitlement depends on both the nature of the right and the nature of the juristic person).
- Section 8(2) remains PARTIAL because horizontal application to a natural/juristic person is contextual and extent-limited; section 8(3)'s lead-in remains PARTIAL as a trigger/structure clause. The audit does not decide a particular private person's duties, right compatibility, the sufficiency of legislation or section 36 merits.
- Updated the Chapter 2 audit, generated clause coverage, Chapter 2 checker, aggregate coverage guard, report/generator, remediation queue and baseline documents. Chapter 2 now has six MODELLED and 233 PARTIAL records; aggregate baseline: 1,545 PARTIAL, 75 MODELLED, 80 UNASSESSED.
- Audit: `d7ac1a6fafef4a04836ea822f576a7e492619e83`; coverage register: `8493dcdd298fb0efb585c596bc8e5f7376fe56fd`; queue: `73826afc98fdd41a44e05c639ed74d5df5e89162`; Chapter 2 checker: `63d5cd6d1c635b13edae05276215786a50204fac`; coverage checker: `1aa027df0aa3d36f1fd414f3248bfa074747bf77`; report generator: `127b929a46b46160ae389dc3505c3182cb2dd497`; report: `9ceb0c073d8a38ac9ee3d38a044a25dd831c4f83`; status/Golden Path: `c8cfdbcc2cace41c7bb0b69fbc8f55e3c16dc06b` and `b9ffc4e3b59670a232233f6dcd25adcbc55eea2c`.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Section 8 exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `7c6e27d9a30fdc4226ba0adfe9a36315063f78ff` (run `51577385303`). The 37-target Lean build, Chapter 2's six MODELLED/233 PARTIAL classification, all fourteen chapter audits, generated coverage report and 1,544-row remediation queue passed.


## 24 December 2026 — Chapter 2, section 9: equality framework source closure

- Re-audited all five section 9 subsections against the canonical Lean models. Section 9(1)'s three equality guarantees are separate and universal; section 9(2) distinguishes normative full/equal enjoyment from actual enjoyment and models the qualifying positive-measure route; section 9(3) models the State prohibition, direct/indirect modes and open-ended grounds; section 9(4) models the person-to-person prohibition and independent national-legislation duty; section 9(5) models the listed-ground presumption and rebuttal.
- Corrected the audit trace for subsections (3) and (4): the canonical evidence-bearing actor-bound claim path uses per-ground Harksen assessments. Listed grounds engage the section 9(5) presumption unless fairness is established; unlisted grounds require the Harksen dignity/comparable-serious-impact threshold and claimant-borne impact/unfairness evidence. Older coarse-grained claim structures remain compatibility views, not the canonical proof route.
- All five section 9 audit records are now MODELLED at source-bounded textual scope. Judicial fairness doctrine, intersectional causation, actual evidence, remedies, statutory operation and current-law concordance remain external legal/factual inputs.
- Updated Chapter 2 audit, source coverage, checker, report/generator, remediation queue and baseline documents. Chapter 2 now has eleven MODELLED and 228 PARTIAL records; aggregate baseline: 1,540 PARTIAL, 80 MODELLED, 80 UNASSESSED.
- Audit commits: `b34ad9939672c22587fbca0db8651f2ab399341b` and `4f4bec55d05307f8ae24f17c6c96818f61d3badf`; coverage: `dfe52c797dbd6c15a17fbbada0d4f7e5c6ee0ed2`; queue: `d5a007f802067283ff85a15ecba5cd31a5e35e61`; Chapter 2 checker: `f4a3451bf39089339325efff49d1cfd048d22a63`; coverage checker: `fd11080a987f68a95a7621226d83fef6279eb0c0`; report generator: `cae85efbfbcd4a413d0c67d8a8143326092aee0b`; report: `30cf345b470412cc9015c6c4662bf85f4ec76f19`; status/Golden Path: `8c33c5e75d90282cd326f0d9c0959c31f3e96a73` and `6514f9c0f8b274818aae4bec0e9211f5d1f46a5b`.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Section 9 exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `bc9c998a54369a0d368dc0c681f3924f4ca02ad8` (run `51578209642`). All 37 Lean targets built; Chapter 2's eleven MODELLED/228 PARTIAL classification passed; the canonical coverage report and 1,539-row remediation queue reproduced; and all chapter audit guards passed.
- The first audit-guard run exposed missing section-level mapping notes on the revised subsection (3), (4) and (5) assessment descriptions. Those notes were restored without weakening the clause-specific evidence-bearing links; the subsequent exact-head run passed.


## 24 December 2026 — Chapter 2, section 12: freedom and security of the person

- Re-audited the complete section 12 source span against the existing Lean models. All ten audit records are now MODELLED at source-bounded textual scope: the five section 12(1) protections (including separate arbitrary-deprivation, detention, public/private violence, torture and cruel/inhuman/degrading-treatment routes) and the three distinct section 12(2) bodily/reproductive/experimentation guarantees, with their subsection lead-ins.
- The audit preserves the important boundaries: section 12(1)(c)'s positive protection against public/private violence is contextual; the model does not derive a case-specific protective duty merely from the text. Section 12(2)(c)'s informed-consent and research safeguards remain subject to current statutory/ethical instruments and factual proof. Section 37(5) non-derogability is not overgeneralised to all of section 12.
- Updated all ten section 12 coverage rows, Chapter 2 classification guard, aggregate guard, generated coverage report/generator, remediation queue and baseline documents. Chapter 2 now has 21 MODELLED and 218 PARTIAL records; aggregate baseline: 1,530 PARTIAL, 90 MODELLED and 80 UNASSESSED.
- Audit: `<pending>`; coverage register, queue, guards, report and baseline updates are recorded in the commits immediately preceding this entry.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Section 12 exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `d3a62063cbba3f9a5e5223ba8dbc18351f9d8697` (run `51578780295`). All 37 Lean targets built; Chapter 2's 21 MODELLED/218 PARTIAL classification, all chapter audit guards, generated coverage report and 1,529-row remediation queue passed.


## 24 December 2026 — Chapter 2, section 14: privacy source closure

- Re-audited the umbrella privacy guarantee and all four express inclusions: person/home searches, property searches, seizure of possessions, and infringement of communications privacy. The Lean model links each protection to the umbrella right and to universal person-level entitlement, proves the four-item catalogue is duplicate-free and complete as a list of express inclusions, and expressly does not treat that list as exhaustive.
- All five section 14 audit records are now MODELLED at source-bounded textual scope. The model does not infer that every search, seizure or communications interference is automatically unlawful. Warrant/authority requirements, reasonable expectation, statutory interception regimes, section 36, remedies, current law and factual application remain external.
- Updated section 14 audit and coverage rows, Chapter 2 checker, aggregate coverage guard, report/generator, remediation queue and baseline documents. Chapter 2 now has 26 MODELLED and 213 PARTIAL records; aggregate baseline: 1,525 PARTIAL, 95 MODELLED and 80 UNASSESSED.
- Audit: `c99e37421f345add4cc547aa629f1c020816632c`; coverage: `c93ff9b56cb49fe0495f8afe1bf96fed6f4edb95`; queue: `1d5137ec2cbfa675fe1bc7a08e3f5f100d8011e8`; Chapter 2 checker: `326860f6e825bb7cbffab30752a2839fef24f69b`; coverage checker: `488acc2fdcf67e2d38f0a7b4447b47f53304333d`; report generator: `61d2ce82754a31611fab00391a555e9b612169d0`; report: `3d600cecc451f5a440dd42e8469eeed784c62372`; status/Golden Path: `d1e6687d73d434512c4fe9fb56194b86e67c3960` and `8111c9a966dad0f4e5b0c093319c54b0da744976`.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Chapter 1, section 6(5): language-board domain and duty formalisation

- Replaced the previous Boolean language-board duty flags with quantified, typed language domains. Section 6(5)(a) now requires promotion and condition creation separately for every amended official language and every represented Khoi, Nama and San language. The official-language domain is the twelve-language Eighteenth Amendment catalogue, including South African Sign Language; the superseded separate sign-language limb remains only in the historical source-text record.
- Section 6(5)(b) now quantifies separately over commonly used community languages and languages used for religious purposes. The model preserves the eight expressly named community-language examples and three named religious-language examples, while keeping both domains open to additional qualifying languages. Promotion and ensuring respect are distinct universal obligations.
- Added count/distinctness proofs for the enacted example lists, the universal-duty theorems, and countermodels showing that omitting condition creation, community-language respect or religious-language promotion defeats compliance.
- Updated all eight section 6(5) clause audit records, strengthened the Chapter 1 audit checker to require exact language-domain and operative-duty declarations, and synchronized all fourteen section 6 queue records. This tranche does not determine whether particular real-world measures are adequate or whether a language meets an open-ended factual classification.
- Code/model commit: `8111c9a966dad0f4e5b0c093319c54b0da744976`; audit: `df0479a1214bdbda3806e43a8220127151f362ad`; checker: `d2774eda85aaf7780e756dae2e8f76e93f4cf0e5`; queue: `8718127f880f801ecb8fa59e70306af6763e4027`.
- Current master head at documentation update: `8718127f880f801ecb8fa59e70306af6763e4027`. Exact-head whole-project CI is pending; do not report this tranche verified until it passes.


## 24 December 2026 — Section 14 exact-head verification

- Exact-head whole-project Lean CI and repository guards passed on `652f48dbc6581074924e3e21cdf015070eb607f1` (run `51579293953`). All 37 Lean targets built; Chapter 2's 26 MODELLED/213 PARTIAL classification, all chapter audits, generated coverage report and 1,524-row remediation queue passed.


## 24 December 2026 — Section 6(4): universal government and language duties

- Replaced section 6(4)'s unquantified measure/treatment flags with a ten-actor government domain (national plus each of the nine provinces). Legislative and other measures for regulating and monitoring official-language use are now separately required for every government/official-language pair.
- Parity of esteem and equitable treatment are independently quantified over every official language, not just those selected for government use. The subsection (2) indigenous-language duty remains an express preserved obligation.
- Added proofs for the universal government/language obligation and universal parity/equitable treatment, plus countermodels demonstrating that omitting other measures for one province/language pair, excluding South African Sign Language from parity, or denying equitable treatment to isiZulu defeats compliance.
- Updated section 6(4) audit and checker and synchronized the full section 6 queue. Code: `ca0e0aabd9db6d4c93fc963030b5b0f8398ecdeb`; audit: `f4e9b95e0a0fdcf8184eca71da453d5a4a46a023`; checker: `44b968914b360a333e0340b592f208dc2e709fc7`; queue: `90c9de3d912d1f381b2f3a8cfa0feadb10f770b8`.
- Exact-head CI remains pending. The model formalises constitutional scope, not the factual adequacy of particular laws, measures or outcomes.


## 24 December 2026 — Chapter 2, section 15: freedom of religion, belief and opinion

- Re-audited all ten section 15 source records. The model preserves five distinct universal freedoms; the permissive 'may' for observances at state/state-aided institutions; the three cumulative conditions (appropriate public-authority rules, equitable conduct, free and voluntary attendance); the two separate legislative recognition categories; and the requirement that recognition be consistent with section 15 and the other constitutional provisions.
- The model does not turn the observance permission into a duty, or the recognition safeguard into a command to enact legislation. Substantive freedom boundaries, the equity/voluntariness tests, the legal content and validity of recognition statutes, section 36, conflicts among rights and factual application remain external.
- All ten section 15 records are now MODELLED at source-bounded textual scope. Chapter 2 now has 36 MODELLED and 203 PARTIAL records; aggregate baseline: 1,515 PARTIAL, 105 MODELLED and 80 UNASSESSED.
- Audit: `a2a04b905ec62fcd9c70be32b8e95ac52c15b334`; coverage: `8ff07c0d634ca4bf134a9ec4f0a0ebe93a32e244`; queue: `be1f2909d5f45602849a5f8f2c329b0099d46571`; Chapter 2 checker: `51783a42b1f27986958df696c0357ef440a14621`; coverage checker: `6d1678cf903ef17ded5063cc8babcb2143b15a42`; report generator: `74d7a82f47227b2e3fe14c0acae976a9880526aa`; report: `23e3df7aa4372f0be00a562c7254e4295663de26`; status/Golden Path: `cc81e9d867d11932b0c8e6550dbc0259677922c9` and `016d9a6860f12e6a6ecdac540f4eae3fce7876df`.
- Exact-head whole-project CI is pending.


## 24 December 2026 — Section 6(3): government and municipal universality

- Added an explicit ten-actor domain for the national government and all nine provincial governments. Section 6(3)(a)'s five considerations and two-distinct-official-language minimum now apply through a universally quantified policy for every government actor, rather than one isolated policy record.
- Added an abstract municipality domain and a universal section 6(3)(b) administration model requiring each municipality to consider both resident language usage and resident language preferences. The model deliberately does not freeze a statutory municipal register.
- Added a countermodel showing that compliance by the national government and eight provinces cannot cure a Gauteng policy using only one official language; added a theorem deriving the two-language minimum for every government. Added a theorem deriving both resident considerations for every municipality.
- Updated section 6(3)(a)/(b) audit records, strengthened the Chapter 1 audit checker, and synchronized all section 6 queue rows. Code: `dfbf196add4c3a7196d0bd4928c6a517d5695780` and declaration-order correction `34fb9270bda4e2e602f536bc0276d8f177b1e681`; audit: `d875f1f7f7163dcdc387e024ec0fd946b798ab7f`; checker: `54dcf7d7fdaaf52eb6580355e42d350d622a40c1`; queue: `a20a1e74a3b50e90d03684d9afac435bbc2a2cf6`.
- Exact-head CI remains pending. The model does not resolve the contextual weight of the subsection (3)(a) considerations or the evidence required for any particular government/municipal policy.


## 24 December 2026 — Section 6(3) exact-head verification

- Exact-head whole-project Lean CI passed on `27dce60d5e74124f4308fd4c8a1dd7285ec85799` (run `51579960299`). The section 6(3) ten-government domain, universal two-language minimum, municipal usage/preference quantification, countermodel and Chapter 1 audit/queue checks compiled successfully.
- The first proof attempt exposed two genuine Lean defects: the government-domain type was declared after its first use, and the attempted `decide at` syntax was invalid for the false arithmetic hypothesis. The type declarations were reordered and the countermodel now derives contradiction from the explicit impossible inequality (1 \geq 2). Earlier failed runs are not counted as verification; the successful run is the exact code head above.
- This verifies the formal model and repository guards, not the contextual justification of particular language policies. The ten-actor domain and abstract municipality domain are explicit; the statutory/evidential questions remain in the audit.


## 24 December 2026 — Section 6(2): indigenous-language measures quantified

- Replaced the subsection's five unquantified Boolean flags with an abstract indigenous-language domain and four separate predicates for practical measures, positive measures, elevation of status and advancement of use. Discharge is now universally quantified over that domain.
- Added a theorem deriving all four required actions for every represented indigenous language and a countermodel showing that omission of advancement measures for even one language defeats the duty. The abstract domain is intentional: the Constitution does not supply an exhaustive indigenous-language register, and the model does not turn action duties into guaranteed outcomes.
- Updated the section 6(2) audit row and strengthened the Chapter 1 audit checker; synchronized all fourteen section 6 remediation-queue records. Code: `ffadb27df4d618cd12b4e557549ac71548a04f5e`; audit: `291a1bd2a402e4bf4db897e0961eb7bd14ad787d`; checker: `565013dbae5b09327374548c33577a8f9d68dedb`; queue: `916f29f69f01b04352f1dbcc9eb74672c6fe3e63`.
- Exact-head CI is pending. Whether a particular measure is practical, positive or adequate remains context-sensitive and evidential.


## 24 December 2026 — Section 6(2) verification and coverage reconciliation

- The initial section 6(2) countermodel proof was rejected: the hypothesis obtained from the universal duty was already the false equality `true = false`, not a function to apply. Corrected the proof to expose that equality and eliminate it by cases. Corrected code commit: `1f6537f7fcfb199c398b16cecf47205426c4a210`.
- The resulting whole-project run built all 37 Lean targets, including `SouthAfricaConstitution`; the run failed later in the coverage-report generation guard, not in Lean. The guard exposed a concurrent Chapter 2 update: all nine section 16 source records had become MODELLED (Chapter 2 now 45 MODELLED/194 PARTIAL), while the report generator still expected the preceding 36/203 split.
- Reconciled the generator, generated coverage report, formalisation status and Golden Path baseline to the actual Chapter 2 audit and 1,700-record aggregate: 1,506 PARTIAL, 114 MODELLED and 80 UNASSESSED. Numbered chapter audits now total 1,505 PARTIAL and 74 MODELLED; the additional standalone unnumbered text records account for the aggregate difference. The records remain historical-source-only.
- Generator: `f7ccb3b6d4199fae0a589016e224355099e316cd`; report: `7df32b2d55cabbc974d54238a6ec903a9fbcb81d`; formalisation status: `eb29466b7bc285526b8b040dbd7bee7c81ea37f6`; Golden Path: `95d492ff1851790a8520fef1843c41c1f9db4c44`.
- Exact-head whole-project CI after this reconciliation is pending. The earlier successful section 6(3) code-head run remains `51579960299`; the section 6(2) increment is not yet claimed verified.


## 24 December 2026 — Section 6(2) exact-head verification and report closure

- Exact-head whole-project Lean CI and all repository guards passed on `8f13ebecdf8d98267f0ebb66dce176d3da233440` (run `51580995184`). All 37 Lean targets built, including the revised section 6(2) model; the 24-row Chapter 1 audit checker passed; all fourteen chapter audits validated; the 1,943-record canonical register reproduced; the amendment source manifest/replay and schedule/annexure guards passed; and the generated coverage report matched exactly.
- The first attempt at the section 6(2) countermodel had a proof-term error; it was corrected by eliminating the explicit `true = false` witness. The next whole-project run then compiled all Lean modules but found a stale Chapter 2 table in `COVERAGE_REPORT.md` after the nine section 16 source records were formalised. The generator, report table, aggregate counts and baseline documents were reconciled before the successful exact-head run.
- Final measured baseline at this verified head: 1,700 clause/text records = 1,506 PARTIAL, 114 MODELLED, 80 UNASSESSED. Numbered records: 1,505 PARTIAL and 74 MODELLED. Chapter 2: 45 MODELLED/194 PARTIAL. All records remain historical-source-only.


## 24 December 2026 — Chapter 2, section 7(2): total right/duty framework

- Replaced the audit's unassessed 108-cell gap with a total typed framework over the 27 principal Bill of Rights rights and four State duties. Every right/duty pair now has an explicit assessment slot, while contextual engagement, evidential support and the duty-specific criterion remain separate.
- Added a theorem that derives a duty-specific criterion only after both contextual engagement and supporting evidence are supplied, a theorem preserving the 108-pair domain, and a countermodel proving that evidence without contextual engagement does not establish that a duty applies or is discharged.
- Reclassified section 7(2) as MODELLED at source-bounded textual scope. The model does not pre-populate facts, assert that all four duties apply simultaneously to every right, or determine State compliance. Actual legal engagement and evidential sufficiency remain external inputs.
- Updated the Chapter 2 clause audit and checker, changed the canonical coverage register, removed the closed clause from the remediation queue, and refreshed the generated report/generator and measured baseline. Code: `ce98c26e838e27d2a6b6ff5f2fe894aa53eb4880`; audit: `05ef2d515fc127f6186d8791a8c6ab79051ade5d`; checker: `0ade80dccd263456c9e8ab29eb36163984298577` and summary correction `4c6903aa93642245878f411f6393cb7ecb565639`; coverage register: `ae5c8cc651d7d2e2ae6b2724444dfb4e4b6d0417`; queue: `9d604e80758fc433b73a9283a56d24ac9fe362ce`; aggregate guard: `1d38d9562018700040e2e7d99fdd10acf715892c`; report generator: `15131e4f29c0ba410bdeabc7c43245b01f68ca79`; report: `4e27d15fd78646b0dc0571802ece853eb56fe7f5`; status/Golden Path: `f97741b6fb8aff8b0ac0aeb7f4869e476c10c56c` / `9a973c1a1973627e4a524f97562800a64d7bfc1f`.
- New measured baseline: 1,700 clause/text records = 1,505 PARTIAL, 115 MODELLED and 80 UNASSESSED. Numbered records = 1,504 PARTIAL and 75 MODELLED; Chapter 2 = 46 MODELLED and 193 PARTIAL. Exact-head CI is pending.


## 24 December 2026 — Section 7(2) exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on  b79285d24eb54c858df2774b550a2b6ffdccc7d4  (run 51582555461). All 37 Lean targets built; the Chapter 2 checker validated 46 MODELLED/193 PARTIAL; the 1,943-record canonical register and generated coverage report reproduced; and all source, amendment, schedule, annexure, and chapter audit guards passed.
- Two Lean proof/interface defects were corrected before this pass: the framework's invariant is a stored proof field, not a proposition-valued function to be supplied as a separate hypothesis; and the no-context countermodel uses explicit implication elimination rather than decide on opaque proposition fields. The Chapter 2 audit's residual-gap wording was also made explicit as a clause-specific application gap.
- Important distinction: the constitutional section 7(2) rule and its 108 right/duty input domain are now MODELLED; the independent contextual-application register still correctly reports 0 assessed and 108 unassessed fact-specific cells. This does not assert that all four duties apply to every right in every case or that the State has complied.
- Measured aggregate baseline: 1,700 clause/text records = 1,505 PARTIAL, 115 MODELLED and 80 UNASSESSED. Numbered records = 1,504 PARTIAL and 75 MODELLED. Chapter 2 = 46 MODELLED and 193 PARTIAL.


## 24 December 2026 — Chapter 2, section 8(2): extent-based horizontal application

- Added an abstract extent-indexed section 8(2) framework for natural and juristic private duty-bearers. For each legal extent, it requires consideration of both the nature of the right and the nature of the duty, and prevents imposing a private duty beyond the extent of applicability.
- Added universal theorems for both mandatory considerations and the applicable-extent boundary, a countermodel rejecting a duty imposed outside the applicable extent, and a compliant non-applicable context in which no duty is imposed. The model deliberately does not presume that every right binds every private actor.
- Reclassified section 8(2) as MODELLED at source-bounded textual scope. Case-specific applicability, right/duty nature, precedent and factual context remain explicit external inputs.
- Updated the Chapter 2 audit and checker, canonical coverage register, remediation queue, generated report/generator and baseline documents. Code: `411bc7002a22cd7122b52fa45635ee9c9d9fff5a`; audit: `e82a33639ee1342a31b2004373e20b9ee7269869`; checker: `a73f72886986add873de85c618b6908685a0be54`; coverage register: `5de0fbcfe5d5087695ec5908df6466d3e30c2deb`; queue: `ac1f89351b1a998194bc46ba27e14de6b2475f29`; aggregate guard: `53ae9f1df18601d16398052b208b1c27f23de023`; report generator: `e5ca837b400609f520a130adb702b59789d18420`; report: `49b59bd02a8abbec900260dd40038e3bcb4aec46`; status/Golden Path: `cb177609a874aec077dc15c4ddf209ecd926562a` / `ec02058361cf853b2203fafc558a152b17180a17`.
- New measured baseline: 1,700 clause/text records = 1,504 PARTIAL, 116 MODELLED and 80 UNASSESSED. Numbered records = 1,503 PARTIAL and 76 MODELLED. Chapter 2 = 47 MODELLED and 192 PARTIAL. Exact-head CI is pending.


## 24 December 2026 — Section 8(2) exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `a36c144d0503d8f9ed029773b2e46c9fd393f1f3` (run `51583348367`). All 37 Lean targets built; Chapter 2 validated at 47 MODELLED/192 PARTIAL; the 1,943-record canonical register and generated report reproduced; and the complete source, amendment, schedule, annexure and chapter audit guards passed.
- The first countermodel proof incorrectly treated the false equality obtained from the witness as a function returning False. It was corrected by exposing the equality `true = false` and eliminating it by cases. The subsequent exact-head run passed.
- Section 8(2)'s source-bounded rule is now extent-indexed and preserves both mandatory considerations, the natural/juristic private-actor domain and the "if, and to the extent" limitation. Specific applicability and facts remain external inputs.
- Measured baseline: 1,700 clause/text records = 1,504 PARTIAL, 116 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,503 PARTIAL and 76 MODELLED; Chapter 2 = 47 MODELLED and 192 PARTIAL.


## 24 December 2026 — Chapter 2, section 8(3): court-application trigger

- Added a typed section 8(3) application record identifying the Bill of Rights provision, natural/juristic private duty-bearer, court-application condition and section 8(2) horizontal-application condition. The lead-in now operates as the trigger for paragraphs (a) and (b), rather than remaining a structural placeholder.
- Linked the trigger to paragraph (a)'s mandatory extent-specific common-law response where legislation is insufficient, and to paragraph (b)'s permissive power subject to section 36(1). Added a theorem deriving the paragraph (a) route after the trigger and a constructive witness showing paragraph (b) development is not compulsory.
- Reclassified the section 8(3) lead-in as MODELLED at source-bounded textual scope. Whether a real proceeding satisfies the section 8(2) trigger and whether legislation gives effect to the right at a given extent remain external legal/factual inputs.
- Updated the Chapter 2 audit/checker, canonical coverage register, remediation queue, coverage generator/report and aggregate baseline. Code: `d45755c92338ef822052d6dc75bfc6db7c7a867b`; audit: `c65f9b055eb426333a7c9e205b8488dd368d766f`; checker: `77968005433b5b163eb6559329ecfade5a6d7731`; coverage register: `3f2d663021745e7b536cdd4e0a05ca8ec1e4d235`; queue: `50fc4d96fbc522c8feeae523aa94d562aeaffbd7`; aggregate guard: `cadc8e79bf299245342a325818ed9fd289b0a326`; generator: `6d7fc6f05aea9fa4bf0198d27e40093e58853e74`; report: `bb75ec727dfbec48539d62a8d834f0f17f07317d`; status/Golden Path: `6367a1fb10e42e9174ca356d17dccb75113c7666` / `fce5d809fac529dcdabd59ebbcec44b46239e7ed`.
- Current measured baseline: 1,700 clause/text records = 1,503 PARTIAL, 117 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,502 PARTIAL and 77 MODELLED; Chapter 2 = 48 MODELLED and 191 PARTIAL. Exact-head CI is pending.


## 24 December 2026 — Chapter 2, section 19: political rights and electoral guarantees

- Strengthened the section 19 model in both Rights.lean and Rights/Detailed.lean. The section 19(1)(b) wording is now represented as two separate alternatives—participating in a political party's activities and recruiting members for it—rather than one merged predicate. The four political-choice alternatives (party formation, participation, recruitment and campaigning) are source-ordered, distinct and exhaustive relative to the model catalogue.
- Strengthened the electoral guarantees: every citizen's entitlement is linked to free, fair and regular elections for each abstract constitutional legislative body; adult-citizen status explicitly implies citizenship; voting and ballot secrecy are separate; candidacy is separate; and holding office is conditioned on actual election rather than merely eligibility to stand.
- Updated all eight section 19 clause audit rows to MODELLED at source-bounded textual scope, the targeted review log, Chapter 2 audit checker, canonical coverage register, remediation queue, coverage generator/report and aggregate baselines. Electoral statute, eligibility, administration, precedent, section 36 and real-world election quality remain external legal/factual matters.
- Initial section 19 structural change compiled in whole-project run `51584463856`; later four-alternative, adult-citizenship and clause-audit refinements remain pending exact-head verification. Key commits: Rights model `1fe1d04580256348042722a788d8cc2d0904cb01`, further citizen/election guarantees `d62915317bfe8eb1b2bbb9c362f5724a74c51cca`, Detailed four-alternative model `1cc65bdfdd83547367786c3f1d0823fa4a939e44`, Rights four-alternative catalogue `c43ab02df7334d8ea0c1594770dcb0d7b242daf2`, clause audit `d27aef022692ee3ba2e0481b6274cf523b88f79b`, review log `a608e865bc7ae2b3242d1d79138d2f5ceebf14a8`, checker `b766ae9b156bf1eb842b7104280e3268d2af3dd6`, coverage register `312161e695e6078d085ab24aa573602c92ee5acc`, queue `b7e7cf4ed2680bd06eac0a94f7f3a914b63acddd`, aggregate guard `d3a93a698c3ec9f43faf588c44770f3885313f10`, generator `8acd08d53faa653cb6e0be23f107a4c8a403c3a6`, report `58cb157845652774752a5d04b137aeb56284bc41`, status/Golden Path `9212e347efd1c137fe97c9668dd37c2e37a9b58c` / `668e3394cd9674b64ed5097b6e5672fbf7d24c52`.
- Current measured baseline: 1,700 clause/text records = 1,495 PARTIAL, 125 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,494 PARTIAL and 85 MODELLED; Chapter 2 = 56 MODELLED and 183 PARTIAL. Exact-head CI is pending.


## 24 December 2026 — Section 19 exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `caea1821ecbee22fa46d33d4e1fc5bbdd0c7cd40` (run `51585967383`). All 37 Lean targets built; Chapter 2 validated at 56 MODELLED/183 PARTIAL; all fourteen chapter audits passed; the 1,943-record canonical register and generated report reproduced; and the source, amendment, schedule and annexure guards passed.
- The first run after the four-alternative refinement built Lean successfully but rejected stale audit anchors for the former three-item catalogue and merged participation/recruitment predicate. Those obsolete declaration references were removed from all eight clause audit rows; the targeted review log, checker and source register now agree with the four-alternative model.
- Section 19 is MODELLED at source-bounded textual scope. The model does not resolve electoral statutes, eligibility and administration, doctrinal limits, section 36 application, or real-world election quality/compliance.
- Measured baseline: 1,700 clause/text records = 1,495 PARTIAL, 125 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,494 PARTIAL and 85 MODELLED; Chapter 2 = 56 MODELLED and 183 PARTIAL.


## 24 December 2026 — Chapter 2, section 21: movement, departure, residence and passport

- Added clause-specific theorem projections for all six distinct section 21 rights: freedom of movement and departure for everyone; entry, remaining, residence anywhere in the Republic and a passport for citizens. The model retains the two holder classes and the source-ordered six-right catalogue.
- Reclassified all four numbered section 21 clauses as MODELLED at source-bounded textual scope. Updated the Chapter 2 audit, checker, targeted review log, canonical coverage register, remediation queue, generated coverage report/generator and aggregate baselines. Border-control, immigration, citizenship and passport legislation, lawful restrictions, section 36, precedent and factual application remain external.
- Code: `3e364b5fc42f1c74031de15e262be6640976b2f0`; audit: `73e2801310a79f7e9f4b600999c88a7ef0ff5003`; checker: `f042ce022b2bc9ced3613ae8dccfb1ef444a7abf`; coverage register: `4110edc92884b189151d526284b26d17ec1cb229`; queue: `81810c52bccf9940f8793ec2ca9eb463fc818d54`; review log: `2c211d452114e855dd3c8e7ad844004d442b5f83`; aggregate guard: `bfa39a46c1d5bed4eb5759e525698d274e64b87f`; generator: `fec3e10a833678ada6fd8bf3a666119ae8c30e51`; report: `418178fa3b43e4748190e39e38ba472e8832573c`; status/Golden Path: `ba3260ed792bda6f46ea29fda5e6dd5476755c9d` / `c427fea7df61a8bea4b2f69f764228000c879e8c`.
- Current measured baseline: 1,700 clause/text records = 1,487 PARTIAL, 133 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,486 PARTIAL and 93 MODELLED; Chapter 2 = 64 MODELLED and 175 PARTIAL. Exact-head CI is pending.


## 24 December 2026 — Section 21 exact-head verification and count correction

- Exact-head whole-project Lean CI and all repository guards passed on `6f6b364db37344555bb47d1ebf181d7fb2cd5d25` (run `51587956065`). All 37 Lean targets built; Chapter 2's four section 21 rows validated as MODELLED; the 1,943-record canonical register and generated report reproduced; and all chapter, source, amendment, schedule and annexure guards passed.
- The first report-generator run exposed a counting error in the expected Chapter 2 baseline: the actual audit contained 60 MODELLED/179 PARTIAL, not 64/175. The generator, aggregate guard, coverage report, formalisation status and Golden Path were corrected to the actual row counts. No source clauses were omitted; the discrepancy was arithmetic in the reporting guard.
- Correct baseline: 1,700 clause/text records = 1,491 PARTIAL, 129 MODELLED and 80 UNASSESSED; 1,579 numbered records = 1,490 PARTIAL and 89 MODELLED; Chapter 2 = 60 MODELLED and 179 PARTIAL.


## 24 December 2026 — Chapter 2, section 23: clause-level labour-rights formalisation and validation repair

- The section 23 tranche now has separate source-bounded models for: universal fair-labour-practices entitlement; each worker's three rights; each employer's two rights; each trade union/employers' organisation's three organisational rights; collective-bargaining rights for each of the three holder classes; and the distinct permissive statutory powers in subsections (5) and (6).
- The model keeps holder domains separate, does not invent a substantive fairness or worker/employer test, and does not turn “may be enacted” or “may recognise” into a duty or an assertion that Parliament has acted. It preserves the collective-agreement precondition for union-security arrangements and the conditional section 36(1) requirements where legislation limits a Chapter 2 right.
- Added CI requirements for the exact clause-specific theorems and holder structures. The initial exact-head run exposed a stale checker rule that still required all section 23 rows to disclose only section-level mapping; the checker was corrected to recognise the clause-specific rights tranche. The next run must still validate the complete register/report and queue parity.
- Updated the Chapter 2 audit classifications, canonical source register, remediation queue (14 rows removed), aggregate count guard, coverage-report generator and generated report. New Chapter 2 classification target: 74 MODELLED / 165 PARTIAL. Whole-project target: 1,700 records = 143 MODELLED / 1,477 PARTIAL / 80 UNASSESSED; numbered clauses = 103 MODELLED / 1,476 PARTIAL. These are pending exact-head verification, not yet a verified baseline.
- The clause model and audit remain HISTORICAL_SOURCE_ONLY. Current labour legislation, amendment/commencement concordance, binding labour-court doctrine, eligibility definitions, lawful industrial action, factual applicability and independent legal review remain outside this source-bounded closure.


## 24 December 2026 — Section 23 exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `dd4756c8b65f948c94f0c17c3d670baa01ad228c` (run `51606483682`). All 37 Lean targets built; the Chapter 2 checker validated 74 MODELLED / 165 PARTIAL; the 1,943-record canonical register and generated coverage report reproduced; and the remediation queue validated 1,476 PARTIAL rows with exact audit parity.
- The verification cycle corrected three stale controls: the Chapter 2 scope-only checker assumption, the aggregate coverage-count guard/report expectation, and the checker’s printed Chapter 2 split. The generated report now records the same 74/165 classification as the clause audit and canonical register.
- Verified aggregate baseline: 1,700 clause/text records = 143 MODELLED, 1,477 PARTIAL and 80 UNASSESSED; 1,579 numbered clauses = 103 MODELLED and 1,476 PARTIAL. All remain HISTORICAL_SOURCE_ONLY. Section 23's source-bounded text is modelled; labour legislation, current-law and amendment concordance, binding precedent, eligibility tests, collective-agreement facts, section 36 application and real-world compliance remain external.


## 24 December 2026 — Chapter 2, section 24: environmental rights and implementation duties

- Strengthened `EnvironmentalRight` so reasonableness of legislative measures and other measures is represented by two explicit propositions. A list label or the mere existence of a measure no longer silently proves reasonableness; those legal/evidential assessments remain external inputs.
- The source-bounded model separately preserves both universal environmental rights, both measure forms, all three section 24(b) aims and the justifiable economic/social development qualification attached to ecologically sustainable development and resource use. Added direct projections for pollution prevention, conservation and sustainable development/resource use.
- Added constructive omission countermodels proving that neither measure form can be omitted and that omitting any one of the three constitutional aims defeats the section 24(b) model. No test of reasonableness, actual adequacy, implementation or factual environmental compliance is inferred.
- Reclassified all six section 24 source records MODELLED / HISTORICAL_SOURCE_ONLY; narrowed each audit row to clause-specific proof anchors; strengthened the Chapter 2 checker; updated the targeted review log, canonical coverage register, remediation queue, aggregate coverage guard, generated-report source and report output. New target: Chapter 2 = 80 MODELLED / 159 PARTIAL; aggregate = 1,700 records, 149 MODELLED / 1,471 PARTIAL / 80 UNASSESSED; numbered clauses = 109 MODELLED / 1,470 PARTIAL.
- Lean compilation of the section 24 model and omission proofs passed in run `51606823261` on code head `04962273a46b3c6d9ed747d06a150666d8c3bff9`. Exact-head verification of the full audit/register/queue/report reconciliation is pending.


## 24 December 2026 — Section 24 exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `d3bbb902d08e6330379bfe4f937ab6ae7947aaaf` (run `51607607022`). All 37 Lean targets built; the Chapter 2 checker validated 80 MODELLED / 159 PARTIAL; the 1,943-record canonical register and generated coverage report reproduced; and the PARTIAL remediation queue validated 1,470 rows with exact audit parity.
- The successful run validated the six section 24 clause records, the explicit reasonableness premises, the two measure forms, all three aim-specific projections and omission countermodels, and the justifiable-development qualification. All 243 section records, amendment/source controls, schedules, annexures, ontology, theorem-dependency and placeholder guards also passed.
- Verified aggregate baseline: 1,700 clause/text records = 149 MODELLED, 1,471 PARTIAL and 80 UNASSESSED; 1,579 numbered clauses = 109 MODELLED and 1,470 PARTIAL; Chapter 2 = 80 MODELLED / 159 PARTIAL. The section 24 records remain HISTORICAL_SOURCE_ONLY. Actual reasonableness, environmental adequacy, statutory implementation, precedent, current-law concordance and factual compliance remain external.


## 24 December 2026 — Chapter 2, section 25: property, expropriation and land reform

- Refined section 25(6) and (7) to preserve the express alternative remedies: legally secure tenure OR comparable redress; restitution OR equitable redress. Each route is conditional on the qualifying historical discrimination/dispossession predicate and the extent provided by an Act of Parliament. The model no longer collapses the alternatives into one Boolean.
- Section 25(8) now explicitly preserves the no-impediment principle for qualifying land, water and related reform measures, separately from the section 36(1) condition on any departure. Section 25(9)'s mandatory parliamentary enactment duty remains distinct from the operation of subsections (5)–(8).
- Section 25(3)'s five express compensation factors are now represented as non-exhaustive: the model adds an open constructor for other circumstances relevant in a particular case. The obligation is to consider every circumstance that is relevant, not to treat all five examples as invariably relevant. Added direct projections for each express factor and for both subsection (2) limbs.
- Added direct subsection (4) scope projections, both subsection (5) measure forms, the tenure/restitution alternatives, the no-impediment and section 36 routes, and the separate subsection (9) enactment duty. Reclassified all 18 section 25 audit records MODELLED / HISTORICAL_SOURCE_ONLY; updated the review log, Chapter 2 checker, canonical coverage register, remediation queue, aggregate coverage guard, report generator and report output.
- New target baseline: Chapter 2 = 98 MODELLED / 141 PARTIAL; 1,700 records = 167 MODELLED / 1,453 PARTIAL / 80 UNASSESSED; numbered clauses = 127 MODELLED / 1,452 PARTIAL. Exact-head verification is pending.
- Legal currency, constitutional property doctrine, statutory operation, valuation, case-specific relevance, land-reform implementation, amendment/commencement concordance, binding precedent and factual outcomes remain external; no compensation amount or actual redress is inferred.


## 24 December 2026 — Section 25 exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `20a23a3fcb17b09ab88e88d689447eda1890c42c` (run `51610207697`). All 37 Lean targets built; the Chapter 2 checker validated 98 MODELLED / 141 PARTIAL; the 1,943-record canonical register and generated report reproduced; and the 1,452-row PARTIAL remediation queue matched the audit exactly.
- The verified section 25 model preserves the open-ended nature of the section 25(3) circumstances list, separate conditional expropriation tests, alternative tenure/restitution remedies, section 25(8) no-impediment principle and section 36 condition, and the distinct subsection (9) legislative duty. All 18 records remain HISTORICAL_SOURCE_ONLY; statutory, doctrinal, valuation, precedent and factual questions remain external.

## 24 December 2026 — Chapter 2, section 26: housing rights and eviction safeguards

- Added direct projections for the universal access-to-adequate-housing entitlement; the subsection (2) requirement for both reasonable legislative and other measures within available resources and progressive realisation; and subsection (3)'s conditional court-order/prior-consideration safeguards plus the independent prohibition on legislation permitting arbitrary evictions.
- Added three independent countermodels showing that omitting a court order, omitting consideration of all relevant circumstances, or permitting arbitrary-eviction legislation defeats the housing-right model. These distinguish the procedural safeguards triggered by an eviction/demolition from the standing prohibition on arbitrary-eviction legislation.
- Reclassified all three section 26 source records MODELLED / HISTORICAL_SOURCE_ONLY; updated the targeted review log, Chapter 2 audit/checker, canonical coverage register, remediation queue, aggregate coverage guard, report generator and generated report. Target baseline: Chapter 2 = 101 MODELLED / 138 PARTIAL; aggregate = 1,700 records, 170 MODELLED / 1,450 PARTIAL / 80 UNASSESSED; numbered clauses = 130 MODELLED / 1,449 PARTIAL. Exact-head CI is pending.
- Adequacy, reasonableness, resource sufficiency, progressive-realisation standards, relevant circumstances in actual evictions, housing legislation, precedent, current-law concordance and factual compliance remain external.


## 24 December 2026 — Section 26 exact-head verification

- Exact-head whole-project Lean CI and all repository guards passed on `623da53e9cccbb0cf5dab5448571f667a8d98c00` (run `51610943643`). All 37 Lean targets built; the Chapter 2 checker validated 101 MODELLED / 138 PARTIAL; the 1,943-record canonical register and generated report reproduced; and the 1,449-row PARTIAL remediation queue matched the audit exactly.
- All three section 26 clauses were validated at source-bounded scope. The run also validated the universal housing-access theorem, both reasonable-measure forms and progressive realisation, and the three independent eviction countermodels. All remain HISTORICAL_SOURCE_ONLY; adequacy, reasonableness, resource sufficiency, precedent, statutory implementation and factual compliance remain external.

## 24 December 2026 — Chapter 2, section 27: social rights and emergency treatment

- Added direct subsection (2) projections: each included access right requires reasonable legislative measures, reasonable other measures, measures within available resources and progressive realisation; a separate theorem applies this to each of the four core access rights. Added a countermodel showing that omission of legislative measures for a core right defeats the programme model.
- Existing person-indexed models preserve universal access to health care (including reproductive care), sufficient food, sufficient water and social security; appropriate social assistance remains conditional on inability to support oneself and dependants; emergency medical treatment remains a separate universal non-refusal protection.
- The section 27 code change is pending exact-head Lean verification. Current adequacy/sufficiency standards, eligibility interpretation, emergency-treatment scope, statutory operation, precedent, current-law concordance and factual implementation remain external.


## 24 December 2026 — Section 27: health, food, water, social security and emergency treatment

- Added direct theorem projections for section 27(2): every included access right requires reasonable legislative measures, reasonable other measures, measures within available resources and progressive realisation. A second theorem applies the full set of requirements to each of the four core access rights; a countermodel proves that omission of legislative measures for a core right defeats the programme model.
- The existing person-indexed model preserves universal access to health care (including reproductive health care), sufficient food, sufficient water and social security; appropriate social assistance remains conditional on inability to support oneself and dependants; emergency medical treatment remains a separate universal non-refusal protection.
- Reclassified all six section 27 source records MODELLED / HISTORICAL_SOURCE_ONLY; updated the targeted review log, Chapter 2 audit/checker, canonical coverage register, remediation queue, aggregate guard, report generator and generated report. Target baseline: Chapter 2 = 107 MODELLED / 132 PARTIAL; aggregate = 1,700 records, 176 MODELLED / 1,444 PARTIAL / 80 UNASSESSED; numbered clauses = 136 MODELLED / 1,443 PARTIAL. Exact-head verification is pending.
- Sufficiency/access standards, assistance eligibility, emergency-treatment scope, actual reasonable policy, resource sufficiency, progressive-realisation pace, statutory implementation, precedent, current-law concordance and factual compliance remain external.
