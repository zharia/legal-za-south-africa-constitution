# Constitution formalisation and rechecking — milestone plan

**Status date:** 23 December 2026 — formalisation audit backlog active; Chapter 2 source-to-model audit underway  
**Canonical plan:** this file  
**Execution branch:** `master`  
**Overall status:** IN PROGRESS — amendment replay closed (101 effects / 18 Acts); primary work target is the outstanding formalisation audit backlog below. The second-pass semantic review has reached sections 7–39; individual clause-to-model closure, unnumbered-span reconciliation and current-law review remain outstanding.

## Objective and scope boundary

Complete a faithful, traceable, machine-checkable formalisation of the Constitution of the Republic of South Africa, 1996: every section, subsection, paragraph, schedule, annexure, unnumbered operative span and relevant transitional provision. The Constitution's enacted text is the canonical object. The deliverable is a verified source-to-model representation of its structure and express content, together with proofs of properties that follow from the represented text and explicitly accepted premises.

**Formalise before interpreting.** This repository is not tasked with creating a novel constitutional jurisprudence, independently resolving contested legal questions, assessing government compliance, or deriving additional rights and duties beyond what the constitutional text and accepted, binding legal propositions establish. Judicial decisions may be recorded as bounded supporting authority where required to represent an accepted rule; they remain a distinct layer and must not overwrite or be conflated with the constitutional text. Secondary commentary, policy arguments and model-author inferences are not canonical sources. Ambiguity and unresolved doctrine must be marked, not filled by conjecture.

The golden path is, in order: (1) complete and provenance-pin the constitutional source inventory; (2) map every source span to the correct provision and clause; (3) formalise the express textual structure, actors, modalities, conditions, exceptions, cross-references and temporal scope; (4) reconcile enacted amendments and commencement to establish the operative text; (5) prove textual and logical properties within explicit assumptions; (6) perform a bounded source-to-model integrity recheck. Case-law expansion, statutory research, compliance analysis and broad doctrinal modelling are subordinate and must not displace these tasks.

## Progress rules

- GitHub Issues are the preferred actionable queue when enabled; repository Issues are currently disabled (GitHub API HTTP 410). Until enabled, this milestone plan and the canonical registers are the actionable queue; do not claim issue tickets exist.
- Update this plan and `lean/PROGRESS.md` as work advances.
- At each milestone task, check ontology impact. Where reusable concepts, relationships or implementation mappings change, update `ontology/CORE_ONTOLOGY.md`, `TERMS.tsv` and `MAPPING_REGISTER.tsv` together; run the ontology validator. Do not manufacture ontology changes where none are warranted.
- Existing registers and chapter audits remain canonical detailed evidence; this plan does not duplicate their row-level content.
- Existing status counts are snapshots, not completion claims. Reconcile them against the live repository before reporting totals.
- Do not mark a milestone complete until its acceptance criteria are evidenced in committed records and relevant CI.
- No new branch or PR unless expressly requested. Use `master`.

## Primary outstanding work target — formalisation audit backlog

This backlog is the active execution target, subordinate only to the objective and golden path above. It supersedes any implication that completing the chronological amendment replay or obtaining a green Lean build constitutes completion of the Constitution's formalisation. Work proceeds in constitutional order, with each finding closed only by source-backed model changes, clause-level traceability, appropriate proofs, updated records and passing CI.

1. **Chapter 2 semantic audit (current workstream).** A second-pass semantic review has now examined sections 7–39, with targeted refinements to holder scope, included-right relationships, conditional qualifications, measure granularity and catalogue integrity. Finite catalogue integrity proofs now cover Sections 12–19 (except 18, which has no finite rights catalogue), plus Sections 23, 25, 28 and 35, with constructor completeness and duplicate checks enforced where applicable; Section 23's collective-bargaining proofs are enforced for all three named holder classes. This is not clause-level closure: all 239 numbered Chapter 2 source-span rows remain `PARTIAL` / `HISTORICAL_SOURCE_ONLY`. The 1,555-row remediation queue is now in exact source-span/declaration/gap/currency parity with all thirteen chapter audits (no missing, extra or drifted rows); this is inventory integrity, not clause completion. The unnumbered register now has 124 contiguous records, and its validator checks every explicit source marker across the English corpus. Next, reconcile each numbered and unnumbered source span against its exact Lean anchors and the legal actor, holder, modality, condition, exception, cross-reference and temporal scope; then integrate relevant binding authority. The 108 Section 7 right/duty contextual measure/engagement and discharge assessments remain unassessed. The matrix now requires a bounded factual/legal context for any reviewed outcome and prohibits categorical right/duty exclusions. The Section 9 shared claim adapter has also been audited: a generic discrimination claim now requires an applicable section 9(3) and/or section 9(4) prohibition source as well as established discrimination and unfairness; a concrete source-free negative witness proves that discrimination and unfairness alone cannot satisfy the predicate. The next source-to-model pass corrected the Section 9(1) non-substitutability tests and Section 9(2) beneficiary, normative-inclusion and permissive-modality representations. Full Lean CI passed on commit `00912c2b64858d9e551a6a24ad31ee1d50a5045f` (run [51250835852](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51250835852)); all 37 targets and configured guards passed. Deployment pre-check passed, but the actual deployment job was skipped. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean CI passed on commit `209b81ccaa059ef90a6755ffeb5a8460c24097b1` (run [51191042169](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51191042169)); all five Section 9 rows nevertheless remain PARTIAL / HISTORICAL_SOURCE_ONLY pending the wider source-to-model audit.
2. **Section 7(2) applicability and evidence.** The Lean record has been renamed/refined as `Section7DutyEvidenceAssessment` to make its conditional evidence-inference role explicit; it is not a discharge finding. Keep the 108 right/duty combinations unassessed until supported by the constitutional text and relevant binding authority. Separate (a) duty applicability, (b) the legally relevant standard/criterion, (c) evidence offered, and (d) a reasoned finding of discharge or breach. The existing conditional record is not a factual or legal conclusion. Do not infer that every possible measure or operational response under each of the four general duties is required in every factual setting.
3. **Section 8 horizontal-application and common-law route.** IMPLEMENTED IN MODEL; Lean CI passed on commit `5677eba7` (run [51181409873](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51181409873)). Section 8(1)'s four institutional references are treated as distinct textual labels, not mutually exclusive real-world classes; the four-entry catalogue is duplicate-free and exhaustive relative to its type. The section 8(2) private duty-bearer type is restricted to natural and juristic persons, with a duplicate-free exhaustive two-entry catalogue. Section 8(3)(a) requires common-law development when the model's necessity input is true and application of existing common law when it is false; the necessity determination remains external. Section 8 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending context-specific application, classification of particular laws/bodies, binding authority, juristic-person compatibility and current-law concordance.
4. **Section 12 inclusion structure.** IMPLEMENTED IN MODEL; full Lean CI passed on commit `4d8a48c` (run [51176653090](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51176653090)). `Section12UmbrellaRight`, the component-to-parent mappings, exact five/three constructor catalogues, duplicate-free and exhaustive-relative-to-type proofs, and theorems `section12_1_all_listed_protections_belong_to_freedom_and_security`, `section12_2_all_listed_guarantees_belong_to_bodily_and_psychological_integrity` and `section12_umbrella_rights_are_distinct` encode the textual grouping without treating component predicates as mutually entailing.
5. **Temporal/current-law semantics.** Develop a provision-version and temporal-state model that relates source versions, amendment effects, commencement, savings/transitional rules and the operative wording at a specified date. Preserve unresolved commencement questions as qualified alternatives; in particular, retain the Eighteenth Amendment discrepancy rather than hard-coding a legally unqualified date.
6. **Primary-source provenance.** Extend provenance beyond the 33-file historical English Markdown corpus to the signed Constitution, all 18 Amendment Acts, relevant Gazettes, proclamations, errata/corrigenda and authoritative judgments. Record stable identifiers, issuing authority, publication/assent/signature/commencement dates as applicable, exact source URL, retrieval metadata and cryptographic content hash. Keep translations as separate sources with their own provenance and alignment status.
7. **Clause-to-model semantic completeness.** Reconcile every numbered and unnumbered source span against the relevant Lean declaration(s), checking legal actor, holder, duty-bearer, modality, conditions, exceptions, cross-references, definitions and temporal scope. A validator's declaration-resolution check is not a semantic relevance or completeness proof.
8. **Ontology and proof-strength audit.** Extend ontology mappings to material clause-level structures, predicates and theorems. Classify model inputs and proof strength; distinguish definitional/projection theorems from non-trivial derivations and conditional evidence schemas. Inspect assumptions and dependencies rather than equating compilation with legal correctness.
9. **Source corpus, schedules and translations.** Finish per-language provenance and clause alignment; itemise schedules, annexures, tables, illustrations and notes; resolve missing, duplicated, misnumbered, superseded or malformed source spans and preserve historical snapshots.
10. **Final bounded recheck.** Once the preceding work is materially complete, run an end-to-end source-to-model reconciliation, amendment/temporal audit, ontology validation, proof-dependency review and independent legal review. Do not mark the project complete on the basis of CI alone.

**Execution rule:** update this backlog and `lean/PROGRESS.md` as findings are resolved; retain unresolved items as open. The README must link to this section as the primary work target. Do not create a parallel tracker.

## Milestones

### M0 — Governance, inventory and baseline control
**Status: IN PROGRESS**

- [x] Add repository operating instructions in `AGENTS.md`.
- [x] Establish this ordered milestone plan.
- [x] Establish the canonical core ontology and machine-readable term index in `ontology/`.
- [x] Establish ontology mappings for all foundational Lean modules/declarations and canonical source, amendment, authority, clause-audit, proof and progress registers; record material gaps without duplicating existing types.
- [ ] Extend ontology mapping from foundational declarations to all material clause-level structures, predicates, propositions and theorem declarations.
- [x] Add lightweight validation for ontology TSV identifiers, uniqueness, relationship references, mapping paths and consistency with the canonical ontology; CI now runs the validator whenever ontology, governance or Lean files change.
- [x] Establish the initial source, model, audit, authority, ontology, build and publication artefact inventory in `REPOSITORY_INVENTORY.md`.
- [ ] Complete per-language provenance/completeness review and file-level inventory of generated/publication assets; identify stale, duplicate or conflicting trackers.
- [x] Reconcile current provision/clause counts against the canonical registers: 243 section headings remain UNASSESSED; of 1,700 clause/text records, 1,556 are PARTIAL, 64 MODELLED and 80 UNASSESSED; the 124 unnumbered spans comprise 44 model-scope-reconciled operative records (three overlap numbered clause audits), 78 metadata notes, one structural caption and one superseded placeholder; 40 standalone records are MODELLED, one PARTIAL and 80 UNASSESSED.
- [ ] Reconcile all remaining tracker and artefact counts against the actual tree; GitHub Issues queue is unavailable because Issues are disabled.
- [x] Establish `lean/STATUS_VOCABULARY.md` as the canonical cross-register status reference; generated semantic coverage reports use the canonical clause register and its validator. Keep register-specific axes distinct.

**Acceptance:** a verified repository inventory, coherent tracker hierarchy, reproducible baseline and no ambiguous source of truth for project status; the core ontology is referenced consistently and its implementation gaps are visible.

### M1 — Constitutional source corpus and complete provision inventory
**Status: IN PROGRESS**

- [x] Compare directory-entry sets across the eleven textual-language corpora: chapter, schedule, annexure and index filenames align; the English corpus alone has an additional `audio/` directory.
- [ ] Verify translation text completeness, provenance, authority, date and clause-level alignment for all official-language versions available to the project; structural filename parity is not semantic verification.
- [x] Inventory the ten schedule source files and four annexures in `lean/SCHEDULE_COVERAGE.tsv`, with source line counts and CI validation; all fourteen remain semantically UNASSESSED at schedule level.
- [ ] Complete item-level mapping of every schedule, annexure, table and note to its source, legal status and Lean model; resolve historical/transitional survival and repeal effects. Schedule 1 has six clause-level models and audit rows. The supplied monochrome illustration has been qualitatively checked for labels and orientation; exact pixel geometry and current-law certification remain open.
- [ ] Complete the remaining numbered provision, subsection, paragraph, table, note and unnumbered operative-span audit.
- [ ] Maintain source-span and provision mappings to `ZA-CONST:SourceArtifact` and `ZA-CONST:Provision` in the ontology mapping register.
- [ ] Resolve or explicitly register every missing, duplicated, misnumbered, superseded or malformed source span.
- [ ] Confirm each inventory row has stable source coordinates and a disposition.
- [ ] Preserve historical source snapshots and hashes.

**Acceptance:** every source span is accounted for, traceable to a pinned source, and either mapped or explicitly classified as a gap/non-operative/editorial span.

### M2 — Current-law baseline and amendment reconciliation
**Status: IN PROGRESS**

- [x] Complete the provision-level Gazette text audit for all 18 enacted constitutional amendment Acts; the separate chronological replay against current Lean declarations remains in progress.
- [x] Record assent, publication, commencement, delayed commencement, savings and transitional effects for all 18 instruments; the Eighteenth Amendment's signature-versus-publication legal effect remains unresolved.
- [ ] Recheck all proclamations, errata, corrigenda and official notices affecting constitutional text.
- [x] Distinguish enacted constitutional amendments from pending Bills/draft Bills in the source baseline. Rechecked official Justice and Parliament records on 22 December 2026: the Justice index still lists 18 enacted Acts; B13-2026 and B37-2026 remain Bills, with a conflicting B13 stage display explicitly recorded. Neither is applied as operative law. The wider chronological replay of amendment effects, Gazette hashes and independent commencement/savings analysis remains open.
- [ ] Produce a section-by-section current-law text baseline and amendment impact map, mapped to `ZA-CONST:LegalInstrument`, `ZA-CONST:TemporalState` and `ZA-CONST:LegalNorm` where applicable.
- [x] Start the chronological amendment replay matrix: 37 effects from the First to Sixth Amendment Acts are mapped to current Lean anchors, subsequent amendment treatment and remaining gaps. The Sixth Amendment tranche records 20 effects; sections 52(2), 54 and 58(1) remain explicit model gaps. Amendments Seven to Eighteen remain to be replayed.
- [ ] Resolve or formally bound all source conflicts, including the Eighteenth Amendment commencement-date discrepancy and stale official consolidations.
- [ ] Identify any subsequent legal changes before each final baseline freeze.

**Acceptance:** every operative constitutional provision has a defensible current wording and temporal status, supported by primary instruments; unresolved disputes are explicit and do not silently contaminate the model.

### M3 — Complete clause-level textual formalisation
**Status: IN PROGRESS — principal delivery milestone**

- [x] Section 42(2): represent National Assembly and NCOP participation separately, retain the express cross-reference to the Constitution's legislative procedures, and prove both components of the conjunction. The clause remains PARTIAL pending broader review/current-law reconciliation.
- [x] Section 42(3): represent the Assembly's two express purposes and four listed means separately, with a projection proof for each. Lean CI run 1952 and deployment run 2154 passed; the clause remains PARTIAL pending broader review/current-law reconciliation.
- [x] Section 42(4): represent the NCOP's two stated purposes and two listed means separately, preserving the express qualifier 'mainly' so the listed means are not treated as exhaustive. Lean CI run 1959 and deployment run 2161 passed; the clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Refine section 41(1)(g) to preserve the three express integrity dimensions (geographical, functional and institutional) as separate Lean fields with direct projection proofs.
- [x] Refine section 41(1)(h)(iii) to preserve its two express actions (informing and consulting) as distinct Lean fields and inventory entries; retain the six parent-level cooperation mechanisms rather than incorrectly counting the two verbs as separate subparagraphs.
- [ ] Continue clause-by-clause formalisation from the canonical chapter audits and remediation queue. Do not treat unresolved judicial tests or factual applications as missing constitutional text.

