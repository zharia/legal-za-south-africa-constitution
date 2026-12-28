# South Africa's Constitution, made explorable—and formally inspectable

**Current formalisation position — 28 December 2026:** All 1,579 numbered clauses across Chapters 1–14 are MODELLED. The semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 records. The 80 unassessed records are non-operative source annotations/caption/superseded placeholder, not unformalised operative clauses. All 124 unnumbered spans are classified (44 operative reconciliations, 78 amendment provenance annotations, one structural caption, one superseded placeholder). All ten schedules and four annexures have MODELLED source-to-model records. The amendment replay covers eighteen constitutional Amendment Acts and 101 effect records; all anchors resolve in the canonical root's fourteen modules. Ninety-seven commencement dates remain unresolved where the Amendment Act texts alone do not establish them. Exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed all 33 build jobs on current `master` commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. Scope is strictly the Constitution and its enacted amendments; separate commencement instruments, ordinary Acts, regulations, case law and policies are excluded.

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

> **Formalisation continuation:** the [workstream handoff](lean/WORKSTREAM_HANDOFF.md) is the authoritative restart point. All fourteen chapter audits classify all 1,579 numbered clauses as MODELLED. All fourteen schedule/annexure source units are now MODELLED, including Schedule 1's exact textual flag geometry and the historical Schedule 6A/6B lineages. The global semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records; the 80 unassessed records are amendment/commencement notes, a structural caption and a superseded placeholder, not operative clauses. The amendment replay contains 101 effects across the eighteen enacted constitutional Amendment Acts. Commencement remains unresolved where the Amendment Act text itself does not establish a date. Scope is strictly the Constitution and its enacted constitutional amendments; other Acts, instruments and judicial materials are not researched or formalised.

## Welcome

**The project's primary objective is to formalise the Constitution of the Republic of South Africa, 1996—not to construct a new interpretation of it.** The enacted constitutional text is the canonical object. Our work is to account for its complete structure, represent its express provisions faithfully, preserve provenance and amendment history, and use Lean 4 to check the formal properties and deductions that follow from those explicit premises. No judicial authority, ordinary Act, subordinate instrument, commentary, administrative practice or policy is independently researched or formalised. Constitutional cross-references to such material remain bounded dependencies; they do not enlarge the project scope.

A constitution is more than a document kept on a government website or invoked in a courtroom. It is the framework that establishes public authority, distributes power, protects rights, defines institutions and sets limits on what the state may do.

South Africa's Constitution is the foundational legal compact of the Republic. It emerged from a difficult transition and an unusually participatory constitutional process. Its promises—human dignity, equality, freedom, accountable government and the rule of law—are consequential precisely because they are expressed as law, not merely aspiration.

This repository makes that constitutional architecture easier to read, explore and interrogate. It brings together constitutional source material, a public-facing website and an evolving formalisation in **Lean 4**, a proof assistant that can check whether a conclusion follows from explicitly stated definitions and premises.

The ambition is straightforward, but substantial: make the Constitution not only accessible to human readers, but sufficiently structured that its provisions, dependencies, conditions and implications can be examined with computational precision.

> **A constitutional rule should be possible to trace from its source, through its interpretation and assumptions, to the conclusions claimed on its authority.**

## Formalisation status — 28 December 2026

All fourteen chapter audits classify **1,579/1,579 numbered clauses as MODELLED**. The 41 standalone operative unnumbered records are represented. Recent schedule work added clause-level models and proof gates for Schedule 3, closed the Schedule 4/5 catalogues, and advanced Schedule 7's eleven-entry constitutional repeal catalogue. Exact-head CI for the latest Schedule 3 and Schedule 7 changes is pending.

