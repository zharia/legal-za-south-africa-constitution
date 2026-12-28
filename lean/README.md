# Constitution of the Republic of South Africa, 1996 — formal model

This directory contains the machine-checked formalisation of the Constitution and the provisions of enacted constitutional Amendment Acts that alter it.

## Exclusive source boundary

Admissible source content is limited to the Constitution itself: the Preamble, chapters, numbered and unnumbered operative text, schedules, annexures and transitional provisions; together with the provisions of enacted constitutional Amendment Acts that amend those texts.

Ordinary legislation, subordinate legislation, regulations, proclamations, notices, errata, separate commencement instruments, judgments, case law, policy, administrative practice and external commentary are excluded. References in constitutional text to another law or instrument remain opaque textual dependencies. Their contents and operation are not modelled.

## Current status

**Formalisation completion is not presently certified.** A source-scope audit found that parts of the historical Lean implementation and its supporting registers contain case-law-derived propositions and ordinary-statutory/regulatory models. Those materials must be removed from the active constitutional model and validation path before the project can be declared complete.

See [SCOPE_AUDIT.md](SCOPE_AUDIT.md) for the exact findings and acceptance gates. The previous zero-PARTIAL inventory is a coverage count, not proof of scope conformity.

## Active model architecture

- `SouthAfricaConstitution.lean`: constitutional foundation, Preamble and general provisions.
- `SouthAfricaConstitution/Rights.lean`: Bill of Rights text model, including source-only Section 8, Section 9 and Section 38 representations.
- `SouthAfricaConstitution/Government.lean`: Chapter 3.
- `SouthAfricaConstitution/Parliament.lean`: Chapter 4.
- `SouthAfricaConstitution/Executive.lean`: Chapter 5.
- `SouthAfricaConstitution/Provinces.lean`: Chapter 6.
- `SouthAfricaConstitution/LocalGovernment.lean`: Chapter 7.
- `SouthAfricaConstitution/Judiciary.lean`: Chapter 8.
- `SouthAfricaConstitution/Chapter9.lean`: Chapter 9.
- `SouthAfricaConstitution/PublicAdministration.lean`: Chapter 10.
- `SouthAfricaConstitution/SecurityServices.lean`: Chapter 11.
- `SouthAfricaConstitution/TraditionalLeadership.lean`: Chapter 12.
- `SouthAfricaConstitution/Finance.lean`: Chapter 13.
- `SouthAfricaConstitution/GeneralProvisions.lean`: Chapter 14.
- `SouthAfricaConstitution/Schedules.lean`: constitutional schedules and annexures.

These module descriptions identify subject matter only; they do not certify every declaration as source-conformant. The former detailed-rights and interpretation modules, and historical legal-research artefacts, have been moved to `../archive/excluded-legal-research/`. They are not active Lean modules or admissible sources.

## Source and amendment integrity

- `SOURCE_MANIFEST.tsv` pins the constitutional text corpus.
- `SOURCE_BASELINE.md` records the pinned text and identified transcription discrepancies.
- `AMENDMENT_SOURCE_MANIFEST.tsv` pins the enacted constitutional Amendment Act texts.
- `AMENDMENT_REPLAY.tsv` records the 101 constitutional amendment effects.
- `UNNUMBERED_TEXT_REGISTER.tsv`, chapter audits and schedule audits record source coverage.
- `FINAL_SCOPE_AND_COMPLETION_LEDGER.md` remains historical until the scope audit acceptance gates pass.

A commencement date not established by the Amendment Act text remains unresolved. No separate commencement instrument may be consulted to fill the gap.

## Build

From this directory:

```sh
lake build
```

A successful build proves Lean compilation and configured repository checks only. It does not, by itself, prove that every model premise comes exclusively from constitutional text. Scope conformance is a separate acceptance gate.

## Workstream

Read [WORKSTREAM_HANDOFF.md](WORKSTREAM_HANDOFF.md), [GOLDEN_PATH.md](GOLDEN_PATH.md) and [SCOPE_AUDIT.md](SCOPE_AUDIT.md) before continuing. Work only on the Constitution and its enacted amendments. Do not expand into ordinary legislation, external instruments or case law.