- [x] Model all six textual items of Schedule 1 (National Flag) with clause-specific Lean structures/theorems and a source-line audit. The supplied illustration has been qualitatively checked for labels and orientation; retain PARTIAL schedule status pending exact geometric/pixel validation and current-law reconciliation.
- [x] Establish source-to-model audit rows for all six Schedule 2 oath items and add office/administering-authority/judicial-commitment models. Schedule2OathEvent now binds each office to its specific commitment, oath/affirmation form, administering authority, judicial-court context and presence requirement, with direct theorem anchors for the vacancy and new-Chief-Justice routes. All six audit rows trace to the event-level model. Full 37-target Lean build and repository validation passed in [50564714315](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564714315); deployment passed in [50564715017](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564715017). Current-law reconciliation and doctrinal review remain unassessed; its 2001 substituted source is not labelled historical-only.
- [x] Establish clause-level source-to-model audit rows for all nine Part A and four Part B items of Schedule 3; all thirteen remain PARTIAL, with current-law reconciliation explicitly unassessed. Added an integrated Schedule3ElectionProcess binding office/forum, meeting and presiding authority, eligibility gates, forum-specific signatory identity/authorisation, written acceptance, candidate announcement, and mutually exclusive single/contested branches. Added aggregate Part B allocation proving base plus residual delegates total ten, with per-party quota bounds. Full 37-target Lean build, schedule-coverage audit and repository guards passed in [50565016712](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565016712); deployment passed in [50565017363](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565017363).
- [x] Strengthen Schedule 3 contested-election semantics: majority threshold, vote bounds, lowest-candidate elimination, repeated tie-break vote, and final two-candidate further-meeting rules now have explicit predicates and direct proof anchors. The integrated process now selects the correct single-candidate or contested branch; iterative termination, full candidate tally and operational evidence remain PARTIAL. Validated in Lean run [50565016712](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565016712).
- [x] Refine section 160(3)–(4) municipal voting: strict majority quorum, attendance-bounded vote counts, distinct majority thresholds for non-delegable and ordinary matters, and separate by-law notice/publication conditions; by-law votes independently require a majority of all Council members because by-law passage is non-delegable; the legacy aggregate `MunicipalCouncilVote.valid` predicate now composes the complete quorum, ballot, threshold and by-law conditions rather than retaining a weaker parallel rule; add direct theorems for the quorum and voting thresholds. The wider section 160 model remains PARTIAL. The section 160 audit and ontology mapping now expose the boundary proofs as well.
- [x] Model the permissive powers in section 160(5)–(6) as separate finite subject-matter catalogues: national criteria for Council size, committee-election eligibility and committee size; and municipal by-law subjects covering internal arrangements, business/proceedings and committees. The model expressly does not convert either permission into a duty to legislate or enact by-laws.
- [x] Separate section 160(7) open-business and Council/committee closure standards from section 160(8) member participation rights; represent fair representation, democratic consistency and the national legislative power to regulate participation in both Council and committee proceedings. Add theorem anchors and ontology mappings; actual standards, enacted regulation and factual application remain open.
- [x] Establish source-to-model audit rows for all 83 Schedule 4 and 5 functional areas (48 Schedule 4; 35 Schedule 5), preserving Part A/Part B distinctions and PARTIAL status. Full scope, qualifications, institutional allocation and interpretation remain open.
- [x] Establish item-level source-to-model audit for all 28 Schedule 6 items and Annexures A–D. Item 16 has now been refined with separate theorem anchors for court/judicial-officer continuity, successor-court identity, High Court conversion, legacy-reference translation, rationalisation/JSC consultation and the Sixth Amendment's 2001 judicial-leadership transition; the audit row is synchronised. The item remains MODELLED / NOT_A_CURRENT_LAW_AUDIT, with historical identities, commencement and subsequent legal effects outstanding. A subsequent Lean run exposed stale item 15 conjunction projections after the competence predicate was simplified; the two affected proofs have been corrected to project the current h.2 equivalence directly. This is a proof-only repair and does not alter the source rule. The next partial Schedule 6 item, item 20, has now been refined: its incumbent classes and section 75 repeal routes are explicit, and a mistaken NCOP-delegate trigger for former JSC membership cessation has been corrected to the source's section 178(1)(i) appointment trigger. Six theorem anchors and the audit row are synchronised; item 20 remains MODELLED / NOT_A_CURRENT_LAW_AUDIT. All 28 items have bounded models (seventeen MODELLED, eleven PARTIAL); all four annexures have targeted PARTIAL models. Fully modelled items are 1–6, 8–13, 17–19, 27 and 28. The models cover definitions/contextual qualifiers, law continuity and reference translation, national/provincial institutional transitions, pending proceedings, prosecuting-authority continuity, oath non-repetition, Act safekeeping and state-property registration. Item 7's nine-province table proves six permanent plus four special delegates per province, unique coverage, no duplicate party rows and 54+36=90 totals, but remains PARTIAL pending historical party-seat/appointment evidence. Item 14 explicitly limits assignment powers to what is necessary, fixes the 10-day tabling period and preserves pre-lapse acts/rights after both-House disapproval; actual proclamations and resolutions remain open. Annexure survival, temporal effect, property certificates and current-law reconciliation remain open. Full 37-target Lean build and Schedule 6 coverage validation passed in [50565859644](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565859644); website deployment passed in [50565860690](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50565860690). Full 37-target Lean build and Schedule 6 audit validation passed in [50566085468](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50566085468); deployment passed in [50566085935](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50566085935).
- [x] Establish nine-province source-to-model map-reference audit for Schedule 1A; geospatial boundary geometry remains unvalidated.
- [x] Record the insertion/renumbering/repeal lifecycle of Schedules 6A and 6B; the substantive text of those repealed schedules is not present in this corpus and is not fabricated.
- [x] Map all eleven Schedule 7 repealed-law entries to the Lean catalogue; subsequent savings and legal effects remain open.

- [x] Reconcile all 41 substantive unnumbered operative-text/table records to model declarations: 40 MODELLED and one PARTIAL. The remaining 80 unnumbered register records are separately classified as amendment/commencement metadata, a structural caption and a superseded placeholder; they are not treated as operative rules.
- [x] Formalise section 7(3)'s two limitation-source routes: section 36 and limitations contained elsewhere in Chapter 2 (sections 7–39 other than section 36). Add bounded source validation, theorem anchors, chapter-audit and remediation-queue links, and ontology mapping. This is source-route formalisation only; right-specific limitation inventory, justification, current law and factual application remain open.
- [x] Distinguish section 7(2)'s four general duties from ten express right-specific implementation duties in sections 9(4), 24(b), 25(5), 25(9), 26(2), 27(2), 29(1)(b)–(2), 32(2) and 33(3). Preserve each clause's modality and qualifications, prove the inventory is duplicate-free, and model the permissive legislative powers in sections 23(5)–(6) separately. Chapter 2 review/audit/remediation records and ontology mapping are aligned. This is a bounded source-text model, not enactment or compliance verification.
- [x] Distinguish the immediately realisable basic-education right in section 29(1)(a) from the progressively available and accessible further-education right in section 29(1)(b), following *Juma Musjid* [2011] ZACC 13 para 37. Add separate realisation modes and theorem anchors, update the case-law register/validator and section 29 audit chain. Section 36 limitations and factual compliance remain separate; subsequent horizontal-duty treatment is still open. Verified by Lean CI [50518410349](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50518410349) and deployment [50518411205](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50518411205).
- [x] Integrate the bounded *AB v Pridwin* [2020] ZACC 12 paras 85–89 distinction for private independent schools: no duty to establish/maintain a school; a negative duty not to diminish basic education once voluntarily provided; no positive duty to continue provision. Preserve the section 8(2) contextual inquiry and update sections 8/29 audit chains and case-law CI guard. Other horizontal contexts remain open.
- [ ] Complete semantic modelling for Chapters 1–14, including all numbered clauses and unnumbered operative text, mapping reusable actors, institutions, norms, rights, duties, powers, competences, procedures and remedies to the core ontology.
- [ ] Ensure each clause represents actors, powers/duties/rights, conditions, thresholds, exceptions, qualifications, dependencies and temporal operation where applicable, using the canonical ontology vocabulary.
- [ ] Complete schedules, annexures, transitional provisions and incorporated/historic rules that remain legally relevant.
- [ ] Replace placeholder, catalogue-only, generic or merely structural declarations where they do not capture operative meaning.
- [x] Integrate the ten express mandatory implementation clauses and the separate permissive powers in sections 23(5)–(6) into the corresponding four-duty rows of the 108-cell section 7(2) matrix; enforce source-reference retention in CI. This is source mapping, not a finding of applicability or discharge.
- [ ] Complete the 108 contextual section 7(2) right/duty assessments or explicitly define a principled, legally justified scope boundary for each unresolved context.
- [ ] Maintain separate modelling of legal rule, evidential premise and factual application.
- [ ] Update clause audits, coverage, review logs and model links as each unit is completed.

**Acceptance:** no operative constitutional text remains UNASSESSED; every clause is either semantically formalised and reviewed or has a specifically documented legal/source blocker with a bounded reason. No PARTIAL status is concealed by section-level declarations.

### M4 — Constitutional interpretation and authority integration
**Status: IN PROGRESS**

- [x] Add the initial right-specific Constitutional Court authority pointer for section 11 / protect from *Carmichele* [2001] ZACC 22 paras 44–45; enforce the exact matrix citation and retain INITIAL_REFERENCE_ONLY status. Further doctrinal integration, later treatment and contextual assessment remain open.
- [x] Add the initial right-specific Constitutional Court authority pointer for section 10 dignity / respect from *Dawood* [2000] ZACC 8 paras 35–37; enforce the exact matrix citation and retain INITIAL_REFERENCE_ONLY status. Further doctrinal integration, later treatment and contextual assessment remain open.
- [x] Add the initial right-specific Constitutional Court authority pointer for section 12 / protect from *S v Baloyi* [1999] ZACC 19 para 11; enforce the exact matrix citation and retain INITIAL_REFERENCE_ONLY status. Later Domestic Violence Act interpretation, full doctrinal integration, later treatment and contextual assessment remain open.
- [x] Add the bounded section 12(2) right-content pointer from *AB and Another v Minister of Social Development* [2016] ZACC 43; preserve Khampepe J's minority analysis separately from Nkabinde J's majority reasoning, enforce both pinpoints in CI, and do not assign a section 7(2) duty cell where the judgment does not decide that question. Full doctrinal integration and later-treatment review remain open.
- [x] Extend the section 12(2)(b)–(c) review with *H v Fetal Assessment Centre* [2014] ZACC 34 as bounded contextual authority; record the absence of an identified direct Constitutional Court subsection (c) merits application and the limits of the targeted subsequent-treatment search. Subsection-specific tests, exhaustive citator review and formalisation remain open.
- [x] Complete a bounded primary-source review of ordinary health-service consent (NHA ss 6–8), experimental/research-purpose health services (s 11), research/experimentation on living persons (s 71), NHREC/ethics-committee controls (ss 72–73), GN R.719 (2014), the 2024 NHREC Guidelines, and the *Castell* / *Broude* / *Oliver* authorities. Keep mixed authority types outside the Constitutional Court register and preserve the appellate non-decision in *Broude*.
- [ ] Audit the operative consolidated National Health Act and all amendments/commencement instruments, including any commencement of the National Health Insurance Act 20 of 2023; complete a citator review for later appellate treatment of *Castell* and direct section 12(2)(c) merits decisions.

- [ ] Complete the authority inventory for each materially modelled provision, using `ZA-CONST:Authority`, `ZA-CONST:LegalProposition` and `ZA-CONST:Interpretation` consistently.
- [ ] Record binding ratio, relevant obiter, concurrence and minority reasoning distinctly, with paragraph pinpoints.
- [ ] Reconcile leading and subsequent Constitutional Court authority, including overruling, qualification and doctrinal development.
- [ ] Add targeted Lean representations for propositions that materially constrain or clarify the model.
- [ ] Record unresolved doctrinal disagreement and avoid presenting a contested interpretation as settled law.
- [ ] Audit cross-chapter dependencies and legal concepts reused across provisions against the canonical ontology; resolve competing definitions and map reusable concepts.

**Acceptance:** every material interpretive premise has traceable authority and status; no model silently elevates minority reasoning or secondary commentary into binding law.

### M5 — Proof completion, consistency and dependency audit
**Status: IN PROGRESS**

- [ ] Identify substantive proof obligations for each semantic model, mapping formal declarations, propositions and proofs to their ontology concepts.
- [ ] Add positive, negative and boundary proofs for operative conditions and exceptions where suitable.
- [x] Add positive projection and negative boundary proofs for section 160 quorum and non-delegable voting thresholds; broader proof obligations remain open.
- [ ] Audit axioms, assumptions, admissions, opaque premises and theorem dependencies.
- [ ] Generate an exhaustive declaration-level dependency graph and distinguish substantive derivations from definitional restatements.
- [ ] Map ontology concepts to all material Lean declarations and identify unmapped or duplicated foundational concepts.
- [ ] Check cross-module consistency, unreachable branches, contradictory states and accidental over-constraint.
- [ ] Verify reproducible builds and all repository guards.

**Acceptance:** the Lean build is reproducible; proof trust boundaries and all non-kernel assumptions are explicit; critical rule constraints have meaningful proof coverage; dependency and consistency audits are recorded.

### M6 — Integrated legal and source-to-model recheck
**Status: NOT STARTED**

- [ ] Recheck every provision against the frozen current-law baseline.
- [ ] Recheck every amendment effect, commencement date and temporal transition.
- [ ] Recheck every material authority proposition and citation pinpoint.
- [ ] Reconcile source-to-model coverage and ensure no orphaned source or model declarations.
- [ ] Review all known discrepancies, disputed points, gaps and external blockers.
- [ ] Perform an independent second-pass review of high-impact rights, institutional powers, amendment rules and constitutional procedures.
- [ ] Confirm that every conclusion is limited to its premises and the model's stated scope.

**Acceptance:** signed-off, reproducible integrated audit with a disposition for every inventory item and no unreported critical mismatch between current law, source corpus and formal model.

### M7 — Documentation, public presentation and release
**Status: NOT STARTED**

- [ ] Bring README, formalisation status, progress, coverage reports and source/authority documentation into alignment.
- [ ] Ensure public website explanations distinguish text, current law, interpretation, model and proof.
- [ ] Publish clear coverage and limitation summaries without overstating completeness.
- [ ] Verify navigation links, generated reports, downloadable source material and build instructions.
- [ ] Run final CI and reproduce the release build from a clean checkout.
- [ ] Tag or otherwise record the completed baseline and audit evidence.

**Acceptance:** public and technical documentation agree with the verified repository state; release claims are evidence-backed; the final source/model/audit baseline is reproducible.

## Existing work to carry forward

The repository already contains substantial work: a pinned historical English corpus; chapter-level clause audits; amendment, source, interpretation and case-law registers; coverage and review logs; Lean models and theorem anchors; CI guards; and a current-law source audit. These are inputs to the milestones, not proof that the corresponding milestone is complete.

Known open work includes (at minimum): complete current-law comparison; full semantic treatment of clause inventories still marked PARTIAL or UNASSESSED; review of all unnumbered source spans; remaining contextual section 7(2) assessments; exhaustive declaration-level dependency analysis; and the integrated second-pass audit. The detailed records in `lean/` govern exact work-item status.

## Session close-out checklist

- [ ] Update the relevant chapter audit and canonical registers.
- [ ] Update `lean/PROGRESS.md` and this plan.
- [ ] Update or close the associated GitHub Issue(s).
- [ ] Record commit and CI evidence.
- [ ] State the next unblocked golden-path task.

- [x] Section 42(5): preserve the President's permissive 'may', extraordinary sitting, 'at any time', and special-business purpose as distinct formal elements. Lean CI run 1966 and deployment run 2168 passed; clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Section 42(6): represent the Cape Town default and the alternative Act route separately, preserving both section 76(1) and 76(5) cross-references. Lean CI run 1973 and deployment run 2175 passed; clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Section 43(1): represent national, provincial and local legislative authority vesting separately, retaining the section 44, 104 and 156 cross-references. Lean CI run 1980 and deployment run 2182 passed; clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Section 44(1): distinguish the National Assembly and NCOP's enumerated legislative powers, preserving Schedule 5 and sections 74–76 qualifications. Lean CI run 1987 and deployment run 2189 passed; clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Section 44(2): formalise the permissive Schedule 5 intervention power, section 76(1) route, necessity condition and five enumerated grounds, including both elements of the fifth ground. Lean CI run 1996 and deployment run 2198 passed; clause remains PARTIAL pending broader review/current-law reconciliation.

- [x] Section 44(3): formalise the Schedule 4 incidental-legislation classification, preserving the alternative reasonable-necessity/incidence bases and the effective-exercise relationship. Lean CI run 2004 and deployment run 2206 passed; clause remains PARTIAL pending interpretive and current-law review.


- [x] Section 44(4): formalise Parliament's constitutional constraints in the context of exercising legislative authority, keeping “bound only by”, “in accordance with” and “within the limits of” distinct. Lean CI run 2007 passed for implementation; after correcting remediation-queue column alignment, run 2012 passed and deployment 2214 succeeded. Clause remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and independent legal review.

- [x] Section 45: clause-specific formalisation of 45(1), paragraphs (a)–(d), their enumerated subparagraphs, and 45(2). Lean CI run 2022 and deployment 2224 passed. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 46: clause-specific formalisation of the Assembly's membership range, electoral-system conditions in subsection (1), and statutory membership-formula duty in subsection (2). Lean CI run 2023 and deployment 2225 passed. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 47: clause-specific formalisation of eligibility, each disqualification and exception, the limited candidacy permission, the three membership-loss grounds, and statutory vacancy filling. Lean CI run 2030 and deployment 2232 passed after removal of a defective auxiliary theorem and reconciliation of its declaration trace. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 48: formalise the oath/affirmation timing, substance and Schedule 2 incorporation. Lean CI run 2030 and deployment 2232 passed. This is a standalone unnumbered provision and is not assigned an invented subsection in the clause inventory. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.
- [x] Sections 49–50: formalise the Assembly term, election triggers and deadlines, caretaker competence, and the two distinct mandatory dissolution routes. Preserve all timing and majority thresholds. Lean CI run 2030 and deployment 2232 passed. Remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 51: first sitting, extraordinary sittings and alternative venues; verified in Lean CI 2037 and deployment 2239.
- [x] Section 52: Speaker and Deputy Speaker election, presiding authority, Schedule 3 Part A, removal quorum and additional presiding officers; verified in Lean CI 2037 and deployment 2239.
- [x] Section 53: voting quorums, majority of votes cast, tie-breaking vote and two-thirds deliberative-vote exception; verified in Lean CI 2037 and deployment 2239.

