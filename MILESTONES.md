# Constitution formalisation and rechecking — milestone plan

**Status date:** 20 December 2026  
**Canonical plan:** this file  
**Execution branch:** `master`  
**Overall status:** IN PROGRESS — substantial infrastructure and chapter work exist, but complete semantic formalisation and current-law reconciliation are not yet established.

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
- [x] Reconcile current provision/clause counts against the canonical registers: 243 section headings remain UNASSESSED; of 1,700 clause/text records, 1,556 are PARTIAL, 64 MODELLED and 80 UNASSESSED; the 121 unnumbered spans contribute 40 MODELLED, one PARTIAL and 80 UNASSESSED records.
- [ ] Reconcile all remaining tracker and artefact counts against the actual tree; GitHub Issues queue is unavailable because Issues are disabled.
- [x] Establish `lean/STATUS_VOCABULARY.md` as the canonical cross-register status reference; generated semantic coverage reports use the canonical clause register and its validator. Keep register-specific axes distinct.

**Acceptance:** a verified repository inventory, coherent tracker hierarchy, reproducible baseline and no ambiguous source of truth for project status; the core ontology is referenced consistently and its implementation gaps are visible.

### M1 — Constitutional source corpus and complete provision inventory
**Status: IN PROGRESS**

- [x] Compare directory-entry sets across the eleven textual-language corpora: chapter, schedule, annexure and index filenames align; the English corpus alone has an additional `audio/` directory.
- [ ] Verify translation text completeness, provenance, authority, date and clause-level alignment for all official-language versions available to the project; structural filename parity is not semantic verification.
- [x] Inventory the ten schedule source files and four annexures in `lean/SCHEDULE_COVERAGE.tsv`, with source line counts and CI validation; all fourteen remain semantically UNASSESSED at schedule level.
- [ ] Complete item-level mapping of every schedule, annexure, table and note to its source, legal status and Lean model; resolve historical/transitional survival and repeal effects. Schedule 1 now has a six-item clause audit; its illustration and current-law status remain open.
- [ ] Complete the remaining numbered provision, subsection, paragraph, table, note and unnumbered operative-span audit.
- [ ] Maintain source-span and provision mappings to `ZA-CONST:SourceArtifact` and `ZA-CONST:Provision` in the ontology mapping register.
- [ ] Resolve or explicitly register every missing, duplicated, misnumbered, superseded or malformed source span.
- [ ] Confirm each inventory row has stable source coordinates and a disposition.
- [ ] Preserve historical source snapshots and hashes.

**Acceptance:** every source span is accounted for, traceable to a pinned source, and either mapped or explicitly classified as a gap/non-operative/editorial span.

### M2 — Current-law baseline and amendment reconciliation
**Status: IN PROGRESS**

- [ ] Reconcile every enacted constitutional amendment against its Gazette text.
- [ ] Verify assent, publication, commencement, delayed commencement, savings and transitional effects.
- [ ] Recheck all proclamations, errata, corrigenda and official notices affecting constitutional text.
- [ ] Distinguish enacted amendments from pending Bills and draft Bills.
- [ ] Produce a section-by-section current-law text baseline and amendment impact map, mapped to `ZA-CONST:LegalInstrument`, `ZA-CONST:TemporalState` and `ZA-CONST:LegalNorm` where applicable.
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

