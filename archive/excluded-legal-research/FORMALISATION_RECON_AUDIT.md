# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

Preserved for provenance only; not an admissible source, active model, ontology mapping, proof premise, CI input or completion criterion.

Original path: `lean/FORMALISATION_RECON_AUDIT.md`.

---

# Formalisation reconnaissance and first-pass audit

**Audit date:** 22 December 2026  
**Audited branch:** `master`  
**Initial audited commit:** `e3961608af0114ce863e04ced78d61a53434ce60`  
**Documentation follow-up:** 22 December 2026; see the latest repository commit and `PROGRESS.md`.  
**Scope:** repository architecture, source provenance, formal model shape, clause and schedule coverage, ontology mappings, validators, proof trust and CI. This is a reconnaissance report, not yet a clause-by-clause legal correctness audit.

## Executive assessment

The repository has a disciplined audit vocabulary and unusually explicit limitations. Its source inventory, amendment replay, Lean build, and machine-readable ledgers are substantial. The principal risk is not compilation failure. It is the gap between **a declaration being present and verified**, and **the declaration faithfully encoding the complete constitutional rule**.

The current system is best described as a source-traceable, partially formalised constitutional model with selected machine-checked deductions. It is not yet a complete formal semantics of the Constitution, nor a fully reconciled current-law model. The project documentation generally says this correctly; this audit tests whether the controls enforce the same distinction.

### Unnumbered source-marker reconciliation

- A direct scan of the 14 pinned English Markdown files found three explicit `unnumbered` markers. The register had omitted all three: the Section 1 opening operative span, Section 24(1)'s introductory rights span and Section 38(1)'s opening standing/remedy span.
- Added records U122–U124 with their exact source spans and existing model links. The register now contains 124 contiguous records; model-scope-reconciled records increase from 41 to 44.
- Strengthened `check-unnumbered-text-register.py` to scan every English Markdown source file and fail if any explicit unnumbered marker is not covered by a register record. This closes a source-inventory omission, not the legal/semantic review of the affected provisions.

## Verified baseline

