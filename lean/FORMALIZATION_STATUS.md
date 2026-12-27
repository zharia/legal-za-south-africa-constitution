# Formalisation status and audit checklist

> **Controlling execution plan: [GOLDEN_PATH.md](GOLDEN_PATH.md).** The sole project objective is completion of the Constitution's source-traceable Lean formalisation, including operative amendments, schedules and annexures. Work proceeds through the Golden Path in order. The immediate priority is Gate 2: complete semantic formalisation of the constitutional clauses in canonical order. Section 161 is one bounded Chapter 7 dependency; it is not a separate programme or a blocker to unrelated provisions.

**Current measured baseline (27 December 2026; generated COVERAGE_REPORT.md):** 1,700 canonical clause/text records = **785 MODELLED, 835 PARTIAL and 80 UNASSESSED**; 243 section-heading records remain separately indexed. Of 1,579 numbered clauses, **744 are MODELLED and 835 PARTIAL**; the 121 unique unnumbered records comprise **41 MODELLED and 80 UNASSESSED**. The supplementary unnumbered-source register classifies 124 spans, including three source markers overlapping Chapter 4 audit spans; 44 spans are model-scope reconciled (three overlapping and 41 standalone). Chapter 1 has 16 MODELLED and eight PARTIAL; Chapter 2 has 226 MODELLED and 13 PARTIAL; Chapter 3 has 22 MODELLED. Chapter 4's full audit has 297 MODELLED and 26 PARTIAL records, including three unnumbered markers; its 320 numbered clauses comprise 294 MODELLED and 26 PARTIAL. Chapter 12 has seven MODELLED records. Chapter 13 now has 112 MODELLED and zero PARTIAL numbered records: Sections 213–230 and the four distinct Section 230A clauses are MODELLED at source-bounded textual scope. Sections 83–90 are now MODELLED across 43 numbered records; the remaining 54 Chapter 5 records and Chapters 6–11 retain 788 PARTIAL numbered records. The next canonical target is Section 91. All legal-currency classifications remain HISTORICAL_SOURCE_ONLY. The amendment replay is closed at 101 effects across eighteen Acts, but exhaustive provision-level concordance, current-law verification, schedules/annexures, precedent integration and independent legal review remain open. The 243-section index, module imports and successful builds establish structural and engineering coverage, not complete legal semantics. See GOLDEN_PATH.md for definitions, exit conditions and the work-selection rule.

## Amendment milestone — 22 December 2026

- [x] Chronological instrument replay: 101 effects across all eighteen enacted constitutional amendment Acts.
- [x] Eighteenth Amendment section 6(1) and 6(5)(a) substitutions represented separately, with the 26 March/26 June 2026 commencement discrepancy preserved.
- [x] Sixth Amendment A06-02 (s 52(2)), A06-03 (s 54) and A06-04 (s 58(1)) closed at clause-model level and enforced by `check-amendment-register.py`.
- [ ] Exhaustively reconcile every replay effect to every affected current declaration and transitional provision.
- [ ] Complete external legal-source provenance/hash coverage; the 33-file English Markdown baseline alone is not sufficient.
- [ ] Complete independent legal review and broader current-law/precedent reconciliation.


- [x] Explicitly model the *Board of Healthcare Funders* unanimous CCT 251/25 holding that Parliament must provide sufficient information for meaningful participation. Model the separate response rule that submissions must be considered but need not be adopted; neither rule is conflated with substantive rationality review.

- [x] Formalise the split CCT 269/25 NHI public-participation judgment: Kollapen J's binding majority and Majiedt J's minority analysis are separate structures and proof chains. The minority is not attributed precedential force; the evidential record is not re-adjudicated by the model.

- [x] Integrate *Mazibuko* [2009] ZACC 28: separate section 27 water-policy reasonableness (resources, progressive realisation, reasonable measures and context) from the Court's judicial-role holdings (no preferred-policy substitution; no universal fixed quantity). The latter are not conditions of government-policy compliance.

- [x] Integrate *Law Society of South Africa v President* [2018] ZACC 51 (majority): section 231(1) signature power cannot be used to undermine a pre-existing access-to-justice right secured by the Constitution and binding treaty while those protections remain in force. Keep section 231(2) approval distinct and preserve the separate concurrence.

- [x] Formalise section 9(1)'s universal personal scope with three separately typed guarantees: equality before the law, equal protection and equal benefit. Add universal quantification and projection theorems without purporting to resolve the substantive equality doctrine or factual application.
- [x] Connect section 9(5)'s listed-ground rebuttable unfairness presumption to the section 9(3)/(4) discrimination-claim model, preserving the actor/source distinction and preventing automatic extension of the presumption to unlisted grounds.

- [x] Formalise section 7(3)'s separate limitation-source routes: section 36 and limitations contained elsewhere in Chapter 2 (sections 7–39 other than section 36). The model validates the source route without asserting right-specific engagement or justification.
- [x] Distinguish section 29(1)(a)'s immediately realisable basic-education right from section 29(1)(b)'s progressively available and accessible further-education right, using *Juma Musjid* [2011] ZACC 13 para 37 and separate Lean realisation modes.
- [x] Integrate *AB v Pridwin* [2020] ZACC 12 paras 85–89: preserve s 8(2) contextual assessment, distinguish no duty to establish/maintain an independent school from the negative duty not to diminish basic education once voluntarily provided, and exclude a positive duty to continue provision.
- [x] Formalise ten express right-specific implementation provisions (ss 9(4), 24(b), 25(5), 25(9), 26(2), 27(2), 29(1)(b), 32(2), 33(3)) with their distinct modalities and qualifications; keep permissive s 23(5)–(6) legislative powers separate. The source-text inventory does not establish enactment, adequacy, reasonableness or factual discharge.
- [x] Correct section 36(1): only relevant factors must be taken into account; the five listed factors are not automatic independent hurdles in every case, and 'including' permits additional relevant factors. Negative proof guards omission of a relevant factor; a constructive proof shows an irrelevant listed factor need not be considered. The relevance and proportionality conclusions remain case-specific.

- [x] Integrate the main judgment in *Helen Suzman Foundation v President* [2014] ZACC 32: adequate, not absolute, independence; SAPS location and ministerial oversight are not automatically disqualifying. Preserve Cameron J's separate concurrence on appointment as distinct reasoning. Abstract standard only; no factual finding about DPCI adequacy.

- [x] Integrate the *Glenister* majority's section 7(2) anti-corruption mechanism holding (2011 ZACC 6, paras 189–196): reasonable/effective measures, adequate structural and operational autonomy, and protection against undue political interference; preserve State choice among reasonable institutional forms. Targeted proposition only; full judgment and later treatment remain open.

- [x] Prove exact section 1 founding-value catalogue structure (four groups, 3/2/2/7 entries, fourteen distinct elements) and amended section 6(1) language-list integrity (twelve unique official languages, including South African Sign Language). These are enumeration proofs, not complete jurisprudential or implementation models.

- [x] Formalise the distinct section 7(2) discharge criteria for respect, protect, promote and fulfil; require evidence for an applicable duty to entail its own duty-specific criterion. This is a structural proof obligation, not a completed assessment of the 108 right/duty contexts or State compliance.

- [x] Refine section 9(3)–(4) discrimination prohibitions: require both an actual discrimination event and unfairness; make the actor determine whether the constitutional prohibition is section 9(3) (State) or section 9(4) (any person); prove neither limb alone establishes a prohibition. Section 9(5)'s listed-ground fairness presumption remains a distinct typed assessment.

- [x] Formalise bounded section 8 horizontal application: section 8(2) limits private duties to the identified extent of applicability; section 8(3)(b) rejects common-law limitation without section 36 compliance; section 8(4) requires compatibility with both the nature of the right and the juristic person. Negative theorems guard each constraint. Applicability and compatibility remain contextual legal conclusions.

- [x] Model section 38 appropriate relief as case-specific and necessary to protect and enforce the Constitution, with negative proof that a remedy cannot satisfy the model where that necessity is absent. Fose is expressly qualified as remedial lineage from the interim Constitution, not direct interpretation of the 1996 text.

- [x] Separate section 178(7) automatic deputy substitutions from section 178(8) optional alternate appointments. Model the deputy triggers, the allowed alternate categories, same-manner designation and temporary-inability/qualifying-reason limits; add proof chains and update all 19 Chapter 8 section 178 clause references.

## Theorem dependency documentation

- [x] Document the module import graph and selected proof chains for sections 7(2), 36, 82, 204, 221(1A), 161, 164, 230 and 230A in `THEOREM_DEPENDENCIES.md`.
- [x] Add a CI guard for the root aggregator, all 16 domain-module import boundaries and the selected theorem-chain anchors.
- [ ] Generate an exhaustive declaration-level dependency DAG, analyse premise/assumption dependencies and distinguish definitional restatements from substantive derivations.

- [x] Reconcile the Second Amendment's section 159(3) continuity rule with a separate MunicipalCouncilContinuity model, preserving the exception for Councils dissolved following section 139 intervention; add a theorem and update the Chapter 7 clause audit.

- [x] Refine section 160(3)–(4) voting: strict majority quorum, attendance-bounded ballots, separate majority thresholds for non-delegable and ordinary matters, an independently enforced all-members majority for by-law votes, by-law notice/publication conditions, positive projection proofs and exact-half negative boundary proofs. The initial CI failure exposed an exact remediation-queue trace mismatch; all 29 section 160 queue rows were synchronised with the chapter audit.
- [x] Model section 160(5)–(6) as permissive powers, not duties: national legislation may prescribe criteria for Council size, committee-election eligibility and committee size; Municipal Councils may make by-laws on internal arrangements, business/proceedings and committee matters. The chapter audit and ontology mapping include these declarations. Current-law and actual enactment/application review remain open.
- [x] Separate section 160(7) open-business/closure rules from section 160(8) participation entitlements and national regulatory power. The model distinguishes Council sittings from committee sittings, participation in Council from committee proceedings, and the mandatory fair-representation/democratic standards from the permissive national regulation power. The canonical aggregate vote-validity predicate composes the complete quorum, ballot, threshold and by-law requirements. The model remains bounded; enacted regulations and actual compliance are not assessed.


## Suffix-bearing provision references

- [x] Add a distinct section 230A heading and clause index in `PROVISION_VARIANTS.tsv`, with clause paths 1, 1.1, 1.2 and 2 mapped to the municipal-loan model. The legacy sequential 1–243 index now labels section 230 as provincial loans only.
- [x] Add `provision_ref` to the canonical `CLAUSE_COVERAGE.tsv` schema. The four municipal borrowing rows now carry `provision_ref=230A` and clause paths 1, 1.1, 1.2 and 2; provincial s 230 remains `provision_ref=230` with paths 1 and 2. The Chapter 13 audit, generator, coverage validator and report generator preserve the distinction.

## Section 7(1) universal rights-bearing scope

- [x] Formalise the three democratic values named in section 7(1) as a distinct, source-ordered and duplicate-free catalogue; universally quantify the rights-bearing scope over every person within the Republic without asserting that every person holds every right irrespective of right-specific qualifications. Add a theorem and update the clause audit. The meanings of the values, 'cornerstone', right-specific entitlement and factual application remain separate legal questions.

## Section 7(2) right-specific doctrinal framework

- [x] Add `SECTION7_DUTY_FRAMEWORK.tsv` with a right-specific doctrinal starting point, inquiry and authorities for all 108 right/duty pairs.
- [x] Cross-check the supplementary framework against the canonical 27 × 4 matrix in CI. Every cell remains explicitly `CONTEXTUAL_UNASSESSED` and `FACTUAL_UNASSESSED`; the framework is not a factual compliance assessment.
- [x] Add a negative consistency theorem: where a duty is applicable but has not been discharged, the RightDutyAssessment cannot be compliant.
- [ ] Complete the substantive legal assessment of each pair in an identified legal context, then assess discharge/breach only against a supported factual record.

## Section 8(1) universal application and institutional scope

- [x] Formalise the rule that the Bill of Rights applies to every law and binds each expressly named institutional class (legislature, executive, judiciary and organs of state). Prove the four-class catalogue is duplicate-free and expose separate universal-application and institutional-binding theorems. Classification of particular laws/bodies, legal effect, interpretation and factual application remain external.

## Unnumbered source-span classification

- [x] Classify all 121 unnumbered source spans in `UNNUMBERED_TEXT_REGISTER.tsv`: 78 amendment/commencement provenance notes, 41 substantive source-to-model reconciliations, one structural table caption and one superseded section 155(6A) placeholder.
- [x] Link all 41 substantive records to candidate Lean declarations, of which all forty-one have bounded source-to-model reconciliation; the section 5 flag geometry is now represented by a ratio-based Schedule 1 specification and add CI checks for source spans, classifications and model references. These records remain semantically/legal-review incomplete; a model link is not an audit conclusion.
- [x] Correct section 82: the signed copy is conclusive evidence and, after publication, is entrusted to the Constitutional Court for safekeeping—not the President. Add a theorem exposing the custody rule.
- [x] Complete the section 204 civilian defence secretariat direction condition in the DefenceForceMandate model and prove it follows from compliance.
- [x] Add the section 221(1A) requirement that national legislation provide for Premiers' and organised local government's participation in FFC nominee-list compilation, with a theorem exposing both routes.
- [x] Add section 161 municipal-council privileges/immunities framework and section 164 residual local-government legislative-authority models, with a proof that provincial residual legislation requires the national framework.

## Current-law consolidation source audit

- [x] Add `CURRENT_LAW_SOURCE_AUDIT.md` documenting the official-source hierarchy and the stale consolidated PDF. The DOJ/Juta Act 108 PDF still carries the Eighteenth Amendment as PENDLEX and reproduces pre-amendment section 6, while later Gazette instruments establish proclamation and corrected signature particulars. It is not a valid sole current-law consolidation source.
- [ ] Complete the provision-by-provision amendment-to-model concordance for all eighteen instruments and reconcile each affected Lean declaration against its amending Act, commencement and transitional provisions. The bounded First Amendment reconciliation is complete: s 90(4), Schedule 2 item 1, Schedule 6 item 22(2), and the express 4 February 1997 deemed-effective date are separately represented and CI-guarded.

## Scope and source baseline