- [x] Sections 51–53: clause-specific treatment of National Assembly sittings, presiding officers and voting decisions. Lean CI 2037 and deployment 2239 passed for final commit `2a4bbb9f5a1dea3f9989f797ced9a2ecb8f7de90`. Preserved the pinned English corpus unchanged and recorded its duplicated section-heading number as a source discrepancy in `lean/SOURCE_BASELINE.md`. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Sections 54–59: clause-specific formalisation of National Assembly participation, legislative and oversight powers, evidence and compulsion, internal rules and committees, privilege, and public access/involvement. Lean CI 2039 and deployment 2241 passed for implementation commit `c1acb1836381663d6c83d71545d2dcb17ea714f8`. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 60: replace the aggregate delegation placeholder with clause-specific representation of the nine provincial delegations, ten-member composition, four special/six permanent split, the three additional special delegates, the Premier/designated-member special-delegate fallback, the section 61(2) appointment dependency, and the distinct delegation-head fallback. Lean CI **2043** passed (run [50538168230](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168230)); deployment **2245** succeeded (run [50538168886](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168886)) for implementation commit `13c5b9e3d2f7a100aa581503ff65c80acb54cbcd`. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Sections 61–62: clause-specific NCOP delegate entitlement, allocation, permanent-delegate eligibility, tenure, cessation, vacancies and oath models are implemented. The Section 61(2)(b) omission is explicitly recorded in the pinned source and by `Section61ParagraphBSourceRecord`; no operative text is reconstructed. All 8 Section 61 and 13 Section 62 audit/queue rows reconcile. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Both sections remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Sections 63–65: clause-specific NCOP sitting, presiding-officer and provincial voting models implemented; audit/queue mappings updated. Lean CI **2062** passed (run [50539533888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50539533888)), including the Lake build and verification summary. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and independent legal review.


- [x] Sections 66–72: clause-specific NCOP executive participation, local-government participation, legislative powers, evidence and information, internal rules, privilege, and public access/involvement are mapped. The prior queue gap-trace drift is reconciled; the full Chapter 4 audit now validates all 320 clauses. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). All remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation, amendment/commencement review and independent legal analysis.


- [x] Sections 73–76: clause-level legislative introduction, constitutional amendment thresholds/public process, section 75 delegate voting and section 76 mediation/special-majority models are reconciled (96 rows). Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Current-law and independent legal review remain outstanding; coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] Sections 96–102: direct proof anchors added for executive ethics, function transfer/assignment, national intervention trigger and safeguards, independent written-decision triggers/countersignature, and bounded absolute-majority no-confidence motions with differentiated consequences. Section 101 now separates its two writing triggers; section 102 bounds votes by Assembly membership. Audit and remediation mappings are updated. Lean CI full build and repository validators passed in run [50544439161](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544439161), including the corrected Section 102 presidential resignation proof in commit `6f2ea69`. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.
- [x] Sections 90–95: added direct proofs for acting-presidential succession/trigger/oath rules, Cabinet appointment limits, accountability/reporting, Deputy Minister appointment cap, executive continuity and pre-function oath. Corrected the source index's malformed Section 95 heading and reassigned its oath clause from Section 94(2) to Section 95(1), preserving the punctuation defect as provenance. All 97 Chapter 5 audit/remediation rows are synchronised. The full 37-target Lean build, source-index heading-boundary guards and repository validation passed in [50564347997](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564347997); website deployment passed in [50564348845](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50564348845).
- [x] Sections 83–89: presidential constitutional status and duties, enumerated functions, executive-authority vesting, vacancy-election and assumption/oath deadlines, term cap, removal grounds/threshold/consequences are represented; all 35 Chapter 5 audit/queue rows are mapped. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.
- [x] Sections 77–82: money-Bill classification/scope and procedure, mediation committee composition and bounded voting thresholds, presidential reconsideration and joint-rule procedure, constitutional challenges to Acts, prompt publication, commencement and Constitutional Court custody are formalised. Sections 81–82 remain in the unnumbered-text register, without synthetic clause rows. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). All remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Section 103: formalise the nine-province enumeration, Schedule 1A map-defined geographical areas, the permissive consequence-measures power, its legal/practical/other categories and reasonable-time qualification, and the post-commencement transfer restriction. Model and 14 audit/queue mappings updated in commits `2258bf7`, `0a9b2d0` and `601378d`. Lean build and full validators passed in CI [50544439161](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544439161); coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] Section 104: distinguish all four legislative-competence bases; formalise authority vesting, provincial-constitution power and conditional binding constraints, municipal assignment, two-thirds province-name-change request, both Schedule 4 incidental-power grounds and both recommendation grounds. Added direct Lean proofs and synchronised all 12 audit/queue rows in commits `c67fbd5`, `a579a74`, `3e80352`, `5d9a95b` and `e857ba9`. Lean build and repository validators passed in CI [50544439161](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544439161); coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- Section 102 validation follow-up: the full build exposed a remaining projection mismatch in the presidential no-confidence resignation theorem; the proof now explicitly extracts the three resignation consequences from the four-part result in commit `6f2ea69`. Fresh full CI verification is pending.

- [x] Section 105: added direct proofs for national prescription, provincial common-roll segment, minimum voting age, general proportional representation, 30–80 membership range and statutory membership formula. All six audit and queue rows now map to the corresponding theorem anchors in commits `a41bdc9`, `e6fe6ba` and `d7c2c27`. Lean build passed in CI [50544495680](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544495680); the synchronised audit/queue and full validators passed in [50544518707](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544518707). Coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] Sections 103–105 validation reconciliation: Section 103/104 build and validators passed in CI 50544439161; Section 105 build passed in 50544495680; synchronised Section 105 audit/queue and all repository validators passed in 50544518707; final documentation state passed in 50544531450. Historical-source-only status and legal review gates remain open.


- [x] Section 106: formalised voter-qualification eligibility; both limbs and exceptions of the paid-state-service exclusion; incompatible legislative memberships; insolvency, court-declaration and criminal exclusions with all temporal/appeal qualifications; the limited candidacy exception and national-law conditions; all three membership-loss grounds including rules-dependent absence; and mandatory vacancy filling under national legislation. Added direct theorem anchors and synchronised all 14 clause-audit and remediation-queue rows. Lean CI [50545710032](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50545710032) passed all 37 build targets and repository guards. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Sections 107–111: formalised both oath commitments and Schedule 2 timing; the five-year provincial legislature term, distinct Premier and President election duties and 90-day anchors, proclamation timing permission and caretaker competence; both mandatory dissolution routes with the majority/three-year and vacancy/30-day conditions; first-sitting timing, sitting/recess powers, extraordinary sittings and ordinary place; and Speaker/Deputy Speaker election, presiding authority, Schedule 3 procedure, removal quorum and additional presiding officers. Added direct theorem anchors and synchronised all 19 audit/queue rows. Lean CI [50546117582](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50546117582) passed all 37 build targets and repository guards. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Sections 112–115: formalised the strict-majority Bill quorum, one-third other-question quorum and constitutional exception; derived majority voting outcomes with the deciding vote on equality and the two-thirds deliberative-vote exception; completed the permanent NCOP delegate attendance requirement; and expanded legislative oversight, summons, oath/affirmation evidence, documents, reporting, bounded compulsion and public submissions. Added direct theorem anchors and synchronised all 21 clause-audit/remediation rows. Lean CI [50546680547](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50546680547) passed all 37 build targets and repository guards. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] Sections 116–118: separated internal-arrangements/rule-making, legislative privilege and public-access models; formalised democratic/accountability constraints, committee provisions, minority-party participation, proportional party assistance, opposition-leader recognition, speech/immunity holders and scope, national-legislation privilege power, direct remuneration charge, meaningful public involvement, open sittings, reasonable access/security measures and the committee-exclusion exception. Added direct theorem anchors and synchronised all 21 clause-audit/remediation rows. Lean CI [50547103558](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50547103558) passed all 37 build targets and repository guards. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [ ] **Chapter 6 Sections 119–124 (formalisation implemented; validation/review outstanding):** Sections 119–124 now have clause-specific models and theorem anchors. Audit and remediation mappings have been synchronised for all 27 indexed rows (12 for Sections 119–120; 15 for Sections 121–124). Full CI, amendment/commencement reconciliation and independent legal review remain outstanding. The original sequencing and legal-review gates remain: replace the coarse ProvincialMoneyBill mapping with clause-specific models and proofs. Sequence: Section 119 introducer eligibility and the narrower money-Bill introducer; Section 120's four classification grounds, closed ancillary-matter list, subject-matter exclusion and provincial-Act amendment-procedure duty; Sections 121–124 assent/reconsideration, Constitutional Court applications and thresholds, interim relief/costs, publication/effectiveness and signed-copy custody. Preserve Section 120's Seventh Amendment substitution note. Update Chapter 6 audit and remediation rows together, review ontology impact, and run all validators and Lean CI. Keep all clauses PARTIAL / HISTORICAL_SOURCE_ONLY until current-law reconciliation and independent legal review.


- [x] Sections 121–124: formalised Premier assent/reconsideration and Constitutional Court referral; challenge standing and 20%/30-day thresholds; interim suspension and costs preconditions; publication-based or Act-specified commencement; and signed-copy evidentiary status and post-publication custody. Added theorem anchors and synchronised all 15 indexed audit/remediation rows. Lean CI pending; clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] **Sections 125–127 — provincial executive authority and Premier functions:** added theorem anchors for Premier vesting/joint exercise, administrative capacity and national assistance, the NCOP 30-day dispute route, exclusive provincial-legislation implementation, provincial-constitution compliance, all four municipal assignment safeguards, and all six enumerated Premier function classes. Synchronised all 27 indexed audit/remediation rows. Lean CI and repository guards passed all 37 build targets in [50548984019](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50548984019); deployment passed in [50548984614](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50548984614). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation, provincial implementing-legislation review and independent legal review.
- [x] **Sections 119–124 validation repair:** corrected the malformed Section 119 currency-status cell and eleven misaligned Section 120 currency-status cells; retained explanatory model limitations in the remediation text. Lean compilation and all repository guards passed in [50548984019](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50548984019). Legal currency remains HISTORICAL_SOURCE_ONLY; current-law reconciliation and independent review are still open.


- [x] **Sections 128–130 — Premier election, assumption, term and removal:** Chief Justice designation/timing, Schedule 3 Part A, the 30-day vacancy-election limit, five-day assumption and Schedule 2 oath requirements are represented. Section 130 includes term boundaries, the two-term cap, vacancy-period exclusion, removal resolution/two-thirds/closed grounds, and the subsection (4) consequence threshold. All 11 indexed audit/remediation rows are synchronized. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] **Sections 131–136 — Acting Premier and Executive Council:** succession order, trigger, powers and oath for Section 131, and Executive Council composition, MEC appointment/assignment/dismissal, accountability, reporting, continuity, oath and ethics restrictions are represented. All 20 audit/remediation rows are synchronized. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] **Sections 137–141 — provincial executive transfers, municipal intervention and accountability:** distinct proclamation transfer and temporary assignment routes, Section 139 intervention/notice/dissolution/budget/recovery-plan safeguards, Section 140 decision/publication and Section 141 no-confidence anchors are represented. All 50 audit and 50 remediation rows are synchronized. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [x] **Sections 142–145 — provincial constitution adoption, content, certification and custody:** two-thirds full-membership threshold, national-constitution consistency, permitted alternative structures and traditional-monarch provisions, Speaker submission, separate certification tests, Premier assent/signature, Gazette publication, commencement, evidentiary status and post-publication safekeeping are represented. All 16 audit/remediation rows are synchronized. Full Lean build and all repository validators passed on commit `7d114466dca25b9dd9f02598136fa00a2f405495` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026752207)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51026753993)). Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.



- [x] **Sections 146–150 — national/provincial legislative conflicts:** formalised the Section 146 Schedule 4 conflict grounds, subsection (2)(c) purposes, Section 146(3) unreasonable-action ground, NCOP approval/deemed approval and reasons deadlines; added Section 147 precedence, Section 148 unresolved-conflict, Section 149 temporary-inoperability and Section 150 conflict-avoiding-interpretation proofs. Corrected the unnumbered Section 146 source heading by unique title and reassigned 22 clauses previously attributed to Section 145; all 288 Chapter 6 audit/remediation rows now have exact parity. Full 37-target Lean build, source-index generation and repository guards passed in [50563793542](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563793542); deployment passed in [50563794122](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563794122). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and independent legal review.

- [x] **Chapter 7 — Sections 151–153 textual formalisation:** refined section 151(4) into sixteen separate actor/action/interest propositions covering national and provincial government, compromise and impediment, ability and right, and powers and functions. Separated section 152(2)'s capacity-qualified striving duty from section 153(1)'s independent developmental duties; the latter preserves the administration/budgeting/planning process, both stated purposes, and separate national/provincial programme participation. Added direct theorem anchors and provision-specific mappings for all 14 existing audit rows. Audit status remains PARTIAL / HISTORICAL_SOURCE_ONLY pending doctrinal and current-law review; no factual compliance claim is made.

- [x] **Chapter 7 — Sections 154–157:** added direct proof anchors for intergovernmental support, municipality-establishment framework, municipal competence and assignment conditions, and Municipal Council electoral/composition rules. Updated all 40 clause-audit and remediation-queue declaration mappings. Full Lean build and Chapter 7 validators passed with the consolidated Sections 154–160 audit/queue in [50558728028](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728028). PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN retained pending current-law reconciliation and independent legal review.

- [x] **Chapter 7 — Sections 154–160:** formalised the remaining municipal provisions through direct proof anchors for Sections 154–159 and clause-level Council governance, non-delegable functions, voting, by-law procedure, openness and participation in Section 160. Tightened Section 158's candidacy exception so only the specified incompatibilities may be overcome by national legislation and the NCOP exception applies only to a Council member who is an NCOP delegate representing local government. Updated 43 audit mappings and synchronised 40 Chapter 7 remediation traces. Full Lean build and repository validators passed in [50558728028](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728028); the corrected source build passed in [50558728896](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728896), and documentation deployment passed in [50558761734](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558761734). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law reconciliation and independent legal review.

- [x] **Chapter 7 — Sections 161–164:** formalised the permissive national-framework limit on provincial privileges; separated the three Section 162 publication/accessibility requirements; added clause-specific Section 163 recognition and participation proofs; and formalised the permitted legislative routes for Section 164 residual matters. Refined the nine numbered-clause audit/queue mappings for Sections 162–163. Sections 161 and 164 are unnumbered source paragraphs, so they receive semantic proof anchors but no fabricated numbered-clause ledger rows. Lean source build, corrected 103-clause audit, full remediation-queue parity and documentation deployment passed in [50559209272](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559209272), [50559336652](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559336652), [50559363738](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559363738) and [50559364429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559364429). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law reconciliation and independent legal review.

