# South Africa's Constitution, made explorable—and formally inspectable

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

> **Formalisation continuation:** the current state, verified baseline, ordered remaining work and explicit next task are maintained in the [workstream handoff](lean/WORKSTREAM_HANDOFF.md), the authoritative restart point. Chapters 6–10 are closed at numbered-clause level; Chapter 8 has 124/124, Chapter 9 has 84/84 and Chapter 10 has 63/63 MODELLED. Chapter 11 is now 72/72 MODELLED across Sections 198–210. Verified semantic totals: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED across 1,700 records. The remaining numbered partial records are confined to Chapter 2 and Chapter 4; Section 37 is next. Scope is confined to the Constitution and the provisions of its enacted constitutional amendments that alter it; every other Act, instrument, case, commentary and external source is excluded.

## Welcome

**The project's primary objective is to formalise the Constitution of the Republic of South Africa, 1996—not to construct a new interpretation of it.** The enacted constitutional text is the canonical object. Our work is to account for its complete structure, represent its express provisions faithfully, preserve provenance and amendment history, and use Lean 4 to check the formal properties and deductions that follow from those explicit premises. Judicial authority is recorded where needed to establish an accepted legal rule, but commentary, contested doctrine and our own inferences must never silently become constitutional text or canonical meaning.

A constitution is more than a document kept on a government website or invoked in a courtroom. It is the framework that establishes public authority, distributes power, protects rights, defines institutions and sets limits on what the state may do.

South Africa's Constitution is the foundational legal compact of the Republic. It emerged from a difficult transition and an unusually participatory constitutional process. Its promises—human dignity, equality, freedom, accountable government and the rule of law—are consequential precisely because they are expressed as law, not merely aspiration.

This repository makes that constitutional architecture easier to read, explore and interrogate. It brings together constitutional source material, a public-facing website and an evolving formalisation in **Lean 4**, a proof assistant that can check whether a conclusion follows from explicitly stated definitions and premises.

The ambition is straightforward, but substantial: make the Constitution not only accessible to human readers, but sufficiently structured that its provisions, dependencies, conditions and implications can be examined with computational precision.

> **A constitutional rule should be possible to trace from its source, through its interpretation and assumptions, to the conclusions claimed on its authority.**

## Formalisation status — 28 December 2026

The latest exact-head Lean workflow [10245](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52187840929) passed all 37 targets and repository guards on commit `ad6f7e106ec7db06c8b96cf225fd189acdbc767d`. The current Section 198–199 proof and audit integration is being verified separately.

- **Chapter 6:** 288/288 numbered clauses MODELLED.
- **Chapter 7:** all 103 source-audit records MODELLED.
- **Chapter 8:** 124/124 numbered clauses MODELLED; Sections 165–180 closed, including the Section 179 prosecuting authority and Section 180 residual legislative competence.
- **Chapter 9:** 84/84 numbered clauses MODELLED; Sections 183, 189, 191 and 192 remain separately reconciled as unnumbered operative text.
- **Chapter 10:** 63/63 numbered clauses MODELLED across Sections 195–197.
- **Global semantic inventory:** 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED across 1,700 records.
- **Numbered clause inventory:** 1,553 MODELLED / 26 PARTIAL across 1,579 numbered records.
- **Amendment replay:** 101 recorded effects across all eighteen enacted constitutional amendment Acts. Full provision-by-provision amendment-to-final-text concordance remains open.
- **Next numbered source unit:** Sections 195–197 are closed at numbered-clause level; Section 200 is next. Schedules, annexures, remaining provisions and amendment-to-provision concordance remain open.

### Active scope — Constitution and constitutional amendments only

The workstream formalises the Constitution of the Republic of South Africa, 1996, and its enacted constitutional amendments. It covers the Constitution's own provisions, schedules, annexures and express transitional text, together with the amendment instructions, commencement evidence and express savings/repeal/consequential provisions that alter or qualify that constitutional text.

Ordinary Acts of Parliament, subordinate legislation, unrelated Gazette notices, case law, judicial commentary, administrative practice and policy are not research targets. A constitutional cross-reference to another law is recorded as a dependency only; it does not authorise a separate audit of that law. Proposed amendment Bills are not operative amendments and are excluded from the enacted amendment replay.

### Current execution