- [x] Lean 4 / Lake project and GitHub Actions workflow established.
- [x] English Markdown corpus identified as a historical source snapshot, not presumed to state current law.
- [x] Eighteenth Amendment Act 3 of 2023 substantive changes to section 6 audited against the Gazette: South African Sign Language added to section 6(1), and section 6(5)(a) replaced so all official languages (including SASL) and Khoi/Nama/San languages are covered while the separate sign-language limb is removed. The amended text is operative by 26 June 2026 at the latest. The primary-source chronology establishes signature on 26 March 2026 (Erratum 324, GG 54933) and Gazette publication on 26 June 2026 (Proclamation 321, GG 54901), with "immediate effect" wording. The DOJ Acts index records 26 March. The remaining question is legal construction of section 2's "by proclamation in the Gazette" requirement: whether commencement is the corrected signature date or publication date. The model uses the amended text, operative no later than 26 June 2026, without encoding the disputed historical commencement consequence. The official Justice Chapter 1 webpage and 2026 commemorative PDF still contain superseded section 6 wording.
- [x] Section 36 heading error in `en/02.md` recorded and mapped to canonical section 36; the source incorrectly labels the limitation provision as section 26. Section 26 Housing now retains its own source span and clauses.
- [x] Pin exact source commit and blob hashes for all 33 English Markdown files in `SOURCE_MANIFEST.tsv`; CI verifies them.
- [ ] Compare every section and schedule with the authoritative consolidated constitutional text and amendments.
- [x] Complete provision-level source audits for all eighteen enacted constitutional amendment instruments. The register records each instrument's amended provisions and available commencement/transition findings against the Gazette texts. This is an instrument-text audit, not proof that the consolidated current law has been fully replayed into every Lean declaration.
- [ ] Replay all eighteen instruments chronologically against the pinned baseline and reconcile each insertion, substitution, deletion, repeal, commencement and transition against current Lean declarations and the authoritative consolidated text.
- [ ] Obtain legal review of the canonical current-law baseline.
- [x] Track pending constitutional amendment Bills 19–25 separately from enacted amendments. B13-2026 proposes sections 47, 106 and 158 eligibility changes and is shown as sent for assent by Parliament but remains listed as a Bill by Justice; operative Lean models intentionally retain current enacted text pending verified enactment and commencement. B37-2026 proposes repeal of section 235 and remains a Bill; section 235 stays in the operative model.

## Formalisation controls

- [x] Stable provision references and separate normative annotations.
- [x] Textual provisions, structural definitions and derived theorems are kept distinct in the model.
- [x] No `sorry` or `admit` placeholders permitted by CI.
- [ ] Publish a complete interpretation register for contested terms and open-textured standards.
- [x] Formalise the bounded *Hyundai* section 39(2) interpretation rule and distinguish conforming interpretation from post-invalidity reading-in/severance remedies; CI guards all three theorem anchors. Full interpretive doctrine remains open.
- [x] Link *Du Toit v Minister of Transport* [2005] ZACC 9 to the case-specific relevance of section 25(3) factors; CI guards the bounded theorem. Full compensation doctrine and later authority remain open.
- [x] Add a bounded formalisation of the unanimous CCT 251/25 information-sufficiency standard in *Board of Healthcare Funders* [2026] ZACC 44, preserving the distinction from substantive rationality review. The separate CCT 269/25 majority/minority reasoning remains open.
- [x] Encode the *Doctors for Life* two-part public-participation minimum in the National Assembly, NCOP and provincial legislature predicates, with CI-guarded theorem anchors. The case-law register now marks this bounded proposition `TARGETED_PROPOSITION_MODELLED`; full judgment, contextual reasonableness and later-treatment integration remain open.
- [x] Add bounded *Grootboom* housing-programme propositions (paras 42–44, 52 and order para 99) and *Treatment Action Campaign (No 2)* mother-to-child transmission propositions (order para 135), with theorem links and explicit scope limitations.
- [x] Add bounded *Du Toit* section 25(3) open-ended-factor and *BHF* CCT 251/25 subject-matter information propositions, with explicit scope limits preserving the distinct split CCT 269/25 majority/minority reasoning.
- [x] Expand the Constitutional Court authority register to eleven source-linked records. New entries include *Doctors for Life* (paras 115, 129, 138, 208–209) Fose's interim-Constitution remedial lineage with an explicit qualification, and the 2026 consolidated NHI public-participation judgment [2026] ZACC 44, with the unanimous BHF reasoning distinguished from the split NCOP majority/minority judgments. Seven authorities now have bounded model statuses: six targeted propositions (*Doctors for Life*, *Sonke*, *Grootboom*, *Treatment Action Campaign*, *Du Toit*, *BHF*) and one remedial-lineage model (*Fose*); four remain INITIAL_REFERENCE_ONLY. None is represented as fully integrated. The CI guard preserves the divided 2026 judgments and key pinpoints. Full doctrinal extraction, treatment of contrary authority and contextual model integration remain open.
- [ ] Audit all axioms and imported dependencies.
- [x] Add initial negative consistency proofs for section 36: no section 36(1) justification follows without a law of general application or when an enumerated consideration is omitted.
- [ ] Extend negative consistency coverage across section 7(2), horizontal application, section 37 emergency powers, institutional competence and amendment procedures.
- [x] Add source-corpus integrity check for all 33 English Markdown files in CI.
- [ ] Add provision-reference resolution checks.
- [x] Add a source-line clause register for all 243 section references and validate its source bounds and module mappings in CI; 19 Chapter 1, 203 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6, 103 Chapter 7, 124 Chapter 8, 84 Chapter 9, 63 Chapter 10, 72 Chapter 11, seven Chapter 12 and 112 Chapter 13 numbered records are PARTIAL; five Chapter 1, 36 Chapter 2 and 24 Chapter 14 numbered records are MODELLED (all HISTORICAL_SOURCE_ONLY), and the other 121 remain UNASSESSED.
- [x] Add a targeted Chapter 14 source-to-model review ledger for sections 231–243, with CI validation of source ranges and Lean declaration references.
- [x] Complete a bounded clause-by-clause audit of all 24 numbered Chapter 14 source records: 24 modelled, none partial or unmodelled at the level of explicit rule/predicate mapping; CI validates the audit against the source index and referenced Lean declarations. Section 231(1)'s negotiating/signing responsibility is now separately represented; sections 233, 235, 238, 239 and 243 also now encode their express contextual triggers and qualifications. This is historical-source-only, not current-law certification. The canonical register now records 1,550 PARTIAL and 29 MODELLED numbered clauses, plus 40 MODELLED, one PARTIAL and 80 UNASSESSED unnumbered records. The 80 unnumbered UNASSESSED records are 78 amendment/commencement notes, one structural caption and one superseded placeholder; the 41 substantive unnumbered records have bounded source-to-model reconciliations. All modelled/partial records remain historical-source-only; inferred paths still require editorial validation. `scripts/generate-clause-coverage.py --check` reproduces the register byte-for-byte in CI. The current CI verification is recorded below.

## Amendment audit status (18 December 2026)

- [x] First–Eleventh Amendment Acts: provision-level Gazette audits recorded in `AMENDMENT_REGISTER.md`, including the Seventh Amendment's staggered commencement and the floor-crossing amendments.
- [x] First Amendment model impacts: Schedule 2 item 1 explicitly covers President and Acting President; the full oath commitments and administering judge are modelled; s 90(4)'s same-inter-election-period non-repetition rule is proved; Schedule 6 item 22(2)'s 6 December 1993 → 11 May 1994 amnesty-date correction is modelled.
- [x] Bounded model cross-checks for s 159 continuity, s 178 alternates, deleted ss 155(6A)/157(4) non-carry-forward, Schedule 3 NCOP surplus allocation and s 221 FFC composition recorded with declarations and proof anchors.
- [x] Twelfth Amendment Act of 2005: s 103 substitution, deletion of ss 155(6A) and 157(4)(b), Schedule 1A insertion, split commencement and delayed provincial-transfer rule recorded.
- [x] Thirteenth Amendment Act 23 of 2007: Schedule 1A corrections for Eastern Cape and KwaZulu-Natal recorded.
- [x] Fourteenth Amendment Act of 2008: ss 61, 62, 105 and 106, Schedule 3 and repeal of Schedule 6A recorded.
- [x] Fifteenth Amendment Act of 2008: ss 46, 47, 157 and 158 and repeal of Schedule 6B recorded.
- [x] Sixteenth Amendment Act of 2009: Gauteng and North West Schedule 1A map-reference changes recorded.
- [x] Seventeenth Amendment Act of 2012: ss 165–170, 172, 173, 175 and 178 recorded.
- [x] Eighteenth Amendment Act 3 of 2023: both s 6 substitutions, Proclamation 321 and Erratum 324 audited. Signature date (26 March 2026) and Gazette publication date (26 June 2026) are now separately verified; the legal effect of the corrected signature date under the "by proclamation in the Gazette" wording remains a legal-construction issue.
- [ ] Chronologically replay all eighteen instruments against the pinned source baseline and current consolidated text; resolve later deletions/replacements and verify the current Lean model provision by provision.
- [x] Identify and index all 52 operative Gazette map references underlying Schedule 1A across the nine provinces.
- [ ] Obtain the full-resolution map sheets, digitise and georeference their boundaries, validate topology and obtain authoritative review of vector geometry.
- [ ] Independent legal review of the consolidated current-law baseline.


## Coverage by chapter

### Preamble and Chapter 1

- [x] Add a source-span audit for all 27 clause/text records in sections 1–6, with explicit Lean declaration links and limitations; all 27 remain PARTIAL and HISTORICAL_SOURCE_ONLY. Section 6(1) is reconciled to the Eighteenth Amendment's twelve-language rule without altering the pinned historical corpus.

- [x] Complete source-bounded Preamble model: speaking subject; four acknowledgements; adoption through freely elected representatives; adoption as the Republic's supreme law; all four stated purposes; and all seven closing invocation lines. Direct Lean proof anchors cover the adoption conditions and catalogue integrity. `PREAMBLE_AUDIT.tsv` maps all 11 operative source records to declarations and is validated in CI. The closing invocation is retained as text, not converted into an enforceable duty.
- [x] Section 1 founding elements enumerated and count proved.
- [x] Section 1 Republic status (one, sovereign and democratic state) represented; section 2 invalidity consequences cover both law and conduct, with constitutional obligations separately required to be fulfilled.
- [x] Section 3 common citizenship and equality of citizenship rights/duties.
- [x] Sections 4–5 national anthem determination and six flag colours.
- [x] Schedule 1 flag geometry ratios and colour placement.
- [x] Section 6 twelve official languages, language selection, parity, municipal duties and PanSALB mandate.
- [ ] Complete amendment/provenance audit for every clause in sections 1–6.
- [x] Formalise and validate the 52 Schedule 1A province/map references in `SCHEDULE_1A_MAP_REGISTER.tsv`; the validator is integrated into CI. Underlying vector geometry remains unvalidated.
- [ ] Obtain and formalise the underlying geospatial boundary data.

### Chapter 2 — Bill of Rights

- [x] Section 32 right/implementation distinction, including formal proofs of the state-information and third-party-information limbs.
- [x] Section 9(3) listed grounds remain non-exhaustive in the model.
- [x] Section 25(6) tenure relief remains conditional on the qualifying insecure-tenure circumstance.
- [x] Section 15: five universal conscience/religion/thought/belief/opinion freedoms; the permissive state/state-aided observance rule with all three cumulative conditions; both legislative marriage and personal/family-law recognition categories; and the express consistency qualification in section 15(3)(b). Recognition is not treated as mandatory or automatic. Section 16(2)'s exact excluded-expression categories are separately represented.
- [x] Section 16: universal freedom of expression and universal person-level guarantees for the five distinct included forms; the three subsection (2) exclusions remain separate, with the hatred limb expressly requiring one of the four listed grounds and incitement to cause harm. The five included forms are not treated as an exhaustive definition of expression.
- [x] Section 21: universal movement/exit rights are distinguished from citizen-only entry/residence/passport rights.
- [x] Section 22: citizen choice right is separated from the permission to regulate practice by law.
- [x] Section 25: expropriation compensation is modelled as payable, all relevant circumstances are considered, with the listed section 25(3) factors included when relevant rather than presumed universally relevant, property/public-interest definitions are represented, and land-reform subsections (5)–(9) distinguish citizens' equitable access, the 19 June 1913 threshold, section 36-qualified reform measures and Parliament's separate legislation duty.
- [x] Section 26: eviction/demolition safeguards are conditional on an eviction or demolition.
- [x] Section 27: food, water and social security are represented as access rights.
- [x] Section 27(1)(c): appropriate social assistance is modelled as access when the person cannot support themselves and their dependants, not as an unconditional direct-provision guarantee.
- [x] Section 29(2): the language-of-choice entitlement and state consideration duties are triggered only in public educational institutions; actual language provision is additionally conditional on reasonable practicability.
- [x] Section 28: all thirteen child-right categories are represented for every child; identity, care, four basic-service categories and distinct maltreatment/labour protections are separately typed. Work risk lists all seven protected interests; detention, civil representation, armed-conflict safeguards, best interests and the under-18 boundary remain conditional where the text requires.
- [x] Section 33(1)–(3): administrative-action standards are action-triggered; written reasons are triggered by adverse effect on rights; national legislation must include a court or appropriately independent/impartial tribunal review route, a State duty to give effect to the rights, and promotion of efficient administration.
- [x] Section 32(1)–(2): State-held information is accessible without a rights-purpose condition; third-party information requires a rights-exercise/protection purpose; national legislation is mandatory; burden-alleviation measures are optional but must be reasonable if provided.
- [x] Section 31(1)–(2): the non-denial entitlement is indexed by person and community and requires exercise with other members; culture, religion and language are separate; forming, joining and maintaining cultural, religious and linguistic associations and other organs of civil society are twelve separate actions; subsection (2) constrains exercise against every Bill of Rights provision without extinguishing the underlying entitlement.
- [x] Section 29(1)–(4): universal basic/adult-basic and further-education rights retain immediate versus progressive realisation; the person-indexed language-choice entitlement is bridged to the exact amended twelve-language `OfficialLanguage` catalogue and qualified by public-institution and reasonable-practicability triggers; the State's alternatives inquiry retains single-medium institutions and equity/practicability/redress; independent institutions require own-expense establishment and maintenance, racial non-discrimination, registration and comparable standards; subsidy non-preclusion does not imply a subsidy duty.
- [x] Sections 30–31: language/culture and all five community activities (including forming, joining and maintaining other organs of civil society) are represented independently, subject to the express Bill of Rights consistency condition.
- [x] Section 19(3): adult citizens' right to vote in legislative elections, to vote in secret, to stand for public office and, if elected, to hold office is explicit.
- [x] Section 33: action-specific standards are conditional on administrative action; subsection (3)'s legislative framework is separate.
- [x] Section 35: prompt notice of the general right to consult or be represented is unconditional; state-funded assignment and prompt notice of that conditional entitlement are both triggered only when substantial injustice would otherwise result. All four visitor classes with both communication and visit rights, the distinct right not to testify and sixteen fair-trial categories are represented.
- [x] A targeted source/model review-log entry now exists for every Bill of Rights section 7–39 (33 entries), validated against the exact source heading, section boundary and Lean declaration names in CI. The entries are explicitly historical-source-only and do not certify exhaustive subsection/paragraph semantics, current-law currency or binding case-law treatment.
- [x] Lean CI run `50277622355` passed for the targeted Bill of Rights refinements through commit `5ed0736`.
- [x] Added `AMENDMENT_COMMENCEMENT_AUDIT.md`, a 17-instrument chronology recording commencement dates, subject matter, staggered commencement and primary source references. The chronology explicitly distinguishes the Seventh and Twelfth Amendment commencement splits and the Seventeenth Amendment's Government Notice identifier. Provision-by-provision redline and savings/transition review remain outstanding.
- [x] Maintain the exact 239-record Chapter 2 clause audit across sections 7–39, joined to the pinned source-line index and clause-specific model declarations. Current source-bounded baseline: 149 MODELLED and 90 PARTIAL, all HISTORICAL_SOURCE_ONLY. Sections 28 and 29 are the latest closed tranches; remaining PARTIAL records retain explicit semantic gaps, and none of these classifications establishes current-law currency or factual compliance.
- [x] Chapter 2 corrections and all source/register guards passed Lean CI run `50275742937` (37/37 build targets).

