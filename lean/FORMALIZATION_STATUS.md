# Formalisation status and audit checklist

## Baseline and provenance
- [x] Establish Lean 4 / Lake project and CI workflow.
- [x] Identify the English corpus as a historical source snapshot, not presumed current law.
- [x] Record the section 6 amendment and commencement discrepancy.
- [ ] Pin the exact source commit and blob hashes for every English source file.
- [ ] Compare every section and schedule with the authoritative consolidated text.
- [ ] Record all amendments, commencement dates, transitional provisions and textual discrepancies.
- [ ] Obtain legal review of the canonical current-law baseline.

## Formalisation controls
- [x] Stable provision references.
- [x] Separate normative labels from semantic interpretation.
- [ ] Explicit interpretation register for contested terms.
- [ ] Distinguish textual facts, definitions, assumptions, axioms and derived theorems.
- [ ] Named source and justification for every nontrivial axiom.
- [ ] Negative checks demonstrating that unsupported conclusions are not derivable.

## Chapter 1
- [x] Founding values represented with textual grouping.
- [x] Twelve official languages represented under amended section 6(1).
- [x] Citizenship provisions (section 3) formalised.
- [x] National anthem and flag colour provisions (sections 4–5) represented; [ ] flag geometry in Schedule 1.\n- [x] Section 6(2)–(5) language duties, selection considerations, parity and language-board classes represented.
- [x] Formalise the Preamble's acknowledgements and purposes and section 1's enumerated founding elements.\n- [ ] Audit remaining amendment-sensitive sections 4–7 against current authoritative text.\n- [x] Formalise section 3 citizenship, sections 4–5 national symbols (flag geometry remains in Schedule 1), and section 6 language administration and PanSALB mandate.\n- [x] Represent section 7(3) limitation-source distinction and section 8(1) institutional binding classes.

## Chapter 2 — Bill of Rights
- [x] Main rights catalogue for sections 9–35.
- [x] Right-holder and duty-bearer vocabularies.
- [x] Section 8(2) horizontal-application structure represented as contextual.
- [x] Section 36(1) five enumerated considerations represented and explicitly required to be accounted for without treating them as five independent merits hurdles.
- [x] Section 36(1) general-application, open-and-democratic-society, constitutional-values, reasonableness and relevant-factor gates represented.
- [x] Section 37 non-derogable table represented at provision level.
- [ ] Formalise the detailed content and qualifications of every right (sections 9–35).\n- [x] Add clause-level models for sections 12–13, 17–28 and 30–35 in `SouthAfricaConstitution/Rights/Detailed.lean`.\n- [x] Add Lean proofs for the enumerated clause-category counts in the detailed rights module.\n- [x] Add detailed section 9 equality structure, including affirmative measures, direct/indirect discrimination, horizontal prohibition, legislation duty and listed-ground presumption.\n- [x] Add selected sections 10, 11, 14, 15 and 16 protections.
- [x] Enumerate section 9(3) listed discrimination grounds.
- [x] Separate section 12(1) personal-security protections.
- [x] Distinguish section 29 basic-education and further-education guarantees.
- [x] Represent the four distinct section 7(2) duties: respect, protect, promote and fulfil.
- [ ] Formalise the detailed scope and implementation of each section 7(2) duty.
- [x] Model section 8(3) common-law application/development and section 8(4) juristic-person rights.
- [ ] Formalise section 36 with an explicit, reviewable interpretive record and evidential inputs.
- [x] Represent section 37(1) threat classes and statutory/necessity conditions.
- [x] Represent the 21-day initial duration cap and three-month extension cap.
- [x] Encode first-extension majority and subsequent 60% voting thresholds, plus public debate.
- [x] Represent judicial review of declarations, extensions and consequential measures.
- [x] Represent section 37(4)–(5) derogation constraints.
- [x] Transcribe the seven non-derogable table rows and protected textual extents; [ ] validate interpretation against case law.\n- [x] Represent section 37(6)–(8) emergency detention safeguards, review deadlines, release conditions, re-detention bar and international-conflict exception.
- [x] Enumerate the five section 38 standing categories.
- [x] Represent the section 38 infringement/threat allegation, standing categories, appropriate relief and declaration-of-rights remedy (remedial discretion remains open-ended).
- [x] Represent section 39(1) value-promotion and international/foreign-law instructions.
- [x] Represent section 39(2) interpretive/development instruction and section 39(3) preservation of other rights consistent with the Bill of Rights.
- [ ] Verify all cross-references and subsection/paragraph numbering against the current text.