- [x] **Chapter 8 — Sections 165–168:** added clause-specific theorem anchors for judicial authority and independence, court classes, Constitutional Court composition/jurisdiction and SCA composition/appellate jurisdiction. Updated corresponding Chapter 8 audit and remediation declaration traces. Full Lean build (37 targets), Chapter 8 audit and 1,555-clause remediation exact parity, source/coverage/amendment/schedule guards and website deployment passed in [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421) and [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 8 — Sections 169–173:** formalised High Court and lower-court jurisdiction boundaries, statutory court procedure, constitutional invalidity/remedy/confirmation routes and inherent judicial powers. Updated Chapter 8 audit and remediation declaration traces. Full Lean build, exact audit/queue parity, repository guards and website deployment passed in [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421) and [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 8 — Sections 174–180:** added proof anchors for judicial appointment routes, acting appointments, tenure/remuneration, judicial removal/suspension, JSC composition and alternates, prosecuting authority structure/powers, and permissive administration-of-justice legislation. Added explicit Section 174(5) prior-judicial-service threshold and Section 180 residual-scope condition. Updated the existing audit and remediation traces. Full 37-job Lean build, all 124 Chapter 8 clause checks, 1,555-clause exact remediation parity, source/section/amendment/schedule/coverage guards and website deployment passed in [50560451915](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560451915) and [50560452292](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560452292). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 9 — Sections 181–187:** expanded the common institutional guarantees; formalised Public Protector functions and tenure; Human Rights Commission duties and annual rights-information categories; CRL Commission's three primary objects, statutory-bounded council recommendation and composition requirements; and Gender Equality Commission mandate/additional statutory powers. Added direct proof anchors and synchronised 44 existing Chapter 9 audit/remediation mappings. Full 37-target Lean build, all 84 Chapter 9 audit checks, exact 1,555-row remediation parity and repository guards passed in [50561309904](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561309904); final documentation validation passed in [50561337902](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561337902) and website deployment in [50561338483](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561338483). Keep all clauses PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law, statutory, precedent and independent legal review. The pinned English source's duplicated Section 193 heading at the broadcasting provision (expected Section 192) is recorded for provenance correction; do not silently rewrite the source corpus.
- [x] **Chapter 9 — Sections 188–194:** formalised the Auditor-General's mandatory/discretionary audit scope, reporting and statutory-powers limbs; Auditor-General tenure bounds; Electoral Commission functions, result deadline and composition; appointment qualifications and Assembly thresholds; and removal grounds, differentiated vote thresholds, suspension and mandatory removal. Added direct Lean theorem anchors and synchronised all existing audit/remediation declaration mappings for Sections 188, 190, 193 and 194. No numbered audit rows were fabricated for Sections 189 or 191 because they are absent from the current source-derived audit; the Section 192 heading is verified as a source typo (canonical section 192), and the supplied Markdown remains unchanged pending an explicitly reviewed source-baseline refresh. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law reconciliation, statutory/precedent review and independent legal review. Full 37-target Lean build, all Chapter 9 audit checks, repository guards and website deployment passed in [50562580746](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562580746) and [50562581345](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562581345).
- [x] **Chapter 10 — Sections 195–197:** added direct proof anchors for the nine public-administration values, the service-standard and legislative frameworks, Public Service Commission safeguards/functions/composition/appointment/removal, and public-service employment, political neutrality and provincial personnel control. Updated all 63 existing Chapter 10 clause-audit and remediation declaration mappings. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; Full 37-target Lean build, all 63 Chapter 10 audit/remediation mappings, repository guards and website deployment passed in [50562743409](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562743409) and [50562743993](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562743993).
- [x] **Chapter 11 — Sections 198–210:** corrected the unconditional Parliamentary-notification requirements in Sections 201 and 203; added direct proof anchors across national-security principles, security services, defence, policing and intelligence; synchronised existing clause-audit/remediation declaration traces. PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN; Full 37-target Lean build, Chapter 11 audit checks, repository guards and website deployment passed in [50562852703](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562852703) and [50562853289](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50562853289).
- [x] **Chapter 12 — Sections 211–212:** formalised the customary-law temporal qualification, judicial application rule, local traditional-leadership role and distinct legislative authority for houses and councils; added direct theorem anchors and synchronised existing clause-audit/remediation traces. PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. Full 37-target Lean build, Chapter 12 audit checks, repository guards and website deployment passed in [50563020597](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563020597) and [50563021275](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563021275).
- [x] **Chapter 13 — Sections 213–230A:** corrected alternative Revenue Fund withdrawal routes and the conditional municipal fiscal-power division/consultation rules; added direct proof anchors; repaired provision-specific audit/remediation mappings. Section 226's source heading omits its number but is now resolved by unique title; eight operative clauses and two metadata spans are correctly assigned to Section 226, with the defect retained in provenance. PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN. Full 37-target Lean build, all 112 Chapter 13 audit checks, source-index generation, audit/queue parity and repository guards passed in [50563534917](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563534917); deployment passed in [50563535581](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50563535581).

- [x] **Schedule 6 item 21 — required legislation and interim arrangements:** modelled all six source subitems separately, including the reasonable-period duty, sections 198(b) and 199(3)(a) enforcement gates, section 217(3) deadline and section 217(2) policy safeguard, interim NCOP delegation-voting procedure and municipal taxing-authority continuity. Added seven theorem anchors and promoted item 21 from PARTIAL to MODELLED, while retaining historical/current-law qualifications. Repaired MAP-032's overbroad declaration-link claim after CI confirmed the Lean build succeeded but ontology validation failed on six absent literal identifiers. New full CI run remains the acceptance gate.

- [x] **Schedule 6 item 22 — national unity and reconciliation:** refined the amnesty transition model to include the notwithstanding/repeal overrides, statutory-purpose limitation and express validity limb; separately theorem-anchored the 1997 date substitution from 6 December 1993 to 11 May 1994. Promoted item 22 from PARTIAL to MODELLED. Substantive amnesty doctrine, individual decisions and later legal effects remain outside this bounded transition model.

- [x] **Schedule 6 coverage-validator reconciliation:** aligned the hard-coded item-level status allowlist and aggregate count with the canonical Schedule 6 clause audit (22 MODELLED, six PARTIAL). Items 15, 16 and 20 had already been promoted in the audit but were omitted from the validator's allowlist; items 21 and 22 are now included as well. Schedule 6 as a whole remains PARTIAL / NOT_A_CURRENT_LAW_AUDIT.

- [x] **Schedule 6 items 23–26:** formalised the interim Bill of Rights text and separate lapse rules; former public-administration/security provisions, Chapter 13 commissions and proclamation savings; transitional legislative disqualification including appeal and five-year endpoints; and local-government transition including traditional-leader qualifications, replacement-council endpoint and 30 April 2000 cutoff. Added sixteen theorem anchors across items 23, 24 and 26 plus two disqualification proofs for item 25. Promoted all four clause audit entries to MODELLED and reconciled coverage validator and inventory (26 MODELLED / two PARTIAL). Historical and current-law qualifications retained.

- [x] **Schedule 6 items 7 and 14 — complete numbered-item audit:** added a theorem for the full temporary NCOP delegation rule, including its first-sitting endpoint and former-senator/party nomination provisions; reconciled item 14's full assignment, 10-day tabling, necessity, disapproval and savings predicate with its existing three proofs. Promoted both audits to MODELLED and synchronized the coverage validator and source inventory. All 28 numbered Schedule 6 items are now MODELLED; Annexures A–D remain PARTIAL and the schedule remains outside current-law certification.


- [x] **Schedule 6 item 7 validation-reference repair:** corrected the stale theorem identifier in the clause audit. The declared Lean theorem `schedule6_initial_ncop_table_has_fiftyFour_permanent_delegates` was already present and the Lean build passed; only the audit register had the incorrect `...delegation_table...` spelling. No scope expansion or annexure work was undertaken. Full Lean validation after this repair remains the acceptance gate.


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


- [x] **Chapter 7 — Section 151(2) remediation trace:** corrected the actual failing queue key (Section 151(2), not Section 151(1)) by synchronizing its Lean declaration, unresolved gap and legal-currency status to the chapter audit. This changes no constitutional model or legal status. Runs [50570789909](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570789909), [50570795258](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570795258) and [50570798304](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50570798304) exposed the same trace drift; a fresh full workflow remains the acceptance gate.


- [x] **Chapter 7 — Section 151 remediation parity:** synchronized declaration, unresolved-gap and legal-currency traces for all four Section 151 clauses against the canonical chapter audit after the full validator exposed successive row-level drift. The Section 151 clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean validation is still required; this is not a substantive legal-completion claim.


- [x] **Schedule 6 Annexure A — items 1–3:** added explicit party-list and equal seat-split models, including preference ordering, candidate-count cap, national-list/regional-list fallback and regional reservation evidence; added theorem anchors and updated the audit register. Annexure A remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE pending remaining item-level work and temporal legal review.


- [x] **Chapter 7 remediation queue full-chapter reconciliation:** synchronized all Chapter 7 queue declaration, unresolved-gap and legal-currency traces against the canonical clause audit after sequential failures exposed drift beyond Section 151. No constitutional semantics or legal status were altered; full Lean validation remains pending.


- [x] **Schedule 6 Annexure A — items 4–13:** extended the formalisation to provincial lists, section 105 seat counts, Commission designation, duplicate candidacy, supplementation limits, vacancy succession and party-membership continuity. Corrected two Lean proof errors exposed by the preceding CI run. Items 14–16 and complete temporal/doctrinal reconciliation remain outstanding; Annexure A remains PARTIAL.


- [x] **Schedule 6 Annexure A — items 14–16:** modelled the deletion of former items 24 and 26 and the two definition operations in former item 25. The model records historical editorial changes only. Also repaired the two compile defects identified in the preceding CI run; fresh full Lean validation remains the acceptance gate. Annexure A remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE.




- [x] **Schedule 6 Annexure B — national Government of National Unity:** decomposed the broad transitional model into item-level structures for consultation, Executive Deputy Presidents, Cabinet composition, portfolio governance/consensus, deputy ministers and accountability. Added theorem anchors and updated the Schedule 6 audit. Annexure B remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE pending temporal reconciliation and factual historical evidence.
- [x] **Schedule 6 Annexure A — Lean projection correction:** corrected the invalid right-associated conjunction projection reported by run 50572148507; fresh CI is required.


- [x] **Schedule 6 Annexure C — provincial Government of National Unity:** decomposed section 132(1)–(8) and section 136(3)–(6) into dedicated governance, consensus/decision-precedence and accountability models with theorem anchors. Reused the shared section 91(9) quota/surplus model. Annexure C remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE pending historical event evidence and temporal reconciliation.
- [x] **Clause-remediation queue trace repair:** corrected the Section 151(1) declaration trace to match the canonical Chapter 7 audit after CI exposed drift; no clause status or substantive model was changed. Fresh CI remains the acceptance gate.


- [x] **Schedule 6 Annexure D — former-Constitution amendments:** decomposed the seven amended provisions into targeted models covering policing command, former-force integration, Defence Force mandate, public-service continuity/review, rationalisation and asset/liability devolution. Added theorem anchors and expanded the Schedule 6 audit. Annexure D remains PARTIAL / HISTORICAL_TRANSITIONAL_SOURCE; historical facts and current legal effect are not inferred.
- [x] **Section 151(1) remediation queue trace:** synchronized both the declaration and unresolved-gap fields to the canonical Chapter 7 audit after CI exposed the remaining drift; validator and legal status remain unchanged.


- [x] **Section 151(1) queue-gap trace correction:** replaced the queue's copied audit summary with the canonical unresolved-gap text. This repairs metadata parity only; no constitutional semantics or legal status changed. The prior Annexure D Lean run [50573310365](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50573310365) built all 37 Lean targets but failed this queue check; a fresh full workflow is required.


- [x] **Section 151(1)–(4) remediation trace reconciliation:** aligned all four queue rows' declaration, unresolved-gap and legal-currency fields with the canonical Chapter 7 clause audit. The failed workflow exposed the clause 2 mismatch; full reconciliation also corrected stale fields in clauses 1, 3 and 4. No model semantics or status changed. All four clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY; full Lean validation is required.


- [x] **Section 151 queue field mapping:** corrected the four Section 151 queue rows after CI exposed that the audit's operative-rule text and unresolved-gap text had been placed in the wrong queue columns. The queue's unresolved-gap and legal-currency fields now match the canonical audit schema; all four remain PARTIAL / HISTORICAL_SOURCE_ONLY. Fresh Lean validation is required.


- [x] **Full Chapter 7 remediation-queue trace reconciliation:** after CI exposed further drift at section 152(1), compared all 1,555 PARTIAL queue records against the canonical audits for Chapters 1–13. Corrected 86 stale declaration/unresolved-gap fields across 80 Chapter 7 rows; other chapters were already in parity. Preserved operative assessments, remediation plans, gates and work statuses. No Lean semantics or legal classifications changed. Fresh full CI remains the acceptance gate.


- [x] **Chapter 7 — Section 156(2) and (5) permission semantics:** corrected the competence model so permissive by-law and incidental-power entitlements are not treated as compulsory exercises. Added clause-specific proof anchors and synchronized the audit and remediation traces. The clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending statutory, doctrinal and factual review; full CI validation is the acceptance gate.


- [x] **Remediation queue trace integrity — Chapter 1, section 3(2):** restored the operative-rule and unresolved-gap fields accidentally overwritten during the Section 156 update, using the canonical Chapter 1 clause audit. The Section 156 Lean build completed 37/37 and preceding validators passed, but run [50576316040](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50576316040) failed at queue validation on this unrelated row. Fresh full validation remains required; no legal status changed.


## Section 156 semantic refinement — trace-integrity follow-up (20 December 2026)

- Section 156(2) by-law authority and section 156(5) incidental-power entitlement remain modelled as permissive/conditional rights, not compulsory exercises.
- The first post-change CI run built all 37 Lean targets but failed the remediation-queue validator. Investigation found that Section 156 wording had been copied into unrelated queue assessments/gaps and twelve unrelated Chapter 7 audit rows.
- Rebuilt the queue's four mirrored fields from chapter audits across all 1,555 PARTIAL records, correcting 585 field mismatches with zero unmatched records. Restored the twelve unrelated Chapter 7 audit rows from the prior verified audit snapshot; retained the intended current Section 156(2)/(5) audit entries.
- All affected clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY. No current-law or factual compliance conclusion is made. Full CI revalidation is pending.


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


## Section 160(1) Lean integration correction (20 December 2026)

- Corrected the duplicate theorem declarations and obsolete committee-permission field reference detected by CI for `912a445`.
- Kept the original Section 160(1) model and its four direct proof anchors as the single canonical implementation.
- Full repository validation is pending on the correction commit.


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

- Reconciled Constitution section 161 with section 28 of the Local Government: Municipal Structures Act 117 of 1998. Provincial legislation must provide the statutory minimum protections; until enacted, section 28(2) applies the privileges to all Municipal Councils in the province.
- Added Lean representation of the national minimums and interim fallback, with separate proof anchors.
- Registered Swartbooi [2003] ZACC 25 and Dikoko [2006] ZACC 10 as bounded initial authority references. The recorded scope preserves Dikoko's express reservation of questions about protection outside Council/committee proceedings and executive functions.
- Provincial enactment/commencement inventory, amendments and later-treatment review remain open. Section 161 remains historical-source-only for currency purposes.


## Section 163 procedural-duty interpretation (20 December 2026)

- Reviewed the Section 163(1) source text and the existing OrganisedLocalGovernment model and proof anchors.
- The mandatory constitutional duty is imposed on Parliament: a section 76 Act must provide for recognition of national and provincial municipal organisations and determine procedures through which local government may consult, designate NCOP representatives and participate in the section 221(1)(c) process.
- The word “may” qualifies the participatory acts available to local government. It does not convert those acts into three unconditional duties to participate. The existing model correctly requires the procedures to be established while not representing actual exercise of every procedure as a validity condition.
- Added an explanatory Lean comment to preserve this actor/modality distinction. Existing clause-level proof anchors remain unchanged; Section 163 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and amendment reconciliation, provincial/national implementation evidence and independent review.


## Section 163 documentation build correction (20 December 2026)

- The first CI run after adding the Section 163 actor/modality comment found two adjacent Lean documentation comments before the same declaration. Merged them into one declaration comment; no theorem or legal model semantics changed.
- A fresh full CI run is required for the corrected source.


## Section 161 provincial enactment inventory — first source pass (20 December 2026)

- Nine-province inventory established as a controlled source register.
- Positively identified North West Municipal Structures Act 3 of 2000, s 3 (historical evidence; current consolidated status and Act 4 of 2000 amendment effect open), and Western Cape Privileges and Immunities of Councillors Act 7 of 2011, ss 2–4 (commencement verified; amendment chain still open).
- Seven provinces remain NOT IDENTIFIED IN THIS REVIEW, not declared to have no legislation. Free State's non-commencement statement in Swartbooi is historical only.
- Added automated nine-province inventory validation to the Lean workflow. Section 161 legal-currency status remains HISTORICAL_SOURCE_ONLY pending primary Gazette and amendment reconciliation.


## Section 161 inventory validation correction (20 December 2026)

- The first CI execution reached the new register guard and correctly rejected the Free State row because its enactment-description field did not use the same explicit NOT IDENTIFIED IN THIS REVIEW wording as the other unverified provinces.
- Corrected the row to distinguish the historical 2000 non-commencement evidence from the unresolved present-day position.
- Recorded a conflicting Western Cape Department annual-report Act number (Act 2 of 2011) against the primary Act/Gazette and Provincial Legislature evidence identifying Act 7 of 2011. The register follows the primary-source identification and preserves the discrepancy for reconciliation.


## Section 161 provincial Gazette discovery audit (20 December 2026)

- Added the public SAFLII provincial-Gazette index and official Western Cape Gazette archive to the source-discovery record.
- Recorded that Sabinet advertises comprehensive provincial Gazette and point-in-time provincial legislation collections, but those subscription corpora were not searched in this pass.
- Confirmed that the exact Western Cape Gazette 6937 issue PDF, North West Act 3/2000 and Act 4/2000 commencement/amendment instruments, and the seven remaining provinces' complete Gazette histories are still outstanding.
- Kept all seven unlocated provinces as NOT_IDENTIFIED_IN_REVIEW rather than treating search silence as proof of non-enactment. No province-specific section 28(2) fallback conclusion is made.
- Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY. This is a source-access and search-methodology refinement, not a legal-completion claim.


## Section 161 — five provincial enactments identified (20 December 2026)

- Identified Gauteng Privileges and Immunities of Councillors Act 1 of 2002 from Gauteng Provincial Gazette Extraordinary No. 90, 8 April 2002; recorded s 2's speech, immunity, unlawful-act, dissent, arrest/service and confidentiality provisions.
- Identified Free State Privileges and Immunities of Municipal Councillors Act 2 of 2002 from official Provincial Gazette No. 50, 2 August 2002. Swartbooi [2003] ZACC 25, para 9 fn 7, confirms publication and commencement on that date. Recorded its public-interest qualification as a live compatibility issue, not a resolved invalidity finding.
- Identified Northern Cape Act 7 of 2000 from the provincial original-legislation index and corroborating Constitutional Court litigation material. Exact official title, operative sections, primary Act text, commencement and current status remain open.
- Together with North West Act 3 of 2000 and Western Cape Act 7 of 2011, five provinces now have positively identified enactments. Eastern Cape, KwaZulu-Natal, Limpopo and Mpumalanga remain NOT_IDENTIFIED_IN_REVIEW, not confirmed non-enactment.
- Revised the provincial register and source audit to supersede the earlier seven-province search result. No current province-specific section 28(2) fallback conclusion is made.
- Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending primary text and current legal-currency verification.


## Section 161 municipal subordinate-legislation screening (20 December 2026)

- Reviewed apparent Eastern Cape and KwaZulu-Natal Gazette hits for municipal councillor privilege language.
- Classified the Port St Johns rules and procedures by-law (Eastern Cape, 2015) and Greater Kokstad powers/privileges/immunities by-law (KwaZulu-Natal, 2013) as municipal subordinate legislation, not province-wide Acts enacted under section 161.
- Kept Eastern Cape and KwaZulu-Natal, together with Limpopo and Mpumalanga, as NOT_IDENTIFIED_IN_REVIEW rather than asserting non-enactment.
- The inventory remains five identified provincial enactments, four not identified in the review. Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY.


## 22 December 2026 — Section 17 audit correction and Section 18 formalisation

- Section 17's single operative sentence is an unnumbered text span, already reconciled in U007. Removed its erroneous duplicate entry from the numbered Chapter 2 audit and the PARTIAL remediation queue; retain the existing section-level review record and unnumbered-text classification.
- Section 18's universal holder is now explicit in Lean: `Section18UniversalAssociationEntitlement (Person)` quantifies the freedom-of-association guarantee over an arbitrary person, with a kernel-checked projection theorem. Updated U008 and the Section 18 review record.
- No ontology concept change was required: the work refines the existing right-bearing person and right concepts. Final verification is pending on the combined commit.


## 22 December 2026 — Section 19(1) political-choice formalisation

- Added a person-indexed citizen entitlement for the general freedom of political choice and each of the three included rights in section 19(1), with four direct proof projections.
- Reconciled the four section 19(1) Chapter 2 audit and remediation records with the full section-level declaration inventory. Preserved the distinction between subsections (2) and (3) and the adult-citizen scope in subsection (3).
- The work remains source-text formalisation, not a determination of electoral-law compliance, party-registration eligibility, campaign restrictions or any particular person's legal status.


## 22 December 2026 — Section 20 citizenship protection

- Added a universally quantified, citizen-specific prohibition on deprivation of citizenship, with a direct theorem for an arbitrary citizen.
- Updated U009 and the existing section 20 review log; retained the boundary that the section does not create a corresponding non-citizen entitlement.
- Current-law, statutory and fact-specific citizenship questions remain unassessed.


## 22 December 2026 — Section 21 movement and residence formalisation

- Added a person-indexed model for the two universal rights and four citizen-specific rights in section 21, with six direct proof projections.
- Updated all four Chapter 2 audit and remediation records and the existing section-level review entry. Preserved the exact difference between “everyone” and “every citizen”.
- Legal restrictions, border-control and immigration legislation, current-law reconciliation and factual application remain open.


## 22 December 2026 — Section 22 trade and profession choice

- Added a person-indexed citizen entitlement and projection theorem for the free choice of trade, occupation or profession.
- Preserved the distinct permissive rule that practice may be regulated by law; no validity of a particular regulatory scheme is inferred.
- Updated U010 and the existing section 22 review log. Current-law, statutory and factual review remains open.


## 22 December 2026 — Section 23(1) fair labour practices

- Added the universal person-indexed fair-labour-practices entitlement and its direct projection theorem.
- Reconciled the section 23 declaration inventory and the subsection (1) audit/remediation record; preserved the distinct holder classes and permissive statutory powers in subsections (2)–(6).
- No substantive fairness test, statutory compliance finding or fact-specific application is claimed.


## 22 December 2026 — Section 23(2) worker rights

- Added a person-indexed worker entitlement for the three distinct rights in subsection (2), with direct proof projections.
- Updated all four subsection (2) audit/remediation rows and the section-level declaration inventory; preserved employer and organisation rights as separate later clauses.
- No worker-status test, statutory compliance or lawful-strike determination is claimed.


## 22 December 2026 — Section 23(3) employer rights

- Added a person-indexed employer entitlement for forming/joining an employers' organisation and participating in its activities/programmes, with separate proof projections.
- Updated all three subsection (3) audit/remediation rows and the section-level declaration inventory. Preserved the distinction between workers, employers and organisations.
- No employer-status determination, statutory compliance or fact-specific application is claimed.


## 22 December 2026 — Section 23(4) labour-organisation rights

- Added a distinct organisation-domain model for trade unions and employers' organisations and their three constitutional rights, with separate proof projections.
- Updated all four subsection (4) audit/remediation rows and the full section 23 declaration inventory. Kept organisation rights distinct from worker and employer personal rights.
- No registration, organisational-autonomy or statutory-compliance conclusion is claimed.


## 22 December 2026 — Section 23(5)–(6) legislative powers

- Added direct theorem anchors for the national-legislation route and conditional section 36(1) rule in subsection (5), and for the collective-agreement/legislation route and conditional section 36(1) rule in subsection (6).
- Updated the two audit/remediation records and the section-level declaration inventory. Preserved the permissive character of both powers.
- No actual enactment, arrangement validity, adequacy or factual compliance is claimed.


## 22 December 2026 — Section 24 environmental-rights formalisation

- Added the unrestricted person-indexed entitlement for both rights in section 24(a) and (b), with separate proof projections.
- Refined the existing environmental-right model to distinguish reasonable legislative and other measures, cover all three enumerated aims and preserve the justifiable economic/social development qualification.
- Updated all six clause audit/remediation records, the section-level review log, the Chapter 2 audit validator, the declaration mapping and the ontology mapping. Corrected the review description to refer to paragraphs (a) and (b), not fictitious numbered subsections.
- No finding is made about actual environmental conditions, adequacy or implementation. The six records remain PARTIAL / HISTORICAL_SOURCE_ONLY; CI and further legal review remain required.


## 22 December 2026 — Sections 25–31 audit reconciliation and formalisation

- Section 25's 18 source records and Section 26's three records were reconciled to their existing detailed models; their audit/queue parity and full CI were verified on commit `35830f7419f21c9e5872047ded19e67bf4ba6197`.
- Section 27's six source records were reconciled to the existing `SocialRightsGuarantee` model. Exact audit/queue parity, full Lean build and repository validators passed on commit `a0111734d1d4943a4e5f288d518e9663390070e5`; subsequent validation was recorded on `624421d492cd3cc3f225d173535666c4461bfcec`.
- Section 28's 16 records were reconciled to the existing child-rights model. The Chapter 2 validator was corrected to accept independently traceable clause-level declarations and qualified Lean constructors; all 16 audit/queue records match. Full Lean build and repository validators passed on `e5f22da03459312c014d20d0d66fc32836686273` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50996120563)). Section 28 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 29's 12 records were reconciled to the existing education model, preserving the distinct basic/further education realisation regimes, the public-institution language-right conditions, all three alternatives-assessment factors, the independent-institution conditions and the permissive subsidy rule. Audit/queue parity is exact; combined CI is pending. Section 29 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 30's existing unnumbered source span U011 was reviewed and confirmed complete at the source-to-model traceability level: the two activities remain independent, and the Bill of Rights consistency qualification applies to their exercise. No duplicate clause-audit row or Lean abstraction was added.
- Section 31's existing activity inventory was strengthened with an explicit community-member non-denial entitlement and a separate conditional exercise-compatibility rule. All four audit/remediation rows and the section review log now trace to the revised model; exact audit/queue parity is verified. Full CI for the combined Section 28–31 changes is pending. Section 31 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 32 (access to information) is reconciled and validated. The access-claim/implementation-duty separation, optional burden-relief condition, four audit/remediation rows and review log passed full Lean build and repository validators on commit `143f47fb8fb5c25d5411b45942ad71a2b47b05a8` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997010507)). Section 32 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 33 (just administrative action) is reconciled and validated. Individual action guarantees and the State's legislative implementation duty are separate Lean structures; all six audit/remediation rows and the review log passed full Lean build and repository validators on commit `674c1004472e4953ea518d92bafd9fc9ee4057c0` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50997312711)). Section 33 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 34 (access to courts) was reviewed and confirmed against unnumbered-text register U012 and the existing `AccessToCourtsRight` model; no duplicate formalisation or numbered audit row was warranted. Section 34 remains HISTORICAL_SOURCE_ONLY.
- Section 35 (arrested, detained and accused persons) has been formalised and reconciled. The arrested-person first-appearance outcomes and conditional release, detainee lawfulness challenge and dignity conditions, separate fair-trial guarantees, trial-language alternative and both evidence-exclusion grounds are explicit. All 40 audit and remediation records retain required section-level provenance while adding clause-specific model references and assessments. Full Lean build and repository validators passed on commit `b9b02c238c05163b644868fbe96956e8d3eb4195` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51000686900)); deployment pre-check passed and deployment was skipped by workflow conditions. Section 35 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 36 (limitation of rights) is reconciled. The existing proportionality model was retained, an explicit Section 36(2) no-authorised-route theorem was added, all seven audit/queue rows have clause-specific references, and the original duplicated `26. Limitation of rights` source heading is intentionally preserved; the source-mapping register maps that span to constitutional Section 36. Exact ledger parity and source-manifest hash parity are verified. The combined Section 35–36 full Lean build and repository validators passed on commit `b9b02c238c05163b644868fbe96956e8d3eb4195` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51000686900)). Section 36 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 37 (states of emergency) is reconciled and validated. Emergency extensions explicitly require a National Assembly resolution; competent-court review is represented; initial and repeated emergency-detention reviews include timing, application, hearing, representation and written-reasons safeguards. All 31 audit/remediation rows and the review log are reconciled. Full Lean build and repository validators passed on commit `6a8e79d35a036e8f1841491ddf4121819ed94d20` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51001285533)); deployment pre-check passed and deployment was skipped. Section 37 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 38 (enforcement of rights) is reconciled and validated. The five standing categories are proved complete. A declaration of rights is now explicitly modelled as one form of appropriate relief, with a separate witness proving that appropriate relief need not include a declaration; the case-specific remedy predicate still requires necessity and tailoring. All six audit/remediation rows and the review log are reconciled. Full Lean build and repository validators passed on commit `f6c06fd61c39d714cf6ba81857fb82f66565bfaf` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002046554)); deployment pre-check passed and deployment was skipped. Section 38 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 39 (interpretation of the Bill of Rights) is reconciled and validated. The mandatory consideration of international law is distinguished from the permissive consideration of foreign law; completeness proofs cover interpretive instructions, founding values, development tasks and additional-right source classes. All six audit/remediation rows and the review log are reconciled. Full Lean build and repository validators passed on commit `405b598468fb53154e29789441765607c68e73d0` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002487020)); deployment pre-check passed and deployment was skipped. Section 39 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 40 (Government of the Republic) is reconciled and validated. The existing three-sphere and Chapter 3 compliance models were retained; a completeness proof confirms that all three constitutional spheres appear in the canonical list. Both audit/remediation records are reconciled. Full Lean build and repository validators passed on commit `2449ed2070773fb59817a1fdccd4827c112412bc` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51002971147)); deployment pre-check passed and deployment was skipped. Section 40 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 41 (principles of co-operative government and intergovernmental relations) is reconciled and validated. Completeness proofs cover all eight principal duties, six co-operation mechanisms, both information/consultation actions and three integrity dimensions. All 20 audit/remediation rows are reconciled. Full Lean build and repository validators passed on commit `f09bfbc2b0da76faa54d6c2aa23af0ba4e43f790` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003444261)); deployment pre-check passed and deployment was skipped. Section 41 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 42 (composition of Parliament) is reconciled and validated. Corrected the Section 42(1) audit mapping to the actual two-House inventory and added a completeness proof that both House constructors appear in the canonical list. The remaining models capture House participation, distinct mandates, the NCOP's non-exhaustive `mainly` qualifier, extraordinary summoning and the parliamentary seat route. All eight audit/remediation records have exact parity and all declarations resolve. Full Lean build and repository validators passed on commit `476fb2738d75a86d176dc90c8f052af0c67a0509` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51003930884)); deployment pre-check passed and deployment was skipped. Section 42 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 43 (legislative authority of the Republic) is reconciled and validated. The national/Parliament, provincial/provincial-legislatures and local/municipal-councils allocation has completeness proofs in both directions: every sphere is assigned and every institution is allocated. All four audit/remediation rows have exact parity. Full Lean build and repository validators passed on commit `9f127c68b1e602685831d5b35990c4a7bceb2e70` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51004303947)); deployment pre-check passed and deployment was skipped. Section 43 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 44 (national legislative authority) is reconciled and validated. The National Assembly's broad legislative power, Schedule 4 inclusion and qualified Schedule 5 exclusion are separate propositions; all five Schedule 5 intervention grounds are enumerated and completeness-proved. The fifth ground preserves both unreasonableness and prejudice. Existing NCOP powers, assignment exception, Schedule 4 incidental legislation and constitutional constraints remain distinct. All 17 audit/remediation rows have exact parity. Full Lean build and repository validators passed on commit `67abaa6dd015b1fa0e7ebb9aab859287de43e0e5` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005022772)); deployment pre-check passed and deployment was skipped. Section 44 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 45 (joint rules and orders and joint committees) has been reviewed and confirmed against its existing detailed model. The ten records and their model references already distinguish each committee function, annual constitutional review, the permissive time-limit power and equal committee privileges/immunities. No duplicate formalisation was warranted. Section 45 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 46 (composition of the National Assembly) is reconciled and validated. The operative composition model preserves the 350–400 range, women-and-men wording, electoral-system requirements, national common voters roll, minimum voting age of 18 and “in general” proportionality; the subsection (2) statutory formula is modelled separately. The older conflated `NationalAssemblyElection` aggregate is marked legacy compatibility-only and excluded from source mapping. All six audit/remediation rows have exact parity. Full Lean build and repository validators passed on commit `61e4a4df55fd390ae2146c9f11e5f8044756262b` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51005759908)); deployment completed successfully. Section 46 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 47 (membership of the National Assembly) is reconciled and validated. Both express exceptions to the remunerated-State-service disqualification have direct proof anchors; all 14 audit/remediation records map to eligibility, candidacy, membership-loss and vacancy-filling models. Full Lean build and repository validators passed on commit `3055fe11d52438a38e8cbca1fa32b7aae7ff62f1` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006411001)); deployment pre-check passed and deployment was skipped. Section 47 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 48 (oaths and affirmations) is reconciled and validated. Unnumbered-text register entry U016 points to the detailed `Section48AssemblyMemberOath` model and its proof, rather than the legacy aggregate; the older aggregate is marked compatibility-only. Full Lean build and repository validators passed on commit `95c597303aa19438ca6409793f12825e6ea78061` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51006844653)); deployment pre-check passed and deployment was skipped. Section 48 remains MODEL_SCOPE_RECONCILED / HISTORICAL_SOURCE_ONLY.
- Section 49 (duration of the National Assembly) has been reviewed and confirmed against the existing five-year term, 90-day election deadlines, section 190 trigger and caretaker-period models. All four audit/remediation rows have exact parity and declarations resolve; no duplicate formalisation was warranted. Section 49 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Section 50 (pre-term dissolution of the National Assembly) is reconciled and validated. The President's subsection (1) duty requires both a majority resolution of all Assembly members and three years since election; the Acting President's subsection (2) duty requires both a presidential vacancy and failure to elect a new President within 30 days. All six audit/remediation rows trace these distinct triggers and consequences. Full Lean build and repository validators passed on commit `227c5aed3ef6233e05f0d770cb63551b3ce688c6` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51007421298)); deployment pre-check passed and deployment was skipped. Section 50 remains PARTIAL / HISTORICAL_SOURCE_ONLY.
- Sections 51–53 (sittings, presiding officers and Assembly decisions) are reconciled. The mandatory first sitting, 14-day/Chief Justice timing, three alternative-venue grounds, Speaker/Deputy Speaker election and removal rules, quorum thresholds, majority-of-votes-cast rule and presiding-member vote exceptions are represented in the operative Parliament models. The latest pre-follow-up full Lean build and deployment workflow passed on commit `4eee68d5908235bde44fba3c04f0ab169bfbd737` ([Lean CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51008145432); [deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51008146608)).
- Section 54 is an unnumbered operative provision and remains in U020, not a synthetic clause row. U020 points to the detailed model and theorem distinguishing the President, non-member Cabinet members and non-member Deputy Ministers; the superseded generic aggregate is compatibility-only.
- Section 55's eight audit/queue rows have exact parity. The detailed model preserves permissive legislative options, the money-Bill exclusion, mandatory national executive accountability and oversight of both national executive authority and any organ of state. The older Sections 55–56 aggregate is compatibility-only because it conflates provisions and narrows oversight scope.
- Section 56's five audit/queue rows have exact parity. The compulsion model now explicitly identifies any person or institution as the target class, alongside the statutory/rules authority and paragraph (a)/(b) scope. Sections 54–56 remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean build and all repository validators passed on commit `6ebb7bceddfe1b1df9a8fdd895390dc901970486` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024434206)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51024435653)). Section 57's eight audit records were reviewed against its internal-control, rules-making, committee, minority-participation, party-assistance and opposition-leader models; no duplicate formalisation was warranted. Section 58's seven audit/queue rows now distinguish the Assembly/committee proceedings location from the protected acts and resulting revelations; the older aggregate privilege model is compatibility-only. Exact Section 57–58 audit/queue parity and declaration resolution are verified. Section 58 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean build and all repository validators passed for the Section 58 refinement on commit `020971b2d5e2868afd1a7fc1d67abea2ec6cb3cb` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025004270)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51025005921)). Section 59's six audit/queue rows were reviewed and confirmed against its public-involvement, open-proceedings, access/security-measures and committee-exclusion models; no duplicate formalisation was warranted. Section 59 remains PARTIAL / HISTORICAL_SOURCE_ONLY. Section 60 is next for a targeted composition and quota-allocation review.


