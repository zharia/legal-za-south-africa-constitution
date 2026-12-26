# Lean formalisation of the Constitution of the Republic of South Africa, 1996

This project develops a machine-checked formalisation of the Constitution's
textual structure and express content from the English-language corpus in the
parent directory `en/`. The constitutional text is canonical. Current-law
reconciliation is tracked separately and remains incomplete. Judicial
interpretation is supplementary, bounded and never silently substituted for
the text; unsettled questions remain unresolved rather than being inferred.

## Design principles

1. **Text before interpretation.** Formal claims point to a constitutional provision. The primary deliverable is a complete source-to-model representation of the Constitution's enacted text, not a novel interpretation of it.
2. **No silent jurisprudence.** Interpretive choices are explicit and auditable.
3. **Separate syntax from semantics.** A label such as "must" is not itself a complete legal rule.
4. **No invented entailments.** Theorems follow only from definitions and stated premises.
5. **Amendment-aware provenance.** Historical source wording and current law remain distinguishable.
6. **Explicit incompleteness.** Unformalised provisions and unresolved questions remain visible.

## Core ontology

The repository-wide conceptual vocabulary is defined in [`../ontology/CORE_ONTOLOGY.md`](../ontology/CORE_ONTOLOGY.md), with stable identifiers in [`../ontology/TERMS.tsv`](../ontology/TERMS.tsv). The ontology is authoritative for shared domain meanings; Lean is the formal implementation layer. Existing declarations should be mapped to ontology concepts rather than duplicated. The [mapping register](../ontology/MAPPING_REGISTER.tsv) records declaration and module mappings and their limitations. `scripts/check-ontology.py` validates ontology identifiers, term-index parity, relationship references, mapping paths and Lean references in CI. The mapping is descriptive and does not imply complete implementation.

## Architecture

