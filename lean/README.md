# Lean formalisation of the Constitution of the Republic of South Africa, 1996

This project develops a machine-checked formal model of the English-language
constitutional text in the parent directory en/.

The purpose is not to replace legal interpretation or to declare political
positions correct. It is to make the text's structure, normative force,
institutional powers, constraints and logical consequences explicit enough
to inspect and prove.

## Design principles

1. **Text before interpretation.** Every formal claim must point to a section,
   subsection and, where applicable, paragraph in the source.
2. **No silent jurisprudence.** An interpretive choice must be recorded as an
   explicit definition, assumption or axiom, with its rationale and alternatives.
3. **Separate syntax from semantics.** A machine-readable annotation of
   "must", "may", "is entitled to" or "must not" is not itself a proof of the
   legal consequences of that wording.
4. **No invented entailments.** Theorems must follow from definitions and
   stated premises. Contested interpretations must not be smuggled in as facts.
5. **Amendment-aware provenance.** Formalised text must be tied to a specific
   source revision and checked against the authoritative, amended text.
6. **Explicit incompleteness.** Unformalised provisions, unresolved ambiguity
   and admitted assumptions must remain visible.

## Architecture

- SouthAfricaConstitution.lean: shared vocabulary and initial formal statements.
- Sources/: provision-level source transcription and provenance (to be added).
- Model/: semantic models for rights, duties, limitations, institutions,
  legislative competence and constitutional procedures (to be added).
- Proofs/: theorems derived from the models (to be added).

## Initial scope

The first module encodes the grouped founding values in section 1 and the
validity consequence of constitutional supremacy in section 2. It also
introduces stable provision references and a cautious vocabulary for
normative annotations.

This is a foundation, not a claim that the Constitution has been fully
formalised.

## Build

Install Lean 4 and Lake using the version selected by lean-toolchain, then run
lake build from this directory.

## Source and legal status

The English Markdown corpus is maintained in the parent repository's en/
directory. Its own project README records a 2016 status date, and the corpus
contains a now-superseded section 6(1): it lists eleven official languages and
does not include South African Sign Language. The Constitution Eighteenth
Amendment Act 3 of 2023 amended section 6(1) and section 6(5)(a); Proclamation
321 of 2026 brought that Act into operation with immediate effect on 26 June
2026. The Lean model therefore records the twelve-language current rule while
the source corpus remains unaltered as historical source material.

See SOURCE_BASELINE.md for the discrepancy record and authoritative sources.
Before claiming comprehensive legal coverage, reconcile the full corpus with
the authoritative amended text and record every discrepancy.

This repository is an analytical and educational formalisation. It is not
legal advice and does not supersede the Constitution, legislation or binding
judicial interpretation.