## 22 December 2026 — constitutional amendment status recheck

- The official Justice index continues to identify eighteen enacted constitutional amendment Acts; it separately lists B13-2026 and B37-2026 as Bills. Parliament's 10–11 December records provide additional stage information, including B37's referral to the Joint Tagging Mechanism and conflicting B13 stage records.
- No Gazette enactment/commencement instrument for B13-2026 or B37-2026 was identified. Neither is treated as operative law. The Eighteenth Amendment commencement-date discrepancy remains expressly unresolved.
- This completes the dated status snapshot only. Chronological replay of all amendment effects against every affected declaration, cryptographic Gazette/Act hashes and independent legal analysis remain open.


## 22 December 2026 — full repository verification baseline

- Latest full Lean workflow passed on commit `2711700dd7879ef19760fcf0d40093427a868d8f` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51028815832)); deployment pre-check passed and deployment was skipped ([deployment workflow](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51028818452)).
- All 37 Lean build jobs passed. All 14 chapter audit validators passed (24, 239, 22, 320, 97, 288, 103, 124, 84, 63, 72, 7, 112 and 24 records respectively); the 33-entry Bill of Rights review log, 13-entry Chapter 14 review log, 243-section index, 121 classified unnumbered spans, all 14 schedule/annexure audits and all-eighteen amendment source-audit register passed.
- The latest run supersedes earlier technical-CI-pending notices for the audited repository state, including the parliamentary, provincial, local-government and Schedule 6 workstreams. It does not supersede open substantive legal work.
- Remaining principal tasks: chronological replay of the eighteen enacted amendments against every affected Lean declaration; hash verification of each Act/Gazette/proclamation; resolution or formal legal treatment of the Eighteenth Amendment commencement-date discrepancy; continued official-source monitoring of B13-2026/B37-2026; current-law and precedent reconciliation; and independent legal review. The 22 December amendment status snapshot records both B13-2026 and B37-2026 as Bills, not operative amendments.


