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
directory. The repository README describes the language corpus and conversion
quality-assurance process, but also records a 2016 status date. Accordingly,
the corpus must not be presumed to be a complete statement of all amendments
in force today. Before substantive proof work, establish a versioned source
baseline against the authoritative amended text and record every discrepancy.

This repository is an analytical and educational formalisation. It is not
legal advice and does not supersede the Constitution, legislation or binding
judicial interpretation.