## Chapters 3–14 and schedules
- [x] Chapter 3: three-sphere structure, section 41 duties, co-operation mechanisms and dispute-settlement preconditions.\n- [ ] Chapter 4: complete clause-by-clause audit of sections 42–82.\n- [x] Chapter 4 structural layer: two Houses, legislative-authority allocation, Assembly size/electoral requirements, NCOP delegation composition, Bill routes, core quorum/voting, constitutional-amendment thresholds, money Bills, presidential assent, constitutional challenges and commencement.\n- [x] Chapter 5 structural layer: presidential election/assumption/term/removal, acting succession, Cabinet composition and accountability, ethics, executive-function assignments, provincial intervention safeguards, executive decisions and no-confidence motions.\n- [x] Chapter 6 structural layer: nine provinces, legislature size/term/election, provincial legislative competence, Premier and Executive Council, provincial executive authority/accountability, provincial constitutions and selected national/provincial conflict rules.\n- [x] Chapter 7 structural layer: municipality status/objects/categories, support duties, functional competence, by-law conflict and publication, council composition/term/non-delegable powers, voting and open proceedings.\n- [x] Chapter 8 structural layer: judicial independence, court hierarchy, principal jurisdictional limits, constitutional remedies and confirmation, judicial appointments/tenure and the national prosecuting authority.
- [ ] Chapter 9: independent constitutional institutions.
- [ ] Chapters 10–14: public administration, security services, traditional leadership, finance and general provisions.
- [ ] Schedules 1–7 and annexures represented.
- [ ] Institutional powers, competence limits, procedures and temporal conditions modelled.

## Proof programme
- [ ] Constitutional supremacy and invalidity consequences, with substantive consistency criteria.
- [ ] Separation and allocation of public powers.
- [ ] Institutional competence and jurisdiction constraints.
- [ ] Bill of Rights application and limitation structure.
- [ ] Emergency powers and non-derogable rights.
- [ ] Constitutional amendment procedures and entrenchment.
- [ ] Model consistency checks without presuming the source text is contradiction-free.

## Engineering verification
- [x] CI installs the Lean toolchain and runs Lake.
- [x] Confirm clean CI build on the corrected workflow (run 18).
- [x] Pin exact Lean toolchain version rather than moving stable alias.
- [ ] Add source-corpus integrity and provision-reference resolution checks.
- [x] Add CI rejection of `sorry` and `admit` placeholders; verify the updated guard run.
- [ ] Audit axioms and imported dependencies.
- [ ] Publish reproducible build and proof-status report.

## Current status

The model now has a Chapter 2 structural layer covering sections 7–39:
institutional and horizontal application, common-law development, juristic-person
rights, the section 36 limitation test and factor accounting, emergency powers
and detention safeguards under section 37(1)–(8), the exact protected extents
in the non-derogable table, section 38 standing and remedies, and sections
39(1)–(3). More detailed rights models currently include selected parts of
sections 9–16 and 29. This is still a partial structural formalisation, not a
complete semantic account of every right or a substitute for binding interpretation.

The supplied `en/02.md` has a material numbering defect: its limitation
heading is labelled section 26, although the text itself and the Constitution
identify the limitation provision as section 36. The source file is preserved;
the discrepancy is recorded and must not be silently normalised.