## 22 December 2026 — chronological amendment replay, tranche 1

- Added `lean/AMENDMENT_REPLAY.tsv` with 17 ordered amendment-effect rows for the First to Fifth Amendment Acts, linked to their official Gazette PDFs and current Lean anchors.
- Corrected the Section 196(4)(g) validity predicate so the additional-powers-by-Act route is not merely a declared but unused field; added a dedicated proof.
- Made Section 178(1)(k)'s two alternate-designation routes explicit and separately tied each alternate to the corresponding officeholder; added a dedicated proof.
- Aligned Chapter 9's Human Rights Commission model identifiers with the statutory South African Human Rights Commission name.
- The replay matrix explicitly records supersession of the Third Amendment's cross-boundary provisions by the Twelfth Amendment and the Fourth Amendment's Schedule 3 tie-break by the Fourteenth Amendment. It does not revive expired transitional provisions.
- Updated the amendment-register validator to enforce row ordering, coverage, required metadata, primary-source links and key Lean anchors.
- The initial Lean run exposed a shifted Section 178 tuple projection; corrected it and reran successfully. Full Lean CI passed all 37 build jobs and the replay/instrument validators on commit `b56eb0dab9bb504175be86eec730db6766d463cf` ([CI](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51039583949)); deployment pre-check passed and deployment was skipped ([deployment](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51039585562)).
- Amendments Six to Eighteen remain outstanding for chronological model replay. Hash verification of every amendment instrument and commencement notice, current-law/precedent reconciliation and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 3 (Seventh Amendment)

- Added ten provision/effect rows for all operative amending sections of the Seventh Amendment Act 61 of 2001, extending the ordered replay matrix to 47 effects across the First to Seventh Amendment Acts.
- Verified Gazette publication on 14 December 2001 and both commencement proclamations. Sections 1, 2, 3, 5, 6, 8, 9 and 10 commenced 26 April 2002; sections 4 and 7 commenced 1 December 2003. The replay and validator preserve the split dates.
- Traced s 73 and national s 77 to Parliament's Bill-introduction and Money-Bill models; s 120 to provincial Money-Bill models; s 163 to organised-local-government participation; ss 216–217 to treasury and procurement models; s 221 to FFC composition; s 226 and s 228 to provincial revenue and tax models; and s 230 to the provincial-loan model, keeping municipal s 230A separate.
- The s 230 row records the repeal of the former 12-month repayment limit; no such limit is reintroduced into the current model. The staggered commencement of ss 163 and 221 is explicitly guarded by the amendment validator.
- Updated the amendment replay validator for 47 ordered effects, exact commencement dates and relevant Lean anchors. Full CI verification for this tranche is pending its workflow run; no deployment is claimed.
- Amendments Eight to Eighteen remain for chronological replay. The three Sixth Amendment partial model gaps and broader legal/current-text review remain open.

## 22 December 2026 — chronological amendment replay, tranche 4 (Eighth Amendment)

- Added seven provision/effect rows for s 157(1), s 157(3), and all nine items of the municipal Schedule 6A inserted by Act 18 of 2002. The ordered replay now contains 54 effects across Amendments One to Eight.
- Added historical Lean structures for the membership-loss default, party-change and party-reorganisation retention routes, the conditional 10% threshold, ordinary floor-crossing windows, post-window Council reconstitution, the Constitutional Court's initial-window order, vacancy filling, the section 76(1) schedule-amendment route, and the Schedule 6A/Schedule 6B/repeal lineage.
- Recorded the Court's 4 October 2002 order: Act 18/2002 survived; Act 22/2002 alone was invalidated; the one-off 15-day Schedule 6A window was deemed to commence 8 October 2002. The legal commencement/publication date remains 20 June 2002, distinct from the period of suspended operation and the Court-ordered window.
- Preserved the legal distinctions that the 10% threshold applied to party-list and party-nominated ward councillor changes, not the independent ward-candidate route; and applied to subdivision departures, not a merger simpliciter. The special initial window did not carry the 10% threshold.
- Tracked the Eighth Amendment's municipal Schedule 6A as renumbered Schedule 6B by the Tenth Amendment and repealed by the Fifteenth Amendment. The separate national/provincial Schedule 6A created by the Tenth Amendment is not conflated with this schedule.
- Updated the amendment validator to enforce the 54-effect sequence, commencement metadata, judicially adjusted window date, repeal lineage and historical Lean anchors. Lean CI is pending; no deployment is claimed.
- Remaining chronological replay: Amendments Nine to Eighteen. Existing Sixth Amendment partial model gaps, current-law/case-law reconciliation, source hash verification and independent legal review remain open.

## 22 December 2026 — Eighth Amendment verification closure

- Initial CI identified two Lean proof-projection errors in conditional 10% threshold theorems. Corrected both by introducing the statutory-route antecedent and extracting the threshold from the resulting conjunction.
- Full Lean CI passed on `2920a79d6dc1f70affc43795bfe2c50ac5ba6f1f` ([run 51043909914](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51043909914)). Amendment-validator pre-check passed; deployment was skipped ([run 51043911553](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51043911553)).
- The 54-effect replay and historical Eighth Amendment model are build-verified. This is technical verification, not independent legal sign-off.

Refinement after initial CI review: the 10% calculation now expressly requires the counted councillors to have left the original party during the same qualifying window; the party-reorganisation threshold likewise ties the departing subdivision count to departures during that window. The validator checks both fields. The A08 rows now cite the official Interpretation Act 33 of 1957, s 13(1), as the commencement default supporting 20 June 2002. The final build after this refinement is tracked separately from the earlier successful build.

 
## 22 December 2026 — chronological amendment replay, tranche 5 (Ninth Amendment)

- Added three ordered replay effects (A09-01–A09-03) for Constitution s 61(2)(b), s 62(3)(b), and Schedule 3 Part B item 3. The matrix now contains 57 effects across the First to Ninth Amendment Acts.
- Confirmed Gazette 23544 publication on 20 June 2002 and assent on 19 June 2002. No separate commencement clause appears in the Act; commencement is publication day under Interpretation Act 33 of 1957, s 13(1). The 2005 Citation of Constitutional Laws Act standardised the instrument's short title as the Ninth Amendment Act, although its original Gazette title is Second Amendment Act.
- Added Lean historical predicates for the four provincial composition-change causes, 30-day NCOP delegation recalculation, the precise day-before replacement-appointment expiry rule, and the Schedule 3 equal-surplus rule (merged-party combined votes and the democratic allocation exception for qualifying new parties that did not contest the last election).
- Added explicit Fourteenth Amendment lineage: effective 17 April 2009, it deleted s 61(2)(b), removed s 62(3)(b), replaced Schedule 3 Part B item 3 and added item 4. Proclamation R21 of 2009 fixed commencement for 17 April 2009. Current s 61 and s 62 display the relevant paragraphs as omitted. The historical Ninth Amendment mechanism is not treated as present floor-crossing law.
- Recorded UDM v President (No 2), [2002] ZACC 21: the Constitutional Court dismissed the challenge to the constitutional amendments and invalidated Act 22 of 2002 alone.
- Updated the commencement audit, amendment register, chronological matrix and validator. CI first exposed an exact-phrase mismatch in the A09-03 validator; after correcting it, a strengthened lineage check required the 17 April 2009 date and Proclamation R21 source on all three rows. A09-03 was corrected to record the effective date expressly. Final Lean CI passed on commit `43fa287d4f362538bc10394a79212d1fb9e387f2` ([run 51046522937](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51046522937)); all 37 build jobs, the 18-instrument source-audit coverage check and the 57-effect replay validator passed. Deployment pre-check passed and deployment was skipped ([run 51046524555](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51046524555)). No deployment is claimed.
- Remaining chronological replay: Amendments Ten to Eighteen. The three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, instrument hash verification and independent legal review remain open.

 
## 22 December 2026 — chronological amendment replay, tranche 6 (Tenth Amendment)

- Added six ordered replay effects (A10-01–A10-06), extending the matrix to 63 effects across the First to Tenth Amendment Acts.
- Confirmed Gazette 24597 publication and assent on 19 March 2003. Section 10 required presidential proclamation; Proclamation R22 of 2003, Gazette 24698, fixed commencement at 20 March 2003, consistent with the official Department of Justice chronology.
- Added historical Lean models for the Tenth Amendment's section 46/105 composition qualification and section 47/106 conditional membership-loss exception; Schedule 6A's 10% member threshold, separate merger/subdivision thresholds, ordinary windows, procedural and party-discipline safeguards, unregistered-party registration consequence, post-window publication and reconstitution, and the initial no-threshold transition.
- The initial 15-day transitional period following 20 March 2003 is recorded as 21 March–4 April 2003. It is not conflated with the ordinary September windows in the second and fourth 365-day years after a legislature election.
- Preserved the judicial chronology: UDM v President (No 2), [2002] ZACC 21, declared predecessor ordinary Act 22 of 2002 invalid on 4 October 2002. The Tenth Amendment was enacted later as a constitutional amendment and repealed Act 22; the earlier judgment did not decide the validity of the Tenth Amendment.
- Recorded the previous Constitution's Schedule 2 changes precisely: vacancy allocation to the party represented by the vacating member using the original or, where applicable, new Schedule 6A item 5(2) list; dissolved-party seats treated as forfeited and reallocated under item 7 or 14; and replacement of item 23A with the rule allowing party-name changes at any time despite ss 47(3)(c) and 106(3)(c). Extended the Schedule 6 Annexure A Lean model and validator to require these details. Also recorded repeal of Act 22 of 2002, deletion of item 9 from the municipal Schedule 6A, and consequential statutory references changing to Schedule 6B.
- Preserved the separate schedule histories: the Tenth Amendment's national/provincial Schedule 6A was repealed by the Fourteenth Amendment; the Eighth Amendment's municipal Schedule 6A was renumbered Schedule 6B by the Tenth and repealed by the Fifteenth Amendment. Both later repeals took effect on 17 April 2009.
- Updated the amendment register, commencement audit, replay matrix and validator. CI first exposed a Lean projection error in the reorganisation-threshold theorem and a validator mismatch because the A10-05 operative-effect row did not itself state the calculated 21 March–4 April 2003 dates; both were corrected. The final validator also requires the official Justice commencement chronology, UDM v President (No 2) context, and the extended Schedule 6 Annexure A transition model. Final Lean CI passed on commit `5bef527970ffcaa5b1df0950771ab728df430e41`: all 37 build jobs, all 18 instrument source-audit checks and the 63-effect chronological replay passed ([run 51141842651](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51141842651)). Deployment pre-check passed and deployment was skipped ([run 51141845765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51141845765)). No deployment is claimed.
- Remaining chronological replay: Amendments Eleven to Eighteen. The three Sixth Amendment partial model gaps, broader current-law and precedent reconciliation, source hash verification and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 7 (Eleventh Amendment)

- Added four ordered replay effects (A11-01–A11-04), extending the matrix to 67 effects across the First to Eleventh Amendment Acts.
- Verified Gazette 24744 publication on 11 April 2003 and assent on 9 April 2003. Proclamation R53 of 2003, Gazette 25206, fixed commencement at 11 July 2003; the official Department of Justice amendment chronology confirms that date. The Citation of Constitutional Laws Act 5 of 2005 standardised the short title as the Eleventh Amendment Act.
- Replayed section 76(4)(b)'s Chapter 13 financial-interest category, expressly capturing the phrase “includes any provision affecting the financial interests of the provincial sphere”. The existing applicability model already represented the category; a clause-level theorem now anchors the amendment's breadth and preserves the Money Bill exclusion.
- Replayed section 100's clarified constitutional-or-statutory executive-obligation trigger and NCOP process: written notice within 14 days for subsection (1)(b) assumed-responsibility interventions, and termination if the NCOP disapproves within 180 days or has not approved by the end of that period. Added direct proof anchors without broadening the NCOP process to directive-only subsection (1)(a) interventions.
- Replayed section 103(1)(g)'s substitution of Limpopo for Northern Province. The current province enumeration already used Limpopo; added a historical name-lineage model without creating a spurious additional province.
- Reconciled the full section 139 replacement against the existing intervention model. Wired the 14-day dissolution set-aside condition into validity and corrected the subsection (7) national fallback antecedent to include the municipality's admitted inability to meet obligations under subsection (5). The corresponding theorem now exposes that route.
- Updated the amendment replay matrix, validator, Lean models and progress record. The first Lean run exposed an unavailable proof-script tactic; replacing it with an explicit `by_cases` proof resolved the failure. Final Lean CI passed on commit `76de0d71222556b2d3861585057d63b34288bf73` ([run 51143788978](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51143788978)): all 37 build jobs, all 18 instrument source-audit checks and the 67-effect chronological replay validator passed. Deployment pre-check passed and deployment was skipped ([run 51143789980](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51143789980)); no deployment is claimed.
- Remaining chronological replay: Amendments Twelve to Eighteen. The three Sixth Amendment partial model gaps, wider current-law/precedent reconciliation, source hash verification and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 8 (Twelfth Amendment)

