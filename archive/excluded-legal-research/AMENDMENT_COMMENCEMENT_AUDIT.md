# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

This historical research artefact is preserved for provenance only. It is not an admissible source, active Lean module, ontology mapping, proof premise, CI input or completion criterion for the Constitution-only formalisation.

Original path: `lean/AMENDMENT_COMMENCEMENT_AUDIT.md`.

---

# Constitutional amendment text and commencement boundary

## Scope

The formalisation covers the Constitution of the Republic of South Africa, 1996, and the eighteen enacted constitutional Amendment Acts, limited to the provisions of those Acts that alter the Constitution.

Only each Amendment Act's own text is used to establish the textual change. Separate commencement proclamations, notices, errata, other Acts, court decisions and other external legal materials are not retrieved, audited or used.

## Commencement treatment

- Where an Amendment Act expressly supplies a date or deemed date in its own text, that textual commencement rule is recorded.
- Where an Amendment Act makes commencement dependent on a separate instrument, the effective date remains unresolved.
- Where no commencement date is established by the Amendment Act text itself, no date is inferred from publication, a general commencement statute or any other external rule.
- A constitutional amendment's text may be modelled while its commencement remains unresolved. These are separate questions.

The source manifest therefore contains only the eighteen Amendment Act PDFs. The former separate commencement/erratum source-hash inventory has been retired and is not part of the active formalisation or CI.

## Current artefacts

- AMENDMENT_SOURCE_MANIFEST.tsv — one source record and hash for each enacted constitutional Amendment Act.
- AMENDMENT_REPLAY.tsv — 101 amendment-effect records linked to Lean declarations; unresolved commencement is explicit.
- scripts/check-amendment-register.py — verifies the Amendment Act-only source set, replay completeness and Lean declaration links.

No further commencement research is part of this project.