Section 173 is an unnumbered operative provision retained in the unnumbered source register (U077). Its model represents the three named courts, both distinct inherent powers and the interests-of-justice condition on exercise. It passed the full Lean build and repository guards in workflow [9940](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52168714923). Section 174 is next in constitutional order.

The [workstream handoff](lean/WORKSTREAM_HANDOFF.md) is the authoritative restart point. The [Golden Path](lean/GOLDEN_PATH.md) controls the ordered completion gates; the [progress ledger](lean/PROGRESS.md) and [milestones](MILESTONES.md) record execution. A green Lean build is necessary but does not, by itself, establish semantic completeness or source reconciliation.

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
| **[Current-law source audit](lean/CURRENT_LAW_SOURCE_AUDIT.md)** | Official source hierarchy, amendment commencement chronology and the limits of the available consolidated text. |
| **[Preamble source-to-model audit](lean/PREAMBLE_AUDIT.tsv)** | Eleven source records covering the complete Preamble, with direct Lean declaration links and a CI validator. |
| **[Unnumbered source audit](lean/UNNUMBERED_TEXT_REGISTER.tsv)** | 124 previously unnumbered source spans classified, with model links and outstanding review status. |
| **[Theorem dependency map](lean/THEOREM_DEPENDENCIES.md)** | Module import boundaries and selected proof chains, with remaining proof-analysis limits. |
| **[Suffix-bearing provision index](lean/PROVISION_VARIANTS.tsv)** | Preserves section 230A as a distinct constitutional provision and maps its municipal-loan clauses separately from section 230. |
| **[Section 7(2) doctrinal framework](lean/SECTION7_DUTY_FRAMEWORK.tsv)** | Right-specific starting points and authorities for all 108 duty/right pairs; applicability and factual discharge remain contextual. |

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

That distinction is deliberate. Constitutional amendments have their own enactment and commencement histories. A historical source transcription, an amendment instrument and the law currently in force are related, but they are not interchangeable. The Department of Justice's linked consolidated Act 108 PDF still records the Eighteenth Amendment as pending commencement and reproduces the superseded section 6 text, despite the later 2026 proclamation and erratum. The repository therefore maintains a separate [current-law source audit](lean/CURRENT_LAW_SOURCE_AUDIT.md) rather than treating that PDF as a current consolidation.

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

This is an active source-to-model formalisation project. Its coverage classifications describe the degree to which the pinned constitutional text has been represented; they are not claims of legal advice, factual compliance or exhaustive interpretation.

The current inventory records:

- **243** section-level coverage records;
- **1,700** clause/text records in the canonical source inventory;
- **1,579** numbered clauses, currently **1,553 MODELLED** and **26 PARTIAL**;
- **80 UNASSESSED** records in the semantic inventory;
- **124** raw unnumbered source spans, including three that overlap numbered audit spans; and
- **101** recorded amendment effects across eighteen enacted constitutional amendment Acts.

The amendment replay is a chronological instrument-level ledger. It does not yet prove that every affected constitutional provision has been reconstructed from every successive amendment. The pinned English corpus remains an immutable historical snapshot; the source-to-current-text reconciliation must preserve each amendment's exact wording, commencement and express transitional effect. The Eighteenth Amendment commencement-date discrepancy remains explicitly unresolved rather than silently selected.

Chapter 6's 288 numbered records and Chapter 7's 103 source-audit records are closed at their stated source-bounded scope. Chapter 8 has 124 MODELLED / 0 PARTIAL; Chapter 9 has 84 MODELLED / 0 PARTIAL; Chapter 10 has 63 MODELLED / 0 PARTIAL. Workflow 10237 completed all 37 Lean targets and all clause validators; a stale report summary was corrected and the corrected exact-head run is pending. Section 198 is next. Schedules, annexures, remaining provisions and complete amendment-to-provision lineage remain outstanding.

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

The repository operating rules are in [AGENTS.md](AGENTS.md). The ordered completion plan is [Golden Path — complete constitutional formalisation](lean/GOLDEN_PATH.md); the active scope and acceptance criteria are in [Constitution text and amendment audit](lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md). The current restart point is the [workstream handoff](lean/WORKSTREAM_HANDOFF.md), supported by the [progress ledger](lean/PROGRESS.md) and [milestones](MILESTONES.md).

The constitutional source and amendment records are:

- [Pinned constitutional source manifest](lean/SOURCE_MANIFEST.tsv)
- [Constitutional amendment register](lean/AMENDMENT_REGISTER.md)
- [Enacted amendment source manifest and hashes](lean/AMENDMENT_SOURCE_MANIFEST.tsv)
- [Chronological amendment replay](lean/AMENDMENT_REPLAY.tsv)
- [Current constitutional text reconciliation](lean/CURRENT_TEXT_SOURCE_RECONCILIATION.md)
- [Section 6 Eighteenth Amendment concordance](lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md)
- [Third-to-Twelfth Amendment concordance for sections 155 and 157](lean/SECTION155_157_THIRD_TO_TWELFTH_CONCORDANCE.md)
- [Fourth and Fifth Amendment concordance for sections 49, 108, 221 and Schedule 3](lean/SECTION49_108_221_FOURTH_FIFTH_CONCORDANCE.md)
- [Sixth-to-Eleventh Amendment concordance](lean/SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md)
- [Schedule coverage and clause audits](lean/SCHEDULE_COVERAGE.tsv)

The active task is confined to constitutional text and enacted constitutional amendments. Ordinary legislation, subordinate instruments, case-law research, policy and administrative practice are not workstream targets. Where a constitutional provision refers to an external law, the model records only the constitutional reference and its boundary; it does not expand into a separate audit of that law.



**Current formalisation note:** Sections 179–180 are closed at clause level. Section 179's eighteen records cover the NPA's structure, NDPP appointment and powers, DPP qualifications and jurisdiction, independence, policy/directive duties, discretionary intervention/review, consultation and representations, final ministerial responsibility and the residual legislative reservation. Section 180's four records preserve the residual competence gate and its three permissive examples. Both passed exact-head workflow 10202.


**Formalisation progress:** Chapter 9 Sections 181–194 have 84/84 numbered records MODELLED, with clause-specific proof sets. Chapter 10 Sections 195–197 have 63/63 numbered records MODELLED. The global inventory is 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED. The formalisation scope remains the Constitution and enacted constitutional amendments only.


**Latest work:** Section 205 now has clause-specific source proofs for all three numbered clauses. The model retains conditional local-sphere functioning, the distinct national-legislation requirements, and the exact four constitutional police-service objects. Exact-head CI is pending. Scope remains the Constitution and enacted constitutional amendments only.


**Current formalisation baseline (28 December 2026):** Chapter 11 Sections 198–210 is closed at clause level: 72/72 MODELLED, 0 PARTIAL. Sections 179–180 and Chapters 9, 10, 12, 13 and 14 are also closed at their numbered-clause audit scope. Global semantic inventory: 1,573 MODELLED / 47 PARTIAL / 80 UNASSESSED across 1,700 records; numbered clauses: 1,532 MODELLED / 47 PARTIAL across 1,579. Remaining numbered PARTIAL records are confined to Chapters 1, 2 and 4. Next work begins with Section 6(5), then proceeds through the remaining constitutional source gaps in Sections 37 and Chapter 4. Scope remains exclusively the Constitution and enacted constitutional amendments.


**Current formalisation baseline (28 December 2026):** Chapter 1 is now 24/24 MODELLED, including all eight Section 6(5) records and the Eighteenth Amendment's exact Section 6(5)(a) deletion/replacement effect. Chapter 11 is 72/72 MODELLED. Global semantic inventory: 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED across 1,700 records; numbered clauses: 1,540 MODELLED / 39 PARTIAL across 1,579. The remaining numbered PARTIAL records are confined to Chapter 2 (13) and Chapter 4 (26). Next: Section 37. Scope remains exclusively the Constitution and enacted constitutional amendments.


**Current formalisation baseline (28 December 2026):** Chapters 1, 2 and 11 are now closed at numbered-clause level: Chapter 1 24/24, Chapter 2 239/239 and Chapter 11 72/72 MODELLED. Section 37's thirteen formerly partial records are now clause-specific and modelled, including every subsection (6) detention safeguard. Global semantic inventory: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED; numbered clauses: 1,553 MODELLED / 26 PARTIAL. All remaining numbered PARTIAL records are in Chapter 4. The next source unit is the outstanding Section 61/62 NCOP provisions, with the two source-omission records kept distinct. Scope remains exclusively the Constitution and enacted constitutional amendments.