- [x] Model all six textual items of Schedule 1 (National Flag) with clause-specific Lean structures/theorems and a source-line audit; retain PARTIAL schedule status pending illustration validation and current-law reconciliation.
- [x] Establish source-to-model audit rows for all six Schedule 2 oath items and add office/administering-authority/judicial-commitment models. Schedule 2 is now MODELLED at item level: office-specific express commitments, oath/affirmation choice, oath-only closing words, administering-authority routes, legislative vacancy route, new-Chief-Justice fallback order and judicial court designation are represented. Current-law reconciliation and doctrinal review remain unassessed; its 2001 substituted source is not labelled historical-only.
- [x] Establish clause-level source-to-model audit rows for all nine Part A and four Part B items of Schedule 3; all thirteen remain PARTIAL, with current-law reconciliation explicitly unassessed.
- [x] Strengthen Schedule 3 contested-election semantics: majority threshold, vote bounds, lowest-candidate elimination, repeated tie-break vote, and final two-candidate further-meeting rules now have explicit predicates and direct proof anchors. The operational candidate-by-candidate state machine remains PARTIAL.
- [x] Refine section 160(3)–(4) municipal voting: strict majority quorum, attendance-bounded vote counts, distinct majority thresholds for non-delegable and ordinary matters, and separate by-law notice/publication conditions; by-law votes independently require a majority of all Council members because by-law passage is non-delegable; the legacy aggregate `MunicipalCouncilVote.valid` predicate now composes the complete quorum, ballot, threshold and by-law conditions rather than retaining a weaker parallel rule; add direct theorems for the quorum and voting thresholds. The wider section 160 model remains PARTIAL. The section 160 audit and ontology mapping now expose the boundary proofs as well.
- [x] Model the permissive powers in section 160(5)–(6) as separate finite subject-matter catalogues: national criteria for Council size, committee-election eligibility and committee size; and municipal by-law subjects covering internal arrangements, business/proceedings and committees. The model expressly does not convert either permission into a duty to legislate or enact by-laws.
- [x] Separate section 160(7) open-business and Council/committee closure standards from section 160(8) member participation rights; represent fair representation, democratic consistency and the national legislative power to regulate participation in both Council and committee proceedings. Add theorem anchors and ontology mappings; actual standards, enacted regulation and factual application remain open.
- [x] Establish source-to-model audit rows for all 83 Schedule 4 and 5 functional areas (48 Schedule 4; 35 Schedule 5), preserving Part A/Part B distinctions and PARTIAL status. Full scope, qualifications, institutional allocation and interpretation remain open.
- [x] Establish item-level source-to-model audit for all 28 Schedule 6 items and Annexures A–D. All 28 Schedule 6 items now have bounded models (four MODELLED, twenty-four PARTIAL), and all four annexures have targeted PARTIAL models; no Schedule 6 item remains UNASSESSED. Reconcile temporal survival, repeal, savings and current effect before any stronger status.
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

- [ ] Sections 54–59: clause-specific formalisation of non-member executive participation, Assembly legislative and oversight powers, evidence and compulsion, internal rules and committees, privilege, and public access/involvement.

- [x] Sections 54–59: clause-specific formalisation of National Assembly participation, legislative and oversight powers, evidence and compulsion, internal rules and committees, privilege, and public access/involvement. Lean CI 2039 and deployment 2241 passed for implementation commit `c1acb1836381663d6c83d71545d2dcb17ea714f8`. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [x] Section 60: replace the aggregate delegation placeholder with clause-specific representation of the nine provincial delegations, ten-member composition, four special/six permanent split, the three additional special delegates, the Premier/designated-member special-delegate fallback, the section 61(2) appointment dependency, and the distinct delegation-head fallback. Lean CI **2043** passed (run [50538168230](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168230)); deployment **2245** succeeded (run [50538168886](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50538168886)) for implementation commit `13c5b9e3d2f7a100aa581503ff65c80acb54cbcd`. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [ ] Sections 61–62: clause-specific NCOP delegate entitlement, allocation, permanent-delegate eligibility, tenure, cessation, vacancies and oath models are implemented; source omissions are recorded without reconstructing text. Technical verification pending after the audit validator identified the missing source-omission declaration for section 61(2)(b). Both sections remain PARTIAL / HISTORICAL_SOURCE_ONLY pending CI, current-law reconciliation and independent legal review.

- [x] Sections 63–65: clause-specific NCOP sitting, presiding-officer and provincial voting models implemented; audit/queue mappings updated. Lean CI **2062** passed (run [50539533888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50539533888)), including the Lake build and verification summary. Remains PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law and independent legal review.


