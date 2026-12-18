# Formalisation progress and outstanding work

**Project:** South African Constitution, Lean 4 formalisation  
**Working branch:** `master`  
**Tracker owner:** implementation workstream  
**Last verified source baseline:** commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`  
**Latest implementation commits:** `84a0c4d0` (record section 19 vote right); `6cfe4a51` (formalise adult citizen vote and secret ballot); `d24f8819` (record canonical section 26/36 correction); `26828c98` (CI mapping regression guards); `ba6d5eaa` (rebuild 1,693-row source register); `bc77aa53` (correct section 8 declaration mapping); `d6e18505` (canonical 243-section index); `f9b358c3` (map section 36 correctly); `b08c3709` (validate review source spans); `e8715e50` (fix review-log validator); `45c83926` (section 27 social-assistance semantics); `4db395de` (sections 30–31 alternatives).
**Current status:** active; substantial formal model; not yet a complete semantic formalisation of current constitutional law.

This file is the working progress ledger. It supersedes informal status summaries. Every item is classified as complete, in progress, or externally blocked. A checkbox is not marked complete merely because a heading or data type exists: semantic coverage requires the operative rule, qualifications, exceptions and temporal scope to be represented.

## 1. Completed in this workstream

### Latest implementation delta (18 December 2026)

- [x] Extended the targeted Bill of Rights review to sections 9–14, 17, 19, 24 and 28–29. Corrected enumerated rights/activities to avoid cumulative preconditions; added distinct section 12(1)/(2) catalogues, section 13 claim representation, section 14 privacy completeness, section 24 measure inventory, and section 28 conditional labour, detention, legal-assistance and armed-conflict rules. Section 29's language-of-education conditions and independent-institution requirements were checked; section 29(4) is documented as preserving subsidy possibility, not creating an entitlement. The 33-entry review log covers all sections 7–39 at section level and remains historical-source-only; it does not substitute for clause-level semantic or case-law/current-law review.
- [x] Corrected section 21 so freedom of movement and the right to leave apply to everyone, while entry, remaining, residence and passport rights are conditional on citizenship; added proof obligations for the distinction.
- [x] Corrected section 22 so the choice right is citizen-specific and any regulation of practice is separately required to be authorised by law.
- [x] Corrected section 29(2): language-of-choice entitlement and the state's duty to consider reasonable alternatives, equity, practicability and redress are triggered only in public educational institutions; actual provision is additionally conditional on reasonable practicability. Added a theorem proving the model imposes no section 29(2) public-school language duty outside that scope.
- [x] Made the section 19(3) adult-citizen vote entitlement explicit in the Lean model, including the secret-ballot guarantee, standing for public office and holding office if elected. Added a theorem extracting the vote and secret-ballot rights from the adult-citizen guarantee; CI run `50313565935` passed.
- [x] Corrected sections 30–31: language use and cultural participation, and the five community activities in section 31, are represented as independently exercisable alternatives rather than cumulative conditions. Each activity remains subject to the express consistency qualification with the rest of the Bill of Rights; added catalogue completeness theorems.
- [x] Completed a section-level source/model review entry for every Bill of Rights section 7–39 (33 entries). The review log is validated in CI against the exact source heading and canonical section line boundary, including section 36's misnumbered source label. All entries remain explicitly historical-source-only; all 1,693 clause/text records remain unassessed at clause level.
- [x] Refined section 25: property is not limited to land; public-interest inclusions are represented; compensation is payable rather than necessarily already paid, and the amount/time/manner must be agreed or decided/approved by a court; all five listed compensation circumstances must be considered; section 25(5) identifies citizens' equitable land access; section 25(7) uses the exact 19 June 1913 threshold; section 25(8) reform purpose and section 36 condition are explicit; section 25(9)'s legislation duty is separate from case-specific compliance and has a separation proof.
- [x] Corrected section 26 so court-order and relevant-circumstances safeguards are triggered by eviction or demolition, rather than being unconditional predicates for every housing claim.
- [x] Corrected section 27 right labels to identify access to food, water and social security rather than implying direct provision as the content of each right.
- [x] Added section 15(2) public-institution religious-observance conditions and section 15(3) personal/family-law system recognition; formalised section 16(2)'s excluded expression categories, including the required incitement-to-harm element.
- [x] Connected sections 30 and 31 rights to explicit guarantee predicates and included other organs of civil society in section 31.
- [x] Corrected section 33 so action-specific standards apply when administrative action occurs, while the section 33(3) legislative framework remains a separate state duty.
- [x] Corrected sections 30–31 so language use, cultural participation and each community activity are represented independently rather than cumulatively. Section 29(2)'s language-of-choice duty and related decision factors are expressly scoped to public educational institutions; reasonable practicability remains a condition of actual language provision. Lean CI run `50310974733` passed after correcting the section 30 theorem proof.
- [x] Expanded section 35 legal-assistance notice/assignment conditions, four visitor classes and both communication/visit modes; added the distinct right not to testify during proceedings, bringing the fair-trial category list to sixteen.
- [x] Lean CI passed for the above Bill of Rights refinements and section 25 compensation-factor proof in run `50277622355` (commit `5ed0736`); earlier commits in the sequence also passed their respective Lean runs.
- [x] Verified the Eighteenth Amendment commencement date as 26 March 2026 using the Department of Justice Acts index, Proclamation 321/2026 and Erratum 324/2026; recorded that the Department's Chapter 1 webpage and commemorative PDF still contain superseded section 6 text. Updated `SOURCE_BASELINE.md` and `AMENDMENT_REGISTER.md` to distinguish eighteen enacted Amendment Acts from Bills 19–25.
- [x] Added a section 235 source-status note: B37-2026 proposes repeal but remains a Bill in the official status snapshot, so section 235 remains represented in the operative model; Lean CI run `50278931178` passed.
- [x] Recorded B13-2026's exact proposed changes to sections 47(1), 106(1) and 158(1)(c) in `AMENDMENT_REGISTER.md` and the three affected Lean modules. Parliament's tracker shows “Sent for Assent”; the Department of Justice still lists the proposal as a Bill, so no proposed disqualification was added to operative eligibility predicates. The initial stacked documentation comments caused CI failures; they were consolidated, and Lean CI run `50279535729` passed.
- [x] Strengthened section 7(2) matrix completeness: all 108 unique right/duty pairs must appear exactly once with constitutional source pointers. For any row marked reviewed, the validator requires legal authority, factual evidence, reasoning and reviewer metadata; applicable duties require an explicit discharge assessment. All 108 applicability/discharge outcomes remain unassessed.
- [x] Added `SECTION7_DUTY_MATRIX.tsv` and `SECTION7_METHOD.md`: all 108 cells have constitutional source pointers; all applicability and discharge outcomes remain explicitly `UNASSESSED`. The validator permits source-only metadata without implying a legal finding and requires evidence, reasoning and reviewer details for assessed rows.
- [x] Formalised the section 7(2) duty polarity in Lean: respect is classified as negative; protect, promote and fulfil as positive. Added theorem checks for those classifications, consistent with the Constitutional Court's description in Sonke Gender Justice (2020) paras 40–41. This is a broad doctrinal classification, not a claim that each duty applies identically to every right.
- [x] Added `CASE_LAW_REGISTER.tsv` with initial Constitutional Court references for Sonke Gender Justice, Grootboom, Treatment Action Campaign (No 2) and Mazibuko. The register has a CI validator and is linked from `SECTION7_METHOD.md`. All entries are explicitly `INITIAL_REFERENCE_ONLY`; only the section 7 duty polarity is presently represented as Lean theorems. Full right-specific precedent integration remains outstanding.
- [x] Extended targeted review to sections 36–39. Section 36's limitation factors remain considerations rather than independent Boolean hurdles. Section 37's emergency declaration, extension thresholds, judicial review, derogation constraints, non-derogable extents and detention safeguards were checked; the section 37(8) international-conflict scope condition is now separate from the duty to comply with international humanitarian law. Section 38 now models the five standing bases, access-to-court trigger and permissive remedial power. Section 39's mandatory international-law consideration is distinct from permissive foreign-law consideration. The 33-entry review log remains historical-source-only; case-law integration and factual application remain outstanding.
- [x] Extended targeted review to sections 18, 20, 23 and 34. Section 18's universal association right and section 20's citizen-specific non-deprivation rule are represented; section 23(5) collective-bargaining regulation and section 23(6) union-security recognition now have separate legislative predicates and section 36 safeguards; section 34's dispute trigger and fair public hearing before a court or appropriate independent and impartial body are explicit. The 33-entry review log remains historical-source-only.
- [x] Added targeted source/model review entries for sections 7 and 8, completing a section-level review-log entry for every section in the Bill of Rights (sections 7–39: 33 entries). Section 7's four duties and 108-cell contextual assessment work queue, and section 8's state binding, conditional horizontal application, common-law development and juristic-person scope, are traced to the source. This is complete section-level triage, not exhaustive paragraph-by-paragraph semantic verification; all 1,693 clause/text register entries remain UNASSESSED.
- [x] Corrected sections 30–31 so each language/culture or community activity is represented as an independent protected activity subject to the Bill-of-Rights consistency condition, rather than requiring all activities cumulatively. Added the public-educational-institution trigger to section 29(2), and separate section 23(5) collective-bargaining and 23(6) union-security legislative models. Lean CI run `50310974733` passed after correcting the section 30 independence theorem proof.

- [x] Rechecked section 9(5): the existing model records discrimination and the rebuttal of fairness as separate predicates; no redundant wrapper was retained.
- [x] Formalised section 8(3)(a) as a conditional court duty where legislation does not give effect to a right; separated application of common law from necessary development and proved the relevant implication.
- [x] Kept section 8(3)(b)'s section 36 constraint and corrected section 8(4) so a claimed juristic-person entitlement must satisfy both nature-of-right and nature-of-entity compatibility predicates.
- [x] Expanded section 39(1)–(3): mandatory values and international-law consideration, permissive foreign-law consideration, development of legislation/common law/customary law, and preservation of additional consistent rights.
- [x] Tightened section 37(1)–(2): emergency declarations must operate prospectively and remain within the initial 21-day period; extensions require public debate and a positive duration not exceeding three months.
- [x] Resolved the Eighteenth Amendment commencement question: the Department of Justice Acts index records 26 March 2026; Proclamation 321/2026 and Erratum 324/2026 establish the immediate commencement and signature date. The separate Justice Chapter 1 webpage and 2026 commemorative PDF remain stale and are not used as current section 6 text. The amendment register now records Bills 19–25 as proposals only; the Twenty-Fifth Amendment Bill B37-2026 proposes repeal of section 235 but is not enacted as of the Justice amendments page's 3 December 2026 status. The Twenty-Fourth Amendment Bill B13-2026 proposes disqualification of former judges removed for gross misconduct and Chapter 9 appointees removed for misconduct in sections 47, 106 and 158; Parliament's tracker shows “Sent for Assent”, but the Justice index still lists it as a Bill. The current eligibility models deliberately do not apply the proposed paragraphs pending enactment and commencement.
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
- [x] Distinguished repealed historical Schedules 6A and 6B from active schedules.
- [x] Enumerated all eleven Acts in the supplied Schedule 7 repeal table, retaining Act number, year and title.
- [x] Added count theorems for the Schedule 6 items, annexures and Schedule 7 entries.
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
- [x] Generate `CLAUSE_COVERAGE.tsv`: 243 section records and 1,693 source-line clause/text records (1,574 numbered list items and 119 unnumbered text records), with source file, line range and navigational Lean-module mapping. Five missing headings and one misnumbered heading (36, 52, 95, 146, 192 and 226) are explicitly recorded; section 36 is mapped to its actual source lines while preserving the source's erroneous `26` label.
- [x] Final verification: Lean CI run `50313424688` passed all 37 build targets and the deterministic 1,693-record register, 33-section review-log/source/declaration checks, section 7 matrix, case-law schema, amendment consistency, and proof-placeholder guards. Documentation deployment `50313426252` succeeded.
- [x] Add `scripts/generate-clause-coverage.py` and run it in `--check` mode in CI; the 1,936-record register is now reproducible from the pinned source corpus.
- [x] Added a generated coverage report and CI reproducibility check: 243 section headings, 1,693 clause/text records and 33 targeted section-level model-review entries; all 1,693 clause records remain semantically unassessed.
- [x] Add `COVERAGE_REPORT.md`, generated by `scripts/generate-coverage-report.py` and checked reproducibly in CI. It reports 243 sections, 1,693 clause/text records, 33 targeted section-level review entries, and explicitly states that all 1,693 clause records remain semantically UNASSESSED. Add `scripts/check-clause-coverage.py` as a second integrity check. It checks all 243 section references against `PROVISION_COVERAGE.tsv`, verifies source line bounds and mappings, and prevents any row from claiming semantic assessment or current-law verification.
- [x] Initial line-bound validation passed in Lean CI run `50273882424` on the 1,613-clause precursor register; the 1,690-clause intermediate was verified by run `50274777247`; the corrected 1,693-clause canonical register restores the three omitted section 26 Housing clauses and assigns the seven limitation clauses to canonical section 36.
- [x] Verified the section 74 vote-input constraints and the complete repository guards in Lean CI run `50274076908` (all 37 Lean build jobs passed).
- [x] Verified deterministic regeneration and integrity validation of the 1,690-clause intermediate register in Lean CI run `50274777247`; this historical run predates the canonical section 26/36 mapping correction. The corrected 1,693-clause register now has explicit CI regression guards for both mappings.
- [x] Targeted Bill of Rights refinements through commit `5ed0736` passed Lean CI run `50277622355`; this includes sections 15, 16, 21, 22, 25–27, 30–33 and 35 and the section 25 compensation-factor proof.
- [ ] Validate inferred clause paths and each paragraph boundary against the source; the current paths are generated from Markdown list indentation and are a navigation aid, not a legally reviewed clause identifier.
- [ ] Complete the semantic clause-by-clause audit: every subsection and paragraph still needs a reviewed amendment state, model location, operative-rule assessment and coverage classification. A module mapping is not evidence that the clause is modelled.
- [ ] Replace remaining chapter-level structural placeholders with operative rules, including all qualifications, exceptions, cross-references, deadlines, voting thresholds and review procedures.
- [ ] Complete the Bill of Rights clause audit, especially the detailed scope of each guarantee and every qualification or internal cross-reference.
- [ ] Formalise the full content and implementation of section 7(2)'s duties to respect, protect, promote and fulfil rights, including the fact that the duties differ by right and context.
- [x] Formalise section 8(3) common-law development and section 8(4) juristic-person rights with explicit contextual compatibility inputs.
- [x] Correct section 32 so state-held information is within section 32(1) without a separate rights-purpose test, third-party information requires a rights-protection purpose, and the section 32(2) legislative implementation duty is modelled separately. Proved that the individual right remains within scope even when implementing legislation is absent.
- [x] Keep section 9(3)'s listed grounds non-exhaustive by allowing additional grounds, rather than treating the sixteen examples as a closed set.
- [x] Verified all three Chapter 2 semantic corrections and the source/register guards in Lean CI run `50275742937`: all 37 build targets succeeded; the 33-file source baseline, 243-section index and then-current 1,690-clause register checks passed; that intermediate count has since been corrected to 1,693.
- [x] Remove an unsupported unconditional section 25(6) legislation-enactment requirement; the tenure/redress consequence remains conditional on the qualifying insecure-tenure circumstance.
- [x] Model section 74's 75%/two-thirds Assembly thresholds, NCOP approval trigger, affected-province consent, advance publication, provincial views, public debate/comments and 30-day voting delay. Added input validity constraints requiring a positive Assembly membership and preventing affirmative votes from exceeding total membership. The wider amendment/provenance audit remains open.
- [ ] Formalise Schedule 6's operative clauses and temporal conditions, not merely its 28-item index. Identify expired transitional provisions separately from provisions with continuing effect.
- [ ] Formalise the substantive contents of Schedule 6 Annexures A–D, not merely their names.
- [ ] Complete Schedule 1A's underlying geospatial boundary representation from authoritative map data; the current model identifies map references only.
- [x] Inventory all eighteen enacted amendment Acts identified by the Department of Justice.
- [ ] Complete the instrument-level amendment audit: every insertion, deletion, substitution, commencement date, saving clause and transitional effect.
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
- [ ] Extend the generated coverage report to classify clauses as modelled, partially modelled or unmodelled after clause-level semantic assessments are completed; the current report intentionally shows all 1,693 clause records as UNASSESSED.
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