- `SouthAfricaConstitution.lean`: shared vocabulary, Preamble, founding values, sections 1–6 and language-policy structures.
- `SouthAfricaConstitution/Rights.lean`: Chapter 2 structural model and sections 7–16 and 36–39 detailed provisions.
- `SouthAfricaConstitution/Rights/Detailed.lean`: clause-level structures for the remaining selected rights in sections 12–35.
- `SouthAfricaConstitution/Government.lean`: Chapter 3 spheres, co-operation principles and dispute settlement.
- `SouthAfricaConstitution/Parliament.lean`: Chapter 4 Houses, legislative authority, amendment thresholds and selected Bill procedures.
- `SouthAfricaConstitution/Executive.lean`: Chapter 5 presidential office, Cabinet, accountability, intervention and executive procedure.
- `SouthAfricaConstitution/Provinces.lean`: Chapter 6 provincial legislatures, executives and national/provincial conflict rules.
- `SouthAfricaConstitution/LocalGovernment.lean`: Chapter 7 municipalities, powers, by-laws and council procedures.
- `SouthAfricaConstitution/Judiciary.lean`: Chapter 8 judicial independence, court jurisdiction, remedies and prosecuting authority.
- `SouthAfricaConstitution/Chapter9.lean`: Chapter 9 independent institutions and accountability.
- `SouthAfricaConstitution/PublicAdministration.lean`: Chapter 10 public administration.
- `SouthAfricaConstitution/SecurityServices.lean`: Chapter 11 security services.
- `SouthAfricaConstitution/TraditionalLeadership.lean`: Chapter 12 traditional leadership.
- `SouthAfricaConstitution/Finance.lean`: Chapter 13 public finance.
- `SouthAfricaConstitution/GeneralProvisions.lean`: Chapter 14 international law and general provisions.
- `SouthAfricaConstitution/Schedules.lean`: active schedule index and exhaustive Schedule 4/5 functional-area lists.
- `SCHEDULE_COVERAGE.tsv`: source inventory for all ten schedules and four annexures.
- `SCHEDULE1_CLAUSE_AUDIT.tsv`: six-item Schedule 1 source-to-model audit; all textual items are MODELLED, while the schedule remains PARTIAL pending illustration and current-law review.
- `SCHEDULE2_CLAUSE_AUDIT.tsv`: six-item Schedule 2 source-to-model audit; all six items are MODELLED with office-specific commitments and complete oath/affirmation event routing; current-law reconciliation remains open.
- `SCHEDULE3_CLAUSE_AUDIT.tsv`: thirteen-item Schedule 3 source-to-model audit covering all nine Part A and four Part B items; all remain PARTIAL.
- `SCHEDULE45_CLAUSE_AUDIT.tsv`: item-level source-to-model audit for all 83 Schedule 4 and 5 Part A/Part B functional areas; all remain PARTIAL pending scope and legal interpretation.
- `SCHEDULE6_CLAUSE_AUDIT.tsv`: source-to-model audit for Schedule 6 items 1–28 and Annexures A–D; all 28 items are source-mapped (four MODELLED, twenty-four PARTIAL) and all four annexures are PARTIAL; temporal/legal reconciliation remains open.
- `SCHEDULE1A_CLAUSE_AUDIT.tsv`: nine-province map-reference source audit; underlying boundary geometry remains unvalidated.
- `SCHEDULE6AB_CLAUSE_AUDIT.tsv`: lifecycle audit for repealed Schedules 6A and 6B; substantive schedule text is absent from this corpus.
- `SCHEDULE7_CLAUSE_AUDIT.tsv`: item-level audit for all eleven Schedule 7 repealed-law entries.
- `SCHEDULE_1A_MAP_REGISTER.tsv`: Schedule 1A Gazette map-reference inventory; geospatial boundary geometry remains unvalidated.
- `FORMALIZATION_STATUS.md`: live coverage and audit checklist.
- `FORMALISATION_RECON_AUDIT.md`: foundational repository audit, assurance findings and ordered clause-by-clause audit method.
- `STATUS_VOCABULARY.md`: canonical cross-register status dimensions and reporting rules.
- `CHAPTER14_REVIEW_LOG.tsv`: section-level source-to-model review ledger for sections 231–243.
- `CHAPTER1_CLAUSE_AUDIT.tsv`: clause-by-clause Chapter 1 source mapping, model links and limitations.
- `CHAPTER2_CLAUSE_AUDIT.tsv`: 250 Bill of Rights source records linked to section-level model declarations; all are explicitly PARTIAL.
- `CHAPTER3_CLAUSE_AUDIT.tsv`: clause-by-clause Chapter 3 source mapping, model links and limitations.
- `CHAPTER4_CLAUSE_AUDIT.tsv`: 320 numbered Chapter 4 source records; sections 42–45 are MODELLED (39 records), while sections 46–82 remain PARTIAL (281 records), all historical-source-only.
- `CHAPTER5_CLAUSE_AUDIT.tsv`: 97 numbered Chapter 5 source records linked to Executive-model declarations; all remain PARTIAL and historical-source-only.
- `CHAPTER6_CLAUSE_AUDIT.tsv`: 288 numbered Chapter 6 source records linked to Provinces-model declarations; all remain PARTIAL and historical-source-only.
- `CHAPTER12_CLAUSE_AUDIT.tsv`: clause-by-clause Chapter 12 source mapping, model links and limitations.
- `CHAPTER14_CLAUSE_AUDIT.tsv`: clause-by-clause Chapter 14 coverage classification and outstanding gaps.
- `SOURCE_BASELINE.md`: source provenance and discrepancy register.
- `Sources/`, `Model/`, `Proofs/`: planned modules for provision text, semantics and theorems.

## Chapter 2 model

The interpretation module provides a traceable record format for open-textured standards, authorities, evidence, assumptions and review status; it does not algorithmically decide evaluative legal questions.\n\nThe rights modules catalogue the principal rights in sections 9–35 and add
clause-level structures for the core guarantees and qualifications across
sections 9–35. They record vertical and contextual horizontal application,
common-law development and juristic persons, the section 36 limitation gates
and factor accounting, and section 37 emergency declaration, extension,
derogation, non-derogable extents and detention safeguards. Sections 38 and
39 standing, remedies and interpretation are also represented.

This remains a partial formalisation. Open-textured wording is preserved as
textual input; this project does not invent a complete judicial test where
the canonical sources do not establish one. Section 36's listed factors are
represented according to the constitutional text and must not be silently
converted into additional independent hurdles.

## Progress and source integrity

- [Formalisation progress and outstanding-work tracker](PROGRESS.md)