- [ ] Sections 66–72: clause-specific NCOP executive participation, local-government participation, legislative powers, evidence and information, internal rules, privilege, and public access/involvement have been implemented and mapped to the audit and remediation queue. Lean CI workflow **2074** compiled the Lean model but failed the queue validator on a gap-trace mismatch; all 30 affected queue rows have since been reconciled with the Chapter 4 audit. Follow-up workflow **2077** ([run 50540287780](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50540287780)) is queued. Successful verification is not yet claimed. All remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation, amendment/commencement review and independent legal analysis.


- [x] Sections 73–76: strengthened clause-level legislative introduction, constitutional amendment thresholds/public process, section 75 delegate voting and section 76 mediation/special majority models; audit and remediation mappings updated (96 rows). Lean CI **2089** ([run 50541841288](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541841288)) passed the Lake build and repository validators after the proof corrections in [1fd8273](https://github.com/zharia/legal-za-south-africa-constitution/commit/1fd82731116077a417e39bf580937a34a43bf38b). Current-law and independent legal review remain outstanding; coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

- [x] Sections 96–102: direct proof anchors added for executive ethics, function transfer/assignment, national intervention trigger and safeguards, independent written-decision triggers/countersignature, and bounded absolute-majority no-confidence motions with differentiated consequences. Section 101 now separates its two writing triggers; section 102 bounds votes by Assembly membership. Audit and remediation mappings are updated. Lean CI full build and repository validators passed in run [50544439161](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50544439161), including the corrected Section 102 presidential resignation proof in commit `6f2ea69`. All clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.
- [ ] Sections 90–95: added direct proofs for acting-presidential succession/trigger/oath rules, Cabinet appointment limits, accountability/reporting, Deputy Minister appointment cap, executive continuity and pre-function oath. Proof projection corrections are committed. Lean CI **2113** ([run 50542788615](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542788615)) passed; all 27 Chapter 5 audit and queue rows are mapped to the new proofs. Follow-up CI **2117** ([run 50542878071](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542878071)) passed the updated ledger validators and Lean build.
- [ ] Sections 83–89: added direct proofs for presidential constitutional status and duties, enumerated functions, executive-authority vesting, vacancy-election deadline, assumption/oath deadline, term cap and removal grounds/threshold/consequences. All 35 Chapter 5 audit and remediation rows are mapped to the new proof anchors. Lean CI **2105** ([run 50542627764](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542627764)) passed the Lean build and repository validators; deployment workflow **2308** passed. The remediation-queue synchronization is being checked separately by Lean CI **2107** ([run 50542660080](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542660080)) passed the synchronised remediation queue and full repository validators.
- [ ] Sections 77–82: expanded money-Bill classification/scope and procedure, mediation committee composition and thresholds, presidential reconsideration, constitutional challenges to Acts, commencement, and custody. Sections 81–82 are standalone numbered sections with no numbered subsections; they remain in the Lean model and are not inserted as synthetic clause-audit rows. Initial Lean CI **2092** ([run 50542122817](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542122817)) exposed one missing classical decidability instance and two Section 81 proof-projection errors. These were corrected in [66eb4d0](https://github.com/zharia/legal-za-south-africa-constitution/commit/66eb4d0733ff37997ddb9fe7148638abdd7c5890); follow-up Lean CI **2098** ([run 50542256531](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542256531)) compiled all 37 Lean targets but failed the Chapter 4 clause-count validator (322 audit rows versus 320 indexed clauses) because two standalone-section rows had been added. The synthetic rows have been removed. CI **2101** ([run 50542490897](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542490897)) then confirmed the 320-row audit and exposed queue declaration-trace drift for Sections 77–80; that drift has been synchronised. CI **2107** ([run 50542660080](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50542660080)) passed the synchronised queue and full validators. All remain PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [ ] Sections 73–76: strengthened clause-level legislative introduction, constitutional amendment thresholds/public process, section 75 delegate voting and section 76 mediation/special majority models; audit and remediation mappings updated (96 rows). Prior Sections 66–72 validation now passes in Lean CI **2080** ([run 50541548034](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50541548034)). Lean CI **2083** and **2086** exposed parser/proof errors in the new anchors. The latest corrections are in commit [1fd8273](https://github.com/zharia/legal-za-south-africa-constitution/commit/1fd82731116077a417e39bf580937a34a43bf38b); verification is pending a subsequent CI run. Current-law and independent legal review remain outstanding; coverage remains PARTIAL / HISTORICAL_SOURCE_ONLY.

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


- [ ] **Sections 128–130 — Premier election, assumption, term and removal:** strengthened Sections 128–129 with Chief Justice designation/timing, Schedule 3 Part A, the 30-day vacancy-election limit, five-day assumption and Schedule 2 oath requirements. Added clause-level Section 130 term boundaries, two-term cap and vacancy-period exclusion; removal resolution/two-thirds/closed grounds; and subsection (4) consequences limited to serious violation or misconduct. Synchronized all 11 indexed audit/remediation rows. Initial Lean CI exposed Section 139 proof-projection errors; repaired by explicit conjunction destructuring in `0457e9f`. Fresh Lean CI pending. Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [ ] **Sections 131–136 — Acting Premier and Executive Council:** added succession-order, trigger, powers and oath proofs for Section 131, including the Speaker's continuation only until legislative designation; added clause-level theorem anchors for Executive Council composition, MEC appointment/assignment/dismissal, accountability, reporting, continuity, oath and ethics restrictions in Sections 132–136. Synchronised 20 audit/remediation rows. Section 130 CI proof errors were identified and repaired in the same workstream. Awaiting full Lean CI and repository guards. Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [ ] **Sections 137–141 — provincial executive transfers, municipal intervention and accountability:** formalised the distinct proclamation transfer and temporary assignment routes; strengthened Section 139's intervention, notice, dissolution, budget and recovery-plan safeguards; added Section 140 decision/publication and Section 141 no-confidence theorem anchors. Updated 50 audit and 50 remediation rows. Lean CI pending. Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.


- [ ] **Sections 142–145 — provincial constitution adoption, content, certification and custody:** refined the existing model to distinguish the two-thirds full-membership threshold; national-constitution consistency; permitted alternative structures/traditional-monarch provisions and their section 1/Chapter 3 and competence constraints; Speaker submission; the separate section 142 and section 143 certification tests; Premier assent/signature; Gazette publication; commencement; evidentiary status; and post-publication safekeeping. Added direct theorem anchors and synchronised 16 existing audit/remediation rows. Repaired the Section 139 notice-proof projection exposed by run [50550431899](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50550431899). Fresh full CI and repository guards remain pending. Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending current-law reconciliation and independent legal review.

- [ ] **Sections 146–150 — national/provincial legislative conflicts:** audit the existing LegislativeConflict model against the source text, correct the remediation queue's apparent section/clause offset after Section 145, then formalise the precedence grounds, NCOP approval/deemed approval and reasons deadlines, unresolved conflicts, inoperability and conflict-avoiding interpretation. Synchronise audit and remediation records and run the complete validation suite.


- [ ] **Sections 146–150 — national/provincial legislative conflicts:** added a detailed Section 146 model separating subsection (2)(a), (b), (c), subsection (3), NCOP approval/deemed approval and reasons deadlines, and the subsection (2)(c)-specific judicial due-regard duty. Added Section 147 priority theorem anchors; Section 148 unresolved-conflict precedence; corrected Section 149 so temporary inoperability is neutral as to which law prevails; and added the Section 150 conflict-avoiding interpretation anchor. Updated eight existing audit mappings and synchronised the full remediation queue to audit values. Run 50551053392 built all 37 Lean targets and passed earlier guards but exposed queue/audit trace drift; the queue is repaired and fresh full CI is pending. Section 146's English source heading remains explicitly flagged as missing in the generated source index; no synthetic clause rows added. Keep PARTIAL / HISTORICAL_SOURCE_ONLY pending source repair, current-law reconciliation and independent legal review.

- [ ] **Chapter 7 — Sections 151–153:** added direct theorem anchors for municipal establishment, Council authority, bounded self-government, higher-sphere non-impediment, the five local-government objects and the three conjunctive developmental duties. The source audit remains PARTIAL / HISTORICAL_SOURCE_ONLY; CI validation pending.

- [x] **Chapter 7 — Sections 154–157:** added direct proof anchors for intergovernmental support, municipality-establishment framework, municipal competence and assignment conditions, and Municipal Council electoral/composition rules. Updated all 40 clause-audit and remediation-queue declaration mappings. Full Lean build and Chapter 7 validators passed with the consolidated Sections 154–160 audit/queue in [50558728028](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728028). PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN retained pending current-law reconciliation and independent legal review.

- [x] **Chapter 7 — Sections 154–160:** formalised the remaining municipal provisions through direct proof anchors for Sections 154–159 and clause-level Council governance, non-delegable functions, voting, by-law procedure, openness and participation in Section 160. Tightened Section 158's candidacy exception so only the specified incompatibilities may be overcome by national legislation and the NCOP exception applies only to a Council member who is an NCOP delegate representing local government. Updated 43 audit mappings and synchronised 40 Chapter 7 remediation traces. Full Lean build and repository validators passed in [50558728028](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728028); the corrected source build passed in [50558728896](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558728896), and documentation deployment passed in [50558761734](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50558761734). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law reconciliation and independent legal review.

- [x] **Chapter 7 — Sections 161–164:** formalised the permissive national-framework limit on provincial privileges; separated the three Section 162 publication/accessibility requirements; added clause-specific Section 163 recognition and participation proofs; and formalised the permitted legislative routes for Section 164 residual matters. Refined the nine numbered-clause audit/queue mappings for Sections 162–163. Sections 161 and 164 are unnumbered source paragraphs, so they receive semantic proof anchors but no fabricated numbered-clause ledger rows. Lean source build, corrected 103-clause audit, full remediation-queue parity and documentation deployment passed in [50559209272](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559209272), [50559336652](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559336652), [50559363738](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559363738) and [50559364429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50559364429). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law reconciliation and independent legal review.

- [x] **Chapter 8 — Sections 165–168:** added clause-specific theorem anchors for judicial authority and independence, court classes, Constitutional Court composition/jurisdiction and SCA composition/appellate jurisdiction. Updated corresponding Chapter 8 audit and remediation declaration traces. Full Lean build (37 targets), Chapter 8 audit and 1,555-clause remediation exact parity, source/coverage/amendment/schedule guards and website deployment passed in [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421) and [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 8 — Sections 169–173:** formalised High Court and lower-court jurisdiction boundaries, statutory court procedure, constitutional invalidity/remedy/confirmation routes and inherent judicial powers. Updated Chapter 8 audit and remediation declaration traces. Full Lean build, exact audit/queue parity, repository guards and website deployment passed in [50560036421](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560036421) and [50560037041](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560037041). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 8 — Sections 174–180:** added proof anchors for judicial appointment routes, acting appointments, tenure/remuneration, judicial removal/suspension, JSC composition and alternates, prosecuting authority structure/powers, and permissive administration-of-justice legislation. Added explicit Section 174(5) prior-judicial-service threshold and Section 180 residual-scope condition. Updated the existing audit and remediation traces. Full 37-job Lean build, all 124 Chapter 8 clause checks, 1,555-clause exact remediation parity, source/section/amendment/schedule/coverage guards and website deployment passed in [50560451915](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560451915) and [50560452292](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50560452292). Clauses remain PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN.
- [x] **Chapter 9 — Sections 181–187:** expanded the common institutional guarantees; formalised Public Protector functions and tenure; Human Rights Commission duties and annual rights-information categories; CRL Commission's three primary objects, statutory-bounded council recommendation and composition requirements; and Gender Equality Commission mandate/additional statutory powers. Added direct proof anchors and synchronised 44 existing Chapter 9 audit/remediation mappings. Full 37-target Lean build, all 84 Chapter 9 audit checks, exact 1,555-row remediation parity and repository guards passed in [50561309904](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561309904); final documentation validation passed in [50561337902](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561337902) and website deployment in [50561338483](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/50561338483). Keep all clauses PARTIAL / HISTORICAL_SOURCE_ONLY / OPEN pending current-law, statutory, precedent and independent legal review. The pinned English source's duplicated Section 193 heading at the broadcasting provision (expected Section 192) is recorded for provenance correction; do not silently rewrite the source corpus.
