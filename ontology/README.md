# Constitutional-law ontology

This directory contains the repository's canonical conceptual ontology.

- [Core ontology](CORE_ONTOLOGY.md) — definitions, invariants, relationships, Lean mappings and governance.
- [Term index](TERMS.tsv) — stable identifiers and compact machine-readable definitions.
- [Mapping register](MAPPING_REGISTER.tsv) — explicit links from the ontology to source registers, audits and Lean modules/declarations, including incomplete mappings.

The validator `lean/scripts/check-ontology.py` checks entity/term parity, relationship references, unique identifiers, mapping paths and Lean references. It runs in the Lean CI workflow.

The ontology is authoritative for repository vocabulary, not a source of law. Legal propositions remain grounded in constitutional sources, amendments, commencement instruments, authority and explicit factual premises.