- **Chapters 1–14:** 1,579/1,579 numbered clauses MODELLED.
- **Unnumbered operative text:** all 41 standalone operative records are represented; three further markers overlap numbered clause spans and are reconciled there.
- **Global semantic inventory:** 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 indexed records. The 80 unassessed records are amendment/commencement annotations, a structural caption and a superseded placeholder—not operative constitutional clauses.
- **Preamble:** 11/11 source records MODELLED.
- **Amendment replay:** 101 recorded effects across all eighteen enacted constitutional amendment Acts. Exact provision-to-final-text concordance and unresolved commencement questions remain open.
- **Schedules:** Schedule 1A has nine MODELLED provincial map-reference groups and 52 distinct map identifiers. Schedule 3's thirteen election-procedure and NCOP-allocation items are MODELLED, including the Fourteenth Amendment tie-breaks. Schedules 4 and 5 are MODELLED across all 83 functional-area entries, with exact counts, duplicate-free catalogues and express qualifications. Schedule 6 has 28 numbered transitional items and Annexures A–D have integrated text models; two Schedule 6 items remain explicitly PARTIAL. Schedule 7 now has eleven exact catalogue entries, with identifier membership, count, uniqueness and title-order proofs. The historical Schedule 6A/6B lifecycle is recorded, but the consolidated source pages omit the substantive historical text; recovering and reconciling that text from the Eighth and Tenth constitutional amendments is the next active schedule task. Schedule 1's illustration is not independently interpreted.
- **Next task:** complete the source-to-model concordance for the historical Schedule 6A/6B texts inserted and amended by the Eighth and Tenth constitutional amendments. Keep the municipal and national/provincial schedule lineages distinct. Then complete the final schedule/amendment-state concordance.

### Active scope — Constitution and constitutional amendments only

The workstream formalises the Constitution of the Republic of South Africa, 1996, and the provisions of its eighteen enacted constitutional amendment Acts that alter it. It includes the Preamble, chapters, sections, unnumbered operative text, schedules, annexures and express transitional provisions.

Every other Act, regulation, proclamation, notice, erratum, subordinate instrument, judicial decision, case-law interpretation, legal commentary, administrative practice, policy and factual-compliance inquiry is out of scope. A constitutional or amendment-text reference to another law or instrument is recorded only as a bounded dependency; its contents and operation are not retrieved, researched or formalised. Separate commencement instruments are excluded. Where the constitutional amendment text itself makes commencement dependent on a separate instrument, the dependency remains unresolved without analysis of that instrument.

### Current execution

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

The canonical Lean root now imports fourteen Constitution-text domain modules. The separate detailed-rights and judicial-interpretation modules are excluded from the root import graph; the Section 29(2) text model is housed in `Rights.lean`. The active dependency map and checker are restricted to constitutional text and enacted constitutional amendments.

All 101 amendment replay rows have been checked against the fourteen root modules using identifier-token boundary matching; no anchor tokens were missing. Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them. Exact-head CI is pending. The next substantive task is the historical Schedule 6A/6B source reconstruction from the Eighth and Tenth constitutional Amendment Acts, followed by the unnumbered text-register audit.



## 28 December 2026 — exact-head constitutional CI passed

- Exact-head workflow [10499](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52227617878) passed on commit `dd1db768508ca9be64784966fdb6d58924a433a5`. All 33 build jobs completed successfully.
- All fourteen chapter validators passed: 1,579 numbered clauses, all MODELLED and zero PARTIAL. The semantic inventory validated at 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- All eighteen constitutional Amendment Act sources and 101 amendment-effect records passed source/anchor validation. Ninety-seven commencement dates remain unresolved where the Amendment Act text itself does not establish them.
- All 124 unnumbered source spans passed classification and scope validation; 78 provenance notes, 44 operative source-to-model reconciliations, one structural caption and one superseded placeholder. No substantive-review records remain.
- All fourteen schedules/annexures passed bounded coverage validation (ten schedules, four annexures), including historical Schedule 6A and Schedule 6B, the Tenth Amendment's item-9 deletion and separate lifecycle proofs.
- Schedule coverage, generated clause coverage report, amendment replay, source registers and the empty remediation queue all passed. The queue now correctly accepts its header-only state because no PARTIAL numbered clauses remain.
- The build reports six source-heading defects in the pinned English corpus. These remain explicit source-transcription defects, not silently reconstructed legal text; the next and final audit is to identify each one, determine whether the missing heading itself is recoverable from the Constitution or an enacted Amendment Act, and document any irreducible source limitation.


## 28 December 2026 — source-heading defect register completed

The six heading anomalies reported by the generated constitutional source register are now explicitly documented in `SOURCE_BASELINE.md`: Section 36 is misnumbered 26 in `en/02.md`; Section 52 is misnumbered 53 in `en/04.md`; Section 95 lacks the period after its number in `en/05.md`; Section 146 omits its number in `en/06.md`; Section 192 is misnumbered 193 in `en/09.md`; and Section 226 omits its number in `en/13.md`. The canonical section index retains the correct provision identities and the clause audits cover their content. These are structural transcription defects, not unmodelled operative clauses; the pinned source is not silently rewritten.