- Added five ordered replay effects (A12-01–A12-05), extending the chronological matrix to 72 effects across the First to Twelfth Amendment Acts.
- Verified Gazette 28364 publication on 23 December 2005 and assent on 22 December 2005. Preserved the split commencement: section 103(3) commenced on publication under section 5(2); the remainder commenced on 1 March 2006 under Proclamation R8 of 2006.
- Replayed the substitution of section 103(1)–(2): nine provinces, with geographical areas now defined as the aggregate municipal-area maps listed in Schedule 1A. Kept the actual map corpus as a source dependency rather than manufacturing geometric boundaries.
- Corrected the Schedule 1A source model. The prior boolean could encode only the Eastern Cape's Map 3 reference and omitted Gauteng's Map 4 and North West's Map 5 references. Replaced it with an optional Schedule 1 map number and recorded all three references; added a proof that all three occur.
- Replayed section 103(3)(a)–(b)'s consequence-measures power and the temporal separation between advance enactment/implementation of an implementing Act and later transfer of provincial functions, assets, rights, obligations, duties or liabilities. Added an explicit split-commencement model and proof anchor.
- Replayed deletion of section 155(6A)'s former interprovincial municipal-boundary route and section 157(4)(b)'s related ward restriction. Added historical-only models. Distinguished these constitutional deletions from the separate statutory repeal and municipal realignment under Act 23 of 2005.
- Recorded the precise Matatiele litigation. Matatiele I, [2006] ZACC 2, rejected the Municipal Demarcation Board usurpation argument but left procedural validity open. Matatiele II, [2006] ZACC 12, invalidated only the part transferring the former Matatiele Local Municipality from KwaZulu-Natal to the Eastern Cape for failure to facilitate public involvement, and suspended the invalidity order for 18 months. The Thirteenth Amendment later corrected the relevant Schedule 1A boundary determination after a renewed process. The Twelfth Amendment as a whole was not invalidated.
- Updated the validator for all 72 effects, exact commencement split, historical municipal route deletion, all three Schedule 1 map references and the limited judicial invalidity history. Lean CI passed on commit `1b8755cfe47105082afc651af82937fe17d6989d` ([run 51145832938](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51145832938)): all 37 build jobs, all 18 instrument source-audit checks and the 72-effect chronological replay validator passed. Deployment pre-check passed and deployment was skipped ([run 51145838417](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51145838417)); no deployment is claimed.
- Remaining chronological replay: Amendments Thirteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source hash verification and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 9 (Thirteenth Amendment)

- Added A13-01 and A13-02 for the separate Schedule 1A substitutions of the Eastern Cape and KwaZulu-Natal determinations. The replay now contains 74 ordered effects across Amendments One to Thirteen.
- Verified Act 23 of 2007, Gazette 30597, published 14 December 2007 and assented to 13 December 2007. The Act has no separate delayed commencement provision; the official Justice chronology records commencement on publication, 14 December 2007.
- Formalised the two province-specific Schedule 1A substitutions. The map lists in the 2007 Act reproduce the original Twelfth Amendment map references exactly: Eastern Cape Map 3 of Schedule 1 plus Maps 6–11 of Schedule 2; KwaZulu-Natal Maps 22–32 of Schedule 2. The legal operation is fresh substitution and re-enactment after Matatiele II, not a new cartographic allocation.
- The B24-2007 memorandum explains why both provinces' entries were re-enacted: the KZN legislature's original public-involvement defect could have wider knock-on effects for constitutional provisions referring directly to KZN, and the connected Eastern Cape provisions were also re-enacted. It records that the new Bill had to be processed afresh; that publication for public comment and submission to provincial legislatures were required under section 74(5); that both affected legislatures' approval was required under section 74(8); and that both had to facilitate public involvement under section 118(1)(a). Added an explicit Lean model of these procedural requirements. The model does not purport to replace an independent audit of the underlying hearings and voting records.
- Formalised the narrow Matatiele II order: former Matatiele Local Municipality KZ5a3 transfer only; KZN failure to facilitate public involvement under sections 118(1)(a) and 74(8); 18-month suspension to 18 February 2008; and the Thirteenth Amendment's commencement on 14 December 2007 before expiry. The model expressly excludes a claim that the whole Twelfth Amendment was invalidated.
- Updated A12-05's subsequent history to make the distinction between the narrow judicial invalidity and fresh 2007 re-enactment explicit, including that the map lists themselves were textually identical.
- Updated the validator for the 74-effect chronology, dates, map lists, identical-text re-enactment, Bill process requirements and Matatiele remedy. CI first exposed an unavailable `Decidable` instance in a quantified proposition proof; replaced it with concrete proofs for the two province records and explicit simplification. The first successful Lean run passed on commit `eb3013e5d9e78fee6fed91ff7310138d770c9502` ([run 51148825426](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51148825426)): all 37 build jobs, all 18 instrument source-audit checks and the 74-effect replay validator passed. CI also identified an unrelated unused section 146 proof binder; renamed it with an underscore to remove the warning. Final current-master Lean CI passed on commit `029113f2776f87a8253b3cea5e436509f316f18d` ([run 51149335643]): all 37 build jobs, all 18 instrument source-audit checks and the 74-effect replay validator passed without Lean warnings. Deployment pre-check passed and deployment was skipped ([run 51149337565](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51149337565)); no deployment is claimed.
- Remaining chronological replay: Amendments Fourteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source hash verification and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 10 (Fourteenth Amendment)

- Added seven ordered replay effects (A14-01–A14-07), extending the chronological matrix to 81 effects across the First to Fourteenth Amendment Acts.
- Verified the Act was assented to on 6 January 2009 and published in Government Gazette 31791 on 9 January 2009. Proclamation R21, published in Gazette 32130 on 16 April 2009, fixed commencement for 17 April 2009.
- Replayed sections 61(2) and 62(3): removed the Ninth Amendment's party-composition-change reallocation and replacement-appointment term endpoint, preserving the post-election 30-day allocation, national-legislation split and party-nomination requirements.
- Replayed sections 105(1) and 106(3)(c): removed the national/provincial Schedule 6A qualification and party-membership exception. Explicitly distinguished this Schedule 6A from the municipal Schedule 6A renumbered Schedule 6B by the Tenth Amendment and repealed separately by the Fifteenth Amendment.
- Replayed Schedule 3 Part B items 3–4: descending last-election votes for equal-surplus allocation; the democratic allocation exception for qualifying new parties that did not contest the last election; and the separate democratic tie-break where equal-surplus parties also recorded equal votes.
- Added source-bounded Lean models and theorem anchors in Parliament.lean and Schedules.lean, and extended the amendment replay validator to require all seven effects, exact dates, source references and proof anchors.
- Final Lean CI passed on commit `36b7506ad0411ee4d1ee6feb95d4569167b65418` ([run 51150833537](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51150833537)): the Lean build and all repository guards, including the 18 instrument source-audit checks and 81-effect chronological replay validator, passed. Deployment pre-check passed and deployment was skipped ([run 51150834382](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51150834382)); no deployment is claimed.
- Remaining chronological replay: Amendments Fifteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open.


## 22 December 2026 — chronological amendment replay, tranche 11 (Fifteenth Amendment)