- The formalisation comprises 17 Lean source files. A static inventory of the current tree found 668 structures, 163 inductive declarations, 830 definitions and 1,191 theorem declarations. These are source counts, not measures of legal coverage or proof depth.
- The clause register contains 1,700 clause/text records: 64 `MODELLED`, 1,556 `PARTIAL` and 80 `UNASSESSED`. The 243 section-heading records are separately `UNASSESSED`.
- The fourteen chapter audits cover 1,579 numbered source spans: 24 `MODELLED` and 1,555 `PARTIAL`. The 124 unnumbered source spans are separately classified. The Preamble has a distinct 11-record audit and is not included in the 1,700 clause/text total.
- The English source baseline consists of 33 pinned Markdown files at baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`. It is a historical edition, not a current consolidated text. The edition's own note lists amendments only through the Seventeenth Amendment.
- The amendment replay contains 101 effects across eighteen enacted amendment Acts. The Eighteenth Amendment commencement question remains expressly disputed; the replay provisionally uses 26 June 2026 while preserving the 26 March 2026 signature/Justice-index discrepancy.
- The ontology contains 30 entity concepts and 22 relationships. Its mapping register has 68 artifact mappings, including 18 declaration-linked mappings.
- Full Lean CI, including the source-marker, unnumbered-register, clause-coverage, report-generation and remediation-queue guards, passed on commit `4d8a48c2627f1eb3207cc5963ecb63a59c1f6c17` (run [51176653090](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51176653090)). The paired deployment pre-check passed (run [51176654049](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51176654049)); the actual deployment job was skipped. The successful run includes the Section 24, 37–39, Section 23 guard and 124-record source-marker changes.

### Sections 13, 15, 17 — finite catalogue integrity

- **Section 13:** each of the three source prohibition categories now maps to its own universal person-level predicate; the theorem covers every constructor and the list is duplicate-free.
- **Section 15(1):** each of the five source freedoms now maps to its own universal person-level predicate; the theorem covers every constructor and the list is duplicate-free.
- **Section 17:** the four-activity catalogue is now proved duplicate-free and exhaustive relative to the four-constructor activity type. The person-level right remains conditional on peaceful and unarmed exercise, and each selected activity is independent of the other three.
- CI theorem-dependency guards now enforce the Section 13, 15 and 17 proofs. These proofs establish catalogue-to-model integrity, not the legal boundaries or factual satisfaction of the rights.

### Sections 13 and 15 — category-to-entitlement reconciliation

- **Section 13:** the three prohibition categories (slavery, servitude and forced labour) were listed and individually universally quantified, but the source catalogue was not connected by a single constructor-to-predicate mapping. Added `Section13UniversalProhibitions.includedProhibition`, a theorem covering every listed category and a duplicate-free catalogue proof. Updated unnumbered record U006 and the review log.
- **Section 15(1):** added the corresponding constructor-to-predicate mapping for conscience, religion, thought, belief and opinion, a universal coverage theorem and a duplicate-free catalogue proof. Updated the clause audit and review log.
- Both changes close source-catalogue traceability gaps, not substantive doctrinal questions. The boundaries of the protected categories, statutory effects, limitations and fact-specific applications remain open.

### Section 15 — constructor-to-entitlement reconciliation

- Section 15(1) already had five separate universal person-indexed freedoms and one theorem per freedom, but the five-constructor source catalogue was not formally connected to those five predicates. Added `Section15UniversalFreedoms.includedFreedom`, a theorem that every catalogue constructor maps to a universally held freedom, and a duplicate-free proof for the catalogue.
- The mapping deliberately treats the five named freedoms as express inclusions, not an exhaustive definition of every protected conscience/religion interest.
- Section 15(2) remains a permissive institutional-observance rule with all three cumulative conditions. Section 15(3)(a)(i)–(ii) remains two distinct legislative-recognition permissions, both subject to the consistency rule in section 15(3)(b). No statutory validity or factual observance conclusion is inferred.

### Sections 23, 25, 28 and 35 — finite catalogue integrity

- **Section 23:** all ten LabourRight constructors are now represented exactly once in the source catalogue.
- **Section 25(3):** all five CompensationCircumstance constructors are represented exactly once. This is a source-list integrity result; it does not make every factor relevant in every expropriation.
- **Section 28(1):** the thirteen child-right constructors are proved completely represented by the source list, complementing the existing cardinality and duplicate-free theorem.
- **Section 35:** the twelve arrested/detained right categories and seventeen fair-trial right categories are each proved duplicate-free and exhaustive relative to their respective inductive types. The separate procedural-stage partition and holder-class model remain intact.
- The new proof anchors are enforced by the theorem-dependency guard and traced in the Chapter 2 clause audit and review log. They establish source-catalogue consistency, not substantive doctrinal completeness.

### Sections 12 and 14 — finite catalogue integrity

- **Section 12(1):** the five Freedom and Security protections now have duplicate-free and constructor-exhaustive catalogue proofs.
- **Section 12(2):** the three Bodily and Psychological Integrity guarantees now have the same checks. The distinct parent-right mapping remains unchanged.
- **Section 14:** the four listed privacy protections now have duplicate-free and constructor-exhaustive proofs, alongside the existing mapping to the privacy umbrella right and universal person-level entitlements.
- The Section 12 and 14 catalogue proofs are enforced by the theorem-dependency guard. These proofs verify that the finite source lists and Lean inductive types agree; they do not make the lists exhaustive of the broader constitutional rights or resolve doctrine.

### Finite catalogue proof coverage — Sections 13, 15–17 and 19

The finite source catalogues in these sections now have stronger machine-checked integrity controls:

- Section 13: three prohibition constructors; duplicate-free list; every constructor listed; each maps to a universal person-level prohibition.
- Section 15(1): five freedom constructors; duplicate-free list; every constructor listed; each maps to a universal person-level freedom.
- Section 16(1): five expression-form constructors; duplicate-free list; every constructor listed; each maps to a universal person-level entitlement. The list remains an inclusion catalogue, not an exhaustive definition of expression.
- Section 17: four activity constructors; duplicate-free list; every constructor listed; exercise remains conditional on peacefulness and being unarmed.
- Section 19(1): three political-choice activity constructors; duplicate-free list; every constructor listed; citizen-only holder scope is retained.

The theorem-dependency guard checks these anchors in `Rights/Detailed.lean`, where the declarations actually reside. This followed CI failures that exposed stale module assignments in the guard and an overwritten U006 anchor list. Those controls were corrected; the original three Section 13 individual theorem anchors were restored alongside the new mapping proofs. The clause-audit guard also caught missing section-level disclosure on the parent rows for Sections 16 and 19; that disclosure is now restored. These corrections are included in the successful full Lean run `51176653090` on commit `4d8a48c`; the build and configured guards are green, while substantive legal review remains open.

### Clause remediation queue parity — all 13 chapter audits

The canonical `CLAUSE_REMEDIATION_QUEUE.tsv` had drifted from the chapter audits after earlier model and audit-row changes. A full key-based comparison across all thirteen chapter audit files found 1,555 PARTIAL source rows and 1,555 queue rows. It found no missing rows, no extra rows and no declaration/gap/currency trace drift after reconciliation. The 226 affected queue rows were refreshed from their canonical audit entries. This establishes inventory parity only: all 1,555 queue items remain open unless their own work status says otherwise, and no legal-semantic completion is inferred.

## Findings

### F-01 — Source corpus and legal authority are distinct layers

**Severity: High — provenance and temporal correctness**

The source manifest pins the historical English Markdown corpus, not the signed constitutional instrument, all eighteen Amendment Acts, commencement proclamations, errata, or judgments. Those primary materials are cited in separate registers, but the manifest does not yet provide a cryptographic provenance record for the full legal source chain.

The corpus itself contains known numbering/heading defects and separately identified source gaps. Section 226 is not missing: its eight operative clause spans are present under an unnumbered title and are mapped in the Chapter 13 audit. The section 95, 146 and 226 defects concern heading punctuation/numbering, not absent operative text. The corpus also predates the Eighteenth Amendment. These are reasons to keep its historical identity explicit and ensure that every current-law proposition is reconstructed from the relevant primary instruments.

**Required treatment:** maintain the historical corpus unchanged; add a separate source-artifact manifest for amendment Acts, proclamations, errata and relied-upon judgments, with issuer, instrument/citation, date, official URL, retrieval metadata and content hash. Do not describe the historical English snapshot as the current Constitution.

### F-02 — The Lean model mixes normative rules with proposition-bearing records

**Severity: High — semantic fidelity**

Many structures use `Prop`-valued fields and define a `.valid` or `.compliant` predicate as a conjunction of those fields. Theorems then project one or more fields from that conjunction. Examples include `NationalAssemblyMandate` in `Parliament.lean` and `Section12UniversalGuarantees` in `Rights/Detailed.lean`.

This is a legitimate representation for assumptions, evidence, open-textured assessments and externally established facts. The Section 7 evidence record has since been renamed/refined as `Section7DutyEvidenceAssessment`: its evidence-soundness implication is explicit and does not purport to decide applicability or discharge. The broader finding remains: proposition-bearing records and projection theorems must not be mistaken for independent derivations of legal conclusions. It is not sufficient on its own for determinate constitutional rules. A theorem that extracts `representsPeople` from a record's `valid` field proves the record's internal conjunction; it does not independently derive that proposition from constitutional conditions.

**Required treatment:** classify each model field as one of (a) source-text data, (b) legal rule/constraint, (c) interpretive premise, (d) factual/evidential input, or (e) assessment outcome. For determinate rules, encode the constraint as a function/predicate over typed inputs rather than merely storing the desired conclusion as an unconstrained `Prop` field. Retain `Prop` inputs where the legal question is genuinely external or evaluative. Do not perform a blanket rewrite.

### F-03 — Coverage validators establish register integrity, not legal-semantic correctness

**Severity: High — assurance boundary**

The clause pipeline provides valuable controls: source line bounds, uniqueness of source spans, correspondence between the generated register and chapter audits, declaration-name presence, and explicit status totals. The chapter audit prose also records unresolved gaps.

However, a validator can confirm that a named Lean declaration exists without establishing that its type captures every actor, modality, trigger, qualification, exception, consequence and cross-reference in the source clause. The ontology validator similarly checks identifier parity, paths and the presence of ontology identifiers in mapped source files; it does not prove semantic implementation of those concepts.

The exact expected counts (including 1,579 numbered audit rows, 124 unnumbered spans and the 64/1,556/80 semantic totals) are hard-coded. This is a useful regression lock for the present baseline, but it makes register evolution depend on coordinated validator edits and is not a substitute for source-derived completeness.

**Required treatment:** preserve the integrity checks, but add a semantic audit schema that records the source-derived rule components and maps each component to a specific declaration or explicit external input. Add negative tests for omitted conditions and deliberately weakened predicates. A declaration-name match must never automatically promote a clause.

### F-04 — Clause-path inference remains an editorial dependency

**Severity: Medium — source indexing**

The clause generator infers clause paths from Markdown list indentation. Its own comments say those paths require editorial validation. The validators establish source-span bounds and register correspondence, but a line-range match does not itself prove that a nested paragraph or subparagraph has been assigned the correct legal parent.

**Required treatment:** use the constitutional provision identity as the canonical legal key; retain inferred clause paths as navigation metadata until editorially checked. Add explicit boundary review for nested lists, tables, unnumbered operative text and numbering restarts.

### F-05 — Temporal state is recorded, but not yet a general date-indexed semantics

**Severity: High — historical/current-law separation**

The amendment replay is a major improvement and preserves instrument-level effects. However, the replay is primarily a register of textual effects with date strings and instrument-specific Lean structures. It is not yet a general model that answers, for an arbitrary provision and date, which wording and legal effect applies after insertion, substitution, repeal, delayed commencement and savings.

The Eighteenth Amendment demonstrates why this matters: the amended twelve-language list is represented in the main Lean model, while the historical corpus contains eleven languages and the commencement date remains disputed. That is appropriate for a current baseline only if time-sensitive queries cannot silently treat the amended wording as operative before its commencement.

**Required treatment:** introduce a provision-version/temporal-state layer after the source and semantic audits establish stable provision identities. Keep commencement disputes as explicit alternative or unresolved states; do not collapse them into a single unqualified date.

### F-06 — Ontology mapping is a useful index, not yet a declaration-level semantic map

**Severity: Medium — conceptual consistency**

The ontology establishes a coherent vocabulary and useful distinctions between source, law, interpretation, evidence, model and proof. Its validator checks term/relationship parity and ensures required artifacts are mapped. For `DECLARATION_LINKED` rows, it checks that ontology identifiers occur in the source file. That is a lightweight textual anchor, not a declaration-level mapping or a check that the declaration implements the concept's definition and relationships.

**Required treatment:** progressively map individual declarations and their roles, rather than treating a whole module's occurrence of an ontology ID as implementation evidence. Keep mapping status explicitly partial until the declaration and its source scope are reviewed.

### F-07 — Proof trust is soundly bounded, but proof-dependency analysis is incomplete

**Severity: Medium — proof assurance**

The current CI rejects explicit `axiom`, `unsafe`, `sorry` and `admit` declarations. The project has no third-party Lake dependencies and pins Lean 4.37.1. The trust documentation correctly includes the kernel/toolchain, environment, source premises and authors' formalisation choices.

The dependency document explicitly describes selected proof chains rather than an exhaustive declaration-level dependency DAG. The present theorem count must therefore not be used as a proxy for independent substantive derivations.

**Required treatment:** generate a declaration-level dependency graph and classify proofs as catalogue/integrity checks, assumption projections, definitional consequences, substantive derivations or negative/boundary tests. Prioritise proof quality and premise scrutiny over theorem volume.

### F-08 — Two audit documents had fallen behind the current execution state

**Severity: Medium — documentary consistency**

At the audited commit, `BUILD_AND_TRUST.md` said its manual reproduction commands were the same as CI, but its command list omitted several guards that the workflow actually runs. `AMENDMENT_COMMENCEMENT_AUDIT.md` still described its scope as First to Seventeenth Amendments and omitted the Eighteenth Amendment chronology.

**Correction:** update both documents in this tranche. The Eighteenth Amendment commencement qualification must remain explicit.

## First clause-level findings — Preamble and Chapter 1

The first detailed pass has now examined all eleven Preamble audit records, the 24 numbered Chapter 1 clause records, and the three Chapter 1 unnumbered operative-text records for sections 2, 4 and 5.

| Finding | Original defect or limitation | Correction / disposition |
|---|---|---|
| F-09 — Preamble speaker mapping | P001 pointed to `PreamblePeopleDeclaration.complete`, a conjunction that also bundled all four acknowledgements, although the source span is only the speaking-subject declaration. | P001 now maps to the speaker field and its explicit projection theorem. |
| F-10 — Duplicate Preamble acknowledgement representation | The four acknowledgements existed both as proposition fields and as an ordered enum list, with no equality connecting the two representations. | The record now stores the single canonical ordered acknowledgement list; its completeness predicate requires equality with the source-order list. The Preamble validator checks exact constructor order for acknowledgements, purposes and closing invocations. |
| F-11 — Duplicate section 1 value catalogues | Two independent fourteen-element inductive/list catalogues represented the same founding values and could drift. | The duplicate type was removed. The flat list is derived from the four-group canonical catalogue. |
| F-12 — Missing section 1 relationship | `RepublicFoundingStatus.valid` represented "one, sovereign, democratic" but did not link the Republic's founding status to the enumerated values. | The record now carries the founding-value list and validity requires equality with the canonical grouped catalogue. A theorem exposes that relationship. |
| F-13 — Over-broad citizenship traceability | Several section 3 clause rows mapped to the entire `CitizenshipFramework.complete` conjunction instead of their individual operative fields. | Rows now map common citizenship, equal entitlement, equal duties, and the acquisition/loss/restoration legislative duty to their specific fields and proof anchor. The Chapter 1 validator enforces those mappings. |
| F-14 — Section 6(2) target scope and legacy outcome model | The active duty record did not expressly encode that measures address indigenous languages. An unused legacy record made actual elevation and increased use necessary outcomes for discharge, stronger than the text's requirement to take measures directed to those ends. | The legacy record was removed. The active duty model now explicitly includes indigenous-language scope, practical and positive measures, and both stated ends without imposing guaranteed outcomes. |
| F-15 — Section 6(3)(a) duplicate-language defect | A list containing the same official language twice could satisfy the length-two test. | Compliance now requires both at least two entries and `List.Nodup`; positive and negative theorems expose the condition. |
| F-16 — Section 6(4) omitted qualifications and scope | The refined model did not explicitly preserve the subsection (2) non-derogation clause or identify parity/equitable treatment as applying to all official languages. | The clause-specific model now carries both qualifications, with a theorem exposing them. The older broad abstraction was removed. |
| F-17 — Official current-text page is stale | The Justice Chapter 1 HTML page retrieved on 22 December 2026 still displays the pre-Eighteenth-Amendment eleven-language list and separate sign-language limb. | Recorded in `CURRENT_LAW_SOURCE_AUDIT.md` as an official-source discrepancy. The page is not treated as the operative post-commencement text. |
| F-18 — Preamble status boundary | The Preamble's `MODELLED` classification represents textual catalogues and adoption structure; it does not establish doctrinal consequences or historical facts. | No promotion or claim of substantive legal effect. The audit retains `HISTORICAL_SOURCE_ONLY` and records the limits explicitly. |

### Chapter 1 disposition

The source-to-model mappings and validators have been strengthened, but all 24 Chapter 1 numbered clauses remain `PARTIAL` and `HISTORICAL_SOURCE_ONLY`. The Preamble's eleven records remain textual `MODELLED` entries and `HISTORICAL_SOURCE_ONLY`. Sections 2, 4 and 5 remain in the unnumbered operative-text register with their bounded source-to-model treatment. No current-law or doctrinal-completeness promotion is justified.

The latest official Chapter 1 HTML display is not a reliable current section 6 baseline: it continues to show the old eleven-language list and former separate sign-language limb, while the Eighteenth Amendment Act and the later proclamation/erratum form a separate primary-source chain. See `CURRENT_LAW_SOURCE_AUDIT.md` and the Eighteenth Amendment commencement qualification.

## Chapter 2 — initial reconnaissance

The first Chapter 2 pass inspected the 239 numbered source-span records, the Chapter 2 source file, the chapter validator, the structural Rights module, the detailed-rights module, the section 7 duty framework and matrix, and the unnumbered-text register.

- All 239 numbered Chapter 2 audit records remain `PARTIAL` and `HISTORICAL_SOURCE_ONLY`. Most rows deliberately carry section-level model links rather than clause-specific semantics; sections 24 and 28 are separately treated in the validator. This is an explicit coverage limitation, not a completed clause formalisation.
- The Chapter 2 validator checks source-span/index correspondence, historical-only status, declaration resolution, and that the audit discloses clause-specific semantic gaps. The targeted section review log and the clause audit have different scopes: clause rows may carry clause-specific anchors not repeated in the section review record. The validator now rejects duplicate anchors and resolves both lists independently, but it does not establish that a row's declarations are semantically relevant or complete for that clause.
- Section 7's 108-cell matrix is the cross-product of 27 principal rights and four duties. All 108 applicability and factual-discharge assessments remain unassessed. The separate 108-row framework records doctrinal starting points only. This correctly avoids treating every duty as automatically applicable to every right.
- The Section 7 duty-polarity mapping and duty-specific criterion selector are useful structural abstractions, but their theorems are definitional or assumption projections. `Section7DutyDischargeRecord` is a conditional evidence-soundness schema; it does not establish that any real-world duty is applicable or discharged. The matrix and documentation preserve that boundary.
- The detailed-rights module contains further proposition-bearing records and projection theorems (for example the universal guarantees in section 12). They represent the rights' stated scope and protected interests, but do not independently derive the legal propositions from a fact model or settle their judicial interpretation. This confirms the need for the F-02 classification of model inputs and proof strength.
- Section 13 is represented in the unnumbered-text register (U006), not the numbered Chapter 2 audit. Three theorem names said that no one was "protected from" slavery, servitude and forced labour, while their conclusions correctly stated that no person may be subjected to those conditions. The names were semantically inverted and have been corrected to `section13_no_one_is_subject_to_...`; the unnumbered-text validator now guards against reintroduction of the inverted names.
- The 239 numbered rows and 124 unnumbered spans are distinct coverage layers. Three of the unnumbered records overlap source spans already classified in numbered clause audits; the overlap is intentional and must be reconciled rather than double-counted. The audit must reconcile both; absence of a numbered audit row for a section is not evidence that the source text was omitted.

Two additional semantic boundaries are now on the open list:

- **Section 12 inclusion relation:** the detailed model enumerates the five section 12(1) protections and three section 12(2) integrity guarantees, but the current record does not encode the textual relationship that those listed protections are included within the respective umbrella rights of freedom and security, and bodily and psychological integrity. The entries are distinct, but their parent/part relationship is not yet formalised.
- **Section 7 discharge terminology:** `Section7DutyDischargeRecord.valid` is a conditional implication from a supplied `criterionEstablished` proposition to the duty-specific criterion. It is not a proof that the duty is applicable or discharged. The matrix correctly leaves all 108 cells unassessed, but the record's name should not be mistaken for a substantive discharge result.

### Sections 36–39 — limitations, emergency, enforcement and interpretation

- **Section 36:** the limitation model correctly treats the five listed considerations as factors whose relevance is assessed in the particular case, not as five automatic hurdles. A relevant factor must be taken into account; an irrelevant one need not be. The relevance determination itself remains an externally supplied legal assessment, not a theorem derived from the factor list.
- **Section 37:** an extension now contains an actual `EmergencyDeclaration` and its validity predicate requires that underlying declaration to be valid. The seven non-derogable provisions and twenty protected extents now have no-duplicate proofs in addition to their cardinality checks. Extension duration is expressed in calendar months; exact start/end-date computation and calendar-boundary interpretation remain external.
- **Section 38:** the five standing categories are explicitly listed and now checked for uniqueness. The remedy model requires a connection to the alleged infringement/threat, necessity to protect and enforce the Constitution, and tailoring to the case. The Fose material remains interpretive lineage, not a direct construction of the 1996 text.
- **Section 39:** mandatory consideration of international law is distinguished from permissive consideration of foreign law. The spirit, purport and objects duties are represented separately for legislation interpretation and common/customary-law development. The three instruction, founding-value, development-task and additional-right-source catalogues now have uniqueness checks.
- The review of sections 36–39 is a structural and proof-strength audit, not a determination of a concrete limitation, emergency, standing issue, remedy or interpretation dispute.

### Section 37 — qualifying threats and judicial-review scope

- Added an explicit six-constructor catalogue for the qualifying emergency-threat categories, with cardinality, duplicate-freedom and completeness proofs.
- Corrected the reviewable-matter constructor to cover legislation or **any other action** consequent on an emergency declaration, rather than narrowing the constitutional text to executive action.
- The Section 37(2) extension model now carries the underlying declaration and requires that declaration to satisfy the initial validity predicate. The three-month cap, first/subsequent voting thresholds and public-debate requirement remain separate.
- These are textual-structure controls. They do not establish that an emergency exists, that the national-life threshold is met, or that a real measure is necessary, strictly required or compliant with international law.

### Sections 38–39 — standing capacity and interpreter triggers

- **Section 38:** the earlier generic claim carried a five-way `StandingBasis` value but did not prove that the actor satisfied the selected basis. Added five actor-capacity predicates in `Section38StandingFacts`, a constructor-specific mapping, and `Section38GroundedEnforcementClaim` whose access predicate requires the actor's corresponding fact, an alleged infringement/threat and competent-court availability. The generic record now also carries an explicit standing-established premise. This is a structural correction; it does not determine the doctrinal threshold for each category. The declaration-of-rights option is now explicitly a form of appropriate relief, while the witness continues to establish that it is not required in every case.
- **Section 39(1):** added `Section39UniversalInterpretationDuties` for courts, tribunals and forums. The mandatory value-promotion and international-law duties are now triggered only when the decision-maker is interpreting the Bill of Rights. Foreign-law consideration remains permissive.
- **Section 39(2):** added `Section39UniversalDevelopmentDuties`, linking the three required interpretive objectives to the relevant decision-maker and one of the three listed tasks.
- The dependency guard now checks the new Section 38 and 39 theorem anchors. The earlier CI failures in this tranche exposed (a) a module-location mismatch in the proof guard, (b) obsolete Section 13 theorem names in U006, and (c) an initial Section 39 projection arity error. Each was corrected in source/guard records; the latest commit remains subject to a fresh Lean build.
- Remaining doctrine: standing thresholds, competent-court meaning, appropriate relief, the substantive content of spirit/purport/objects, international-law source and weight, and fact-specific application.

### Sections 32–35 — access, administrative justice and procedural holder classes

- **Section 32:** added a person/information-indexed model. State-held information has no additional rights-purpose condition; information held by another person is accessible where required to exercise or protect a right. The two limbs have separate universal theorems.
- **Section 33:** added a person/action-indexed administrative-action model and a projection to the case-level record. Lawfulness, reasonableness and procedural fairness apply when action affects the person; written reasons are separately triggered by adverse effect on that person's rights. The section 33(3) national legislative framework remains a distinct State duty.
- **Section 34:** added a universal person/dispute model for disputes capable of resolution by application of law and updated unnumbered record U012. Appropriateness and independence of a particular forum remain legal inputs.
- **Section 35:** introduced explicit arrested, detained and accused holder classes. The twelve arrest/detention catalogue entries are partitioned into six arrested-person and six detained-person rights; the seventeen fair-trial rights remain a distinct accused-person catalogue. A universal holder model and projection theorems preserve the stage boundaries.
- These refinements do not resolve case-specific standards, procedural thresholds, remedies, implementing legislation, binding precedent or factual application.

### Sections 28–31 — child, education, language and community holder scope

- **Section 28(1):** added a person-indexed child-rights model that binds every child to each of the thirteen listed rights. The list is checked for exact cardinality and no duplicates. Paragraphs (f), (g), (j) and (k) retain their distinct conditional structures. Section 28(2)'s best-interests principle is now conditional on the matter concerning a child; section 28(3)'s under-18 definition remains separate.
- **Section 29(1):** added universal person-indexed entitlements for basic education, adult basic education and further education. The progressively available/accessibility duty for further education remains separately represented; the public-language and independent-institution conditions are not conflated with the general education right.
- **Section 30:** corrected a semantic error in which the Bill of Rights consistency qualification appeared to be a condition for holding the right. The compact model now states that the person holds the entitlement, and that if the right is exercised the exercise must be consistent with the Bill of Rights. Added a universal person-indexed model and projection for each distinct activity. Updated unnumbered record U011.
- **Section 31:** the compact model previously duplicated "not denied" and "available with other members" as independent propositions. The operative entitlement is now the latter, indexed by person, community and activity, with a universal member model and a projection to the compact record. The consistency qualification remains separate and applies to exercise.
- These are structural/formal improvements only. They do not determine child-protection standards, education adequacy, language/cultural conflicts, community membership criteria, collective exercise or case-specific limitations.

### Sections 25–27 — universal holders and differentiated State measures

- **Section 25(1):** the compact deprivation rule now separates the independent rule that no law may permit arbitrary deprivation from the case-specific conditions for a deprivation. Added a person-indexed property-holder model and a proof linking its universal protection to the compact case record.
- **Section 25(5):** replaced one undifferentiated measure proposition with separate reasonable legislative and other measures, each expressly qualified by available resources. The theorem separating the subsection (9) enactment duty from case-specific compliance was updated to require both measure forms.
- **Section 26(1)–(2):** added a universal person-indexed access-to-adequate-housing entitlement. The housing model now distinguishes reasonable legislative measures from reasonable other measures, each within available resources, and retains progressive realisation. Eviction safeguards remain conditional on an eviction/demolition event.
- **Section 27(1)–(3):** added a universal person-indexed model for the core health-care, food, water and social-security access rights, the conditional appropriate-assistance entitlement, and the prohibition on refusing emergency medical treatment. The case-level social-rights model now indexes reasonable legislative measures, other measures, available resources and progressive realisation by each right in its access-right set; it no longer treats those requirements as one global proposition.
- These changes improve holder and duty granularity. They do not establish actual access, reasonableness, adequacy, available resources, progressive realisation, emergency-treatment facts or the sufficiency of any particular programme.

### Sections 21–23 — holder scope and labour-right completeness

- **Section 21:** the universal model correctly separates everyone’s movement/exit rights from citizen-only entry, remaining, residence and passport rights. The compact `MovementAndResidenceRight` record was not linked to it. Added a per-person projection and theorem showing that the compact record is derived from the universal model.
- **Section 22:** similarly linked the compact `TradeOccupationProfessionRight` record to the universal citizen-indexed entitlement through a per-person projection and proof. The separate permissive authority to regulate practice by law remains distinct from the free-choice entitlement.
- **Section 23(5):** the existing `LabourRight` catalogue named collective bargaining, and the model represented the permissive legislative regulation power and section 36 constraint, but no clause-specific entitlement model covered the express right of every trade union, employers' organisation and employer to engage in collective bargaining. Added `Section23CollectiveBargainingEntitlement` with three distinct holder domains and separate universal theorems.
- Updated Chapter 2 clause rows and section review anchors. The actual content of the "free" choice right, election/border/professional regulation, labour statutes, collective agreements and factual application remain open.

### Sections 19–20 — electoral scope and compact-record consistency

- **Section 19(1):** the three political-choice activities are now structurally assigned to the general political-choice right and connected to their corresponding person-indexed entitlements. The unused `CitizenPoliticalChoice` record was removed because its `activity` field did not participate in its guarantee predicate and duplicated the stronger universal model.
- **Section 19(2)–(3):** the former compact `ElectoralRight` record did not quantify over persons or constitutional legislative bodies and did not enforce the relationship between "adult citizen" and "citizen". Added `Section19UniversalElectoralEntitlement Person LegislativeBody`, with universal quantification over each citizen and constitutional legislative body, explicit adult-citizen inclusion, secret-ballot rights, and the separate standing/holding-office entitlements. The compact record is now a per-person/per-body projection with a theorem proving its guarantees from the universal model.
- **Section 20:** connected the compact `CitizenshipNonDeprivation` record to `Section20UniversalCitizenshipProtection` through a per-person projection and proof. The citizen-only scope is preserved.
- Updated the Chapter 2 clause audit, section review log, unnumbered record U009 and ontology MAP-051. Electoral legislation, body classification, election quality, eligibility and case-specific application remain open.

### Sections 14 and 16 — express inclusion relations

- The same semantic omission found in section 12 also appeared in sections 14 and 16: their models listed the component protections/forms and separately represented the umbrella right, but did not explicitly connect each catalogue constructor to its parent right and corresponding universal person-level predicate.
- Section 14 now has `Section14UmbrellaRight`, `PrivacyProtection.parentRight`, a per-constructor inclusion theorem, and a `Section14UniversalPrivacyGuarantees.includedProtection` mapping to the universal person-level predicates. The compact `PrivacyGuarantees` record is now instantiated per person from the universal model with a proof of completeness.
- Section 16 now has `Section16UmbrellaRight`, `ExpressionGuarantee.parentRight`, a per-constructor inclusion theorem, and a mapping from each listed expression form to the corresponding universal predicate, with a theorem establishing every included form for every person.
- Updated the Chapter 2 clause audit, section review log and ontology mapping MAP-051. The lists remain non-exhaustive; the model does not imply that the components entail one another or settle the doctrinal scope of privacy or expression.

### Sections 10–11 — representation consistency

- The unnumbered-text register identifies sections 10 and 11 as distinct operative spans. Their detailed universal models were accompanied by compact aggregate records (`DignityGuarantee` and `LifeGuarantee`) that had no formal relationship to the universal models. This allowed the two representations to drift.
- Added `Section10DignityGuarantee.atPerson` and `Section11UniversalLifeRight.atPerson`, with theorems proving that each compact per-person record is instantiated from the corresponding universal model. The compact structures are now derived views, not independent premises.
- Updated U004/U005 in the unnumbered-text register and the section review log with the new source-to-model anchors. This is a consistency link, not a promotion of the unnumbered entries to a claim of doctrinal completeness or current-law certification.

### Sections 8–9 — second-pass findings

- **Section 8(3)(a), extent of legislative effect:** the former model used one global proposition for whether legislation gives effect to a right. That loses the clause's express "to the extent" qualification where legislation may give effect in some respects but not others. `CommonLawRightsDevelopment` is now indexed by an abstract `Extent`; its duty predicate is checked independently at each extent, requiring the common-law application/development route only where legislation does not give effect. The correct legal granularity of an extent, the relevant common-law rule and necessity of development remain contextual legal inputs.
- **Section 8(2) and 8(4):** their nature-of-right/nature-of-duty and nature-of-right/nature-of-juristic-person criteria remain evaluative inputs. The model preserves the conditional structure but does not decide applicability or compatibility in a real dispute. The `Pridwin` propositions remain bounded to the independent-school context and must not be generalised into an exhaustive horizontal-effect rule.
- **Section 9(4), legislative duty:** the old field name `legislationPreventsOrProhibitsUnfairDiscrimination` and predicate name `dischargeShown` could be read as requiring successful real-world prevention. The constitutional text requires national legislation to be enacted for the purpose of preventing or prohibiting unfair discrimination; it does not guarantee that discrimination is in fact prevented. The model now records enactment and that constitutional purpose separately, with projection theorems. Adequacy, effectiveness and implementation remain open.
- **Section 9(5):** the typed non-empty list of listed grounds and the distinction between discrimination occurring and fairness being established are retained. The presumption is represented only for discrimination on one or more listed grounds and is rebutted when fairness is established. The model does not supply the judicial unfairness test or evidential burden.
- **Section 9(3)–(4):** direct/indirect modes, State/non-State prohibition routes and non-empty ground lists are represented. The open-ended subsection (3) grounds are not converted into a closed list. The meaning of "person", including juristic-person scope, and the detailed substantive unfairness analysis remain open.

All Chapter 2 numbered rows remain `PARTIAL` / `HISTORICAL_SOURCE_ONLY`. The refinements improve source-to-model fidelity; they do not amount to a legal-currency or doctrinal-completeness certification.

This is an initial Chapter 2 pass, not a complete semantic review of sections 7–39. The next Chapter 2 work will examine the section 7 evidence/discharge contract and the clause-specific models for sections 8, 9, 12 and 13 before moving through the remaining rights.

## Ordered audit execution

The audit will proceed in constitutional order, not by whichever module has the largest theorem count:

1. **Preamble:** verify every source span, textual classification, model declaration and the limits of each `MODELLED` status.
2. **Chapter 1, sections 1–6:** audit every clause against its historical source and the relevant amendment instruments; distinguish exact enumeration from substantive legal semantics.
3. **Chapters 2–14:** repeat the same source-to-rule-to-declaration review, preserving open-textured standards and external facts as explicit inputs.
4. **Schedules and annexures:** audit every item, table, formula, map reference, repeal and transitional effect.
5. **Cross-cutting layers:** reconcile amendment chronology, current-law state, case-law propositions, ontology mappings and theorem dependencies against the clause findings.

For each clause, the audit will ask: what exactly is the source text; what is its legal form; who is the actor/right-holder/duty-bearer; what is the modality; what triggers it; what conditions, qualifications and exceptions apply; what temporal rule applies; what external law or evidence is needed; which Lean declaration represents each part; and what non-trivial consequences are actually proved?

## Immediate next work

The next substantive tranche is the Preamble followed by sections 1–6. No clause will be promoted merely because it has a declaration or a compiling theorem. Any defect will be recorded with its source span, affected declaration, consequence, proposed correction and verification result.


## Follow-up audit — amendment replay and documentation (22 December 2026)

The later amendment tranche and documentation audit changes the following findings:

- The chronological replay is no longer limited to the First through Seventeenth Amendments: the current matrix contains 101 effects across all eighteen enacted Acts, including A18-01 and A18-02.
- The three Sixth Amendment entries previously described as partial model gaps (A06-02/A06-03/A06-04) are now marked `CURRENT_RULE_REPRESENTED`. Their section 52(2), 54 and 58(1) model/proof anchors are enforced by the amendment validator.
- The amendment register's obsolete statement that only amendments one to five had been replayed has been replaced. The register now distinguishes completion of the instrument-level ledger from the still-open exhaustive declaration-lineage and transitional-effects analysis.
- The Eighteenth Amendment commencement issue remains a legal qualification, not a settled fact: the 26 March 2026 signature/DOJ index date conflicts with the 26 June 2026 Gazette-publication/default-commencement analysis. The replay provisionally uses 26 June and preserves the issue for independent review.
- The 33 English Markdown files remain Git-blob-pinned. External Act, Gazette, proclamation, erratum, case-law and translated-source provenance is not thereby complete.

The earlier measured coverage counts remain the latest recorded baseline unless the generated coverage scripts are rerun and produce different values. The latest documentation commit's Lean workflow must pass before these documentation edits are considered CI-verified. This follow-up is not a clause-by-clause legal correctness audit and does not close the ordered Preamble/Chapter 1 audit.


## Repository-wide source-span and coverage reconciliation

The current registers were compared rather than treated as interchangeable:

- `CLAUSE_COVERAGE.tsv` contains 1,943 records: 243 section headings and 1,700 clause/text spans. The 1,700 spans classify as 64 `MODELLED`, 1,556 `PARTIAL` and 80 `UNASSESSED`.
- `CLAUSE_REMEDIATION_QUEUE.tsv` contains 1,555 open rows because its validator covers numbered `PARTIAL` clause rows from Chapter 1–13 audits. The remaining 1,556th `PARTIAL` text span is section 82's unnumbered operative text; it is tracked separately as U033 in `UNNUMBERED_TEXT_REGISTER.tsv` with `MODEL_LINKED_REVIEW_REMAINS`. This is a scope distinction, not a missing queue row.
- The 124-entry unnumbered register classifies 44 model-scope-reconciled operative spans (three overlap numbered clause-audit spans), 78 amendment/commencement provenance notes, one structural table caption and one superseded-provision placeholder. U004's record-kind column had incorrectly contained the reconciliation status; it has been restored to `UNNUMBERED_OPERATIVE_TEXT`.
- Six source-heading anomalies have now been verified against the Department of Justice chapter pages: section 36 is headed "26"; section 52 is headed "53"; section 95 lacks the period after its number; section 146 has no number in its heading; section 192 is headed "193"; and section 226 has no number in its heading. The coverage index maps each to its canonical provision. The supplied Markdown remains unchanged pending an explicitly reviewed source-baseline refresh.
- The 243 section-heading records include 237 `HEADING_LOCATED_UNASSESSED` entries. Heading discovery is not clause semantics or a current-law audit.

## Verification update

The first audit tranche's Lean build and configured repository guards passed on commit `c05afe8c2479f59fcbac71c5960d6ad1f1832eee` (workflow run `51160164571`). The deployment pre-check passed (run `51160166961`); the actual deployment job was skipped. Later changes to the audit/progress documents do not alter Lean source or validator code.


## Section 7(2) assessment-boundary refinement — 22 December 2026

The four general duties in section 7(2) are attached to the rights in the Bill of Rights. The concrete measures and positive responses required under those duties remain dependent on the implicated right and factual setting. The earlier wording risked conflating the general duty domain with whether a particular positive measure was triggered. The method and all 108 doctrinal starting-point notes now make that distinction explicit. The 108-cell matrix has an `assessment_context` field; it is blank for every unassessed row and required for any reviewed outcome. The validator now prevents a `NOT_APPLICABLE` result from being treated as an unbounded categorical exclusion. The Lean evidence schema now names its input `contextualDutyEngaged`. All 108 contextual assessment and discharge outcomes remain unassessed.


## Sequential continuation — section 22 reconnaissance (23 December 2026)

The Section 21 checkpoint is verified; the next source unit in Chapter 2
order is section 22. The pinned English source is `en/02.md` lines 118–121,
with the operative rule at line 120: every citizen has the right to choose
their trade, occupation or profession freely, and practice may be regulated
by law.

Existing model declarations were located in
`SouthAfricaConstitution/Rights/Detailed.lean`:
`TradeOccupationProfessionRight`,
`Section22UniversalTradeOccupationProfessionRight`,
`section22_every_citizen_may_choose_trade_occupation_or_profession_freely`,
`section22_universal_model_instantiates_compact_person_record`, and
`TradeOccupationProfessionRegulation.permitted`. The model distinguishes
the citizen holder class and free choice from regulation of practice. The
current regulation predicate requires legal authority for a represented
regulation. The audit still needs to determine whether the permissive
constitutional modality and scope are sufficiently explicit, and must not
infer the validity of a particular regulation from the existence of a law.

**Register discrepancy:** `CLAUSE_COVERAGE.tsv` has a section 22 clause
entry marked `MODEL_SCOPE_RECONCILED / MODELLED`, but the Chapter 2
clause-audit register and remediation queue have no section 22 row. This
must be reconciled against the generators and validators. It is not safe to
treat the generated `MODELLED` label as semantic closure, nor to invent a
remediation row without preserving exact audit/queue parity.

Required audit questions: (1) citizen-only right-holder scope; (2) the
meaning and independence of the free-choice entitlement; (3) the distinction
between choosing a trade/occupation/profession and practising it; (4) the
permissive modality of regulation; (5) the requirement that regulation be
by law; and (6) the separation between constitutional authority to regulate
and the legality, reasonableness or validity of a specific regulatory
scheme. Add only source-grounded proofs that test real boundaries. Keep the
clause partial and historical-source-only until its audit and verification
records are reconciled.


### Register repair — section 22 (23 December 2026)

The missing section 22 entries have now been added to
`CHAPTER2_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv`. The row
references the operative source at `en/02.md:120`, records the existing
citizen-indexed choice entitlement and distinct practice-regulation model,
and keeps the remediation item open. The repaired audit classifies section
22 as `PARTIAL / HISTORICAL_SOURCE_ONLY`. This resolves the register
omission only; the clause's doctrinal scope, permissive modality,
regulatory validity, current-law concordance, precedent and factual
application remain outstanding.


### Correction — section 22 is outside the numbered-clause register

The earlier attempted addition of section 22 to `CHAPTER2_CLAUSE_AUDIT.tsv` and `CLAUSE_REMEDIATION_QUEUE.tsv` was reversed. The CI guard confirms that these are exact registers of the 239 indexed numbered Chapter 2 clauses; section 22 is an unnumbered section-level provision. The additional rows caused the audit-count guard to fail (239 indexed versus 240 audited), despite the Lean model itself building successfully. The proper record is the section-heading and text source-span entries in `CLAUSE_COVERAGE.tsv`, supplemented by the standalone `SECTION22_AUDIT.md`. No CI rule was relaxed.


### Corrected-state verification

After removing both extra numbered-register rows, Lean workflow [51334421429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334421429) passed. The build completed all 37 targets; the Chapter 2 audit validated exactly 239 records and the remediation queue validated 1,555 PARTIAL clauses with exact audit parity. The wider coverage validator reports 243 section records and 1,700 clause/text records; unnumbered text remains separately classified as 40 MODELLED, 1 PARTIAL and 80 UNASSESSED. Six source-heading defects remain explicit. The standalone section 22 audit is documentary semantic review only; no completeness claim is made.
