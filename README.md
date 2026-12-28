# South Africa's Constitution, made explorable—and formally inspectable

**Current formalisation position — 28 December 2026:** All 1,579 numbered clauses across Chapters 1–14 are MODELLED. The semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 records. The 80 unassessed records are non-operative source annotations/caption/superseded placeholder, not unformalised operative clauses. All 124 unnumbered spans are classified (44 operative reconciliations, 78 amendment provenance annotations, one structural caption, one superseded placeholder). All ten schedules and four annexures have MODELLED source-to-model records. The amendment replay covers eighteen constitutional Amendment Acts and 101 effect records; all anchors resolve in the canonical root's fourteen modules. Ninety-seven commencement dates remain unresolved where the Amendment Act texts alone do not establish them. Exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed all 33 build jobs on the source-model commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`; the subsequent documentation-only reconciliation is recorded below. Scope is strictly the Constitution and its enacted amendments; separate commencement instruments, ordinary Acts, regulations, case law and policies are excluded.

<p align="center">
  <strong>The supreme law of the Republic, understood as both a human document and a system of rules.</strong>
</p>

<p align="center">
  <a href="https://zharia.github.io/south-africa-constitution/"><img alt="Explore the project" src="https://img.shields.io/badge/Explore-the%20project-0b4587?style=for-the-badge"></a>
  <a href="https://zharia.github.io/south-africa-constitution/explore/"><img alt="Constitution explorer" src="https://img.shields.io/badge/Constitution-interactive%20map-084386?style=for-the-badge"></a>
  <a href="https://github.com/zharia/south-africa-constitution/tree/master/lean"><img alt="Lean 4 formalisation" src="https://img.shields.io/badge/Formalisation-Lean%204-64a6f7?style=for-the-badge"></a>
</p>

<p align="center">
  <em>Read it. Navigate it. Examine its structure. Test what follows from its rules.</em>
</p>

---

> **Formalisation continuation:** source-to-model formalisation of the Constitution and its enacted amendments is complete. The definitive inventory, exact-head verification and explicit residuals are recorded in the [final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md). No numbered constitutional provision remains PARTIAL. Further work is restricted to demonstrable source transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. No expansion into ordinary legislation, external instruments or case law.

## Welcome

**The project's primary objective is to formalise the Constitution of the Republic of South Africa, 1996—not to construct a new interpretation of it.** The enacted constitutional text is the canonical object. Our work is to account for its complete structure, represent its express provisions faithfully, preserve provenance and amendment history, and use Lean 4 to check the formal properties and deductions that follow from those explicit premises. No judicial authority, ordinary Act, subordinate instrument, commentary, administrative practice or policy is independently researched or formalised. Constitutional cross-references to such material remain bounded dependencies; they do not enlarge the project scope.

A constitution is more than a document kept on a government website or invoked in a courtroom. It is the framework that establishes public authority, distributes power, protects rights, defines institutions and sets limits on what the state may do.

South Africa's Constitution is the foundational legal compact of the Republic. It emerged from a difficult transition and an unusually participatory constitutional process. Its promises—human dignity, equality, freedom, accountable government and the rule of law—are consequential precisely because they are expressed as law, not merely aspiration.

This repository makes that constitutional architecture easier to read, explore and interrogate. It brings together constitutional source material, a public-facing website and an evolving formalisation in **Lean 4**, a proof assistant that can check whether a conclusion follows from explicitly stated definitions and premises.

The ambition is straightforward, but substantial: make the Constitution not only accessible to human readers, but sufficiently structured that its provisions, dependencies, conditions and implications can be examined with computational precision.

> **A constitutional rule should be possible to trace from its source, through its interpretation and assumptions, to the conclusions claimed on its authority.**

## Formalisation status — 28 December 2026

**Source-to-model formalisation is complete.** The exact-head Lean workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806) succeeded on commit `905945f9631dc435058d68e8ace639ff6b147e7f`, the repository head at this verification. The workflow completed successfully; the preceding exact-head baseline workflow 10544 reported all 33 build jobs successful.