- Added A15-01–A15-05, extending the ordered replay to 86 effects across Amendments One to Fifteen.
- Recorded assent (6 January 2009), Gazette publication (9 January 2009, GG 31792) and proclamation commencement (17 April 2009 under Proclamation R22, GG 32130) as distinct events.
- Replayed sections 46(1) and 47(3)(c), removing the residual National Assembly Schedule 6A qualification and party-departure exception after the Fourteenth Amendment's national/provincial Schedule 6A repeal.
- Replayed section 157(1) using the Act's exact "Subject to Schedule 6A" wording. The record expressly notes that the municipal schedule had been renumbered Schedule 6B by the Tenth Amendment; the source wording is not silently corrected.
- Replayed section 158(3), requiring municipal-council vacancies to be filled under national legislation. The model does not speculate about the contents of the implementing legislation.
- Replayed the repeal of municipal Schedule 6B, keeping it distinct from national/provincial Schedule 6A repealed by the Fourteenth Amendment. Both commenced 17 April 2009.
- Added Lean models/proof anchors in Parliament.lean, LocalGovernment.lean and Schedules.lean, plus validator checks for all five effects, source references, dates, statutory wording and schedule lineage. An initial validator run exposed an imprecise A15-03 lineage phrase; the register wording was corrected to state explicitly that the municipal schedule was renumbered Schedule 6B.
- Primary sources: [Fifteenth Amendment Act, Gazette 31792](https://www.justice.gov.za/legislation/acts/const15th_2008gg.pdf); [Proclamation R22, Gazette 32130](https://www.gov.za/documents/notices/constitution-fifteenth-amendment-act-commencement-16-apr-2009); [Justice schedule annotations](https://www.justice.gov.za/legislation/constitution/sch.html).
- Remaining chronological replay: Amendments Sixteen to Eighteen. The three Sixth Amendment partial model gaps, broader current-law/precedent reconciliation, source-hash verification and independent legal review remain open.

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



## 22 December 2026 — consolidated progress and documentation audit

- Closed the chronological amendment replay at 101 effects across all eighteen enacted constitutional amendment Acts. A18-01/A18-02 represent the two section 6 substitutions in the Eighteenth Amendment; the 26 March/26 June 2026 commencement discrepancy remains explicitly qualified.
- Closed A06-02, A06-03 and A06-04 at clause-model level. Section 52(2), section 54 and section 58(1) now have explicit model/proof anchors checked by the replay validator. A06-04's change kind is recorded as substitution of introductory words, rather than a whole-provision substitution.
- Audited and corrected the amendment register's obsolete statement that only the first five amendments had been replayed. The register now distinguishes the instrument inventory and replay matrix from a complete provision-by-provision historical redline.
- Reconciled top-level project summaries and the formalisation status documentation with the actual current coverage counts and the amendment milestone. Updated repository inventory and the reconnaissance audit to identify remaining assurance work.
- The 33-file historical English source corpus remains pinned by Git blob ID. That does not yet constitute a complete cryptographic provenance register for all Gazette instruments, proclamations, consolidated texts, translations and case-law sources.
- Verification boundary: the latest documentation commit must pass the Lean workflow before this tranche is marked CI-verified. A successful build validates compilation and configured guards, not legal correctness or completeness. No deployment is claimed.

## Remaining priority order

1. Continue the Chapter 2 clause-by-clause semantic audit from sections 7–39, then proceed to the Preamble and Chapter 1 in constitutional order.
2. Reconcile each amendment effect to every affected current declaration and transitional provision; the 101-row instrument replay is not itself an exhaustive declaration-lineage proof.
3. Expand source provenance/hash coverage beyond the 33 pinned English Markdown files.
4. Integrate binding precedent as bounded, separately typed propositions and validate the case-law register.
5. Complete schedule/annexure semantic audits, translation provenance and independent legal review.


## Section 9 — Equality: initial structural tranche (23 December 2026)

The five subsection structures are now explicitly catalogued and machine-checked for distinctness and constructor completeness. The model preserves the different textual routes: subsection (3)'s State prohibition; subsection (4)'s person prohibition; and subsection (4)'s separate mandatory national-legislation obligation. The sixteen expressly named subsection (3) grounds have duplicate-free and constructor-completeness proofs, but remain a non-exhaustive catalogue.

The five clause-audit rows and their remediation-queue counterparts now point to the new declarations. This is a structural formalisation milestone only. All five rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. The next acceptance gate is a successful full Lean build and all repository validators, followed by bounded authority review of the meaning of "person", substantive unfairness, analogous grounds, multi-ground analysis, section 36 interaction, and the implementation/adequacy of the required national legislation. No factual compliance or current-law conclusion is implied.


## Section 9 — foundational equality authorities (23 December 2026)

The first authority-integration tranche adds bounded models for the Harksen discrimination sequence, the Van Heerden section 9(2) remedial-measure test, and National Coalition's substantive-equality propositions. The case-law register and validator now include all three decisions, and all five Section 9 clause audit/remediation records point to the relevant declarations. Detailed analysis and limitations are in [Section 9 authority review](lean/SECTION9_AUTHORITY_REVIEW.md).

Acceptance remains blocked. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY, and the new Lean code has not yet been compiled or run through repository guards. The next work must resolve the potential overlap between State actors under section 9(3) and "person" under section 9(4), the meaning of person, intersectional discrimination, section 36 interaction, and the implementation and adequacy of the legislation contemplated by section 9(4). No semantic closure or current-law certification is implied.


## Section 9 — later equality authority and route-specific analysis (23 December 2026)

Added bounded models for *Mahlangu*'s distinction between combined section 9(1)/(3) claims and section 9(3)-only claims, its intersectional impact analysis, *Daniels*' vertical/horizontal equality and section 8(2) limits, *Pillay*'s Equality Act statutory route and section 14 factors, and *King*'s non-final section 36 caution. The case-law register now contains 28 authorities (20 targeted proposition models, one interpretive-lineage model, seven initial references). See [Section 9 authority review](lean/SECTION9_AUTHORITY_REVIEW.md).

Acceptance remains open: all five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. A new full Lean build and repository guard run is required. PEPUDA post-April-2024 currency, opinion-level attribution in *Mahlangu*, section 8(2) treatment of public/juristic persons, and later treatment of *King* remain unresolved.



## Section 9 — opinion-level correction and actor-capacity model (23 December 2026)

Corrected the attribution of *Mahlangu* para 157 to Jafta J's dissent, while retaining Victor AJ's majority intersectionality analysis at paras 73–93. Corrected *Daniels*: Madlanga J's majority paras 38–41 supply the contextual section 8(2) horizontal-application analysis; Jafta J's paras 156–162 are dissenting reasoning. Added separate Lean models and validator assertions for both opinions. Replaced the exclusive State/non-State actor enum with independent actor capacities and a multi-source section 9(3)/(4) route representation. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. PEPUDA's official consolidation linked by Government remains dated 3 April 2024; no current-law completeness claim is made. Full Lean and guard workflow must rerun after these changes.



## Section 9 — opinion attribution, actor overlap and King route distinction (23 December 2026)

Corrected *Mahlangu* and *Daniels* majority/dissent attribution; represented the contextual section 8(2) majority analysis separately from Jafta J's dissent in *Daniels*; replaced exclusive State/non-State actor categories with independent capacities and multi-route applicability; and separated *King* Jafta J majority reasoning from Victor AJ's concurrence on statutory subsidiarity. The 28-record case-law register and all five Section 9 audit/queue rows were updated. Full Lean and repository guards passed in [workflow run 3542](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51186758027), including all 37 Lean targets. The deployment pre-check passed, but the actual deploy job was skipped; no deployment is claimed. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. PEPUDA/EEA boundary, statutory currency, later treatment, actor meaning and fact-sensitive application remain open.


## Section 9(3) — ground-to-discrimination formalisation audit (23 December 2026)

The Section 9(3) State-claim model no longer accepts an unconstrained `discriminationOccurred` proposition. Each pleaded ground must correspond exactly to a `HarksenGroundAssessment`; discrimination is derived from at least one assessment satisfying the listed-ground or analogous-ground test. The model now has explicit proofs for matching ground coverage, qualifying assessment, direct and indirect mode representability, and a negative unlisted-ground example where the dignity/comparable-serious-impact threshold is absent. Unfairness remains separate, and the Section 9(5) presumption has not yet been integrated into the State-claim type. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean CI passed on commit `503f8f9ffd0b65e48f8a2a4ed902cf462187963b` (run [51253342663](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51253342663)): all 37 targets and configured repository guards passed. The deployment pre-check passed, but the actual deployment job was skipped; no deployment is claimed.


## Section 9(5) — ground-scoped listed-ground presumption (23 December 2026)

Added `Section9FiveGroundClaim` and `Section9FiveGroundAssessment`
to connect the Section 9(5) listed-ground presumption to the Section 9(3)
Harksen ground assessment without an independent discrimination Boolean.
Each pleaded listed ground must have a matching assessment. Discrimination
is derived from that assessment; the unfairness presumption is scoped to
the same ground and is rebutted only by a fairness finding for that ground.
The new proofs cover matching assessment coverage, same-ground
discrimination, same-ground rebuttal, and a counterexample showing that
fairness on one ground does not transfer to a distinct ground.

Updated `lean/THEOREM_DEPENDENCIES.md` and the dependency guard. The
legacy single-event Section 9(5) abstraction remains for compatibility; the
new ground-scoped structure is the multi-ground representation. The
unlisted-ground Harksen threshold and claimant's separate unfairness burden
remain distinct and are not imported into the listed-ground presumption.

This work is not yet CI-verified. All five Section 9 clause records remain
PARTIAL / HISTORICAL_SOURCE_ONLY; no current-law completeness or legal
acceptance is claimed. Next: compile the Lean module, run all 37 targets and
repository guards, correct any failures, then inspect whether the new
ground-scoped presumption should be composed directly into the Section 9(3)
and Section 9(4) claim wrappers without collapsing their separate routes.


## Section 9(3)–(5) — integrated ground-specific prohibition route (23 December 2026)

Implemented `Section9IntegratedGroundAssessment` and `Section9IntegratedClaim` in `lean/SouthAfricaConstitution/Rights.lean`. The new claim abstraction composes the per-ground Harksen discrimination assessment with the relevant unfairness route and actor prohibition capacity. Listed grounds use the Section 9(5) presumption; unlisted grounds retain a separate claimant-established unfairness premise. State status and Section 9(4) person status remain independent and may overlap.

Added theorem anchors covering listed-ground presumption composition, unlisted-ground burden preservation, actor-route necessity and the requirement that a prohibited claim contain a specific ground assessment establishing both discrimination and unfairness. The older Section 9(3) and Section 9(4) structures remain unchanged pending a deliberate compatibility/migration audit; this milestone does not claim that all existing wrappers have been migrated.

Verification is pending. Section 9 clause audit statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY. No conclusion is made about evidential sufficiency, case-specific horizontal applicability, substantive fairness or legal completeness.


## Section 9 integration — compatibility boundary and route overlap (23 December 2026)

Clarified in source and theorem documentation that `Section9ThreeStateClaim` and `Section9FourPersonClaim` are coarse-grained compatibility views; they do not encode same-ground unfairness and must not be treated as the ground-sensitive multi-ground model. The integrated claim is the ground-sensitive abstraction. Its State and Section 9(4) route predicates are now separately named, and a theorem confirms that both can apply concurrently. Added a theorem that established fairness defeats the listed-ground unfairness presumption. Extended the theorem-dependency source guard.

The compatibility wrappers remain in place pending a deliberate migration audit. No Section 9 clause status is promoted.


## Section 9 — legacy wrapper migration audit (23 December 2026)

Audited `Section9ThreeStateClaim` and `Section9FourPersonClaim` against `Section9IntegratedClaim`. A semantics-preserving total adapter is not available from the legacy fields: the State wrapper lacks discriminator/actor data and only has claim-level unfairness; the person wrapper lacks actor-capacity data and ground-linked Harksen assessments, while its discrimination and unfairness propositions are independent. No fabricated defaults or silent reinterpretation were introduced. Future migration requires clause-specific grounded records or explicit caller-supplied assessment/evidence links and preservation theorems. The two constitutional routes remain distinct. The failed 3653 Lean build was traced to two ineffective `simp` contradiction steps and corrected; a fresh full CI run is required. All Section 9 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 9 — actor-bound clause-specific grounded claims (23 December 2026)

Added an actor-bound ground-sensitive base claim and distinct Section 9(3) State-route and Section 9(4) person-route wrappers. The discriminator's actor classification is now resolved by identity through a classification function, preventing an unrelated actor record from supplying the route. Both wrappers retain same-assessment discrimination/unfairness correspondence and require their own statutory route. Legacy wrappers and the generic integrated model remain unchanged. The actor classification itself remains an explicit legal input. Fresh CI verification is pending; Section 9 clause statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 9(4) — section 8(2) horizontal-application separation (23 December 2026)

Refined the actor-bound grounded claim to store one case-specific discriminatorActor record rather than a classifier function. Kept the section 9(4) prohibition route distinct from section 8(2) horizontal applicability: enforceability on the person route requires both the same-ground section 9(4) prohibition conditions and an explicit case-specific section 8(2) applicable-extent finding. Added proof anchors for the non-entailment of horizontal applicability from person status and for the exact conjunction defining enforceability.

This avoids both errors: treating private-person status as sufficient to establish horizontal applicability, and silently folding section 8(2) into the definition of the section 9(4) prohibition route. The section 8(2) assessment remains contextual and right-specific. Lean verification is pending; Section 9 statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Harksen — evidence-linked unspecified-ground unfairness assessment (23 December 2026)

Added HarksenUnspecifiedGroundIntegratedAssessment to compose the qualifying objective threshold for an unspecified ground with the distinct claimant-borne unfairness inquiry. The model explicitly records impact consideration and the claimant's establishment of unfairness, and ties the discrimination proposition to the same Harksen ground assessment. Added proof anchors and theorem-dependency guards.

This is an intermediate milestone, not a completed migration: Section9IntegratedGroundAssessment still contains the older free-standing unlistedGroundUnfairnessEstablished proposition, and the new evidence-bearing assessment is not yet consumed by Section9ActorBoundGroundedClaim. Next work is to integrate the new assessment into the ground-specific claim path and prove that listed-ground Section 9(5) treatment remains unaffected. Latest CI verification is pending.

- [x] **Section 9 evidence-bearing ground assessment migration:** introduced
  `Section9EvidenceGroundAssessment` and
  `Section9EvidenceActorBoundClaim`. Unlisted-ground unfairness now has an
  evidence-bearing route requiring the same Harksen assessment, impact
  consideration and claimant-established unfairness; listed-ground
  section 9(5) treatment is preserved. Initial implementation is committed
  directly to `master`; CI verification and migration of downstream callers
  remain outstanding. Earlier integrated claim structures are retained as
  compatibility views and must not be mistaken for the new canonical path.

- [x] **Section 9 clause-wrapper migration:** the Section 9(3) and 9(4)
  grounded clause wrappers now consume `Section9EvidenceActorBoundClaim`.
  Added ground-specificity and clause actor-route theorem anchors and added
  them to the dependency guard. The earlier actor-bound and integrated
  assessment structures remain as compatibility types pending a complete
  downstream consumer audit. CI verification is pending.

- [x] **Section 9 evidence-boundary coverage:** added proof anchors ensuring
  unlisted-ground unfairness cannot be established without impact
  consideration and claimant-established unfairness, and that fairness on a
  distinct ground does not rebut an existing ground-specific unfairness
  finding. Dependency guard updated; CI pending.


## Section 9 — evidence-bearing clause-wrapper migration verified (23 December 2026)

Completed the migration of the clause-specific Section 9(3) and 9(4) grounded wrappers to `Section9EvidenceActorBoundClaim`. Listed-ground treatment continues to use the same-ground section 9(5) presumption; unlisted-ground unfairness requires an integrated Harksen assessment tied to the exact parent ground assessment, including impact consideration and claimant-established unfairness. The State and person actor routes remain separate, and section 8(2) horizontal applicability remains an additional, independent condition for enforceability on the person route.

The first migration build exposed a declaration-order and documentation-comment defect. Both were corrected in commit `8b713c263e16c44b0ad71736b4f0de1783cd5ecc`. Full Lean CI passed in [workflow 51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765): all 37 build jobs and all configured repository guards succeeded. The theorem-dependency guard, source-baseline checks, chapter/clause validators, amendment replay checks, generated-report checks and placeholder scan all passed.

A repository-wide audit covered all 17 Lean files. No consumers of the superseded actor-bound/integrated types or the migrated wrappers were found outside `Rights.lean`. The older structures remain as internal compatibility representations and for existing theorem anchors; retirement is deferred pending a separate internal API/declaration audit.

This is a verified formalisation/build milestone only. All five Section 9 clause audit rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. The milestone does not certify legal correctness, source currency, PEPUDA's current status, evidential sufficiency, factual application, section 36 justification or constitutional compliance. No deployment is claimed.


## Section 9 — wrapper declaration-order regression guard (23 December 2026)

Extended the theorem-dependency validator to check declaration order for both evidence-bearing clause wrappers and to assert that their stored claim uses `Section9EvidenceActorBoundClaim`. This converts the declaration-order failure encountered during migration into a repeatable CI guard. It passed the full Lean workflow in [run 51260421760](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260421760), including all 37 build jobs and configured repository checks.


## Section 9 — internal compatibility declaration retirement (23 December 2026)

Completed the remaining internal API audit of the actor-bound compatibility structure. Its only remaining consumers were two section 8(2) theorem signatures; both now consume `Section9EvidenceActorBoundClaim`, and the superseded `Section9ActorBoundGroundedClaim` structure plus its duplicate route/accessor definitions have been removed. The theorem-dependency guard now rejects reintroduction of the retired type and verifies the migrated theorem signatures.

Renamed and strengthened the cross-ground boundary theorem so its conclusion explicitly preserves both propositions: unfairness on one ground and fairness on a distinct ground can coexist. This establishes independence of per-ground records, not an evidential or legal conclusion.

The coarse `Section9IntegratedGroundAssessment` / `Section9IntegratedClaim` model remains as a historical compatibility abstraction with existing theorem anchors. The older `Section9ThreeStateClaim` / `Section9FourPersonClaim` wrappers also remain; their current fields do not permit semantics-preserving total migration. All five Section 9 clause audit rows remain PARTIAL / HISTORICAL_SOURCE_ONLY. Full Lean and repository-guard verification is pending for this cleanup.


## Section 9 — compatibility declaration retirement verified (23 December 2026)

Retired the superseded `Section9ActorBoundGroundedClaim` after migrating its two remaining theorem consumers to `Section9EvidenceActorBoundClaim`. The cross-ground independence theorem now explicitly retains both the unfairness proposition on one ground and fairness on another. Updated the dependency guard to reject reintroduction of the retired type and to check the migrated section 8(2) theorem signatures. Corrected source comments so the older integrated model and legacy wrappers are not described as the canonical evidence-bearing path.

Full Lean CI passed on commit `b4b312fc9bb0277f38eb11765895035878ac66a6` in [workflow 51261062863](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261062863). The deployment pre-check succeeded, but the actual deployment job was skipped. All five Section 9 clause audit rows remain PARTIAL / HISTORICAL_SOURCE_ONLY; this is a formalisation and build milestone, not legal acceptance.


The source-comment correction distinguishing the evidence-bearing canonical wrappers from the older integrated compatibility model passed full Lean CI on commit `de878a2a7a55551e4e7a34e22071242e6c45d9b0`, [workflow 51261225108](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261225108). The theorem-dependency guard and configured repository validators passed. Deployment pre-check succeeded; the deploy job was skipped. All five Section 9 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 12 — section 37(5) protected-extent integration (23 December 2026)

Added an exact mapping between the three section 12 component guarantees named in section 37(5) and the existing non-derogable extent register: 12(1)(d), 12(1)(e), and 12(2)(c). Proved exactness, three-entry cardinality, duplicate-freedom and membership in the section 37(5) register. The other five section 12 guarantees are deliberately not marked non-derogable by this mapping.

Updated the three corresponding Chapter 2 clause-audit rows and theorem-dependency guard. The section 12 semantic audit remains PARTIAL / HISTORICAL_SOURCE_ONLY; no legal-completeness or absolute-right conclusion is inferred. Lean and repository validation pending.


The initial Section 12 audit update exposed an exact-trace mismatch in the remediation queue. The three affected queue rows were synchronised with their Chapter 2 audit records; no validator was relaxed. Full Lean CI passed on commit `357563d483d1e2e7f388090cd455e4666ae1d2cd` in [workflow 51262231743](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51262231743), including Lake build, theorem-dependency guard, all chapter/source validators, generated coverage checks and exact remediation-queue parity. Deployment pre-check succeeded; the deploy job was skipped. Section 12 clause review remains PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 12(1)(c) — public/private violence and positive State protection (23 December 2026)

Added a clause-specific separation between the source of violence, the alleged constitutional duty-bearer, and the State's positive protective duty against third-party violence. Direct State non-infliction is routed through section 8(1); a private person's non-infliction duty requires an express, right-specific section 8(2) applicability determination. Actor capacities are represented independently rather than as mutually exclusive labels.

The positive-protection assessment preserves knowledge/foreseeability, available protective measures, response, constitutional duty and breach, and the separate delictual elements of wrongfulness, negligence and causation. Proof anchors show that private violence can be the subject of a State-protection assessment, while private violence alone does not establish State duty or breach. This is a logical boundary, not a substantive legal threshold.

Recorded targeted authority review of *Van Eeden*, *Carmichele*, *F*, *Booysen* and *Zuma* in `lean/SECTION12_VIOLENCE_AUTHORITY_REVIEW.md`. Updated the Section 12(1)(c) clause audit and remediation queue in exact parity. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY; no legal acceptance or deployment is claimed. Lean and repository validation pending.

## Section 12(1)(a)–(b) — deprivation of freedom and detention without trial (23 December 2026)

Added separate clause-level models. Section 12(1)(a) separates the substantive requirements of objectively determinable purpose, rational connection and just cause from procedural fairness, and makes the two facets conjunctive. Section 12(1)(b) does not equate pre-trial custody with detention without trial merely because trial has not yet concluded; judicial oversight and section 35 safeguards remain distinct assessment inputs.

Added theorem anchors, theorem-dependency checks, targeted authority notes for *Smit*, *Lawyers for Human Rights*, *De Klerk* and *Zealand*, and matching Chapter 2 audit/remediation entries. Also corrected the pre-existing 12(1)(e) unresolved-gap row to include the validator-required clause-specific semantic-gap disclosure. No clause status is promoted; both new clause models remain PARTIAL / HISTORICAL_SOURCE_ONLY. CI pending.

## Section 12(2)(a) — reproductive decision-making (23 December 2026)

Added an authority-sensitive model for the protected decision, impugned interference, reproductive subject matter and detrimental psychological effect. The model distinguishes a protected decision from a guaranteed reproductive outcome and keeps section 36 justification separate.

The authority record explicitly distinguishes Khampepe J's minority three-part inquiry in *AB v Minister of Social Development* [2016] ZACC 43 from Nkabinde J's majority judgment. The minority approach is not represented as binding majority law. Added proof anchors, dependency guards, a dedicated authority review, and audit/remediation parity. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY; CI pending.

## Section 12(2)(b) — bodily security and control (23 December 2026)

Added separate bodily-security and bodily-control predicates, with distinct claimant-body nexus, consent, capacity/voluntariness, lawful basis and section 36 justification inputs. Proof anchors establish the separate facets and prevent either non-consent or statutory authority from being treated as a complete legal conclusion. Added authority notes and synchronised audit/remediation records. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY; CI pending.

Section 12(2)(a)–(b) follow-up validation: Lean compilation passed all 37 targets on the latest model commit. The Chapter 2 audit validator exposed a case-sensitive phrase check for the required clause-specific semantic-gap disclosure. The validator now normalises case before checking that same required phrase; no substantive validation requirement was relaxed. The first witness proof errors were corrected before this successful compilation. Full CI rerun pending.

Section 12(2)(a)–(b) verification: full Lean formalisation workflow 51269194820 passed on master. All 37 Lean targets built, all 239 Chapter 2 source records validated, theorem-dependency checks passed, and the 1,555-entry remediation queue passed exact audit parity. Deployment pre-check passed in workflow 51269196005; deployment itself was skipped. Dedicated authority reviews now record the AB majority/minority distinction for 12(2)(a) and the limited High Court status of S v Orrie for 12(2)(b). Neither clause status has been promoted beyond PARTIAL / HISTORICAL_SOURCE_ONLY.

## Section 12(2)(c) — informed consent and experimentation (23 December 2026)

Added a clause-specific assessment separating the constitutional experimentation predicate, consent-quality evidence, National Health Act s71 statutory requirements, and research-ethics/minor-safeguard governance. Added five theorem anchors and updated dependency guards, Chapter 2 audit and remediation queue in parity. Recorded official source provenance for the National Health Act, R.719 Regulations and 2024 NHREC Guidelines. The clause remains PARTIAL / HISTORICAL_SOURCE_ONLY pending consolidated-law reconciliation, doctrinal review and independent legal review. CI pending.

Section 12(2)(c) statutory reconciliation correction: the existing eight-source health-consent authority register records National Health Act s11 in addition to ss 6–8 and 71–73. The model now separately represents s11's experimental-purpose health-service authorisation by the user, responsible treating provider, establishment head and ethics committee/delegate, and proves this is not a substitute for s71 written consent. Audit, remediation and dependency documentation updated. CI rerun pending.

Section 12(2)(c) Guidelines reconciliation: reviewed NDoH 2024 Ethics in Health Research Guidelines, third edition v3.2, including the May 2026 version history and operative provisions on ongoing consent, withdrawal, waivers, alternative consent formats, minors and adults with factual incapacity. The interaction between REC-approved waiver/alternative formats and NHA s71's written-consent requirement remains legally unresolved. Added separate model fields and theorem to prevent REC approval from being treated as constitutional consent or a statutory override. Canonical eight-source authority register updated; no clause status promoted.

Section 12(2)(c) verification: full Lean workflow 51274270506 passed on master after correcting the missing REC-waiver default fields in the section 11 witness. All 37 Lean targets compiled; the eight-source health-consent register, 239 Chapter 2 source records, theorem dependency checks and 1,555-entry exact-parity remediation queue all passed. Prior CI failures exposed missing structure fields and required audit disclosures; these were corrected without weakening validators. Deployment pre-check 51274271389 passed; actual deployment was skipped. No deployment claimed.