- [x] Main rights catalogue, holders, duty-bearers and four section 7(2) state duties; the 108-cell right/duty coverage schema is defined, but factual/legal assessments are not populated.
- [x] Sections 7–8: limitation-source distinction, institutional binding, horizontal application, conditional common-law application/development, section 36 constraint and dual-nature juristic-person compatibility.
- [x] Section 9: equality, affirmative measures, direct/indirect discrimination, horizontal prohibition, legislative duty and listed-ground presumption.
- [x] Sections 10–18: dignity, life, personal security, slavery/servitude/forced labour, privacy, conscience/religion, expression, assembly and association. Section 15 now has a distinct universal-person layer and clause-specific observance/recognition conditions; all relevant clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.
- [x] Sections 19–24: political rights, citizenship, movement/residence, trade/occupation, labour relations and environment.
- [x] Sections 25–29: property, housing, health/food/water/social security, children and education.
- [x] Sections 30–35: language/culture, community rights, information, administrative action, access to courts and criminal-process/fair-trial guarantees.
- [x] Section 36 limitation gates and five factors represented as factors to be considered, not independent merits hurdles.
- [x] Section 37 emergency declaration, prospective operation, initial 21-day duration, extension thresholds/public debate/duration, judicial review, derogation constraints, exact non-derogable extents and detention safeguards; the international-conflict exception is separate from the duty to comply with applicable international humanitarian law.
- [x] Section 38 five standing categories, access-to-court trigger and permissive remedial power including declarations of rights.
- [x] Section 39(1)–(3): mandatory founding-value and international-law considerations, permissive foreign-law consideration, interpretive duties in legislation/common-law/customary-law development, and preservation of additional consistent rights.
- [ ] Complete clause-by-clause source audit for every right, qualification and cross-reference.
- [ ] Add evidential and interpretive inputs for open-textured standards, including reasonableness, fairness, necessity and proportionality.
- [ ] Validate section 37 interpretation and non-derogable extents against binding case law.
- [x] Define the 27-right × four-duty section 7(2) assessment work queue (108 cells), without presuming that every duty is independently applicable to every right in every circumstance. Every cell has source pointers to section 7(2) and the corresponding right section; all outcomes remain `UNASSESSED`. `SECTION7_METHOD.md` records the initial case-law framework and assessment discipline. The CI validator enforces unique complete coverage, source pointers and evidence/reasoning/reviewer fields for reviewed assessments. Actual legal/factual assessments remain unpopulated.

### Chapters 3–14

- [x] **Chapter 3:** three-sphere structure, co-operative-government principles, mechanisms, section 41(3) court-access gate (reasonable settlement efforts and exhaustion of remedies), and section 41(4) discretionary remittal permission. Sphere-wide section 41 duties and section 40(2) compliance passed Lean CI run `50271370576`.
- [x] **Chapter 7 clause audit:** all 103 numbered records in sections 151–164 are mapped to the LocalGovernment model and explicitly PARTIAL/HISTORICAL_SOURCE_ONLY. Section 163 now has a dedicated model of the section 76 national statutory framework and its three participation procedures. Unnumbered text in sections 161 and 164 remains UNASSESSED.
- [x] **Chapter 6 clause audit:** all 300 indexed records in sections 103–150 are mapped to the Provinces model and explicitly PARTIAL/HISTORICAL_SOURCE_ONLY. Section 146 remains an identified missing heading in the pinned source; the model is not used to reconstruct absent text.
- [x] **Chapter 5 clause audit:** all 105 indexed records in sections 83–102 are mapped to the Executive model and explicitly PARTIAL/HISTORICAL_SOURCE_ONLY. Section 95 remains an identified missing heading in the pinned corpus; the Lean oath model is not used to fabricate missing source text.
- [x] **Chapter 4 clause audit:** all 338 source-indexed records in sections 42–82 now have a source-ranged audit row linked to Parliament-model declarations; every row remains PARTIAL/HISTORICAL_SOURCE_ONLY. Corrected the source's duplicated section 53 heading for Speaker and Deputy Speaker to canonical section 52 and restored its five clauses to the index. This is source traceability, not exhaustive semantics or current-law certification.
- [x] **Chapter 4:** sections 42–82 now have clause-level institutional and procedural models: two Houses, joint rules/committees, Assembly/NCOP membership and delegations, elections/dissolution/sittings, presiding officers, privileges, oversight/evidence, public participation, Bill introduction/routes, amendment thresholds, section 76 mediation, money Bills, assent, constitutional challenges, commencement and Act safekeeping. Lean CI runs `50271229666` and `50271328122` passed. Section 74 vote validation additionally requires a positive Assembly membership and bounds affirmative votes by total membership; the full model and repository guards passed Lean CI run `50274076908`.
- [x] **Chapter 5:** President, election/assumption/term/removal, acting succession, Cabinet, ethics, accountability, executive assignments, provincial intervention and no-confidence motions. Targeted clause refinements: section 84's eleven presidential function classes; section 85's executive authority allocation; sections 91–93 Cabinet appointment, dismissal, accountability and Deputy Minister constraints; section 86's vacancy-only 30-day deadline and Schedule 3 Part A procedure; section 89(2)'s differentiated post-removal consequences; section 90's succession triggers, precedence, Speaker transition and oath rules; sections 97–99 transfer, temporary assignment and inter-sphere assignment preconditions; sections 94–95 continuity and oath prerequisites; section 100's four distinct intervention grounds and NCOP safeguards; section 101's conditional tabling and approval of subordinate instruments.
- [x] **Chapter 6:** nine provinces, provincial legislatures, Premier/Executive Council, provincial executive authority, provincial constitutions and national/provincial legislative conflicts. Additional clause-level models now cover sections 103–150: eligibility and loss of membership, oath, election-cycle deadlines, dissolution, sittings, Speaker elections, quorum and voting, permanent delegate participation, oversight/evidence, internal rules, privilege, public access, money Bills, assent, Constitutional Court challenges, publication and custody; sections 126–141 now cover assignment, Premier functions/election/removal/acting succession, Executive Council, ethics, intervention, executive decisions and no-confidence. Sections 142–145 now model provincial-constitution adoption/certification/assent/publication/custody; section 147 now distinguishes conflicts with provincial constitutions and section 44(2) national intervention; sections 148–150 use conditional conflict-resolution rules; Section 106 now separates candidacy from membership eligibility and encodes the conviction threshold/appeal/rehabilitation rules; sections 118, 121, 128 and 139 have been refined for conditional public exclusion, assent alternatives, vacancy-only election deadlines and national substitution triggers. Section 146 records delegated-law NCOP approval, due regard in necessity disputes, explicit predicates for each precedence ground, and the distinction between subsection (2)'s uniformity condition and subsection (3)'s separate grounds. Sections 103–104 now cover boundary-redetermination transition rules and basis-sensitive provincial legislative competence; sections 114/119 distinguish legislative powers from Bill introduction; section 125 expressly allocates provincial executive authority. Lean CI runs `50268208198` and `50268264188` passed for the final provincial legislative/executive refinements.
- [x] **Chapter 7:** municipality status/categories/objects, competence, by-laws, Council composition/term, non-delegable functions, voting and open proceedings. Expanded clause-level coverage now spans sections 155–164, including establishment/capacity, electoral systems, membership/candidacy, caretaker rules, governance/quorum, privileges, publication, organised local government and residual powers. The local-government section 139 intervention model has been corrected to distinguish ordinary, dissolution, budget and financial-crisis routes. Lean CI runs `50268416708`, `50268487339`, `50268519633` and `50268548279` passed for Chapter 7.
- [x] **Chapter 13 clause audit:** 112 indexed numbered clauses in sections 213–230 now have exact source spans, Finance declarations, operative-rule summaries and explicit gaps. All remain PARTIAL/HISTORICAL_SOURCE_ONLY. Section 226's absent source heading is recorded, not reconstructed. The validator is integrated into CI.
- [x] **Chapter 11 clause audit:** 72 indexed numbered clauses in sections 198–210 now have exact source spans, SecurityServices declarations, operative-rule summaries and explicit gaps. All remain PARTIAL/HISTORICAL_SOURCE_ONLY. The validator is integrated into CI.
- [x] **Chapter 10 clause audit:** 63 indexed numbered clauses in sections 195–197 now have exact source spans, PublicAdministration declarations, operative-rule summaries and explicit gaps. All remain PARTIAL/HISTORICAL_SOURCE_ONLY. The validator is integrated into CI.
- [x] **Chapter 9 clause audit:** 84 indexed numbered clauses in sections 181–194 now have exact source spans, Chapter9 declarations, operative-rule summaries and explicit gaps. All remain PARTIAL/HISTORICAL_SOURCE_ONLY. Corrected the source's duplicated `193` heading by mapping Broadcasting Authority to canonical section 192; its unnumbered text remains unassessed. The validator is integrated into CI.
- [x] **Chapter 8 clause audit:** 124 indexed numbered clauses in sections 165–180 now have exact source spans, Judiciary declaration links, rule summaries and explicit gaps. All remain PARTIAL/HISTORICAL_SOURCE_ONLY; the validator is integrated into CI.
- [x] **Chapter 8:** judicial independence, court classes/jurisdiction, constitutional remedies and confirmation, appointments/tenure and prosecuting authority. Expanded coverage includes exclusive Constitutional Court jurisdiction/direct access; sections 171–173 procedure, referral and inherent powers; section 174 senior/Constitutional Court/other judicial officer appointment routes; section 175 acting judges; sections 176–177 tenure, remuneration, removal and suspension; section 178 JSC composition/decision rules; sections 179–180 prosecution policy/review and residual justice matters. Lean CI runs `50268799100`, `50268828967` and `50268898885` passed; final appellate/High Court/JSC refinements passed Lean CI run `50268988266`.
- [x] **Chapter 9:** six section 181 institutions, independence/accountability, appointment/removal thresholds and selected institution-specific mandates. Expanded coverage now includes CRL Commission referral/composition, Auditor-General discretionary audit/reporting/qualifications, Electoral Commission minimum composition/result timing, Commission appointment representation and removal-ground matching. Lean CI runs `50269112195`, `50269145983` and `50269177905` passed.
- [x] **Chapter 10:** public-administration values, Public Service Commission and public-service employment. Expanded sections 195–197 now cover the precise nine constitutional values, their scope and statutory implementation; the single 14-member Public Service Commission, functions, appointment/approval routes, commissioner qualifications/tenure/removal and provincial powers; political neutrality and provincial personnel control. Lean CI runs `50269261972`, `50269306515` and `50269343520` passed.
- [x] **Chapter 11:** national-security principles, security-service conduct, defence deployment, policing and intelligence oversight. Expanded coverage includes lawful armed-organisation constraints, teaching/requiring lawful conduct, conditional deployment reporting, defence command, police structure/policy, provincial oversight and commissioner management, and intelligence political responsibility. Lean CI run `50269489894` passed.
- [x] **Chapter 12:** traditional-leadership recognition, customary law and legislative options for representative bodies, including distinct national/provincial legislative authority for houses and national-only authority for a council. Lean CI run `50269519454` passed.
- [x] **Chapter 13:** revenue funds, equitable allocation, budgets, treasury, transfer stoppages, procurement, guarantees, remuneration, FFC, Reserve Bank, taxation and borrowing. Expanded clauses now specify national/provincial revenue-fund rules, treasury lapse/renewal process, FFC membership/appointments, fiscal allocations, taxes and municipal/provincial loans. Finance CI runs `50269613186`, `50269666438`, `50269717825` and `50269872012` passed; the Finance/General Provisions documentation run `50269908331` passed.
- [x] **Chapter 14:** international agreements, customary international law, interpretation, self-determination, party funding, diligent performance, delegation, definitions, text precedence, transition and commencement. Added binding pre-commencement international agreements and the detailed commencement/repeal transition for provisions with staggered effective dates. Corrected section 231(3) so exceptional agreements bind without House approval while tabling remains a separate duty; corrected section 234 so democratic culture is the stated purpose, not an additional Charter validity test. Lean CI run `50325943524` passed these refinements and the repository guards.
- [x] Section 235 remains represented as operative constitutional text in the model; the Department of Justice amendments page listed the Twenty-Fifth Amendment Bill (B37-2026), proposing repeal of section 235, as a Bill introduced 2 December 2026, not an enacted amendment.
- [ ] Complete clause-by-clause audits for sections 42–243; current chapter modules are structural coverage, not exhaustive semantic transcriptions.
- [x] Generate a navigational clause register from the pinned English source snapshot, with 243 section rows, 1,700 clause/text rows and explicit entries for six missing/defective source headings. CI validates source-line bounds and mapping integrity; 19 Chapter 1, 203 Chapter 2, 22 Chapter 3, 320 Chapter 4, 97 Chapter 5, 288 Chapter 6 and seven Chapter 12 records are MODELLED, five Chapter 1, 36 Chapter 2 and 24 Chapter 14 numbered records are MODELLED at historical-source level, and the canonical register now marks 40 unnumbered spans MODELLED, one PARTIAL and 80 UNASSESSED; the supplementary classification separates 78 provenance notes, forty-one model-scope reconciliations, including the completed section 5 flag geometry specification and one structurally linked caption and one superseded placeholder. The register correctly maps section 26 Housing (three clause records) separately from the misnumbered section 36 limitation heading (seven clause records).
- [ ] Formalise all institutional powers, exceptions, procedures, review mechanisms and temporal conditions in full.

### Schedules

