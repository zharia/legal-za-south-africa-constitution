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

> **Formalisation continuation:** the current state, verified baseline, ordered remaining work and explicit next task are maintained in the [workstream handoff](lean/WORKSTREAM_HANDOFF.md). The handoff is the authoritative restart point. Chapter 6 (Sections 103–150) is complete at clause level: 288 MODELLED / 0 PARTIAL. Chapter 7's 103 source-audit records are all MODELLED, with no PARTIAL records. Sections 161 and 164 are formally modelled as unnumbered provisions. Section 165's six Chapter 8 records are MODELLED; Chapter 8 now has 62 MODELLED / 62 PARTIAL: Sections 165–169 are verified and closed. Global semantic totals are 1,292 MODELLED / 328 PARTIAL / 80 UNASSESSED. Sections 170 and 171 are verified as unnumbered MODELLED operative-text records with explicit proof traces (U074/U075). Section 172 is verified and closed. Section 173 is the active unnumbered operative-text review. Section 146's missing heading remains an explicit defect in the pinned source. The remainder of the Constitution and schedules is still outstanding. Continue in constitutional order through the remaining provisions, schedules and annexures without waiting for another prompt.

## Welcome

**The project's primary objective is to formalise the Constitution of the Republic of South Africa, 1996—not to construct a new interpretation of it.** The enacted constitutional text is the canonical object. Our work is to account for its complete structure, represent its express provisions faithfully, preserve provenance and amendment history, and use Lean 4 to check the formal properties and deductions that follow from those explicit premises. Judicial authority is recorded where needed to establish an accepted legal rule, but commentary, contested doctrine and our own inferences must never silently become constitutional text or canonical meaning.

A constitution is more than a document kept on a government website or invoked in a courtroom. It is the framework that establishes public authority, distributes power, protects rights, defines institutions and sets limits on what the state may do.

South Africa's Constitution is the foundational legal compact of the Republic. It emerged from a difficult transition and an unusually participatory constitutional process. Its promises—human dignity, equality, freedom, accountable government and the rule of law—are consequential precisely because they are expressed as law, not merely aspiration.

This repository makes that constitutional architecture easier to read, explore and interrogate. It brings together constitutional source material, a public-facing website and an evolving formalisation in **Lean 4**, a proof assistant that can check whether a conclusion follows from explicitly stated definitions and premises.

The ambition is straightforward, but substantial: make the Constitution not only accessible to human readers, but sufficiently structured that its provisions, dependencies, conditions and implications can be examined with computational precision.

> **A constitutional rule should be possible to trace from its source, through its interpretation and assumptions, to the conclusions claimed on its authority.**

## Formalisation status — 26 December 2026