Exact-head workflow 10499 passed all 33 build jobs on commit `dd1db768508ca9be64784966fdb6d58924a433a5`. The six heading defects remain explicit in the generated source register. Final work is now limited to the semantic amendment-effect/source-payload concordance, the imported-module premise audit, and a final boundary ledger; no numbered clause remains PARTIAL.


**Final integrity phase:** all numbered clauses and schedule/annexure units are classified MODELLED. The remaining work is amendment payload concordance, canonical-module premise review and final scope ledger; unresolved commencement dates are not filled from external instruments. See the latest [workstream handoff](lean/WORKSTREAM_HANDOFF.md) and [progress log](lean/PROGRESS.md).


## 28 December 2026 — constitutional formalisation close-out

- Exact-head Lean workflow [10538](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268159352) passed on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`. All 33 build jobs completed successfully.
- All fourteen chapter audits passed: 1,579 numbered clauses, 1,579 MODELLED, zero PARTIAL. The canonical semantic inventory validated at 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED across 1,700 clause/text records.
- All ten schedules and four annexures passed source-to-model coverage validation. The amendment source validator passed all eighteen constitutional Amendment Act sources and all 101 source-to-Lean effect records. The amendment replay contains four Act-text commencement records and 97 unresolved commencement dates; the latter remain unresolved because the Amendment Act texts alone do not establish them.
- The 124 unnumbered source spans, 243 canonical section records, all fourteen chapter validators, the reproducible coverage report, amendment replay, source manifests and zero-PARTIAL remediation queue passed.
- Section 231, Sections 72, 84–85 and 118 audit/validator boundaries were reconciled to the Constitution's own wording; the Eighth Amendment Schedule 6A item 7 lineage is text-only and no longer depends on a court-order model.
- Formalisation is complete at the constitutional clause and schedule/annexure source-to-model level. Remaining limitations are explicit rather than hidden: 97 commencement dates are unresolved within the permitted source boundary; six pinned English source-heading defects remain recorded; and 80 non-operative semantic annotations/caption/superseded-placeholder records remain UNASSESSED. These do not represent missing operative constitutional clauses.
- Scope remains exclusively the Constitution and its eighteen enacted constitutional Amendment Acts. No ordinary Act, separate proclamation/notice, regulation, judicial decision, case law, policy or administrative practice was used to complete the model.


The definitive residual-boundary and maintenance record is [the final scope and completion ledger](lean/FINAL_SCOPE_AND_COMPLETION_LEDGER.md).

## 28 December 2026 — exact-head completion verification (superseding checkpoint)

Exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed on `master`, commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. The workflow's `head_sha` is identical to the current master commit. All 33 build jobs succeeded.

The completed source-to-model inventory is:

- 1,579/1,579 numbered constitutional clauses MODELLED; zero PARTIAL, across all fourteen chapters.
- All ten schedules and four annexures have bounded source-to-model coverage.
- All eighteen enacted constitutional Amendment Act sources and all 101 source-to-Lean amendment-effect records validate.
- All 124 unnumbered source spans are classified; all 243 canonical section records and the 1,700-record clause/text inventory validate.
- The canonical semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder—not missing operative constitutional provisions.
- The amendment replay contains four commencement records established by Amendment Act text and 97 commencement dates that the Amendment Act texts do not establish. Those dates remain unresolved; no separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered. Canonical section identity and clause coverage remain intact; source text is not silently rewritten.

**Completion boundary:** this closes formalisation of the Constitution's operative clause content, schedules, annexures and enacted constitutional amendment effects at source-to-model level. It does not claim factual implementation, legal currency beyond the pinned constitutional sources, or case-specific application. The separate 108-cell Section 7(2) contextual duty-assessment matrix remains an application/evidence work queue, not a missing constitutional clause: all 108 contextual applicability/discharge outcomes remain unassessed and are not prerequisites for this source-to-model completion gate.

Scope is confined to the Constitution and its eighteen enacted constitutional Amendment Acts. Ordinary Acts, separate commencement instruments, regulations, proclamations/notices, case law, policies and administrative practice are excluded. No future work should expand into those sources to resolve the expressly recorded limitations.
