# Formalisation status and audit checklist

## Baseline

- [x] Confirm the source repository and English corpus location.
- [x] Confirm that the English corpus is divided into chapters and schedules.
- [x] Establish a Lean 4 / Lake project.
- [ ] Pin the exact source commit used for each formalisation release.
- [ ] Compare the English corpus against the authoritative amended Constitution.
- [x] Identify and record the stale section 6 language provisions superseded by the Eighteenth Amendment (effective 26 June 2026).
- [ ] Record all textual discrepancies, omitted provisions and amendment history.
- [ ] Establish a legally reviewed canonical text baseline.

## Formalisation controls

- [x] Define stable section/subsection/paragraph references.
- [x] Separate normative-force labels from their semantic interpretation.
- [x] Record founding values as a structured enumeration.
- [x] Encode the basic section 2 invalidity consequence.
- [ ] Define an explicit interpretation register for contested terms.
- [ ] Distinguish textual facts, definitions, assumptions, axioms and derived theorems.
- [ ] Ensure every nontrivial axiom has a named source and justification.
- [ ] Ensure no theorem relies on an unrecorded political or moral premise.

## Constitutional model — outstanding

- [ ] Chapter 1: founding provisions, citizenship, languages and national symbols.
- [x] Model the twelve official languages under section 6(1), as amended in 2023 and brought into force in 2026.
- [ ] Chapter 2: Bill of Rights, right-holders, duty-bearers and application.
- [ ] Section 36: general limitations analysis, with proportionality criteria represented explicitly.
- [ ] Sections 37–39: states of emergency, enforcement and interpretation.
- [ ] Chapters 3–8: spheres of government, Parliament, President, provincial government, local government and courts.
- [ ] Chapter 9: independent constitutional institutions.
- [ ] Chapters 10–14: public administration, security services, traditional leadership, finance and general provisions.
- [ ] Schedules 1–7 and all annexures included in the source corpus.
- [ ] Cross-references represented as typed references and checked for resolution.
- [ ] Amendment and transitional provisions represented temporally.

## Proof programme — outstanding

- [ ] Constitutional supremacy: validity consequences and scope.
- [ ] Separation and allocation of public powers.
- [ ] Institutional competence and jurisdiction constraints.
- [ ] Bill of Rights application and limitation structure.
- [ ] Procedural preconditions for constitutional powers.
- [ ] Constitutional amendment procedures and entrenchment requirements.
- [ ] Consistency checks for the formal model (without assuming the legal text itself is contradiction-free).
- [ ] Negative tests demonstrating that unsupported conclusions are not derivable.

## Engineering verification — outstanding

- [ ] Run lake build on the selected Lean toolchain.
- [ ] Add CI that installs the pinned Lean toolchain and runs lake build.
- [ ] Add source-corpus integrity checks.
- [ ] Add checks that every formal provision reference resolves to source text.
- [ ] Add a no-sorry policy for completed proof modules.
- [ ] Audit axioms, admissions and imported dependencies.
- [ ] Publish a reproducible build and proof-status report.

## Current status

The project is at its initial scaffolding milestone. Section 1's founding-value
structure, the twelve official languages under the amended section 6(1), and a
minimal section 2 validity consequence have been written.
No claim is made that the initial module has yet been compiled or that any
chapter has been comprehensively formalised.