| Constitutional source unit | Verified position |
| --- | ---: |
| Numbered clauses, Chapters 1–14 | 1,579 MODELLED; 0 PARTIAL |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |
| Enacted constitutional Amendment Acts | 18/18 source-validated |
| Amendment effects | 101/101 linked to Lean declarations |
| Unnumbered constitutional source spans | 124/124 classified |
| Canonical section records | 243 validated |
| Canonical clause/text records | 1,700 validated |
| Semantic inventory | 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED |

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. The 44 operative unnumbered spans are source-to-model reconciled; 78 provenance annotations, one caption and one superseded placeholder are separately classified.

### Final integrity position

- The amendment replay contains 101 ordered effects across the eighteen enacted constitutional Amendment Acts. Every replay anchor resolves within the fourteen canonical constitutional modules.
- Four commencement records are established by Amendment Act text. Ninety-seven commencement dates remain unresolved because the Amendment Act texts do not establish them. They remain unresolved; no separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered. The pinned historical source is not silently rewritten.
- All fourteen chapter validators, schedule/annexure coverage, amendment source validation, source baseline, import-boundary checks and reproducible coverage reporting passed at the verified repository head.

### What “complete” means

Every numbered operative constitutional clause is represented as MODELLED; every schedule and annexure has bounded source-to-model coverage; unnumbered constitutional text is classified; amendment effects are linked to their constitutional source and Lean declarations; and the exact-head validation suite passes.

This does not assert factual implementation, resolve commencement dates that the Amendment Act texts leave open, or determine case-specific application. Those are not missing source-to-model provisions.

### Recorded pinned-text discrepancies

Three differences between the pinned English transcription and enacted constitutional amendment text remain explicit in `lean/SOURCE_BASELINE.md`: section 6 (Eighteenth Amendment), section 169(2) (Seventeenth Amendment), and Schedule 3 Part B item 3 (Fourteenth Amendment). Their amendment payloads are represented in the formal model; the historical transcription is preserved rather than silently rewritten.

### Maintenance boundary

No further clause expansion is queued. Future work is restricted to demonstrable constitutional-source transcription corrections, improvements to proofs of existing constitutional conditions, amendment-lineage integrity, and maintenance of source and coverage validators. The sole source scope remains the Constitution of the Republic of South Africa, 1996, and the provisions of its enacted constitutional amendments that alter it.

The [final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md) is the definitive inventory and residual-boundary record. The [workstream handoff](lean/WORKSTREAM_HANDOFF.md) and [Golden Path](lean/GOLDEN_PATH.md) now describe maintenance rather than unfinished clause formalisation.

### Active scope — Constitution and constitutional amendments only

The workstream includes the Preamble, chapters, sections, unnumbered operative text, schedules, annexures, transitional provisions and the enacted constitutional amendment effects on those texts. References inside constitutional text to other law or instruments remain opaque textual dependencies; their contents are not imported.

### Current execution

The [final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md) controls the completed inventory and residuals. The [workstream handoff](lean/WORKSTREAM_HANDOFF.md) defines the narrow maintenance queue; the [Golden Path](lean/GOLDEN_PATH.md) defines the permitted maintenance gates; the [progress ledger](lean/PROGRESS.md) and [milestones](MILESTONES.md) preserve the execution history.

## Start exploring

