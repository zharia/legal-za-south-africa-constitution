# Lean formalisation of the Constitution of the Republic of South Africa, 1996

This project develops a machine-checked formal model of the English-language
constitutional corpus in the parent directory `en/`, reconciled over time
against authoritative law currently in force.

## Design principles

1. **Text before interpretation.** Formal claims point to a constitutional provision.
2. **No silent jurisprudence.** Interpretive choices are explicit and auditable.
3. **Separate syntax from semantics.** A label such as "must" is not itself a complete legal rule.
4. **No invented entailments.** Theorems follow only from definitions and stated premises.
5. **Amendment-aware provenance.** Historical source wording and current law remain distinguishable.
6. **Explicit incompleteness.** Unformalised provisions and unresolved questions remain visible.

## Architecture

- `SouthAfricaConstitution.lean`: shared vocabulary, founding values, section 2.
- `SouthAfricaConstitution/Rights.lean`: Chapter 2 structural model.
- `FORMALIZATION_STATUS.md`: live coverage and audit checklist.
- `SOURCE_BASELINE.md`: source provenance and discrepancy register.
- `Sources/`, `Model/`, `Proofs/`: planned modules for provision text, semantics and theorems.

## Chapter 2 model

The rights module catalogues the principal rights in sections 9–35, distinguishes
holders from duty-bearers, records the contextual character of horizontal
application under section 8(2), and represents section 36's general-application
and reasonableness/justifiability gates separately from its five enumerated
considerations. It also records the section 37 non-derogable provisions.

This is a structural model, not yet a complete formalisation of the content,
scope or judicial interpretation of each right. In particular, section 36's
factors are considerations to be taken into account, not five independent
Boolean hurdles.

## Build

From this directory, with the toolchain in `lean-toolchain` installed:

```sh
lake update
lake build
```

## Source and legal status

The English Markdown corpus is a historical source snapshot and is not assumed
to be a consolidated statement of current law. For example, section 6 was
amended by the Constitution Eighteenth Amendment Act 3 of 2023, brought into
force on 26 June 2026. The model reflects the twelve official languages while
preserving the older source wording.

The supplied `en/02.md` also mislabels the section 36 limitation-of-rights
heading as section 26. That source error is recorded in `SOURCE_BASELINE.md`;
the source is not silently rewritten.

See `FORMALIZATION_STATUS.md` for outstanding work. This is an analytical
formalisation, not legal advice, and does not supersede the Constitution,
legislation or binding judicial interpretation.