The Section 22 occupational-regime audit has since advanced through a further Gazette-level source increment. HPA Notice 8101 (2026) is recorded as an operative biokinetics scope regulation; HPA Notice 8166 is correctly treated as a proposal, not operative law. The Pharmacy Act register now includes the 2026 supervision amendment and the December 2026 Good Pharmacy Practice, pharmacist-fee and prospective CPD notices. The SAFLII Pharmacy Act consolidation is now correctly described as updated to 22 August 2025, not 1 July 2005. See `lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and `lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`. These source updates do not close the HPA or Pharmacy Act ledgers, and Section 22 remains partial; the current instrument review is not a constitutional validity finding.


The latest completed master Lean verification for the Section 22 doctrinal model is [CI run 51335666403](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335666403), on commit `e2737a850109bc227bba333179bf11f8d73e0ed2`: all 37 Lean targets and repository guards passed. The current Section 22 work has since added a Health Professions Act statutory audit, an occupational-regime instrument register and five Constitutional Court authorities. The expanded case-law register and validator passed integrated CI run [51337674669](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51337674669) on commit `cc3fb4e092ed99f3a0c6ecc14aaa375a418dbeae`. The later separate-regime audit for nursing, pharmacy and allied health, plus the post-judgment NHI commencement update, passed the full integrated gate in [CI run 51338074704](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338074704): all 37 Lean jobs and repository guards passed. The subsequent Nursing Act section 31 statutory gate model also passed in [CI run 51338487330](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338487330), again with all 37 Lean jobs and repository guards green. The Pharmacy Act section 13/14A increment subsequently passed in [CI run 51338907646](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51338907646), again with all 37 Lean jobs and repository guards green. The Allied Health Professions Act section 19/31 increment then passed in [CI run 51339403021](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339403021), also with all 37 Lean jobs and repository guards green. The Dental Technicians and Traditional Health Practitioners source-mapping increment passed in [CI run 51339784735](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51339784735), again with the complete 37-job build and repository guards green. The subsequent Dental Technicians Act amendment reconciliation and registration/independent-practice model passed in [CI run 51340299195](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340299195), with all 37 Lean jobs and repository guards green. The corrected Dental Technicians Act instrument register and audit then passed in [CI run 51340593099](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51340593099), also with the complete verification gate green. Six source-heading defects and the wider semantic/legal audit backlog remain open. Green CI is not legal or semantic closure.

The latest Section 12 review also records a bounded Children’s Act reconciliation: ss 9 and 31 commenced on 1 July 2007 and carry no section-specific amendment annotation in the Department of Justice consolidated text through 28 May 2025. Section 31 requires due consideration of the child's views in specified major decisions affecting health or well-being; it is not treated as an independent research-consent power or a substitute for NHA s 71. See `lean/SECTION12_EXPERIMENT_CONSENT_REVIEW.md` and `MILESTONES.md`. The same review now models the separate POPIA Information Regulator authorisation routes in ss 27(2) and 35(2), including Gazette notice, public-interest and safeguards requirements, and conditional compliance with imposed terms. For child special personal information, both statutory regimes remain necessary under s 4(5); data-processing authorisation is not NHA s 71 participation consent.

The chronological amendment replay is complete at **101 recorded effects across all 18 enacted constitutional amendment Acts**. The three previously open Sixth Amendment clause-model entries (A06-02, A06-03 and A06-04) are now represented as `CURRENT_RULE_REPRESENTED` and enforced by the amendment-register validator. The Eighteenth Amendment's two section 6 substitutions are represented separately in Lean and in the replay.

This is an instrument-level replay milestone, not a claim that every amendment has been exhaustively reconciled against every affected declaration, transitional provision or later authority. The Eighteenth Amendment's March signature / June Gazette-publication commencement discrepancy remains explicitly qualified; the model uses 26 June 2026 provisionally and preserves the Department of Justice index's 26 March entry for legal review.

The formalisation remains partial: the historical English corpus has 1,700 clause/text records (**623 MODELLED, 997 PARTIAL and 80 UNASSESSED**), in addition to 243 separately indexed section headings. Of the 1,579 numbered clauses, **582 are MODELLED and 997 remain PARTIAL**. The 121 standalone unnumbered records comprise 40 MODELLED, one PARTIAL and 80 UNASSESSED; three separately audited operative spans overlap numbered audit spans and are counted only once in the canonical inventory. Chapter 4 now has **294 MODELLED and 26 PARTIAL numbered clauses**. Sections 73–82 are complete at source-bounded semantic scope. Exact-head Lean workflow [7983](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51939488373) passed all 37 Lean targets and repository guards for the Chapter 4 close-out, including the reconciled unnumbered provisions. Section 83 is the current sequential task.

The second-pass semantic review of Chapter 2 has reached sections 7–39. Of the 239 numbered Chapter 2 records, 169 are MODELLED at source-bounded textual scope and 70 remain PARTIAL; all remain historical-source-only. Recent refinements include clause-specific proofs for the Section 35 silence-notice and protected-visitor duties; factor-by-factor projections for Section 36; emergency declaration, duration, judicial-review and derogation safeguards for Section 37; and grounded actor-capacity proofs for all five Section 38 standing bases. The remaining PARTIAL records still require clause-level semantic work, legal interpretation and current-law reconciliation.

## Primary work target — outstanding formalisation audit

The chronological amendment replay is an important prerequisite, not the completion criterion. The current Section 9 equality authority tranche—including *Mahlangu*, *Daniels*, *Pillay* and *King*—and its unresolved legal questions are documented in [Section 9 authority review](lean/SECTION9_AUTHORITY_REVIEW.md). The **primary work target is now the outstanding formalisation audit backlog**, with Section 9's foundational equality-authority integration and State/person actor-boundary questions retained as a separate unresolved authority tranche in the canonical [milestone plan](MILESTONES.md#primary-outstanding-work-target--formalisation-audit-backlog). It governs the next work in constitutional order and records the unresolved requirements for:

- individual clause-to-model semantic closure across Chapter 2 sections 7–39 (the second-pass review is complete, but all 239 numbered rows remain partial), including the 108 unassessed Section 7(2) contextual measure/engagement assessments (each now requires a bounded factual/legal context before review), Section 8(2)'s natural/juristic-person-only duty-bearer type and Section 8(3)(a)'s necessity-conditioned apply/develop branch, finite catalogue/holder alignment in Sections 12–19 (where catalogues exist), 23, 25, 28 and 35, and all three Section 23 collective-bargaining holder classes; Section 9's five-subsection index and separate subsection 9(4) prohibition/legislation components are now represented, but all five clause rows remain partial and await full Lean/guard verification and doctrinal review;
- provision-version and date-indexed current-law semantics, including commencement, savings and transitional effects;
- complete primary-source provenance and cryptographic hashes for the Constitution and its amending instruments;
- clause-to-model semantic relevance and completeness, beyond declaration-name resolution, including all unnumbered operative-text spans; the 997-row remediation queue is reconciled exactly to all thirteen chapter audits but remains an open work inventory, and the 124-record unnumbered register is now checked against every explicit source marker;
- ontology coverage, proof assumptions and dependency strength;
- source corpus, translation, schedule, annexure and unnumbered-span reconciliation; and
- a final bounded source-to-model recheck and independent legal review.

The milestone backlog is the single controlling queue; [the detailed reconnaissance report](lean/FORMALISATION_RECON_AUDIT.md) records findings, and [the progress ledger](lean/PROGRESS.md) records execution. Green CI verifies the checked artefacts—it does not close legal or semantic audit items.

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

This is an active research and engineering project, not a claim that the Constitution has been completely encoded or that legal interpretation can now be automated.

The formalisation records currently report:

- **243** section-level coverage records;
- **1,700** clause/text inventory records, each tied to a source span in the pinned English corpus;
- bounded clause audits for Chapters 1–13 and 14: **24** Chapter 1, **239** Chapter 2, **22** Chapter 3, **320** Chapter 4, **97** Chapter 5, **288** Chapter 6, **103** Chapter 7, **124** Chapter 8, **84** Chapter 9, **63** Chapter 10, **72** Chapter 11 and **7** Chapter 12 and **112** Chapter 13 numbered clauses are PARTIAL, **24** Chapter 14 numbered clauses are MODELLED; the **124** unnumbered spans comprise **44 model-scope-reconciled operative spans** (three overlap numbered clause-audit spans), **78** provenance notes, **one** structural caption and **one** superseded placeholder; the **121** standalone unnumbered-text records contribute **40 MODELLED**, **one PARTIAL** and **80 UNASSESSED**;
- targeted section-level review entries for all Bill of Rights sections 7–39 and Chapter 14 sections 231–243;
- amendment, source-provenance and interpretation registers;
- Lean compilation and repository-integrity checks in continuous integration.

These figures describe the project's inventories and review infrastructure. They do **not** mean that the 1,700 clause/text records have all been semantically formalised or proved. The fourteen numbered chapter audits contain 1,579 clauses: 997 PARTIAL and 582 MODELLED. The 124 unnumbered source spans comprise 44 model-scope-reconciled operative spans, 78 amendment/commencement metadata notes, one structural caption and one superseded placeholder. Three model-scope records overlap numbered clause-audit spans; the remaining 41 standalone unnumbered-source records comprise 40 MODELLED, one PARTIAL and 80 UNASSESSED canonical records as separately classified. All chapter audits remain historical-source-only and do not certify current law, factual compliance or authoritative interpretation. The canonical clause register records 623 MODELLED, 997 PARTIAL and 80 UNASSESSED across its 1,700 clause/text entries. See [`Chapter 13 clause audit`](lean/CHAPTER13_CLAUSE_AUDIT.tsv) for the public-finance source-to-model ledger and missing section 226 source heading. See [`Chapter 11 clause audit`](lean/CHAPTER11_CLAUSE_AUDIT.tsv) for security-services source-to-model traceability. See [`Chapter 10 clause audit`](lean/CHAPTER10_CLAUSE_AUDIT.tsv) for public-administration source-to-model traceability. See [`Chapter 9 clause audit`](lean/CHAPTER9_CLAUSE_AUDIT.tsv) for the Chapter 9 institutions source-to-model ledger and the section 192 heading correction. See [`Chapter 8 clause audit`](lean/CHAPTER8_CLAUSE_AUDIT.tsv) for the Judiciary source-to-model ledger. See [`Chapter 7 clause audit`](lean/CHAPTER7_CLAUSE_AUDIT.tsv) for the local-government clause ledger. See [`Chapter 5 clause audit`](lean/CHAPTER5_CLAUSE_AUDIT.tsv) for the new source-to-model ledger and the explicit section 95 source gap. See [`Chapter 4 clause audit`](lean/CHAPTER4_CLAUSE_AUDIT.tsv) for the new source-ranged review and the correction of the misnumbered section 52 heading. The Bill of Rights and Chapter 14 review logs record targeted source/model reviews; they are not certifications that every clause has received exhaustive legal review.

The pinned English corpus is a historical snapshot, not a verified consolidated statement of current law. Amendments, commencement instruments, legislation and binding judicial decisions must be reconciled before a model can responsibly be treated as representing current law. Known source discrepancies are recorded rather than silently corrected.

### What Lean verification means

A successful Lean build means that the declarations and proofs in the checked project are accepted by Lean's kernel under the stated environment and assumptions. It does not prove:

- that every relevant provision has been included;
- that a formal definition is the correct interpretation of South African law;
- that all amendments, judgments or commencement dates have been captured;
- that evidence or factual premises supplied to a model are true;
- that a theorem has legal authority or that the model is a substitute for a court.

The governing principle is **precision without false certainty**. Where the source is incomplete, the law is unsettled, the facts are unknown or an interpretation is contestable, that uncertainty must remain visible.

For the authoritative legal text, always consult the [official Constitution publication](https://www.gov.za/documents/constitution-republic-south-africa-1996) and relevant current legislation and judgments. This repository is an independent educational and research project, not legal advice.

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
- [Constitutional Court: The certification process](https://www.concourt.org.za/index.php/about-us/the-constitution/the-certification-process)
- [South African Parliament: About Parliament and the constitutional system](https://www.parliament.gov.za/about-parliament)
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

The repository-wide operating procedures, legal-method rules and completion criteria are defined in [AGENTS.md](AGENTS.md). The dated [repository inventory](REPOSITORY_INVENTORY.md) maps the source corpora, formal model, audits, ontology, workflows and publication artefacts. The [status vocabulary](lean/STATUS_VOCABULARY.md) explains how semantic coverage, legal currency, authority integration, assessment and CI status differ. The ordered plan for completing and rechecking the entire constitutional formalisation is tracked in [MILESTONES.md](MILESTONES.md). These are the canonical governance and milestone records; update them alongside the detailed `lean/` registers as work progresses.

The active audit is limited to the Constitution and enacted constitutional amendments. Its source-only scope, amendment replay priorities and completion gates are documented in [the Constitution text and amendment audit](lean/CONSTITUTION_TEXT_AMENDMENT_AUDIT.md). Judicial decisions, external interpretations and ordinary implementing legislation are outside this workstream.

The amendment instrument URLs and commencement references are indexed in [the amendment source manifest](lean/AMENDMENT_SOURCE_MANIFEST.tsv). The available consolidated-text sources are compared in [the current-text source reconciliation](lean/CURRENT_TEXT_SOURCE_RECONCILIATION.md), and the Eighteenth Amendment's section 6 substitutions are transcribed in [the section 6 concordance](lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md). The Third-to-Twelfth Amendment chain for sections 155 and 157 is documented in [the sections 155/157 concordance](lean/SECTION155_157_THIRD_TO_TWELFTH_CONCORDANCE.md). The Fourth and Fifth Amendment changes to sections 49, 108, 221 and Schedule 3 are documented in [their text concordance](lean/SECTION49_108_221_FOURTH_FIFTH_CONCORDANCE.md). The Sixth-to-Eleventh Amendment target inventory, including the Sixth Amendment transition clause and the Eighth/Tenth Schedule 6A-to-6B lineage, is documented in [the Sixth-to-Eleventh concordance](lean/SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md).




The Section 9 authority review has been corrected to preserve separate majority and dissenting reasoning in *Mahlangu* and *Daniels*, and to model State/person capacities independently. See [Section 9 authority review](lean/SECTION9_AUTHORITY_REVIEW.md).


Section 9 authority records now distinguish the *Mahlangu* and *Daniels* majority judgments from their separate dissenting opinions. The actor model no longer forces State capacity and section 9(4) person status into mutually exclusive categories. See [the Section 9 authority review](lean/SECTION9_AUTHORITY_REVIEW.md) and [progress log](lean/PROGRESS.md).


The latest Section 9 authority tranche now preserves separate majority and dissenting reasoning in *Mahlangu* and *Daniels*, distinct majority/concurrence routes in *King*, and non-exclusive State/person actor capacities. The 28-record case-law register and repository guards passed in [Lean workflow run 3542](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51186758027). Section 9 remains partial; see the [authority review](lean/SECTION9_AUTHORITY_REVIEW.md) and [progress log](lean/PROGRESS.md).


### Sequential audit continuation — 23 December 2026

The latest verified sequential Chapter 2 milestone is section 21
([Lean CI 51319310626](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51319310626)).
The next source unit is section 22. Reconnaissance located its existing
citizen-indexed Lean model and a register discrepancy: the generated
coverage register marks its clause `MODELLED`, but the Chapter 2 clause
audit and remediation queue omit it. This is now recorded as an open audit
reconciliation item, not treated as completed formalisation. See
[`lean/PROGRESS.md`](lean/PROGRESS.md),
[`lean/FORMALISATION_RECON_AUDIT.md`](lean/FORMALISATION_RECON_AUDIT.md)
and [`MILESTONES.md`](MILESTONES.md). Section 9's separate authority
questions remain open; they do not supersede the sequential Chapter 2
execution record.


The section 22 register omission identified during the 23 December 2026
continuation has since been repaired: its clause-level audit row and open
remediation-queue entry now both point to `en/02.md:120`. Section 22
remains partial and historical-source-only pending semantic review and CI.


**Section 22 register clarification:** section 22 is an unnumbered section-level provision, not an additional numbered Chapter 2 clause. Its semantic review is maintained in [`lean/SECTION22_AUDIT.md`](lean/SECTION22_AUDIT.md); the numbered audit and remediation queue retain their exact 239-record scope. An earlier extra-row attempt was reverted after the CI guard rejected the count mismatch. Section 22 remains partial.


The corrected register treatment passed Lean workflow [51334421429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334421429): all 37 Lean targets built, all 239 Chapter 2 numbered records validated, and the 1,555-item remediation queue passed exact audit parity. Section 22 remains a separately audited unnumbered provision and is not marked semantically complete.


**Section 22 occupational-regime audit:** The current source audit distinguishes operative instruments from consultation drafts. In particular, the 2024 Traditional Health Practitioners Regulations (GN 4986) and the December 2026 Dental Technicians student-training regulations (GN 8247) are proposals, not operative law. The Pharmacy 2027 fee schedule (BN 1017) and the distinct tutor, supervision and training-premises conditions are recorded in the [occupational-regime audit](lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md) and [instrument register](lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv).
