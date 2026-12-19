# Canonical status vocabulary

**Status:** ACTIVE  
**Applies to:** source inventory, clause coverage, legal currency, authority integration, doctrinal assessment, proof review and repository verification.

This file defines how status labels are to be interpreted across the project. It does not replace the detailed schemas or validators of individual registers. Status dimensions are orthogonal: never compress them into a single label or infer one dimension from another.

## 1. Core project status

Use the following labels for overall work-item or milestone state, as defined in `AGENTS.md`:

| Status | Meaning | Does not establish |
|---|---|---|
| `UNASSESSED` | No substantive assessment is recorded. | That the source is absent or the provision is inapplicable. |
| `SOURCE-MAPPED` | The relevant source span and provenance are identified. | Semantic modelling or current-law reconciliation. |
| `PARTIAL` | Some structure or semantics are represented, but material elements remain outstanding. | That the operative rule is fully represented. |
| `MODELLED` | An explicit formal model exists. | Doctrinal correctness, legal currency, proof or completeness. |
| `PROVED` | Specified propositions are kernel-checked under declared assumptions. | Truth of premises or completeness of the legal model. |
| `REVIEWED` | The defined scope has received documented review. | Independent legal review unless expressly stated. |
| `CURRENT-LAW-RECONCILED` | Wording and temporal status are reconciled against relevant primary instruments. | That every interpretive or factual issue is settled. |
| `COMPLETE` | All applicable acceptance criteria are evidenced. | Any scope broader than the expressly defined work item. |
| `DISPUTED` / `BLOCKED` | An identified conflict or external dependency prevents an unqualified conclusion. | That the remaining work may be silently omitted. |

These are project-level descriptors, not a single mandatory enumerated value set for every TSV column.

## 2. Canonical clause semantic coverage

The `semantic_assessment` / `coverage_class` axis in the canonical clause and chapter audit registers uses:

- `UNASSESSED` — no substantive semantic assessment recorded;
- `PARTIAL` — a model or partial rule mapping exists, but material legal elements remain open;
- `MODELLED` — the bounded operative rule has an explicit formal representation.

The 19 December 2026 canonical snapshot contains 243 section records marked UNASSESSED and 1,700 clause/text records: 1,556 PARTIAL, 64 MODELLED and 80 UNASSESSED. Of the 121 unnumbered source spans, 40 are MODELLED and one is PARTIAL from explicit source-to-model reconciliation; the remaining 80 are 78 amendment/commencement metadata notes, one structural caption and one superseded placeholder, not unassessed operative rules. Schedule 1 is PARTIAL at schedule level because all six textual items are MODELLED but the supplied illustration and legal-currency review remain open; Schedule 2 is MODELLED at item level: all six numbered items have office-specific commitment models and complete oath/affirmation event routing; current-law reconciliation and doctrinal review remain outstanding; Schedule 3 is PARTIAL because all thirteen Part A and Part B items have source-to-model audit rows and targeted Lean models, but full election-state and multi-party allocation semantics remain open; Schedules 4 and 5 are PARTIAL because all 83 functional-area entries have item-level source-to-model audit rows and catalogue declarations, but scope, qualifications, institutional allocation and interpretive doctrine remain open; Schedule 6 is PARTIAL: all 28 items have bounded models (four MODELLED, twenty-four PARTIAL), but temporal survival, amendment, savings and current legal effect remain open; Annexures A–D have targeted PARTIAL models but their temporal survival and current legal effect remain to be reconciled. Schedule 1A is PARTIAL: all nine province map-reference groups are source-mapped, but geometry and current boundaries remain unvalidated. Repealed Schedules 6A/6B have PARTIAL lifecycle records only because their substantive texts are absent from the corpus. Schedule 7 is PARTIAL: all eleven repeal entries are catalogued, but savings and subsequent legal effects remain open. All fourteen schedule/annexure source files now have bounded audit records; this does not mean all provisions are semantically complete.