- [x] Schedule 1 flag specification and geometric ratios.
- [x] Schedule 1A province/map reference sets (52 operative Gazette map references indexed and validated; vector geometry remains unvalidated).
- [x] Schedule 2 oath office groups and judicial oath commitments.
- [x] Schedule 3 nomination, secret-ballot, majority, elimination/tie and NCOP delegate-allocation procedures.
- [x] Schedules 4 and 5 functional-area lists in Parts A and B, with count theorems.
- [x] Schedule 6's 28-item subject index and four annexure identifiers; Schedule 6 items 1–28 now have additional operative transitional models at varying levels of detail. Annexure D now enumerates all seven amended 1993 Constitution sections and their principal transitional effects. Annexure A now includes the national and amended vote quota formulae, regional quota/base-seat/surplus allocation and item 7 recalculation; the amended national quota retains the post-division +1 in old Schedule 2 item 7(3)(c), which Annexure A did not replace. The regional formula is sourced to the Department of Justice's official 1993 Constitution, Schedule 2, item 5(a)–(g), PDF pp. 124–125. Annexures B–C include the unity-government portfolio quota/quotient/remainder formula, now correctly preserving the prescribed two decimal places using integer hundredths, proving the remainder bound, and requiring any extra portfolio award to go to a party with a highest remaining surplus; tied outcomes remain open as the text supplies no tie-break. Schedule 3 Part B models residual NCOP seat allocation and tie-breaks. Schedule 6 and Schedule 3 additions passed Lean CI runs `50270128016`, `50270166206`, `50270203497`, `50270250664` and `50270256313`; Annexure A–C refinements passed `50270344817`, item 1/20 inventories passed `50270438688`, and section 102 refinements passed `50270544699`. The detailed Annexure D enumeration passed Lean CI run `50272216572`; Annexures B–C portfolio quota/quotient/remainder formula passed Lean CI run `50272382860`; Annexure A national/amended vote quota and list transition rules passed `50272507320`.
- [ ] Complete exact clause-by-clause formalisation of every Schedule 6 item and Annexure A–D. Item 14 separately models and proves lapse of a disapproved proclamation versus a disapproved provision, with accrued-effect savings; item 15 proves the two-year national-administration expiry. Annexures B/C now implement the two-decimal quota arithmetic, but appointment/consensus edge cases, detailed legacy statutory amendments and historical application conditions remain at summary level.
- [x] Enumerate the eleven Acts in the supplied Schedule 7 repeal table.
- [x] Formalise section 242's repeal qualification: Schedule 7 listing, provision-specific commencement and Schedule 6 preservation are separate conditions; model section 243(4)'s corresponding-provision/same-date rule and enumerate section 243(5)'s ten delayed provisions with the continued force of corresponding 1993 provisions before 1 January 1998.
- [x] Add a conditional Interpretation Act 33 of 1957 section 12(2) repeal-savings model covering prior operation/things done, accrued rights and liabilities, penalties, and continuing proceedings/remedies, without presuming applicability or absence of contrary intention.
- [ ] Complete proclamation-to-provision mapping, Schedule 6 savings analysis for each repealed Act, and case-specific application of Interpretation Act section 12; confirm amendment/commencement histories and legal effects against primary instruments.
- [ ] Audit schedule amendments, repealed transitional schedules and annexures.

## Proof programme

- [ ] Constitutional supremacy and invalidity consequences with substantive consistency criteria.
- [ ] Separation and allocation of public powers.
- [ ] Institutional competence and jurisdiction constraints.
- [ ] Bill of Rights application and limitation structure.
- [ ] Emergency powers and non-derogable rights.
- [ ] Constitutional amendment procedures and entrenchment.
- [ ] Model consistency checks without presuming the source text is contradiction-free.

## Engineering verification

- [x] CI installs the pinned Lean toolchain and runs `lake build`.
- [x] CI rejects `sorry` and `admit`.
- [x] Structural list-count theorems compiled in the formalisation.
- [ ] Audit axioms, theorem dependencies and the trusted computing base.
- [ ] Publish a reproducible build and proof-status report.
- [ ] Add automated source-to-provision traceability and amendment provenance checks.

## Current status

Schedule 6's amended-quota models now explicitly connect the forfeiting party's provisional allocation, forfeited seats and final allocation, and exclude that party from the recalculation; the national and regional formulae are tied to the corresponding final seat count. The root Lean module imports the formalisation modules for the Preamble and all
14 chapters. The Bill of Rights has targeted models and a source/model review-log entry for every section 7–39 (33 sections), including explicit section 8(3)–(4), section 36 limitations, section 37 emergency powers, section 38 enforcement and section 39 interpretation predicates. This is section-level review, not exhaustive clause-level semantic assessment. CI checks the review-log section domain and source-heading/line boundaries, duplicate clause spans, amendment snapshot consistency and proof placeholders; the other
chapters have structural and targeted clause-level models for principal institutions,
competences, procedures and thresholds, but their exhaustive semantic audits remain
open. Schedules 1–5 are partially modelled; Schedule 1A has map-reference coverage
without underlying boundary geometry; Schedule 6 has partial operative models across items 1–28, including initial NCOP delegation, Annexure A national/regional quota arithmetic, Annexures B/C two-decimal portfolio arithmetic and Annexure D's seven amended prior-Constitution sections; item 14 savings and item 15 expiry are proved, but the full clause-level and temporal audit and detailed annexure edge cases remain incomplete; Schedule 7 has a repeal inventory but its saving effects remain
to be audited.

This is **not yet a complete semantic formalisation of the Constitution**.
Many chapter-level records still use explicit propositions for legal predicates
whose meaning depends on legislation, evidence, judicial interpretation or
institutional practice. The model must not be read as proving that a real-world
law, decision or exercise of power is constitutional merely because it can be
represented by one of these structures.

The supplied `en/02.md` section 36 numbering defect is preserved and recorded; the generated clause register maps the duplicated source label to canonical section 36 without displacing section 26 Housing. See `SCHEDULE6_HISTORICAL_SOURCE.md` for the official 1993 Schedule 2 source chain and quota transcription; `BUILD_AND_TRUST.md` for the pinned Lean toolchain, dependency-free build, verification guards and trusted computing base; `SECTION7_METHOD.md` and `CASE_LAW_REGISTER.tsv` for the initial section 7(2) doctrinal method and authorities; `COVERAGE_REPORT.md` for the source-index/review-status summary; and `PROGRESS.md` for the authoritative task ledger. The English Markdown source baseline is pinned in `SOURCE_MANIFEST.tsv` and checked in CI; the Lean 4.37.1 toolchain, dependency-free Lake project and trusted computing base are documented in `BUILD_AND_TRUST.md`;
the source corpus is not silently rewritten.


## Verification status

Lean CI run [50519244746](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50518410349) passed all 37 Lean build targets and repository guards, including the section 7(3) limitation-source model, ten express implementation duties, the section 29 basic/further education distinction and Juma Musjid and AB v Pridwin authority links, Chapter 2 audit/review-log alignment, the 14-entry case-law register, ontology validation (30 concepts, 22 relationships, 69 mappings), clause coverage/report reproducibility and exact remediation-queue parity. Current canonical totals are 1,556 PARTIAL, 64 MODELLED and 80 UNASSESSED across 1,700 clause/text records. The 1,579 numbered records are 1,555 PARTIAL and 24 MODELLED; the 121 unnumbered spans contribute 40 MODELLED, one PARTIAL and 80 UNASSESSED metadata/structural/superseded records. The supplementary unnumbered register classifies 78 provenance notes, 41 bounded source-to-model reconciliations, one structural caption and one superseded placeholder; no unnumbered source record remains unclassified. The 108-cell section 7(2) matrix remains 0 assessed / 108 unassessed; its doctrinal starting-point framework does not change that. The exact Eighteenth Amendment commencement consequence remains a legal-construction issue as recorded above. Schedule 1A map references are indexed; vector geometry is not validated.

- [x] Formalise section 9(3)'s State-specific prohibition for every person, including direct and indirect discrimination and one or more non-exhaustive grounds; preserve occurrence and unfairness as distinct predicates.

- [x] Formalise section 9(4)'s prohibition across every discriminator/target pair, preserving direct and indirect modes, one or more grounds in the section 9(3) framework, and the separate mandatory national-legislation duty.

- [x] Refine section 9(5) to represent its express 'one or more' cardinality with a non-empty set of subsection (3) grounds; prove the presumption requires actual discrimination and is rebutted by established fairness. Retain the earlier single-ground adapter only as a per-ground path. Substantive fairness doctrine and evidential burden remain open.

- [x] **Section 10:** added a universal-person dignity model separating inherent dignity, the right to respect and the right to protection; added direct projection proofs. Dawood [2000] ZACC 8, paras 35–37, remains an initial, context-specific authority pointer rather than an exhaustive doctrine review. Section 10 remains PARTIAL / HISTORICAL_SOURCE_ONLY.


- [x] **Section 11:** universal-person right-to-life entitlement is explicitly represented; section 37(5)'s listing of the whole of section 11 as non-derogable is proved. Positive operational protection, liability thresholds, remedies and case-law integration remain open.
- [x] **Section 12:** universal freedom-and-security and bodily/psychological-integrity entitlements are represented separately, with all five section 12(1) and three section 12(2) included protections modelled as distinct predicates. This is semantic representation, not a finding that any real-world treatment, detention or experiment complies with the Constitution. Evaluative doctrine, authorised detention regimes, positive duties, informed-consent standards, section 36 and remedies remain open.

- [x] **Section 13:** preserved the existing three-category catalogue and claim representation; added universal person-level protection predicates and projection theorems for slavery, servitude and forced labour. The three categories remain distinct. Their substantive legal definitions, statutory implementation, section 36 interaction, remedies, binding precedent and current-law/factual application remain open; the record remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] **Section 14:** added a universal-person privacy entitlement and separate universal predicates/projection theorems for person-or-home searches, property searches, seizure of possessions and communications privacy. The four protections remain distinct. This is not a categorical prohibition on every search, seizure or interference; lawful authority, limitations, doctrine, remedies and factual application remain open. All five clause records remain PARTIAL / HISTORICAL_SOURCE_ONLY.

- Validation correction: repaired the Section 12 review-log legal-currency field and consolidated the Section 13 review entry after CI exposed the schema/duplicate-record defects. The next Lean workflow will validate these corrections together with Section 14.

- Section 14 validation correction: removed a redundant catalogue-cardinality theorem from the detailed namespace after CI showed that the core module's catalogue name was not resolvable there. The core module already proves the four-item catalogue; the new universal entitlement model remains intact. Final build revalidation is pending.

- Review-log provenance correction: Section 13's targeted review range now begins at the section heading (lines 51–53), as required by the source-span validator. Final validation remains pending.


- [x] **Section 17:** added a universal person-indexed entitlement over each of the four separately selectable activities (assembly, demonstration, picket and petition). Peacefulness and being unarmed remain cumulative conditions on the selected activity; no person is required to undertake all four together. The source-to-model record is MODELLED / HISTORICAL_SOURCE_ONLY; doctrinal, statutory, section 36, precedent, current-law and fact-specific work remains open.


- [x] **Section 18:** strengthen the existing freedom-of-association model with a person-indexed universal entitlement and a direct projection theorem. The source remains historical-source-only; this does not resolve doctrinal scope, statutory interaction or factual application.
- [x] Correct the Section 17 audit classification: its standalone operative sentence is governed by unnumbered-text record U007 and the generated `text` source entry, not by the numbered Chapter 2 clause audit or PARTIAL remediation queue. The Chapter 2 audit therefore remains exactly 239 records.

- [x] **Section 19(1):** explicitly guarantee the general freedom of political choice and each of its three included political entitlements to every citizen, with separate projection theorems. The three activities are not cumulative duties. All eight section 19 records remain PARTIAL / HISTORICAL_SOURCE_ONLY pending their respective legal, temporal and factual review.

- [x] **Section 20:** make the citizen-specific prohibition on deprivation universally person-indexed and prove it for an arbitrary citizen. No section 20 entitlement is inferred for non-citizens; statutory, doctrinal, current-law and factual review remains open.

- [x] **Section 21:** explicitly quantify freedom of movement and the right to leave the Republic over everyone, while preserving the citizen-only scope of entry, remaining, residence and passport rights. Six direct projection theorems were added; all four clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] **Section 22:** quantify the free-choice right over every citizen and prove it for an arbitrary citizen, while keeping the separate permission to regulate professional practice by law distinct.

- [x] **Section 23(1):** source-bounded model quantifies the fair-labour-practices entitlement over every person and proves it for an arbitrary person, without inventing a substantive fairness test. Clause audit classification: MODELLED / HISTORICAL_SOURCE_ONLY.

- [x] **Section 23(2):** source-bounded model quantifies each worker's rights to form/join a trade union, participate in its activities/programmes and strike, with separate proof projections and an explicit worker predicate. Eligibility, worker status and lawful industrial-action tests remain external. Clause audit classification: MODELLED / HISTORICAL_SOURCE_ONLY.

- [x] **Section 23(3):** source-bounded model quantifies the two organisational rights over every employer and proves each separately. Employer status, registration and substantive participation questions remain external. Clause audit classification: MODELLED / HISTORICAL_SOURCE_ONLY.

- [x] **Section 23(4):** source-bounded model represents the three organisational rights of every trade union and employers' organisation over a distinct organisation domain, with separate proof projections. Legal definitions, registration and application remain external. Clause audit classification: MODELLED / HISTORICAL_SOURCE_ONLY.

- [x] **Section 23(5)–(6):** source-bounded models preserve the three collective-bargaining holder classes, the permissive national-legislation routes, the collective-agreement condition and conditional section 36(1) requirements. “May” is not converted into a duty or proof of enactment/recognition. Clause audit classification: MODELLED / HISTORICAL_SOURCE_ONLY.

- [x] **Section 24:** explicitly quantify both environmental rights over everyone; distinguish reasonable legislative measures from other measures; represent reasonableness as an explicit interpretive/evidential premise; require all three constitutional aims to be addressed; preserve the justifiable economic/social development qualification; and prove countermodels for omission of either measure form or any one aim. All six clause audit records are MODELLED / HISTORICAL_SOURCE_ONLY at source-bounded textual scope; they have been removed from the PARTIAL remediation queue. Environmental tests, adequacy, implementation, legislation, precedent, current-law and factual review remain external.

- [x] **Section 25:** model deprivation and expropriation as separate conditional rules; preserve general-law, public-purpose/public-interest and payable-compensation requirements; distinguish authorised compensation determination from completed payment; require just-and-equitable balance and all case-relevant circumstances while keeping the five listed examples non-exhaustive; preserve the two section 25(4) scope rules; model both land-access measure forms within available resources; retain the alternative tenure and restitution remedies; protect qualifying land/water reform subject to section 36 for departures; and keep Parliament's subsection (9) enactment duty distinct. All 18 clause audit rows are MODELLED / HISTORICAL_SOURCE_ONLY at source-bounded textual scope. Exact-head Lean CI and repository guards passed on `20a23a3fcb17b09ab88e88d689447eda1890c42c` (run `51610207697`). Current property doctrine, statutory implementation, compensation valuation, land-reform facts, amendment/current-law concordance and binding precedent remain external.