- [A07/A09/A10/A11 source reconciliation tranche](AMENDMENT_A07_A09_A10_A11_RECONCILIATION.md)
- [A03/A06/A08/A12 source reconciliation tranche](AMENDMENT_A03_A06_A08_A12_RECONCILIATION.md) and [separate judicial overlay register](AMENDMENT_JUDICIAL_OVERLAYS.tsv)
- [A01–A12 amendment-to-declaration lineage reconciliation](AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.md) and [machine-readable effect register](AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.tsv)\n- [Section-level source and model coverage index](PROVISION_COVERAGE.md)\n- [Machine-readable section index](PROVISION_COVERAGE.tsv)\n- [Constitutional amendment register](AMENDMENT_REGISTER.md)\n- [Interpretation register](INTERPRETATION_REGISTER.md)
- [Build, proof trust and reproducibility](BUILD_AND_TRUST.md)
- [Clause coverage and review status](COVERAGE_REPORT.md)
- [Chapter 14 targeted review ledger](CHAPTER14_REVIEW_LOG.tsv)
- [Chapter 1 clause audit](CHAPTER1_CLAUSE_AUDIT.tsv)
- [Chapter 2 clause audit](CHAPTER2_CLAUSE_AUDIT.tsv)
- [Chapter 3 clause audit](CHAPTER3_CLAUSE_AUDIT.tsv)
- [Chapter 4 clause audit](CHAPTER4_CLAUSE_AUDIT.tsv)
- [Chapter 5 clause audit](CHAPTER5_CLAUSE_AUDIT.tsv)
- [Chapter 6 clause audit](CHAPTER6_CLAUSE_AUDIT.tsv)
- [Chapter 7 clause audit](CHAPTER7_CLAUSE_AUDIT.tsv)
- [Chapter 8 clause audit](CHAPTER8_CLAUSE_AUDIT.tsv)
- [Chapter 9 clause audit](CHAPTER9_CLAUSE_AUDIT.tsv)
- [Chapter 10 clause audit](CHAPTER10_CLAUSE_AUDIT.tsv)
- [Chapter 11 clause audit](CHAPTER11_CLAUSE_AUDIT.tsv)
- [Chapter 13 clause audit](CHAPTER13_CLAUSE_AUDIT.tsv)
- [Chapter 12 clause audit](CHAPTER12_CLAUSE_AUDIT.tsv)
- [Chapter 14 clause audit](CHAPTER14_CLAUSE_AUDIT.tsv)
- [Pinned English source manifest](SOURCE_MANIFEST.tsv)
- [Source baseline and known discrepancies](SOURCE_BASELINE.md)

The CI build checks both Lean compilation and the Git object identities of all
33 English Markdown source files. The pinned corpus is a historical source
snapshot, not a consolidated statement of current law.


## Current formalisation milestone (22 December 2026)

The amendment replay records 101 effects across all eighteen enacted amendment Acts. The three Sixth Amendment clause-model gaps A06-02/A06-03/A06-04 are closed and validator-guarded. The Eighteenth Amendment section 6 substitutions are represented in Lean. These are amendment-history and selected-clause milestones; the wider clause corpus remains partial and current-law reconciliation is incomplete. See `PROGRESS.md`, `AMENDMENT_REGISTER.md` and `AMENDMENT_COMMENCEMENT_AUDIT.md`.

## Build

From this directory, with the toolchain in `lean-toolchain` installed:

```sh
lake build
```

## Source and legal status

The English Markdown corpus is a historical source snapshot and is not assumed
to be a consolidated statement of current law. For example, section 6 was
amended by the Constitution Eighteenth Amendment Act 3 of 2023. Its commencement was fixed by Proclamation 321 of 2026. The proclamation was signed on 26 March 2026, published in Gazette 54901 on 26 June 2026, and corrected by Erratum 324 published on 2 July 2026. The Department of Justice Acts index records 26 March as commencement, while the Gazette-publication/default-commencement analysis supports 26 June absent an express earlier operative date. The model provisionally records 26 June and preserves the discrepancy for independent legal review. The model reflects the amended twelve official languages while preserving the historical source wording; see `SOURCE_BASELINE.md` and `AMENDMENT_REGISTER.md`.

The supplied `en/06.md` omits the section 146 heading; the corresponding model is not treated as evidence of source text. The supplied `en/04.md` mislabels the Speaker and Deputy Speaker heading as section 53; it is canonical section 52, distinct from the Decisions provision in section 53. The generated clause index preserves the source heading while assigning the five clauses to section 52. The supplied `en/02.md` also mislabels the section 36 limitation-of-rights
heading as section 26. That source error is recorded in `SOURCE_BASELINE.md`;
the source is not silently rewritten.

See `FORMALIZATION_STATUS.md` for outstanding work. The Preamble's source-to-model audit is in `PREAMBLE_AUDIT.md`. This is a textual and structural formalisation, not an independent source of
law or legal advice. It does not supersede the Constitution, legislation or
binding judicial interpretation.


### Current Section 12 horizontal-application refinement