| Resource | What you'll find |
| --- | --- |
| **[Project website](https://zharia.github.io/south-africa-constitution/)** | An introduction to the constitutional order and this project. |
| **[Explore the Constitution](https://zharia.github.io/south-africa-constitution/explore/)** | Searchable chapter and section index, selected thematic pathways and an interactive network map. |
| **[Formalisation](https://zharia.github.io/south-africa-constitution/formalisation/)** | How Lean, formal logic and machine-checked proofs fit into constitutional research. |
| **[What becomes possible](https://zharia.github.io/south-africa-constitution/possibilities/)** | Potential applications in research, civic technology, legislative analysis and public accountability. |
| **[Project scope and principles](https://zharia.github.io/south-africa-constitution/project/)** | Source provenance, limitations, methodology and contribution guidance. |
| **[Lean source and project records](lean/)** | The formal model, coverage records, registers, proofs and build instructions. |
| **[Golden Path — complete constitutional formalisation](lean/GOLDEN_PATH.md)** | The controlling ordered execution plan, completion gates and scope boundaries. |
| **[Preamble source-to-model audit](lean/PREAMBLE_AUDIT.tsv)** | Eleven source records covering the complete Preamble, with direct Lean declaration links and a CI validator. |
| **[Unnumbered source audit](lean/UNNUMBERED_TEXT_REGISTER.tsv)** | 124 previously unnumbered source spans classified, with model links and outstanding review status. |
| **[Theorem dependency map](lean/THEOREM_DEPENDENCIES.md)** | Module import boundaries and selected proof chains, with remaining proof-analysis limits. |
| **[Suffix-bearing provision index](lean/PROVISION_VARIANTS.tsv)** | Preserves section 230A as a distinct constitutional provision and maps its municipal-loan clauses separately from section 230. |

## Why the Constitution matters

South Africa's constitutional order did not appear fully formed. It was negotiated in the wake of apartheid, amid the immense political and institutional task of establishing a democratic state in which public power would be constrained by law.

The first democratic elections took place in April 1994. The Constitutional Assembly then undertook the drafting of a final Constitution, drawing on political negotiation and an extensive public participation process. The text was adopted on **8 May 1996**. The Constitutional Court initially declined to certify it in September 1996 because aspects did not comply with the constitutional principles in the interim Constitution. The Assembly revised the text; the Court certified the amended version on **4 December 1996**. Nelson Mandela signed it into law at Sharpeville on **10 December 1996**, and it came into operation on **4 February 1997**.

That sequence matters. The Constitution was not simply announced by a victorious political movement and imposed as an administrative instrument. Its legitimacy was deliberately subjected to negotiation, public participation and judicial certification. The process embedded the idea that even the making of the supreme law must itself be constrained by agreed constitutional principles.

The Constitution is important because it:

- **Establishes the Republic's legal foundation.** It defines the state and the values on which the constitutional order rests.
- **Places public power under law.** Government authority is allocated, limited and made answerable; no branch of government is above the Constitution.
- **Protects fundamental rights.** The Bill of Rights gives legal form to protections that individuals may invoke, subject to the Constitution's own provisions and limitations.
- **Structures democratic institutions.** It establishes the legislature, executive, judiciary, provincial and local government, and institutions supporting constitutional democracy.
- **Provides mechanisms for accountability and redress.** It creates duties, procedures, oversight institutions and access to courts through which unlawful exercises of power may be challenged.
- **Sets a common framework for disagreement.** In a diverse society, constitutional rules provide a shared legal grammar within which profound political, cultural and social differences can be contested.

A constitution does not enforce itself. Its effectiveness depends on institutions, public conduct, informed citizens, independent scrutiny and the willingness to hold power to its legal limits. Understanding its structure is therefore not an academic luxury. It is part of understanding how the Republic is supposed to work—and how its institutions can be called to account.

For the official account of the constitutional text and its status, see the [South African Government's Constitution portal](https://www.gov.za/constitution), the [Constitutional Court's account of the certification process](https://www.concourt.org.za/index.php/about-us/the-constitution/the-certification-process), and the [Department of Justice amendment register](https://www.justice.gov.za/constitution/amendments.html).

## Why a formalised Constitution is a major advantage

The published Constitution is written for people. That is indispensable, but prose is not always the most convenient form for systematic analysis. A provision may contain several actors, duties, permissions, exceptions, thresholds, cross-references and temporal conditions in a single paragraph. Its operation may depend on other provisions, legislation, evidence and judicial interpretation.

A **formalised representation** makes selected aspects of that structure explicit in a language with precise rules. In this repository, Lean 4 is used to define constitutional concepts, express relationships and conditions, and construct proofs that Lean's kernel can check.

This changes what can be done with the text.

A conventional document can be searched and read. A structured, versioned and formally modelled body of constitutional rules can also be queried, compared, checked and used as the foundation for other tools.

### What this can potentially be used for

| Capability | Potential value |
| --- | --- |
| **Source traceability** | Link a formal rule to the precise provision, source version, amendment history, interpretive authority and review record from which it derives. |
| **Consistency analysis** | Detect contradictions, missing conditions, incompatible states or unintended implications within a defined model. |
| **Amendment impact analysis** | Identify definitions, proofs, references and dependent analyses that may need revision when a provision changes. |
| **Institutional and competence mapping** | Explore which institution holds a power, under what conditions, subject to which constraints and with what oversight. |
| **Rights and duties analysis** | Represent the relationships between rights, corresponding duties, limitations, remedies and institutional responsibilities. |
| **Legislative and policy research** | Support preliminary analysis of constitutional procedures, powers and constraints—highlighting questions for expert review rather than issuing automated legal verdicts. |
| **Civic education and public navigation** | Build explainers, searchable indexes, relationship maps and accessible learning tools that reveal how provisions fit together. |
| **Research interoperability** | Provide reusable structured data for universities, legal researchers, civil-society organisations and civic-technology projects. |
| **Reproducible argumentation** | Make the assumptions behind a conclusion visible, so that a disagreement can focus on the source, interpretation, evidence or inference actually in dispute. |

The deepest advantage may be epistemic. Formalisation forces a distinction between **what the text says**, **what a human interpreter understands it to mean**, **what facts are assumed**, and **what follows logically from those premises**. That distinction makes hidden assumptions harder to smuggle into an argument.

A proof assistant can establish that a conclusion follows from a formal model. It cannot, by itself, establish that the model captures the correct legal interpretation. The value lies in making the reasoning inspectable and the assumptions explicit—not in pretending that law has been reduced to arithmetic.

## What is in this repository

### 1. Constitutional source material

The repository contains an English-language constitutional text corpus and language-organised source material. The English corpus used by the formalisation is pinned as a historical source snapshot. It is preserved as source material rather than silently rewritten to resemble a current consolidated text.

That distinction is deliberate. A historical source transcription, an enacted constitutional amendment and the resulting amendment state are related but not interchangeable. The repository preserves the historical source snapshot, records each amendment effect separately, and leaves commencement unresolved wherever the Amendment Act text itself does not establish a date. No separate commencement instrument is used.

### 2. An explorable constitutional structure

The website provides a searchable index and an interactive network view of chapters, sections and selected thematic pathways. It is designed to make the Constitution easier to navigate and to reveal relationships that are difficult to see when reading a long document linearly.

The network's thematic links are editorial navigation aids. They are not exhaustive legal cross-references, judicial findings or assertions that one provision legally entails another.

### 3. A Lean 4 formalisation

The `lean/` directory contains a growing formal model spanning the Constitution's chapters, with more detailed work on selected rights and institutional provisions. It includes:

- shared constitutional vocabulary and founding-value structures;
- models of rights, duties, limitations, standing and remedies;
- structures for the national, provincial and local spheres of government;
- models of Parliament, the executive, courts and Chapter 9 institutions;
- public administration, security services, traditional leadership and public finance;
- schedules and functional-area inventories;
- source manifests, amendment and interpretation registers;
- section and clause coverage records, review logs and automated integrity checks.

The project is not complete. The existence of a declaration, index entry or data structure does not mean that the relevant law has been exhaustively formalised or independently validated. The status records distinguish structural coverage from semantic assessment and proof.

## Current state and intellectual honesty

The Constitution's source-to-model formalisation is complete. The current verified inventory is maintained in the [final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md):

- 1,579 numbered clauses MODELLED; zero PARTIAL.
- Ten schedules and four annexures covered.
- Eighteen enacted constitutional Amendment Act sources and 101 amendment-effect records validated.
- 124 unnumbered source spans classified.
- 243 canonical section records and 1,700 canonical clause/text records validated.
- Semantic inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 records are non-operative amendment/commencement annotations, a structural caption and a superseded placeholder.

The 97 commencement dates not established by the Amendment Act texts remain unresolved. Six pinned English source-heading defects remain recorded. Neither limitation represents an unformalised operative constitutional clause.

### What Lean verification means

A successful Lean build means that the declarations and proofs in the checked project are accepted by Lean's kernel under the stated environment and assumptions. It does not prove:

- that every relevant provision has been included;
- that a formal definition is the correct interpretation of South African law;
- that all amendments, judgments or commencement dates have been captured;
- that evidence or factual premises supplied to a model are true;
- that a theorem has legal authority or that the model is a substitute for a court.

The governing principle is **precision without false certainty**. Where the source is incomplete, the law is unsettled, the facts are unknown or an interpretation is contestable, that uncertainty must remain visible.

For the authoritative legal text, consult the [official Constitution publication](https://www.gov.za/documents/constitution-republic-south-africa-1996) and the enacted constitutional amendment texts linked from the amendment register. This repository is an independent research project.

## Build the formalisation

The Lean project pins its toolchain in `lean/lean-toolchain`. With that toolchain installed:

```bash
cd lean
lake build
```

The build and source-integrity checks are also run through [GitHub Actions](.github/workflows/lean.yml). See [BUILD_AND_TRUST.md](lean/BUILD_AND_TRUST.md) for the proof trust boundary and reproducibility limitations.

## Project records

The following documents are the authoritative working records for the formalisation:

- [Formalisation progress and outstanding work](lean/PROGRESS.md)
- [Formalisation status](lean/FORMALIZATION_STATUS.md)
- [Section-level provision coverage](lean/PROVISION_COVERAGE.md)
- [Clause coverage report](lean/COVERAGE_REPORT.md)
- [Chapter 1 clause-by-clause audit](lean/CHAPTER1_CLAUSE_AUDIT.tsv)
- [Chapter 2 clause source-to-model audit](lean/CHAPTER2_CLAUSE_AUDIT.tsv)
- [Chapter 3 clause-by-clause audit](lean/CHAPTER3_CLAUSE_AUDIT.tsv)
- [Chapter 12 clause-by-clause audit](lean/CHAPTER12_CLAUSE_AUDIT.tsv)
- [Chapter 14 clause-by-clause audit](lean/CHAPTER14_CLAUSE_AUDIT.tsv)
- [Chapter 14 source/model review ledger](lean/CHAPTER14_REVIEW_LOG.tsv)
- [Source baseline and known discrepancies](lean/SOURCE_BASELINE.md)
- [Source manifest](lean/SOURCE_MANIFEST.tsv)
- [Constitutional amendment register and eighteen-instrument audit](lean/AMENDMENT_REGISTER.md)
- [Schedule 1A legal map-sheet register (52 operative references)](lean/SCHEDULE_1A_MAP_REGISTER.md)
- [Schedule 1A map-reference data](lean/SCHEDULE_1A_MAP_REGISTER.tsv)
- [Section 7(2) duty-assessment method](lean/SECTION7_METHOD.md)
- [Constitutional Court authority register](lean/CASE_LAW_REGISTER.tsv)
- [Interpretation register](lean/INTERPRETATION_REGISTER.md)
- [Build, proof trust and reproducibility](lean/BUILD_AND_TRUST.md)

These records are maintained alongside the implementation so that progress, limitations and unresolved work remain inspectable.

## Contributing

Contributions are welcome from constitutional lawyers, legal academics, students, researchers, Lean developers, software engineers, translators and anyone with a serious interest in making the constitutional order more intelligible.

Useful contributions include:

- verifying source wording, amendment status and commencement dates;
- identifying and documenting relevant Constitutional Court and other binding judgments;
- reviewing the legal semantics of formal definitions;
- improving Lean models, proofs and negative tests;
- checking source-to-model traceability and coverage;
- improving the website, visualisations, accessibility and documentation.

A useful contribution should identify its source, state the claim being made, explain the reasoning, distinguish fact from interpretation, record uncertainty and be reproducible.

Please open an [issue](https://github.com/zharia/south-africa-constitution/issues) to discuss a substantial change before undertaking a large piece of work.

## Further reading and authoritative sources

- [The Constitution of the Republic of South Africa, 1996 — South African Government](https://www.gov.za/constitution)
- [Department of Justice: Constitutional amendments](https://www.justice.gov.za/constitution/amendments.html)
- [Lean 4 documentation](https://lean-lang.org/)

---

<p align="center">
  <strong>Make the law legible. Make the reasoning explicit. Keep the source open to scrutiny.</strong>
</p>

## Core legal ontology

The repository uses a shared [core ontology](ontology/CORE_ONTOLOGY.md) to keep its legal vocabulary and conceptual relationships consistent across source records, constitutional provisions, legal norms, rights, duties, powers, institutions, authorities, evidence, interpretations, assessments and Lean models. Its [machine-readable term index](ontology/TERMS.tsv) provides stable identifiers for reuse, and the [ontology mapping register](ontology/MAPPING_REGISTER.tsv) identifies where concepts are applied and where mapping remains incomplete.

The ontology is the canonical conceptual reference, not a source of law. It expressly separates historical source text, operative legal status, legal interpretation, factual premises, formal representation and machine-checked proof. Existing Lean declarations are mapped to these concepts; the ontology does not imply that every concept is already fully implemented or semantically complete.

## Project governance and milestones

The repository operating rules are in [AGENTS.md](AGENTS.md). The current maintenance boundary is defined by the [Golden Path](lean/GOLDEN_PATH.md) and [workstream handoff](lean/WORKSTREAM_HANDOFF.md). The definitive completion inventory is [FINAL_SCOPE_AND_COMPLETION_LEDGER.md](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md); execution history is preserved in [PROGRESS.md](lean/PROGRESS.md) and [MILESTONES.md](MILESTONES.md).

The constitutional source and amendment records are:

- [Pinned constitutional source manifest](lean/SOURCE_MANIFEST.tsv)
- [Constitutional source baseline and known transcription discrepancies](lean/SOURCE_BASELINE.md)
- [Preamble source-to-model audit](lean/PREAMBLE_AUDIT.tsv)
- [Unnumbered constitutional text register](lean/UNNUMBERED_TEXT_REGISTER.tsv)
- [Enacted constitutional amendment register](lean/AMENDMENT_REGISTER.md)
- [Enacted amendment source manifest and hashes](lean/AMENDMENT_SOURCE_MANIFEST.tsv)
- [Chronological constitutional amendment replay](lean/AMENDMENT_REPLAY.tsv)
- [Final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md)
- [Schedule coverage](lean/SCHEDULE_COVERAGE.tsv)
- [Theorem dependency map](lean/THEOREM_DEPENDENCIES.md)
- [Build, proof trust and reproducibility](lean/BUILD_AND_TRUST.md)

The current source scope is exclusively the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it. Earlier progress entries are an archival record of work as it occurred; superseded task lists and broader historical research notes do not override the current scope, completion status or maintenance boundary.

## Latest verification

The source-to-model completion checkpoint passed exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) with all 33 build jobs successful on commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. Exact-head workflow [10552](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52277675806) succeeded on commit `905945f9631dc435058d68e8ace639ff6b147e7f`; workflow [10559](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52278708832) then succeeded on commit `7d11ae22241d8c0ebf2f4da910550ca8e1eed363`. A comparison confirms the seven subsequent commits through `ea62be6bdb32c34a21f3211241006d927001aa58` changed only README/Markdown documentation, not Lean source, source manifests, amendment replay or validator code.