- [x] **Section 26:** represent the universal access-to-adequate-housing right; require both reasonable legislative and other measures within available resources for progressive realisation; and preserve the eviction safeguards (court order after consideration of all relevant circumstances) separately from the prohibition on legislation permitting arbitrary evictions. All three clause audit rows are MODELLED / HISTORICAL_SOURCE_ONLY at source-bounded textual scope. Exact-head Lean CI and repository guards passed on `623da53e9cccbb0cf5dab5448571f667a8d98c00` (run `51610943643`). Adequacy, reasonableness, resource sufficiency, progressive-realisation standards, housing legislation, precedent and factual compliance remain external.

- [x] **Section 27:** preserve four distinct universal access rights (health care including reproductive health care, sufficient food, sufficient water and social security); keep appropriate social assistance conditional on inability to support oneself and dependants; require reasonable legislative and other measures within available resources and progressive realisation for each included access right; and preserve the universal prohibition on refusing emergency medical treatment. All six clause audit rows are MODELLED / HISTORICAL_SOURCE_ONLY at source-bounded textual scope and have been removed from the PARTIAL queue. Exact-head Lean CI and repository guards passed on `cbcdecb3d07e23ff9a2b523604ea016d8b0b55bc` (run `51611710277`). Sufficiency, access, assistance eligibility, emergency-treatment scope, reasonableness, resources, implementation, precedent and factual compliance remain external.


- [x] **Section 28:** represent all thirteen distinct child-right categories as universal rights of every child; preserve the separate age-inappropriateness and risk prohibitions on work/services; retain last-resort/shortest-period detention, section 12/35 rights, separation and age-appropriate conditions; condition state-funded legal representation on civil proceedings and substantial injustice; prohibit direct use in armed conflict while requiring protection during conflict; apply best-interests paramountcy whenever a matter concerns a child; and define a child as a person under 18. All 16 clause audit rows are MODELLED / HISTORICAL_SOURCE_ONLY at source-bounded textual scope; exact-head verification is pending. Substantive standards, best-interests weighting, age-specific risk, statutory implementation, precedent and factual compliance remain external.

## Exact-head verification snapshot — 25 December 2026, 15:20 SAST

- Verified repository head: `3eba7c6fb42a034554375b5bc8ee49b40d63283b`.
- Lean formalisation workflow [7141](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51791347367) passed all 37 Lean build targets and all repository guards.
- Chapter audits passed: Chapter 1 16 MODELLED / 8 PARTIAL; Chapter 2 226 MODELLED / 13 PARTIAL; Chapters 3–13 1,292 PARTIAL; Chapter 14 24 MODELLED. All are explicitly HISTORICAL_SOURCE_ONLY.
- Coverage report generation is reproducible. The remediation queue has exactly 1,313 numbered PARTIAL provisions and exact audit parity.
- This is a verified engineering/source-model milestone, not completion. Remaining work includes all 1,313 PARTIAL numbered clauses, the one PARTIAL standalone unnumbered source span, 80 UNASSESSED metadata/structural/superseded records requiring their proper classification, exhaustive amendment-to-declaration concordance, schedule/annexure semantics, authoritative current-law verification, precedent integration and independent legal review.
- Immediate canonical-order task: section 6(5). Its duties have substantial Lean representation, but the audit correctly remains PARTIAL while the amended source/commencement provenance and historical removed limb are reconciled to the operative rule. The official Act's source wording and the 2026 commencement instruments are recorded in `SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`; the exact legal effective date remains unresolved because the proclamation says “with immediate effect”, its erratum supplies a March signature date, and Gazette publication occurred in June. Do not silently choose among those dates.


## Chapter 3 source-bounded completion — 25 December 2026

Chapter 3 sections 40–41 are now MODELLED across all 22 numbered source records. The Lean model covers the three spheres and their distinctive/interdependent/interrelated relationships; both section 40(2) duties for every sphere; all eight section 41(1) duties and six cooperation mechanisms for every sphere and organ of state; the two independent section 41(2) legislative subjects and the requirement that they be provided by an Act of Parliament; the section 41(3) reasonable-effort and remedy-exhaustion gates; and the conditional section 41(4) remittal route back to the organs involved. Independent omission countermodels now test each section 41(2) legislative limb and both section 41(3) preconditions.

Exact-head workflow [7154](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51793430541) passed all 37 Lean targets, the Chapter 3 and other chapter audits, coverage-report reproducibility and remediation-queue parity. All 22 Chapter 3 records remain HISTORICAL_SOURCE_ONLY. Open-textured meaning, institutional attribution, adequacy, precedent and factual application remain external; the model does not certify current law.


## Chapter 4 initial clause completion — sections 42–45 — 25 December 2026

- Sections 42 and 43 are now MODELLED across twelve numbered source records. Section 42 represents the two Houses and proves the list is complete and duplicate-free; separates each House's legislative participation; captures the National Assembly's elected status, representative purposes and four listed means; preserves the NCOP's provincial representation and the word "mainly" as a non-exhaustive qualifier; distinguishes the President's permissive extraordinary-sitting power from its exercise; and models Cape Town as the default seat with a mutually exclusive statutory alternative under sections 76(1) and 76(5).
- Section 43 now proves the one-to-one allocation of legislative authority across national/Parliament, provincial/provincial legislatures and local/Municipal Councils. The corresponding cross-references to sections 44, 104 and 156 are separately enumerated and proved.
- Exact-head workflow [7171](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51794658690) passed all 37 Lean targets, all chapter audits, generated-report reproducibility and exact remediation-queue parity (1,279 numbered PARTIAL records).
- Chapter 4 now has 39 MODELLED / 281 PARTIAL across 320 numbered records; overall 367 MODELLED / 1,253 PARTIAL / 80 UNASSESSED; numbered 327 MODELLED / 1,252 PARTIAL. All classifications remain HISTORICAL_SOURCE_ONLY.
- Sections 44–45 are complete at source-bounded clause scope. Next canonical tranche: section 46, then section 47. Preserve electoral-system qualifications, voter-roll scope, age threshold and statutory formula as distinct requirements.


## Current continuation checkpoint — 26 December 2026

Chapter 5 section 85 is the active source unit. The five executive-function classes are enumerated exhaustively and each class is linked to its own normative predicate. The validity equivalence theorem separates presidential vesting and Cabinet exercise from satisfaction of every enumerated function. The default national-legislation implementation duty retains its express constitutional/Act exception; that exception is not imported into the other functions. The residual-function source condition is conditional, not a sixth mandatory duty. Independent countermodels now test omission of each mandatory function and unsupported residual function; a positive witness confirms that the residual category may be absent.

The seven Section 85 clause records remain PARTIAL pending final exact-head verification and clause-level semantic review. Workflows 8012 and 8015 passed all 37 targets and repository guards. Workflow 8018 checks the expanded witness suite; the audit and remediation queue now carry matching updated declaration traces. All statuses remain HISTORICAL_SOURCE_ONLY. Do not claim constitutional completion from Lean build success alone.


## Section 86 continuation checkpoint — 26 December 2026

The existing presidential-election model is being tightened against the pinned source. It now explicitly requires the candidate category stated in section 86(1), and separately requires the Chief Justice to determine the time and date of a vacancy election under section 86(3), in addition to the thirty-day maximum. All six existing election witnesses/countermodels were updated; two independent countermodels reject omission of the new requirements. The three Section 86 audit rows remain PARTIAL pending exact-head verification and trace synchronisation. Legal currency remains HISTORICAL_SOURCE_ONLY.


## Section 86 verification checkpoint — 26 December 2026

Exact-head workflow 8035 passed all 37 Lean targets and repository guards, including the expanded Section 86 election model, all 97 Chapter 5 clause audit rows and exact remediation-queue parity. The audit and queue now reference the candidate-category and Chief Justice vacancy-scheduling requirements, their positive/negative witnesses and the ordinary first-sitting boundary witness. All three Section 86 records remain PARTIAL under the Chapter 5 doctrinal-review policy and HISTORICAL_SOURCE_ONLY. A final exact-head run on the fully synchronised documentation/audit head is required before advancing to section 87.


## Section 87 oath/affirmation checkpoint — 26 December 2026

The Schedule 2 model distinguishes oath from solemn affirmation. The “So help me God” clause is conditional on oath mode; a positive solemn-affirmation witness with that field false remains valid and can support assumption of office within five days. Exact-head workflow 8053 passed all 37 targets and repository guards. The single Section 87 audit/queue row now includes both affirmation declarations. Section 87 remains PARTIAL under the Chapter 5 doctrinal-review gate and HISTORICAL_SOURCE_ONLY. Final exact-head verification of the synchronised documentation/audit head is pending.


## Section 88 verification checkpoint — 26 December 2026

Exact-head workflow 8061 passed all 37 targets and repository guards. The term-limit model constrains a counted partial-vacancy interval to a vacancy-filling election and prohibits counting that interval as a term; a theorem and countermodel cover the added condition. Both Section 88 audit/queue rows have been synchronised. Section 88 remains PARTIAL under the Chapter 5 doctrinal-review gate and HISTORICAL_SOURCE_ONLY. Final exact-head verification of the synchronised documentation/audit head is pending.


## Section 89 verification checkpoint — 26 December 2026

Exact-head workflow 8082 passed all 37 Lean targets and repository guards on commit `eaff9779e15feb92d9d46361728d73ffcbbac7b5`; deployment workflow 8420 succeeded. The supporting-vote count is bounded by total Assembly membership, with a derived theorem and impossible-vote countermodel. All five Section 89 audit and remediation rows are synchronised. Section 89 remains PARTIAL under the Chapter 5 doctrinal-review gate and HISTORICAL_SOURCE_ONLY. Section 90 is the active source unit.


## Section 90 formalisation checkpoint — 26 December 2026

The Section 90 model now explicitly covers prior swearing or solemn affirmation for subsection (4)'s non-repetition dispensation. Added positive witnesses for all four succession tiers, a no-trigger countermodel, and a Schedule 2 affirmation witness with the oath-only closing words false. Lean workflow 8087 passed all 37 targets and guards on code commit `7f385725fa4f32fca4a0aea19929f4641139cc4b`. All eight audit rows and eight remediation entries are synchronised (audit `c1e2aa3ca6c75db9188febb9d777bf6151b1b195`; queue `c9956b968bc75d5f028d2dfd23d86257f7c6791b`). Exact-head CI after documentation updates remains required. Section 90 remains PARTIAL under the Chapter 5 doctrinal-review gate and HISTORICAL_SOURCE_ONLY.


## Section 90 remediation-queue correction — 26 December 2026

Workflow 8093 built all Lean targets and passed all checks before the remediation-queue parity guard found eight Section 90 rows with misaligned columns. The queue was repaired from the matching audit rows in commit `01766deae69775cc89fd4d18be4f3e60d5fc673a`; line ranges, summaries, declaration references and evidence gaps are restored. Exact-head verification of the corrected queue and documentation remains pending. No Section 90 promotion is claimed.


## Section 90 exact-head correction — 26 December 2026

The model and audit references for Section 90 include all four succession tiers, constitutional activation triggers, presidential powers, Schedule 2 oath/affirmation, and the subsection (4) same-inter-election-period non-repetition rule. Workflow 8099 built all 37 Lean targets and passed every check through report reproducibility, then detected one evidence-gap trace mismatch between clause 90(1)'s audit and remediation records. The queue field was corrected to match the audit verbatim in commit `b34defa8b90908cd5c1ac212ea33c01df89efaab`. Exact-head CI on this correction remains outstanding. Section 90 remains PARTIAL and HISTORICAL_SOURCE_ONLY pending that verification and the bounded doctrinal review.


## 26 December 2026 — Section 90 remediation trace: column-level correction

- Exact-head workflow 8105 built all 37 Lean targets and passed source, coverage, amendment, schedule, unnumbered-source, chapter-audit and report-reproducibility checks. It still failed the remediation parity guard for Section 90(1)(1), because the queue's evidence-gap field (queue column 10) did not equal the corresponding audit evidence-gap field (audit column 9).
- The earlier correction had targeted the wrong queue field; the mismatch was therefore not resolved. Corrected the precise queue field by copying the Section 90(1)(1) audit evidence-gap value verbatim, preserving the queue summary, declaration references, legal-currency status, task, evidence and OPEN status. Commit `355233e2b37a8e55ddc84abf36d534473ab2705f`.
- This is a trace-data correction only; no Lean semantics or audit classifications changed. The next push-triggered exact-head workflow must pass before Section 90 can be closed or Section 91 model code is committed.
- Section 91 source audit is prepared from `en/05.md`: Cabinet membership; presidential appointment, allocation of powers/functions and dismissal; Deputy President selection restricted to Assembly members; any number of Ministers from Assembly; maximum two Ministers from outside Assembly; appointment of a Cabinet member as leader of government business in the Assembly; and the Deputy President's duty to assist the President. These are separate constraints, not a single undifferentiated Cabinet predicate.


## 26 December 2026 — Section 90 full parity repair

- Exact-head workflow 8113 confirmed that the prior one-row correction was insufficient: six further Section 90 evidence-gap fields (subclauses 1.2, 1.3, 1.4, 2, 3 and 4) still differed between `CHAPTER5_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`.
- Corrected all six in one deterministic pass by matching each Section 90 queue row to its audit row and copying the audit's evidence-gap field verbatim. No legal status, Lean declaration, queue task, source range or classification was changed. Commit `6a1b0b0ac827dbebbeb0f1d251e5ca50ddb4a211`.
- The same workflow built all 37 Lean targets and passed all other source, coverage, amendment, schedule and report checks; remediation parity was the sole reported failure. The next exact-head run is the gate for this repair.
- This does not complete the constitutional formalisation. CI itself reports 630 MODELLED, 990 PARTIAL and 80 UNASSESSED clause/text records, with six source-heading defects, and explicitly classifies these as source-bounded formalisation counts rather than legal-currency findings. Chapter 5 currently has 97 PARTIAL clause records; Sections 91 onward therefore remain a substantive workstream, not a documentation-only exercise.

## Section 91 — formalisation status (26 December 2026)

The operative model is Section91Cabinet in lean/SouthAfricaConstitution/Executive.lean. It explicitly represents Cabinet membership; presidential appointment of the Deputy President and Ministers; separate allocation of powers/functions to each; separate dismissal powers; the Deputy President's Assembly eligibility; the Minister count partition; the two-person outside-Assembly ceiling; appointment of a Cabinet member as leader of government business; and the Deputy President's assistance duty.

