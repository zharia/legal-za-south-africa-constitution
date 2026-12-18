# Formalisation progress and outstanding work

**Project:** South African Constitution, Lean 4 formalisation  
**Working branch:** `master`  
**Tracker owner:** implementation workstream  
**Last verified source baseline:** commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`  
**Latest code changes:** `c5ddcab5` makes the s 169(3) model explicit that a Division may have one or more Deputy Judges President; `9c6d1d20` separates provincial loans under s 230 from municipal loans under s 230A and proves the current-expenditure/future-Council restrictions; `9dfcb386` corrects the s 169(2) one-or-more-seat rule. The Chapter 13 source audit and validator distinguish the two borrowing regimes. The Schedule 1A map-sheet register and validator cover all 52 operative map references. Earlier Chapter 14 refinements: `b10dddae` (section 231(1)); `726ba455` (sections 233, 239 and 243); `d1910de5` (section 239 predicate grouping).  
**Latest implementation commits:** `04e13ab6` (complete section 235/238 scope); `12c0afea` (model highest-surplus award rule for Annexures B/C); `f160b867` (prove Schedule 6 item 14 savings and item 15 expiry rules); `6b5c157a` (correct paired-house disapproval premise); `e301d077` (separate item 14 proclamation/provision lapse); `68742fc5` (Annexure B/C two-decimal portfolio quota); `5b4c27d7` (prove Annexures B/C portfolio surplus bound); `8c0cad1b` (aggregate Schedule 6 NCOP delegate totals); `94ccb049` (exhaustive nine-province coverage); `6ff6121e` (official historical Schedule 2 source chain).
**Current status:** active; substantial formal model; not yet a complete semantic formalisation of current constitutional law.

This file is the working progress ledger. It supersedes informal status summaries. Every item is classified as complete, in progress, or externally blocked. A checkbox is not marked complete merely because a heading or data type exists: semantic coverage requires the operative rule, qualifications, exceptions and temporal scope to be represented.


## Latest repository state (18 December 2026)

- **Branch:** `master`; no feature branch or pull request has been introduced.
- **Section 8(2) horizontal application refinement:** commit `2e51125d` adds a separate `HorizontalDutyAssessment` that makes the extent of applicability an explicit constraint on any private duty, rather than treating consideration of the right and duty as sufficient. Two kernel-checked theorems establish that a private duty cannot be imposed beyond the identified applicable extent. The same pass adds negative proofs for section 8(3)(b)'s section 36 safeguard and both compatibility limbs of section 8(4) juristic-person entitlement. This refines the earlier contextual `HorizontalApplication` record; it does not decide applicability in a real dispute or replace the separate section 8(3) common-law and section 8(4) juristic-person models. CI run 1353 is required to verify this commit.
- **Canonical inventory:** 243 constitutional section headings and 1,700 clause/text records. Fourteen chapter audit ledgers cover all 1,579 numbered records: 1,555 PARTIAL and 24 MODELLED. The canonical clause register still marks 121 unnumbered spans UNASSESSED; the supplementary `UNNUMBERED_TEXT_REGISTER.tsv` now classifies them as 78 amendment/commencement provenance notes, zero unnumbered substantive records remain without a bounded source-to-model classification, with all 41 substantive rules reconciled within their stated scope, one table caption structurally linked, and one superseded section 155(6A) placeholder. The chapter audits are historical-source-only.
- **Latest completed Lean verification:** run [50379484401](https://github.com/zharia/south-africa-constitution/actions/runs/50379484401) (run 1351, commit `bd4779ea89f4ccbcae741a605f474822e4a85607` on `master`) passed all 37 Lean build targets and repository guards, including the complete 33-file source-manifest check and the source-baseline updater shell syntax check. It validates the First Amendment deemed-effective-date theorem, Schedule 1 flag geometry, suffix-aware s 230A canonical coverage, all 121 unnumbered-source classifications, the 108-cell section 7(2) doctrinal framework (0 assessed / 108 unassessed), seven targeted case-law propositions, one remedial-lineage model and three initial authority references, including *Hyundai* s 39(2), *Du Toit* s 25(3), *Doctors for Life* and 2026 BHF information-sufficiency theorem chains. All fourteen chapter audits, all eighteen amendment instrument audits and all 52 Schedule 1A map references also pass. Deployment run [50373598719](https://github.com/zharia/south-africa-constitution/actions/runs/50373598719) passed pre-check but skipped deployment because the reusable workflow permits only `live` or `staging`, not `master`; no production deployment is claimed.
- **Report repair:** commits `9a2137c7`, `d1b4475d` and `19083c00` corrected Chapter 13 provenance, removed a stale zero-count row and reconciled the generated report with its generator. Run 50354625164 passed the reproducibility check.
- **Workflow maintenance:** commit `32febd9c` pins `actions/checkout` v7.0.1 by immutable SHA. `BUILD_AND_TRUST.md` now lists all fourteen chapter audit validators and the canonical register/report checks.
- **Source-baseline guard hardening:** commits `c816d38a`, `6ab5d689` and `3cf83136` make the source manifest fail on duplicate/malformed entries and on any tracked `en/*.md` file omitted from the pinned manifest. The first CI execution exposed a repository-root path assumption; the check now resolves the Git root explicitly. Runs [50379186580](https://github.com/zharia/south-africa-constitution/actions/runs/50379186580) and [50379484401](https://github.com/zharia/south-africa-constitution/actions/runs/50379484401) passed the corrected guard; the latter also syntax-checks the controlled updater.
- **Controlled baseline refresh:** added `scripts/update-source-baseline.sh` (`52f0c6c7`). It requires explicit review acknowledgement, committed source changes, and `master`, then regenerates the 33-file manifest from the exact current Git tree. The process is documented in `SOURCE_BASELINE.md`; it is intentionally manual and is not run by CI.
- **Register integrity repair:** the enacted-amendments summary table now has a consistent five-column schema; all 18 rows carry a provision-level audit status and findings. CI run 1076 validates the repaired table.
- **Unnumbered-source audit:** all 121 supplementary records are classified and assigned stable IDs. Forty-one substantive source rules have candidate Lean links: all forty-one are reconciled within their stated rule scope, including the ratio-based Schedule 1 flag geometry specification. One table caption is separately linked. The 78 provenance notes and one superseded placeholder are classified separately. The 78 amendment/commencement notes are separated from operative clauses, and the section 155(6A) ellipsis is correctly treated as a deleted historical provision rather than a missing current rule. New CI guard validates the classification and required model links.
- **Case-law register:** expanded from eight to eleven source-linked Constitutional Court authorities. Added *Doctors for Life* with its two-part participation duty and the 2026 consolidated NHI participation judgment [2026] ZACC 44, preserving the unanimous BHF outcome and the separate majority/minority judgments on the NCOP process. Added Fose as remedial lineage with an explicit interim-Constitution qualification. Seven authorities now have bounded model statuses: *Doctors for Life*, *Sonke*, *Grootboom*, *Treatment Action Campaign*, *Du Toit* and *BHF* are `TARGETED_PROPOSITION_MODELLED`, and *Fose* is `INTERPRETIVE_LINEAGE_MODELLED`; four remain `INITIAL_REFERENCE_ONLY`. None is represented as fully integrated. The CI guard prevents the divided 2026 judgment from being flattened into a single proposition.
- **Proof dependency map:** added a source-level module import map and selected theorem chains for the rights matrix, section 36 limitations, local-government legislative authority, parliamentary Act custody, defence secretariat, FFC appointment process and borrowing provisions. CI guards the 16 module import boundaries and named theorem anchors. Exhaustive declaration-level DAG extraction and premise analysis remain open.
- **Case-law register status:** eleven authorities are now classified as seven `TARGETED_PROPOSITION_MODELLED`, one `INTERPRETIVE_LINEAGE_MODELLED`, and three `INITIAL_REFERENCE_ONLY`. None is represented as fully integrated. The remaining initial references are *Mazibuko*, *Hyundai*, *Law Society*, and *Glenister*; the CCT 269/25 split majority/minority reasoning in the 2026 consolidated judgment also remains open.
- **Hyundai case-law status:** the section 39(2) conforming-interpretation rule is now a targeted model; the case-law register and CI guard its textual-meaning, no-undue-strain and post-invalidity remedy distinctions.
- **Constitution-conforming interpretation:** formalised *Hyundai* [2000] ZACC 12: prefer a reasonably available Bill-of-Rights-consistent meaning, remain within the text and avoid undue strain; reading in/severance remain distinct post-invalidity remedies. Three theorem anchors are CI-guarded. This is a bounded s 39(2) proposition, not exhaustive interpretive doctrine.
- **Property expropriation precedent:** linked *Du Toit v Minister of Transport* [2005] ZACC 9 to the section 25(3) model. CI now guards the rule that all relevant listed factors must be considered without treating every listed factor as peremptory in every case. The judgment remains a bounded proposition model, not complete expropriation doctrine.
- **2026 public-participation authority:** formalised the unanimous CCT 251/25 information-sufficiency threshold in *Board of Healthcare Funders*: information must enable meaningful engagement, sufficiency is subject-matter specific, perfect/finalised detail is not a universal prerequisite, and procedural review remains distinct from substantive rationality. CI guards both theorem anchors. The CCT 269/25 majority and minority reasons remain expressly separate and not yet fully integrated.
- **Public participation precedent:** added the *Doctors for Life* two-part minimum to the Assembly (s 59), NCOP (s 72) and provincial legislature (s 118) predicates: a meaningful opportunity and measures enabling the public to use it. Three theorems are guarded in CI and linked from the case-law register. The two-part proposition is `TARGETED_PROPOSITION_MODELLED`; full judgment integration, contextual reasonableness and later treatment remain open.
- **Socio-economic precedent:** added bounded *Grootboom* housing-programme and *Treatment Action Campaign* mother-to-child transmission programme propositions. These capture the cases' specific reasonableness, crisis-relief, counselling, testing and medically indicated treatment requirements; they do not replace full sections 26/27 doctrine or factual assessment.
- **Expropriation and participation-information precedent:** the *Du Toit* section 25(3) open-ended-factor rule and the unanimous *BHF* CCT 251/25 subject-matter information threshold are now linked to bounded Lean propositions. The separate, divided CCT 269/25 NCOP judgment remains explicitly distinguished and is not flattened into the unanimous ruling.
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
- [x] Recorded the source defect at section 226: the pinned English chapter omits the section heading and body. The model is not used to fabricate missing source text.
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
- [x] Expanded the Constitutional Court authority register from five to eight primary-source records, adding `Hyundai` (ss 39(2), 36), `Law Society` (ss 231–233 and executive treaty-signature limits) and `Glenister` (ss 7(2), 8(1), 39(1)(b), 231). Pinpoint paragraphs and explicit model links are recorded; every entry remains `INITIAL_REFERENCE_ONLY` pending full doctrinal integration.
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
- [x] Generate `CLAUSE_COVERAGE.tsv`: 243 section records and 1,700 source-line clause/text records (1,579 numbered list items and 120 unnumbered text records), with source file, line range and navigational Lean-module mapping. Five missing headings and one misnumbered heading (36, 52, 95, 146, 192 and 226) are explicitly recorded; section 36 is mapped to its actual source lines while preserving the source's erroneous `26` label.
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