Do not use `PROVED`, `REVIEWED` or `CURRENT-LAW-RECONCILED` as substitutes for a clause's semantic coverage class. Those describe different evidence.

## 3. Source mapping and legal currency

Source mapping and legal currency are independent axes:

- Source mapping answers: *where is the relevant text, and how is it represented in the source corpus?*
- Legal currency answers: *what wording and legal effect applied at the relevant time?*

The clause register uses `NOT_A_CURRENT_LAW_AUDIT` where no current-law determination is made. Chapter audits use `HISTORICAL_SOURCE_ONLY` where they map the pinned historical source without certifying current law. Use `CURRENT_LAW_RECONCILED` only when the relevant enacted amendments, commencement, savings and temporal effects are reconciled. Use a disputed/blocked status where source conflicts remain unresolved.

Structural source labels such as `HEADING_LOCATED_UNASSESSED`, `SOURCE_HEADING_MISNUMBERED` and `SOURCE_HEADING_MISSING_OR_DEFECTIVE` are source-index dispositions, not semantic outcomes.

## 4. Authority and interpretation status

The case-law register currently distinguishes:

- `INITIAL_REFERENCE_ONLY` — authority identified but no bounded proposition has been integrated;
- `TARGETED_PROPOSITION_MODELLED` — a specific proposition is represented in a bounded model;
- `INTERPRETIVE_LINEAGE_MODELLED` — authority informs a qualified doctrinal lineage, not a direct holding on the 1996 Constitution.

A targeted model is not a claim that the whole judgment, later treatment or provision doctrine is fully integrated. Majority, concurrence, minority and obiter status must remain explicit in the authority record.

## 5. Contextual assessment and review

Section 7(2) right/duty matrices keep these dimensions separate:

- `applicability_status` — whether the duty applies in the identified right/context;
- `discharge_status` — whether evidence supports discharge of that applicable duty;
- `review_status` — the doctrinal or legal review state.

The current matrix uses `UNASSESSED`; its supplementary framework uses `CONTEXTUAL_UNASSESSED`, `FACTUAL_UNASSESSED` and `DOCTRINAL_STARTING_POINT_RECORDED`. A doctrinal starting point does not establish applicability or factual discharge.

The Lean interpretation model separately uses `AssessmentOutcome` (`satisfied`, `notSatisfied`, `unresolved`, `notApplicable`) and `ReviewState` (`unreviewed`, `internallyReviewed`, `independentlyLegallyReviewed`, `determinedByCourt`). These typed values must not be conflated with the TSV coverage classes.

## 6. Operational verification status

Build, CI, generated-report and deployment outcomes are operational evidence only. A successful Lean build establishes that the checked declarations compile and the invoked guards pass. It does not upgrade a clause's semantic coverage, legal currency, authority integration or factual assessment.

A successful website build/deployment does not certify the accuracy or completeness of legal content.

## 7. Reporting rules

1. Name the status dimension when reporting a status (for example, “semantic coverage: PARTIAL” or “legal currency: HISTORICAL_SOURCE_ONLY”).
2. Report counts from canonical registers and validators, with a date or commit.
3. Preserve unknown, disputed and blocked states; do not coerce them into a positive status.
4. A model link, declaration, proof, successful build or review log is evidence only for the scope it actually covers.
5. Update the relevant validator whenever a status schema or allowed value set changes.
6. Update this document and the ontology mapping register when reusable status concepts or their semantics change.

## 8. Canonical validators

- `scripts/check-clause-coverage.py` — canonical section/clause semantic and source-span alignment.
- Chapter-specific `scripts/check-chapter*-clause-audit.py` validators — clause audit schema, coverage class and declaration-link checks.
- `scripts/check-case-law-register.py` — authority integration statuses and bounded proposition anchors.
- `scripts/check-section7-matrix.py` and `scripts/check-section7-framework.py` — contextual applicability/discharge status controls.
- `scripts/check-ontology.py` — ontology term, relationship, mapping and identifier integrity.

The validators are the executable contract for their respective registers; this document explains the semantics shared across them.