Verified properties include:
- Cabinet membership predicates for the President and Deputy President.
- Separate appointment, allocation and dismissal predicates.
- The Deputy President's Assembly eligibility as a distinct rule, not a restriction on Ministers.
- Exact reconciliation of total Ministers with Assembly-selected and outside-Assembly counts.
- A constructive valid witness for every natural-number count of Assembly-selected Ministers.
- A valid boundary witness for two Ministers selected from outside the Assembly and an invalid countermodel for three.
- Clause-level audit and remediation references synchronised across all eight Section 91 rows.

Verification: workflow 8122 passed all 37 Lean targets and repository guards on code commit b42354793699de7997097e8118b8496b19330959. Audit and queue updates followed in commits 9833e5930087abfdb37f2eb3e398eee8471d8d88 and 4882d77c86efd768c5ee66f22205ece7ccd21059. Exact-head CI after those record/documentation changes remains the final repository gate.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not decide real-world appointment, selection, allocation or dismissal facts, whether discretion was lawfully exercised, binding doctrinal interpretation, or legal currency.

## Section 100 — formalisation status (26 December 2026)

The existing NationalProvincialIntervention model covers the constitutional trigger, obligation source, directive content, necessity, enumerated grounds, written NCOP notice within 14 days, the 180-day approval/disapproval termination rules and regular review during a continuing intervention.

Two additional structures now capture the permissive powers that were previously omitted:
- Section100RecommendationAuthority: NCOP authority to make appropriate recommendations while an intervention continues, distinct from the mandatory regular-review duty. A witness proves that the power need not be exercised; a countermodel rejects recommendations without authority.
- Section100ProcessRegulationAuthority: national legislative authority to regulate the section 100 process, distinct from enactment. A witness proves that implementing legislation is permitted but not mandatory; a countermodel rejects regulation outside the section's process.

Workflow 8129 passed all 37 targets and repository guards on code commit 906804097b26c7437f4cb09fcf55c8bf28e8cd99. All 12 Section 100 audit rows and 12 remediation rows now cite the new declarations (audit 1e5f3026ced98731a89c05c19540d21f00f9a235; queue b521c6acb440645ce5f946d56d6ffbf4cfdc3aba). Exact-head CI after these synchronisation/documentation changes remains required.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY. Actual provincial failure, intervention merits and appropriateness, factual dates/decisions, actual NCOP action, and the content/commencement of any implementing legislation remain evidence-dependent or subject to doctrinal/current-law review.

## Section 93 — formalisation status (26 December 2026)

DeputyMinisterAppointments now represents the President's appointment power, the total/Assembly/outside-Assembly count partition, the purpose of assisting Cabinet members when appointments are made, presidential dismissal power, the two-person outside-Assembly ceiling and conditional Parliament accountability for outside-Assembly appointees.

Proofs include arbitrary natural-number Assembly-selected counts, a valid two-outside-Assembly boundary witness, and the existing invalid three-outside-Assembly countermodel. Theorems expose the appointment authority, assistance condition, dismissal power, count partition, outside ceiling and accountability duty.

Workflow 8137 passed all 37 targets and guards on code commit ff76d69a2115884ad105f525c0dce5d0464d7255. All four Section 93 audit rows and four remediation rows were updated (audit 812aaead60c917671713ed4c0b775a4e51115dc1; queue 2e674f00c845e79c1c174f0fc9cdae49dfda97a1). Exact-head CI after synchronisation/documentation remains required.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY. Real appointment facts, the lawfulness of presidential discretion, the practical content of assistance and case-specific accountability remain external.

## Section 100 — additional appropriateness condition (26 December 2026)

NationalProvincialIntervention.procedurallyValid now requires that intervention steps be appropriate and directed to ensuring fulfilment of the provincial executive obligation. Added a projection theorem and an invalid countermodel where the provincial failure and constitutional source exist but the intervention steps are inappropriate. All existing NationalProvincialIntervention witnesses/countermodels were updated explicitly.

Workflow 8144 passed all 37 targets and repository guards on code commit 1862580b4e99d997030ae80e55241693cd94e58f. All 12 Section 100 audit rows and remediation rows cite the new declarations (audit f63ef89d68342f4665b98c07da755ca8ce451303; queue 07ac5ba6188954f87ded3a8126dafb8f9728a50e). Exact-head CI after synchronisation/documentation remains required.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY: actual provincial failure, the underlying obligation, intervention appropriateness and merits remain evidence-dependent and subject to legal/doctrinal/current-law review.

## Section 103 — transfer gate corrected (26 December 2026)

ProvincialBoundaryRedetermination.valid now requires every actual transfer to be under the envisaged consequence-measures Act, with that Act enacted and implemented, and only after the constitutional amendment redetermining the province's area has taken effect. The transfer condition also requires that the amendment redetermination and Act are present; the previous implication could be bypassed by setting the transfer-in-terms flag to false.

The model distinguishes enactment-before-effect from implementation-before-effect and requires the Act to have been enacted before it is implemented early. A valid witness demonstrates advance enactment and implementation with no transfer; invalid countermodels demonstrate a transfer before amendment effectiveness and a transfer outside the Act.

Workflow 8154 passed all 37 targets and repository guards on code commit c91048b8042368cd85e1c531d566f9eeb496c27e. All 14 Section 103 audit rows and remediation rows were updated (audit 92496339ab329d8038cd78a42e619bd275169fff; queue bbd3b1d765c9a7838f22168857a64cb905476a34). Exact-head CI after these record/documentation changes remains required.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY. Actual implementing Acts, commencement facts, transfer records and legal classification remain evidence- and source-dependent.

## Section 106(3) — exhaustive membership-loss rule (26 December 2026)

ProvincialLegislatureMembership.lossRuleValid is now a biconditional between membershipLost and the disjunction of the three Section 106(3) grounds. This prevents the model from permitting membership termination on an unlisted ground while preserving the condition that unauthorised absence causes loss only where the legislature's rules and orders prescribe it.

Added section106_membership_loss_requires_listed_ground and section106_membership_lost_without_listed_ground / section106_membership_loss_without_ground_is_invalid. All 14 Section 106 audit rows and 14 remediation rows were updated; the four subsection (3) records cite the new converse proof and countermodel (audit 0f59c191a4a38a721c609953f0fb1f0e3184d8e4; queue 035176a3da7eb41575d5995efd3d8fd88285348a).

Code commit d45de1dd23adbb0bcd26a9364b38ae36b2afe11c initially had reversed Iff proof directions; workflow 8161 identified them. Corrected in 35b989cec8d3bc54ee9aefc5c20b445899110729; workflow 8168 is queued. Exact-head verification remains open.

Classification remains PARTIAL / HISTORICAL_SOURCE_ONLY. Actual eligibility, applicable rules/orders, national legislation, party membership and other evidence-dependent determinations remain external.


## Latest sequential work — Chapter 6, section 107 (26 December 2026)

Section 107 now binds the prerequisite oath/affirmation to the shared Schedule 2 event model. Beginning legislative functions requires a completed event beforehand, a valid Schedule 2 record and the exact legislative-member office category. The shared event model supplies the office-specific commitments, oath/affirmation invocation and administering-authority constraints. The section 107 audit and queue records have been synchronised. Code commit b92390167630087fec63bb47b046494bbb97ec4f; audit 8702862583f5bf0f1304417cc820409a26bf0eae; queue 74173c9a0e3f089ce497cebcde15eb3b3d9b58a2. Exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

Section 108 already has a four-clause model in `ProvincialLegislatureElectionCycle` and four corresponding Chapter 6 audit/remediation rows: five-year term; Premier's 90-day election call after dissolution/expiry and proclamation timing; distinct presidential repeat-election triggers and their separate 90-day anchors; and caretaker competence until the day before polling. It is not the next missing model. Continue by inspecting section 109 and subsequent Chapter 6 provisions in canonical order, verifying each model against its source and audit trace before moving on.

## Latest sequential work — Chapter 6, section 109 (26 December 2026)

Section 109 now formalises both mandatory dissolution routes bidirectionally. The Premier's route is the conjunction of a dissolution resolution, a strict majority of the full membership and at least three elapsed years. The Acting Premier's route is a Premier-office vacancy, at least 30 elapsed days and no successor elected within that period. Exact-half, day-29 and day-30 witnesses test the boundaries. All six audit and remediation rows are synchronised (audit f762210c430cec306d4882b93d8e659049dde81b; queue 151d80cab4b35e61511079a1828c1347434493c3). Code commit 58805118afaa01d3e5ae70c7ca4d5a485547ce84; workflow 51953763433 was in progress, and exact-head CI after the documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 111(4) (26 December 2026)

Section 111(4)'s removal-resolution quorum now requires a positive full membership, no more members present than the full membership, and strictly more than half of the full membership present. An exact-half countermodel demonstrates the boundary. The model does not confuse attendance quorum with votes in favour of removal. Audit and remediation row synchronised (audit b722d5901c8d5c1b4e132e7801fc6cf60250aae0; queue ab5be59fe4d3964317f0d3956b93c8db4907c79a). Code commit 1de0694acc7f7f8010a68d1aba8d4b5ec370c98e; workflow 51953960788 was in progress and exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 112 (26 December 2026)

Section 112 now enforces positive full membership, attendance bounded by membership, and votes cast bounded by attendance. A theorem projects the count invariants, and a separate theorem rejects an exact-half Bill/amendment quorum under the ordinary subsection (1) rules. The existing model's constitutional-exception gate, majority-of-votes-cast rule, equal-vote deciding vote and permissive two-thirds deliberative-vote exception are retained. All seven audit and queue rows are synchronised (audit 2519d5fccd9074664c11ac5bf73e270745644316; queue 20d608cff9e5d65891efd304ab4eadf6419cccf5). Code commit 5ad65e130de6d33914d093a947408d729c3579b0; theorem ordering corrected in 2cd64fb7d09ee6a4a7f46179a2b7200b391cd1a7. Exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 113 (26 December 2026)

Section 113 now separates permanent NCOP delegates' attendance and speaking permissions in the provincial legislature and its committees, expressly prohibits voting in both forums, and distinguishes the legislature's power to require attendance at each forum. The single audit and remediation row is synchronised (audit 930bbf4f614aff42e81a74e948575fa01d2b2f45; queue 362532f0bd4fef41712133a841e2ee1761ce8200). Code commit 17b1e1e087c0187f8ba59fde434788df68f3608c; exact-head CI after documentation synchronisation remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, sections 114–115 (26 December 2026)

Sections 114–115 now preserve the distinction between mandatory accountability/oversight duties and permissive legislative powers. Section 115 separates summons for evidence on oath/affirmation from summons for document production, retains report requirements, conditions actual compulsion on provincial legislation or rules/orders and the paragraph (a)/(b) target restriction, and separately models petitions, representations and submissions. All 13 audit and queue rows are synchronised (audit 11ffe2276b7a6aa51b1a727387a597cc4410c840; queue 03a346da3e727bcd520c166637c1e1a1207a5189). Code commit 7c37114f3f10f5c3ec8d4eaaef67762dd7c624a4; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 115 verification note — 26 December 2026

The first build of the Sections 114–115 refinement failed on two incorrect tuple projections in the new conditional compulsion proofs (workflow 51954514399, code commit 7c37114f3f10f5c3ec8d4eaaef67762dd7c624a4). Both now extract the conditional rule correctly (code correction d9df6d4a43ad5dcaf1dbd58a971313a42eca9916). Exact-head CI after the correction and documentation updates remains mandatory; no successful verification is claimed yet.

## Latest sequential work — Chapter 6, section 116 (26 December 2026)

Section 116 now makes the Constitution's constraint on internal arrangements/rules explicit and separates five due-regard considerations: representative democracy, participatory democracy, accountability, transparency and public involvement. The model retains the six committee-framework subjects, minority-party participation, proportional financial/administrative assistance and largest-opposition-leader recognition. All eight audit and queue rows are synchronised (audit f5febe50c2670300c2a518cd4c6c5a4d93b5cdd3; queue 7cd7d8c0507d8aa705e3570f78574c8a5e5e7c9d). Code commit be05b98c77d44105d8cd21b7ab53e8181f479b8a; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 117 (26 December 2026)

Section 117's protected legislative material is now divided into three separate classes: things said in, produced before, and submitted to the legislature or its committees. The derivative-disclosure extension remains distinct, as do the four liability protections, the rules-qualified speech right, national-law route for additional privileges and direct Provincial Revenue Fund charge. All seven audit and queue rows are synchronised (audit 440271e60f6e0ef033b9c1ea458a1c6f69baf2ab; queue 8b85d1e133d9af704b8033e01da92cd1bf902dc7). Code commit 311a267f2ed871d0aff5410dab4787085a81931a; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 118 (26 December 2026)

Section 118 now describes the open-sittings rule as applying to legislature and committee sittings, including the media, subject to reasonable access/security measures and the qualified committee-exclusion exception. The enacted duty to facilitate public involvement is distinct from the Doctors for Life procedural overlay requiring meaningful opportunity and enabling measures. The affected audit and queue rows are synchronised (audit 943515f1c030f3fc4691792b1a099b052ddd70c3; queue 8bb10b1371322d196363073e3939a5be74cd0f97). Code commits c9f96379dcd718740884021556a4bd3cae8dba3d and 1bddb788b2ed399a1aaafd931d372020f1c6b6ed; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 118 refinement note — 26 December 2026

A second precision pass now names the open-sittings baseline as legislature and committee sittings open to the public including media, and requires committee exclusion to be both reasonable and justified in an open and democratic society. The section 118(2) public-involvement record is included in the aggregate Chapter 6 openness model. Code 24c492152ad2940a9568ba873eabb0284b1b70ed; audit 3f246b0bc7e238a35e85195e8c69a7f661dded22; queue ec35f49ac0e78d2961b024a4f5c1f3472535e3fb. Exact-head CI remains pending.

## Latest sequential work — Chapter 6, sections 119–120 (26 December 2026)

Section 119 now explicitly distinguishes the three permitted introducer classes from the conditional finance-MEC restriction for money Bills, with positive and negative boundary cases. Section 120 retains four classification grounds and constrains a represented list of ancillary matters to the closed four-category catalogue, prohibits other matter and requires a provincial-Act amendment procedure. All 12 audit and queue rows are synchronised (audit 03d426e02761d09226d2db03483f3288eb7e959e; queue af102ecb7f2433899fd82551e9efd37259735493). Code commit a44238c8e48bb702debe1db758b8d82b8d10b132; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 120 verification note — 26 December 2026

The first Section 119–120 build failed on one incorrect application of the implicit-element List.Subset proof (workflow 51955571154; code commit a44238c8e48bb702debe1db758b8d82b8d10b132). The membership hypothesis is now applied directly in code commit 83ef3d5c420a6cb02706acbf7a79ec8666a7be5d. Exact-head CI after the correction and documentation updates remains mandatory.

## Latest sequential work — Chapter 6, sections 121–122 (26 December 2026)