The module SouthAfricaConstitution/Rights/Detailed.lean now includes a
Section 12-specific section 8(2) assessment for natural and juristic private
duty-bearers. It separates actor classification, duty character, contextual
review dimensions and the finding of applicable extent. The model does not
reuse the section 9 *Daniels* majority/dissent split as a general section
8(2) rule. The theorem tests expressly prevent actor classification or
positive/negative duty character from deciding applicability by itself.
Section 12 legal status remains PARTIAL / HISTORICAL_SOURCE_ONLY.


### Current Section 12(2)(c) research-consent refinement

The Section 12(2)(c) model now separates the constitutional prohibition, the National Health Act section 71 statutory consent gates, the minor-specific therapeutic/non-therapeutic pathways, and the additional risk eligibility requirements in GN R.719 regulation 4.1. The model also records the five section 71(3)(b) ministerial refusal conditions, keeps REC-approved waivers/alternative formats or independent minor choice separate from statutory consent, and distinguishes withdrawal from participation from withdrawal of consent to store/retain samples or data; a countermodel shows that a recorded independent-choice route does not itself establish the NHA parent/guardian-consent condition. A primary section 92(a)(ii) delegation letter to the MRC Ethics Committee has been located and added to the eighteen-entry health-consent authority register. The Children's Act s 129 treatment-consent route is separately recorded from research consent, with a consolidated text updated to 28 May 2025 added as HC-007. POPIA's child-data research exception is distinct from participation consent; child personal information is not automatically special personal information, but where it also falls within a s 26 category the s 4(5) research route requires both s 27(1)(d) and s 35(1)(d). The independent-minor-consent guideline model encodes the older-adolescent, sensitive-context, minimal-risk, community-evidence and REC-approval gates. The Lean model captures that combined research-exception route, not the separate Regulator-authorisation routes or all Chapter 3 conditions. The non-therapeutic pathway now requires both a consent decision and a separate valid-authority proposition. The NHREC register dated 23 October 2026 lists SAMRC-HREC as Registered; current compliance with every delegation condition and continuing delegated authority remain unverified, as do instruments for other RECs.

The key statutory/guideline tensions remain open: section 71's written, parent/guardian and capable-minor consent requirements are not assumed to be displaced by the 2024 Guidelines' waiver or independent-choice provisions. Regulation 4.1 eligibility is not treated as a substitute for ministerial or participant consent. See [SECTION12_EXPERIMENT_CONSENT_REVIEW.md](SECTION12_EXPERIMENT_CONSENT_REVIEW.md) and HEALTH_CONSENT_AUTHORITY_REGISTER.tsv. Section 12(2)(c) remains PARTIAL / HISTORICAL_SOURCE_ONLY; no completed constitutional test is claimed.

The authority register includes AB and Another v Minister of Social Development [2016] ZACC 43, but only as a bounded minority observation: Khampepe J's para 66 expressly mentions section 12(2)(c), while the Nkabinde J majority did not determine its meaning. No majority test of medical/scientific experimentation or informed consent is claimed.


### Section 72(1)(b) — open proceedings and access safeguards

The NCOP's open-business and public-sitting duties have positive and negative witnesses. Public/media access regulation and person searches are separately represented as permissive measures subject to reasonableness. Refusal of entry and removal additionally require appropriateness. Positive witnesses cover all four measure types; countermodels reject unreasonable regulation/search and refusal/removal without appropriateness. The model also preserves compliant non-exercise. Section 72(1)(b) and its two operative child records are MODELLED / HISTORICAL_SOURCE_ONLY; contextual application and current-law verification remain external.


### Section 73(1) — universal Assembly introduction permission

Every Bill is permitted to be introduced in the National Assembly. A positive universal witness and an omission countermodel establish the permission; the model deliberately does not require that any Bill actually be introduced. The permission is distinct from the introducer restrictions and finance-Bill conditions in section 73(2). Section 73(1) is MODELLED / HISTORICAL_SOURCE_ONLY.


### Section 73(3)–(5) — NCOP introduction and referral

The NCOP route is available for a section 76(3) Bill only where the Bill is neither a money Bill nor a Bill providing for section 214 legislation. An eligible Bill may be introduced only by an NCOP member or committee. The model now has positive witnesses and countermodels for the eligibility exclusions and introducer restriction. It also models both mandatory referral directions after the relevant House has passed a Bill, with a positive joint witness and separate omission countermodels. These clauses are MODELLED / HISTORICAL_SOURCE_ONLY; classification, passage, referral timing and detailed procedure remain external.
