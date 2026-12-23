# Repository operating instructions

## Mission — canonical constitutional formalisation

The primary deliverable is a faithful, complete, machine-checkable formalisation of the Constitution of the Republic of South Africa, 1996. The Constitution's enacted text is the canonical object of this repository. The golden path is to account for every provision and source span, represent its express structure and operative content accurately, and prove the structural and logical properties that follow from the text and explicitly accepted canonical sources.

**Formalise before interpreting.** Do not expand the project into an independent theory of constitutional law, rights, State duties, policy, institutional performance or factual compliance. Do not invent legal tests, obligations, implications or definitions. Encode judicially settled propositions only when they are necessary to represent an accepted legal rule, and keep them explicitly sourced, bounded and separate from the textual model. Where the law is unsettled or the source does not decide a question, preserve that boundary rather than resolving it by inference.

The priority order is: (1) source completeness and provenance; (2) exact provision/clause structure; (3) faithful representation of express actors, modalities, conditions, exceptions, cross-references and temporal operation; (4) amendment/current-text reconciliation; (5) Lean definitions and proofs of textual/logical properties; (6) bounded external authority alignment where necessary; (7) publication of verified coverage and limitations. Secondary legal research must not displace unfinished constitutional formalisation.

## Source and legal-method rules

1. Preserve the supplied historical source corpus. Never silently rewrite a pinned source transcription to make it resemble current law.
2. Distinguish, in every material record:
   - source text and provenance;
   - enacted amendment text and commencement;
   - current-law wording;
   - judicial interpretation and its precedential status;
   - formal model and proof;
   - factual premises and case-specific application.
3. Prefer primary legal sources: Government Gazette instruments, enacted Acts, official proclamations, official court judgments and authoritative parliamentary records. Secondary commentary may guide discovery but must not silently become the legal premise.
4. Treat a Bill as a proposal, not operative law. Record enactment, assent, publication, commencement, savings and transitional provisions separately.
5. Do not resolve conflicting official sources by silently choosing one. Record the conflict, its practical consequence, the provisional modelling treatment and the review required.
6. Keep majority holdings, concurrences and minority judgments distinct. Record court, case citation, paragraph pinpoints, proposition and precedential status.
7. A Lean declaration, type, index entry or successful build is not semantic coverage. A clause is complete only when its operative rule, actors, conditions, exceptions, cross-references and temporal scope are represented and reviewed.
8. Never claim that Lean proves the correctness of a legal interpretation or the truth of factual premises. It checks derivations within the declared model and assumptions.

## Core ontology rules

- `ontology/CORE_ONTOLOGY.md` is the canonical conceptual vocabulary for the constitutional-law domain; `ontology/TERMS.tsv` is its compact machine-readable index.
- Reference stable ontology IDs for reusable concepts across documentation, registers, website content and formal models. Do not create competing local definitions for an existing core concept.
- Distinguish source artefacts, legal instruments, temporal legal status, legal norms, interpretation, authority, evidence, factual premises, assessments, formal models and proofs. These are separate layers, not interchangeable labels.
- Treat the ontology as a conceptual model, not a source of law or an assertion that every concept is already implemented in Lean.
- Map existing Lean declarations to ontology concepts before adding duplicate types. Preserve context-specific distinctions such as `Bearer`, `Rights.Holder` and `Rights.DutyBearer`; do not unify types merely for cosmetic consistency.
- Add or materially change a core concept in the ontology first, with an immutable stable ID, definition, category, relationships and implementation mapping. Update the TSV index and all affected consumers in the same workstream.
- Keep `ontology/MAPPING_REGISTER.tsv` current as declarations, registers and milestone artefacts are added, completed or materially changed. Use explicit partial/unmapped statuses rather than implying coverage.
- Run `python3 scripts/check-ontology.py` from `lean/` as part of the relevant verification. The Lean CI workflow must run it.
- At each milestone close-out, assess whether source, amendment, authority, semantic, proof or publication work changes ontology concepts or mappings; update the ontology, term index and mapping register together where appropriate.
- Keep ontology versioning and change control current. Do not introduce OWL/RDF or a runtime dependency without a concrete interoperability requirement.

## Golden-path workflow

Work through the milestones in `MILESTONES.md` in order, while allowing independent tasks to proceed where dependencies permit.

For each provision or clause:

1. Identify the exact source span and source version.
2. Reconcile the span with every relevant amendment and commencement instrument.
3. Identify relevant binding and persuasive authorities; extract bounded propositions with paragraph pinpoints.
4. Express the rule, actors, conditions, exceptions, dependencies and temporal scope explicitly.
5. Implement or refine the Lean model and add positive and negative proofs where meaningful.
6. Update the canonical coverage register, chapter audit, `CLAUSE_REMEDIATION_QUEUE.tsv` (exact declaration/gap/currency parity with its chapter audit), review log, source/authority registers and dependency documentation. Whenever an audit row changes, synchronise its remediation-queue row in the same increment and run the queue validator.
7. Run the relevant targeted checks and the full Lean/repository integrity build at sensible milestones.
8. Record what is complete, partial, unassessed, disputed or externally blocked. Never promote status merely because code compiles.

## Work management and SOP

- `MILESTONES.md` is the canonical ordered project plan and progress dashboard. Keep it current in every substantive work session.
- Keep `REPOSITORY_INVENTORY.md` current when canonical source, model, audit, authority, build, ontology or publication artefacts are added, moved or retired. Treat its counts as dated snapshots, not completion claims.
- GitHub Issues are the preferred actionable queue when enabled. Every issue must identify its milestone, scope, dependencies, acceptance criteria and relevant records. If Issues are disabled, record that limitation and use `MILESTONES.md` plus the canonical registers as the actionable queue; do not claim tickets exist.
- Keep tasks cohesive and bounded; avoid one issue per trivial edit or theorem.
- Update progress records when work is completed, materially changed or blocked. Include commit/CI references where available.
- Do not create unsolicited branches or pull requests. Work on `master` unless the user expressly authorises a named workstream branch.
- Do not merge or promote speculative work. Significant, tested milestones are committed directly to the authorised branch, consistent with repository permissions.
- Do not repeatedly re-audit settled material without a concrete trigger (new source, amendment, judgment, defect, failed check or identified gap).
- Do not expand a task into unrelated website redesign or broad legal commentary. Website changes are in scope only where needed to accurately expose formalisation status, provenance or limitations.

## Status vocabulary

`lean/STATUS_VOCABULARY.md` is the canonical cross-register explanation of status dimensions. Keep it aligned with the executable validators and use these project-level labels consistently:

- **UNASSESSED** — no substantive assessment recorded.
- **SOURCE-MAPPED** — source span and provenance are identified.
- **PARTIAL** — some structure or semantics are represented, but one or more material elements remain outstanding.
- **MODELLED** — an explicit model exists; this does not imply complete doctrinal validation.
- **PROVED** — specified propositions are kernel-checked under declared assumptions.
- **REVIEWED** — source, law, model and limitations have received documented review.
- **CURRENT-LAW-RECONCILED** — current wording and commencement are reconciled against the relevant primary instruments.
- **COMPLETE** — all milestone acceptance criteria are met and evidence is recorded.
- **DISPUTED / BLOCKED** — unresolved source/legal conflict or external dependency is explicitly recorded.

These are not interchangeable. In particular, MODELLED, PROVED and REVIEWED do not alone mean COMPLETE.

### Unnumbered source text

`lean/UNNUMBERED_TEXT_REGISTER.tsv` is the controlling inventory for unnumbered source spans. Derive semantic status from its explicit reconciliation fields, not from source indexing alone: reconciled source-to-model records may be MODELLED or PARTIAL; amendment/commencement metadata, structural captions and superseded placeholders remain separately classified and must not be counted as unmodelled operative rules. Keep `CLAUSE_COVERAGE.tsv`, its generator, its validator and `COVERAGE_REPORT.md` in lockstep. Never edit generated coverage artefacts without updating the generator and reproducibly regenerating the output.

## Definition of done

The project is not complete until all constitutional sections, subsections, paragraphs, schedules, annexures, unnumbered operative text and relevant transitional provisions are accounted for; current-law wording is reconciled; material authorities and interpretive dependencies are recorded; semantic models and proof obligations are reviewed; and all known gaps, assumptions and limitations are visible.

The final audit must be reproducible from the repository records and build scripts. No claim of exhaustive completion may exceed the evidence in those records.


## Active audit scope — constitutional text and amendments only

The active formalisation audit is limited to the Constitution of the Republic of South Africa, 1996, and enacted instruments that amend its text. Its inputs are the Constitution, Amendment Acts, commencement proclamations and errata, and express transitional, savings, repeal and consequential provisions in those constitutional instruments.

Do not expand this audit into judicial decisions, precedent, case-law interpretation, legal commentary, ordinary implementing legislation, subordinate legislation, occupational regimes, policy, administrative practice or factual compliance. Do not introduce interpretive tests that are not stated in the constitutional text. Record unresolved textual or commencement-source conflicts as conflicts; do not resolve them through judicial research or unsupported inference.

A proposed amendment Bill is not part of the operative Constitution or amendment replay. Preserve the pinned historical source corpus; reconcile it against enacted amendments through a separately traceable amendment history rather than silently rewriting source text. The active scope and ordered acceptance criteria are recorded in `lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md`.