Section 121 now proves the mandatory assent routes and the permitted assent/referral choice after unaccommodated reservations. Section 122 now models the constitutional invalidity application, all-or-part scope, member applicants, valid applicant bounds, exact 20% support and 30-day filing window. The 20%-day-30, 19%-day-30 and 20%-day-31 boundaries are explicit. The Court's suspension and costs powers are separated from their actual exercise and have distinct preconditions. All 13 audit and queue rows are synchronised (audit 0a5822ebaf8f80604a2871f2ff97d29cd64f180f; queue 4991f7882b9ba01f339cb9a76088e0832a82e7d0). Code commit 75f4d35b137f1cf9cb21fd5228a7917819b074c7; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, sections 123–124 (26 December 2026)

Section 123 now explicitly models the transition from a passed Bill to a provincial Act on Premier assent/signature, prompt publication and the commencement-date alternative (publication default versus an Act-specified date), with witnesses for both branches. Section 124 retains the conclusive-evidence and post-publication Constitutional Court custody rules. Section 123 audit/remediation records are synchronised (audit c08f1f18c74306b5a9328e79e505be356f89aeb3; queue c0b3ab29c95e03fd8aadc87d000a6e4a7b0a4391). Code commit f901405c78569b308109ee87f72e814788f2ce2a; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 125 (26 December 2026)

Section 125(2)(b) now explicitly models national legislation in Schedule 4/5 functional areas, both textual exceptions (the Constitution or an Act of Parliament provides otherwise), and the effective-capacity limitation. These are limitations on the paragraph (b) route and do not purport to extinguish another applicable source of authority. Positive, exception and no-capacity witnesses are included. Section 125(3)'s national capacity-development duty now distinguishes legislative and other measures and expressly covers the subsection (2) powers and functions. The seven subsection (2) executive-function classes are enumerated and counted. Relevant audit and queue rows are synchronised (audit 4b160c02ef845d24e30baedfbf224b13a35bae8d; queue 709fa392de133c8ae0d6cc94a1f4b3fe31ee1305). Code commit 21efd07388458c8d9627346cb344009d59079b1a; exact-head CI after documentation updates remains mandatory. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 125 (26 December 2026)

Section 125 now has an explicitly closed seven-category executive-function catalogue. The Schedule 4/5 implementation route requires a listed functional area, no constitutional/statutory exception and provincial administrative capacity. Positive capacity and negative exception cases supplement the existing no-capacity and 30-day NCOP-dispute boundaries. The separate Section 125(2)(c) out-of-schedule assignment-by-Act route remains distinct. All 15 audit and queue rows are synchronised (audit 07afbc80b31273ac81a71400ab4ea65cf1a31ff6; queue 5cf0b80505b138e1b5dc30c198126c81873fb1d6). Code commits 7c72793f8a9b6929f7340ad03839693e08fc0893 and 91f048691bfce970e696b525de1d68ab83bcaac2; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 126 (26 December 2026)

Section 126's municipal assignment model now has explicit negative cases for absence of an enabling Act and inconsistency with that Act, in addition to the existing actor, recipient, agreement and Premier-proclamation failures. All four audit and remediation rows are synchronised (audit 27c4d215a80d4624df890220048ff654266bbd73; queue bf949d9c69f4ec4aed76a8b84385dfee465f817f). Code commit 67e8d2aa53decf58c3667097cd12d533086f76b0; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 131 (26 December 2026)

Section 131 now enforces the eligibility and availability of the Premier-designated first-tier Executive Council member; the second tier requires designation by the other Council members, an eligible and available Executive Council designee, and first-tier unavailability; the Speaker's residual tier requires both prior tiers unavailable and ends when the legislature designates another member. Positive and negative witnesses test these boundaries. The 131(1)(b) audit link was corrected, and all six audit/queue rows are synchronised (audit 080882464a3cdc5ffd448f4ff7c7c5924054cf00; queue 2e7186686f476b7886a6a3951614b0b935df31d0). Code commits 99c4e17d705d2d68624b32d7ddf69bb93ffb3929 and b42d05b5d1dc07d1b56047e61184a0e4aabdc0c3; exact-head CI after documentation updates remains mandatory. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, sections 127–128 (26 December 2026)

Section 127 now proves the six subsection (2) Premier function classes form a closed, distinct catalogue, while retaining the general constitutional/statutory source requirement and referendum compliance. Section 128 retains the full Schedule 3 Part A provincial-legislature process and now tests the vacancy-election deadline: day 30 valid, day 31 invalid, and absence of a Chief Justice-determined date invalid. All 11 audit and queue rows are synchronised (audit 51377d5d8f4893a73c4fcd5e86d0ee2769ff8d39; queue 1bd605f4e465eab7ea38cfda966227424c8074a8). Code commit e13eaf9332261921eb0d17e1885db75f3e1b62ef; exact-head CI after documentation updates remains pending. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, section 135 (26 December 2026)

Section 135 now binds each commenced MEC to a valid Schedule 2 oath event for the provincial Executive Council member office category. The event binds the executive-office commitment record, oath/affirmation form and administering authority; a Boolean assertion alone is insufficient. The precondition applies before an MEC begins performing functions, while a not-yet-started member need not already have taken the oath. An invalid-administering-authority countermodel is included. The Section 135 audit and queue rows are synchronised (audit 97279d390b505fd0ba815e0f6ef3172348d81d0a; queue d8f26115fe25efcb9cb91a6d6962593a4d6f7704). Code commits 8b4b0d9079305f5c09055822a27052bccba8e9e5 and ab943f3b71ad8f581adc0285e97a9bca865efee7; exact-head CI after documentation updates remains mandatory. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 127/128 verification note — 26 December 2026

The first Section 127–128 build failed on the day-30 Schedule 3 equality and the Premier function catalogue reference (workflow 51956939583, audit/queue head 1bd605f4e465eab7ea38cfda966227424c8074a8). Both are corrected in code commit edcc1c1a5158cbd59fa14ac90ef3ba0e9c2a9568. Exact-head CI after documentation synchronisation remains mandatory.

## Latest sequential work — Chapter 6, sections 132–136 (26 December 2026)

The Executive Council model now enforces portfolio assignment per MEC, and Section 136's ethics-code compliance and prohibitions are enforced per member as well as at council level. A council-level Boolean cannot conceal an unassigned MEC or a member undertaking other paid work. The model retains the five-to-ten MEC bounds, legislature membership and Premier appointment, dismissal, collective and individual accountability, conditional provincial-constitution compliance, continuity until the next Premier assumes office, and oath-before-functions timing. Section 135 binds each commenced MEC to a valid Schedule 2 event for the correct office category and administering authority. A member-level oath-authority countermodel, unassigned-MEC countermodel and paid-work countermodel are included. Audit/queue rows are synchronised (audit 90f2445b9b04979b6f238533b223d8b361f4870d; queue fb82dbce510d797ea143392c9a4157e533cdfad0). Code commits 8b4b0d9079305f5c09055822a27052bccba8e9e5, ab943f3b71ad8f581adc0285e97a9bca865efee7, 6d3c781d0bd2fe7f7bf235488d8025ec0d079de0 and 5d3e8d5789ead562d1b9151c09b048af105d53f7; exact-head CI after documentation updates remains mandatory. Status remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Chapter 6, sections 137–145 (26 December 2026)

Sections 137–138 bind transfer/assignment source and recipient identifiers to actual Executive Council membership. Section 139 now represents the five distinct subsection (1)(b) purposes, the extent-necessary limit, three-recipient notice obligations and separate 14-/7-day deadlines, conditional dissolution effect after the 14-day set-aside window, mandatory budget approval without automatic dissolution, recovery-plan routes, national substitution and permissive regulation. Sections 140–145 have been re-audited for written/countersigned decisions, public subordinate instruments, no-confidence vote thresholds and consequences, provincial constitution adoption/content/competence, both certification requirements, assent/signature, Gazette publication, commencement and safekeeping. The Section 145 date model prevents a specified commencement date from preceding publication.

The Chapter 6 audit now contains 288 clause records; every referenced Lean declaration resolves in the repository's Lean sources, and all 288 audit declarations match the remediation queue. Latest exact-head Lean CI for commit 425630333655b1ee7c006f6209bd2457bd0eff8c is still pending; do not mark Chapter 6 verified until it passes. Chapter 6 remains PARTIAL / HISTORICAL_SOURCE_ONLY for current-law reconciliation, evidence-dependent facts, doctrinal interpretation and independent legal review.

## Section 146(5)–(6) legal-model correction — 26 December 2026

The Section 146 model previously applied the subsection (6) NCOP approval condition to provincial legislation prevailing under subsection (5). This was corrected. Provincial precedence now follows only when neither subsection (2) nor (3) substantive ground applies. The NCOP approval/deemed-approval condition applies to national delegated legislation made under an Act where it would otherwise prevail; it does not gate provincial precedence or primary Acts merely because they are Acts. A no-precedence state is represented when a substantive national ground applies but the delegated national instrument lacks approval/deemed approval. The affected audit and queue rows are synchronised (audit 2b9a30f8c42a456a97073760ece9ebc40e59b64b; queue 2cd7457c96106853a62f56bbd983214b47dfaf8a). Exact-head Lean CI for d30937058fc5b16a459414d925eb7916472659c3 remains pending.

## Section 139 amendment-baseline compatibility note — 26 December 2026

The Lean build completed across all 37 targets after the Section 139 and Section 146 changes. The workflow then failed at the amendment-baseline marker check because the corrected dissolution theorem had been renamed. The historic theorem name has been restored as an alias to the corrected result, which still permits set-aside within 14 days and requires all three notice recipients. Commit edf4aae8a0ea141b232b3bb5ac23f243fe52d0cd; exact-head CI remains pending.


## Latest sequential work — Chapter 7, Sections 155–161 (26 December 2026)

Sections 155–156 retain distinct national/provincial municipal-establishment and capacity-assignment rules. Section 156's assignment consequence now expressly requires both spheres' agreement, the agreement's conditions and assignment by both governments when all three constitutional predicates are met; the no-capacity countermodel remains outside that trigger. Section 160 distinguishes majority quorum, ordinary majority of votes cast, alternative constitutional/national thresholds and the special majority-of-all-members rule for by-laws; non-delegability does not itself change the voting threshold. Section 161's unnumbered source span U062 distinguishes the Constitution's permissive national-framework rule from the bounded statutory minimum/interim default in Municipal Structures Act 117 of 1998 s 28. The source register now traces both layers; provincial enactment/current-validity facts remain open.

The first Section 155–156/160 build exposed proof projection, field-name, record-syntax and tactic errors. The corrected code commit 28f55e1291b2bf1a8cbd02c28220d5fd26efc8bb passed exact-head Lean workflow 51971957684. U062 register refinement 37d7e17ffdb04310ea14187d82b65a0b93546106 and subsequent documentation commits are awaiting their own exact-head workflow. The next sequential target is Section 165. Sections 151–164 remain PARTIAL / HISTORICAL_SOURCE_ONLY where current law, statutory implementation, evidence and doctrinal interpretation are not established.


## Latest sequential work — Chapter 8, Sections 165–166 (26 December 2026)

Section 165 now separates the non-interference prohibition by actor; the positive State duty by its two means and five ends; the binding effect of orders by recipient class; and the Chief Justice's headship, establishment/monitoring responsibilities and all-courts scope. An accessibility-omission countermodel guards subsection (4). The first audit validator run rejected structure-field references as unresolvable audit declarations; the audit/queue now reference the JudicialAuthority type and theorem anchors instead. Section 166 preserves five source-enumerated court categories while separately modelling the statutory high-court-of-appeal route in paragraph (c) and the residual Act-established/recognised route in paragraph (e), including the distinction that similar status is an inclusive example rather than a universal residual-court condition.

Section 165 code commit 32d03530963b6b6bfd0177b81eb1965a9c231d5a compiled successfully; the validator-resolvable audit/queue repair is recorded in commits e01a57a110966b98572fe61e3f1816f295af582c and 618e92207357bde1c6de4148d5de49482b22698f. Section 166 code commit c7d18242fca93c778aec68713ecdd2a97c75ff3e; audit 256a1db25ea55eb03d50fdae3a3544a533b37849; queue 71534f49325c1394a9e46473f77526b05274a85e. Exact-head verification of the combined Section 165–166 code, audit, queue and documentation head remains pending. The next sequential target is Section 167. Both sections remain PARTIAL / HISTORICAL_SOURCE_ONLY for institutional status, statutory implementation, factual application, current-law and doctrinal review.


## Latest sequential work — Chapter 8, Sections 167–172 (26 December 2026)

Sections 167–168 now distinguish court composition, hearing thresholds, constitutional and non-constitutional jurisdiction, exclusive powers, finality, invalidity confirmation, direct access/appeal, SCA appellate jurisdiction, labour/competition exclusions and statutory referral. Section 169 follows the enacted Seventeenth Amendment Act 72 of 2013 s 5 wording for Division seats and jurisdiction allocation while preserving the pinned consolidated source transcription and recording the transcription discrepancy. The model separately captures the mandatory Judge President, permissive Deputy Judges President and nationally determined judicial complement. Section 170 now models all courts outside sections 167–169 and the two lower-status court prohibitions; U074 is synchronised. Section 171 retains both national-legislation rules. Section 172 now distinguishes mandatory invalidity, discretionary remedies, unspecified suspension period/conditions, superior-court validity-order permission, mandatory referral legislation, actual referral, optional interim relief/adjournment and direct appeal/application by sufficient-interest applicants.

Exact-head workflow 51974983801 passed all 37 Lean targets and repository integrity checks on commit 7c349f89e95696cbe112be0ea0eafbf47bb604ca. The current documentation updates are subsequent commits and require their own exact-head CI. Canonical coverage remains 630 MODELLED, 990 PARTIAL and 80 UNASSESSED; these refinements do not upgrade clauses to COMPLETE or CURRENT-LAW-RECONCILED. The next sequential target is Section 174.

## Latest sequential work — Section 174 (26 December 2026)

Section 174's appointment model was reviewed against the pinned consolidated source. The JSC's Constitutional Court nominee list is now constrained arithmetically to exactly three more names than appointments to be made, with arbitrary-count and boundary witnesses. Senior judicial appointments now have a separate model explicitly identifying the President's capacity as head of the national executive and distinguishing the JSC-plus-party-leader route for the Chief Justice/Deputy Chief Justice from the JSC-only route for SCA leadership. Existing conditional supplementation, qualification/citizenship, representivity consideration, other-court JSC advice, fair-process legislation and Schedule 2 oath rules remain represented.

The Section 174(3) and 174(4)(a) audit/remediation rows were synchronised. The eight Section 174 audit records remain PARTIAL / HISTORICAL_SOURCE_ONLY. This is not current-law reconciliation or proof of actual appointments/consultations. Code commit `edd3ca016a38ef2dd3b129df7fe110f241b94382`; audit `516007959842a5978c2ac8db6cfbf36befc00a37`; queue `d7ce81db2fbb05413a003d80597dbd3c0eaa4323`. Exact-head CI is pending (workflow 51976751613 queued at time of recording). Next sequential target: Section 175.

## Section 175 and Section 177 follow-up — 26 December 2026

Section 175(1) now models the President's power as permissive rather than mandatory. The field name explicitly denotes authority; the validity condition applies vacancy/absence, justice Cabinet member recommendation and Chief Justice concurrence only when an acting senior-court appointment occurs. A positive no-exercise witness and a negative no-vacancy witness were added. Section 174(4) eligibility remains confined to an acting Deputy Chief Justice. The other-court acting-judge route remains a mandatory ministerial appointment after senior-judge consultation. Section 175(1) audit/remediation rows were synchronised and remain PARTIAL / HISTORICAL_SOURCE_ONLY.

The Section 174/175 build sequence also exposed two Section 177 proof scripts that invoked unavailable `norm_num`; `decide` was not suitable because the structure contains Prop-valued fields. Both were repaired with explicit simplification of the concrete witnesses. The exact-head Lean workflow after all current code, audit, queue and documentation updates is pending. Section 177 itself remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Latest sequential work — Sections 176 and 178 (26 December 2026)

Section 176 retains the earlier-of-12-years-or-age-70 Constitutional Court tenure rule, non-renewability, statutory extension exception, statutory discharge rule for other judges, and non-reduction protection. The latter now has positive and negative witnesses, with the clause audit/remediation row synchronised.

Section 178 has been reviewed across membership, professional nominations, tenure, powers, non-appointment business, advisory authority, majority decisions and both alternate regimes. Subsection (1)(d)'s justice Cabinet member alternate is now explicitly modelled as designated by that Cabinet member and distinct from subsection (8). Subsection (1)(k)'s Division-specific participation requires the Judge President and Premier or their respective alternates; designation is conditional on an alternate being used, not an unconditional requirement to appoint both alternates. The Section 178(1)(d) and (k) audit/queue rows were synchronised. All relevant records remain PARTIAL / HISTORICAL_SOURCE_ONLY; concrete membership, meeting attendance, designations and current statutory arrangements remain external.

Exact-head CI for the latest code/audit/queue/documentation head is pending. Next sequential target: Section 179, including the NDPP appointment and prosecutorial policy, independence, jurisdiction, review and consultation rules.

## Section 176/178 refinements — 26 December 2026

Section 176(3) has explicit compliant and noncompliant witnesses for judicial remuneration non-reduction, with the clause audit/queue synchronised.

Section 178(1)(d) now explicitly models the justice Cabinet member's alternate as designated by that Cabinet member and disallows simultaneous membership by principal and alternate. Section 178(1)(k) now conditions the participation and designation rules on a Division-specific matter and on an alternate actually being used; it does not require both alternates unconditionally. The two clause audit/queue rows were updated. A CI-detected membership theorem projection error was corrected in commit `1061ed8fe8df734f66949b32ede05582bdee1d0e`; exact-head verification is pending.

## Section 179 follow-up — 26 December 2026

Section 179(1)(a) now explicitly models the President's appointment of the NDPP in the capacity of head of the national executive, with a separate positive/negative witness pair. Section 179(5)(d) now has a witness that review is discretionary and need not occur in every case, plus a countermodel rejecting omission of representations from another party the NDPP considers relevant. The corresponding 179(1.1) and 179(5.4) audit/remediation rows are synchronised. Existing policy/directive duties, process observance, intervention discretion, review consultation, statutory jurisdiction allocation, independence and ministerial final responsibility remain represented. All Section 179 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Exact-head CI is pending. Next target: Section 180.

## Section 180 and Chapter 8 frontier — 26 December 2026

Section 180's residual legislative competence is now expressed as an exact equivalence: the subject must concern administration of justice and must not be dealt with in the Constitution. The model separately records whether legislation is actually enacted. Positive and negative witnesses distinguish unused legislative permission from a claimed residual power over a subject already addressed by the Constitution. The listed examples—judicial training, complaints procedures and non-judicial participation in decisions—remain permissive and non-exhaustive. The Section 180(1) audit/remediation row is synchronised.

The canonical Section 165–180 Chapter 8 sequence has been reviewed. This is a modelling milestone, not a legal-completion claim: the records remain PARTIAL / HISTORICAL_SOURCE_ONLY pending authoritative current-law reconciliation, evidence-dependent application, statutory and amendment/commencement checks, doctrinal review and independent legal review. Exact-head CI is pending. Next target: Chapter 9, Section 181.

## Chapter 9 Section 181 and Section 184 follow-up — 26 December 2026

Section 181's common guarantees are now quantified over all six constitutional institution types through AllInstitutionalIndependence; a universal theorem applies the compliance predicate to any institution. A consistency witness demonstrates the model is satisfiable, while existing countermodels independently reject omitted effectiveness protection and interference by either persons or organs of state. Section 181(2)–(5) audit/remediation rows are synchronised. The witness is not evidence that current institutions comply in practice.

CI also identified a Section 184 annual-information theorem with an over-deep conjunction projection and a nested request validity predicate omitted from a simplification proof. Both have been corrected. Exact-head verification is pending.

## Section 182 follow-up — 26 December 2026

The Public Protector's three primary powers under section 182(1) are now expressly conditioned on regulation by national legislation. This closes a gap in the prior model, which had represented the powers themselves and additional statutory powers but omitted the subsection (1) regulatory condition. A negative witness rejects the powers' claimed availability without the required statutory regulation; the existing no-exercise witness preserves the distinction between possessing a power and exercising it. Section 182(1), (1.1)–(1.3) audit/queue rows are synchronised. Exact-head CI is pending.

## Section 184 follow-up — 26 December 2026

The Human Rights Commission's subsection (2) powers are now constrained by both express constitutional qualifications: they must be regulated by national legislation and be necessary to perform the Commission's functions. A theorem extracts both conditions; separate negative witnesses reject missing regulation and missing functional necessity. The existing no-exercise witness remains, because possessing a power does not compel its exercise in every case. Section 184(2), (2.1)–(2.4) audit/remediation rows are synchronised. Current statutory content and concrete necessity assessments remain external. Exact-head CI pending.

## Sections 185–187 follow-up — 26 December 2026

Section 185 now has negative witnesses for the absence of national-legislation regulation and functional necessity of the CRL Commission's seven powers; its no-exercise witness remains. Section 186 has a compliant witness and separate countermodels for missing broad community representation and missing broad gender reflection. The model does not invent a numerical quota for 'broadly'. Section 187 now has negative witnesses for missing regulation and functional necessity of the Gender Equality Commission's powers, while preserving its no-exercise and missing-monitoring countermodels. The affected audit/queue rows are synchronised.

The Section 182 statutory-regulation field shifted the conjunction projections for judicial-decision exclusion and accessibility/public-report guarantees; those proofs have been repaired. Exact-head CI pending.


## Section 230 / 230A — provincial and municipal borrowing model refinement

Section 230 distinguishes an actual provincial loan from the permission to borrow, and distinguishes enactment of enabling national legislation from the FFC recommendation-consideration trigger. The latter applies only where legislation is enacted and recommendations have been made. Current-expenditure loans are constrained to bridging purposes during a fiscal year; capital loans do not inherit that restriction.

Section 230A additionally makes explicit that an actual municipal loan is for the municipality, and that an actual future-Council commitment is exercised in the Council's legislative and executive authority. Such a commitment remains limited to securing municipal loans or investments and compliance with national legislation. The added predicates are conditional on actual borrowing or commitment; unused permissions remain valid. Positive extraction theorems and isolated countermodels document both boundaries. The existing future-Council extraction theorem has been updated to expose the additional authority-capacity conjunct.

These are source-bounded model claims, not current-law or factual findings. National legislation, actual loan terms and purpose, FFC recommendations and consideration records, commencement/current-law reconciliation, precedent and independent legal review remain external.

## Section 84/85 — Chonco bounded interpretive integration

The Section 84 general-power predicate represents both express constitutional/statutory entrustment and the narrow auxiliary-power route: a function assigned by the Constitution or legislation plus reasonable necessity to fulfil that function. Separate countermodels reject necessity without assignment and assignment without reasonable necessity. The Head-of-State and head-of-national-executive dimensions remain distinct and optional.

Chonco [2009] ZACC 25 is integrated at proposition level. Its Section 84(2)(j) doctrine distinguishes no entitlement to a pardon outcome from the right to a rational, good-faith, lawful, diligent and timely decision; preserves the President's sole final responsibility; and treats preparatory assistance as auxiliary, non-binding and bypassable. Section 84 and Section 85 functionary modes are represented as distinct. This is not full judgment formalisation or current-law certification.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–91 are MODELLED at source-bounded textual scope. Section 91's Cabinet composition, appointment/assignment/dismissal, Deputy President eligibility and assistance, leader-of-government-business condition, and Minister-count constraints are supported by complementary formal structures, positive witnesses, countermodels and extraction theorems. Chapter 5 stands at 51 MODELLED / 46 PARTIAL. The next canonical target is Section 92.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–92 are MODELLED at source-bounded textual scope. Section 92's conditional assignment-responsibility duties, independent collective/individual accountability, constitutional-conduct duty and full/regular reporting obligations are covered by explicit predicates, projections, positive witnesses and omission countermodels. Chapter 5 stands at 56 MODELLED / 41 PARTIAL. The next canonical target is Section 93.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–93 are MODELLED at source-bounded textual scope. Section 93's appointment/dismissal authority, conditional assistance duty, Assembly/outside-Assembly count boundaries and conditional parliamentary accountability are captured by an explicit predicate, parent-level projection, positive witnesses and countermodels. Chapter 5 stands at 60 MODELLED / 37 PARTIAL. The next canonical target is Section 94.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–94 are MODELLED at source-bounded textual scope. Section 94's post-election continuity duty is represented across all four officeholder categories, with a positive witness, endpoint and no-election boundaries, and an early-cessation countermodel. Chapter 5 stands at 61 MODELLED / 36 PARTIAL. The next canonical target is Section 95.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–95 are MODELLED at source-bounded textual scope. Section 95's oath/affirmation requirement is tied to the office-specific Schedule 2 commitments and administering rules, with both forms witnessed and a prior-completion countermodel. Chapter 5 stands at 62 MODELLED / 35 PARTIAL. The next canonical target is Section 96.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–96 are MODELLED at source-bounded textual scope. Section 96's subject scope, statutory ethics-code requirement and independent prohibitions are represented, including all four uses of position/entrusted information to enrich oneself or improperly benefit another. Chapter 5 stands at 67 MODELLED / 30 PARTIAL. The next canonical target is Section 97.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–97 are MODELLED at source-bounded textual scope. Section 97's two transfer routes, source/recipient conditions, proclamation requirement and permissive non-exercise boundary are represented explicitly. Chapter 5 stands at 70 MODELLED / 27 PARTIAL. The next canonical target is Section 98.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–98 are MODELLED at source-bounded textual scope. Section 98's source/recipient identity, absence/inability triggers, Cabinet-recipient requirement and permissive non-exercise boundary are represented explicitly. Chapter 5 stands at 71 MODELLED / 26 PARTIAL. The next canonical target is Section 99.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## Chapter 5 sequential close-out position — 27 December 2026

Sections 83–99 are MODELLED at source-bounded textual scope. Section 99's recipient classes, Act-based subject matter, agreement, statutory consistency, presidential proclamation and permissive non-exercise boundary are represented explicitly. Chapter 5 stands at 75 MODELLED / 22 PARTIAL. The next canonical target is Section 100.

The overall project is not yet a complete formalisation of the Constitution. The remaining partial/unassessed clause inventory, historical-source-only limitation, amendment and commencement reconciliation, current-law verification, schedules/annexures, applicable legislation, precedent coverage and independent legal review remain open. The formal model does not determine factual compliance or legal outcomes in particular disputes.

## 27 December 2026 — Section 100 intervention formalisation in progress

Section 100 remains PARTIAL pending a complete clause-by-clause close-out. Its current Lean model already represents the source-bound provincial executive failure, the constitutional/legislative obligation source, appropriate intervention steps, directive description, the four enumerated assumption grounds and necessity, the conditional 14-day NCOP notice, the 180-day approval/disapproval termination rules, regular NCOP review, the separate permissive recommendation power, and permissive national process regulation. This pass adds an explicit intervention-authority wrapper (non-exercise remains valid), positive witnesses for each of the four subsection (1)(b) grounds, a countermodel for an unsatisfied selected ground, the inclusive day-14 notice boundary and a day-15 countermodel, and an explicit directive-description projection. The model remains HISTORICAL_SOURCE_ONLY; the evidence for an actual provincial failure, the existence/content of the obligation, the appropriateness/necessity of steps, real notice and NCOP decisions, enabling legislation and current-law/precedent analysis remain external.

Chapter 5 remains at 75 MODELLED / 22 PARTIAL; no coverage promotion is claimed yet. The next sequential target after Section 100 is Section 101. The Section 97 witness-order regression has been corrected by moving its existing route-specific witnesses ahead of dependent declarations; exact-head CI is pending.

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


## 27 December 2026 — sequential continuation status

- Sections 125, 126 and 127 are closed at clause level. Section 127 passed exact-head workflow 52132037862: all 37 Lean targets and repository guards passed.
- Chapter 6: 161 MODELLED / 127 PARTIAL of 288 numbered clauses. Canonical numbered corpus: 959 MODELLED / 620 PARTIAL of 1,579. Semantic register: 1,000 MODELLED / 620 PARTIAL / 80 UNASSESSED of 1,700.
- Section 128 is the active provision. Its model now explicitly includes the source's candidate-category requirement (woman or man) as distinct from election from among provincial legislature members. The three Section 128 audit records remain PARTIAL until clause-specific proof coverage, audit/queue parity and exact-head CI are complete.
- All classifications remain HISTORICAL_SOURCE_ONLY. Current-law, amendment/commencement, evidential application, interpretation and independent legal review remain separate gates.


## 27 December 2026 — Sections 125–130 verified

- Sections 125–130 are closed at clause level. Section 130 passed exact-head workflow 9273 / run 52135556673, with all 37 Lean targets and repository guards passing.
- Chapter 6: 172 MODELLED / 116 PARTIAL of 288 numbered clauses. Canonical numbered corpus: 970 MODELLED / 609 PARTIAL of 1,579. Semantic register: 1,011 MODELLED / 609 PARTIAL / 80 UNASSESSED of 1,700.
- Section 131 is active. Its audit records remain PARTIAL pending clause-specific proof review and exact-head CI.
- Formalisation remains source-bounded and HISTORICAL_SOURCE_ONLY. Six source-heading defects, 80 unassessed semantic records, remaining partial clause records, amendment/commencement concordance and independent legal review remain open.
