# Golden Path — constitutional-only formalisation

**Current state:** completion suspended pending source-scope remediation.

## Source boundary

Only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that alter it are admissible. No ordinary Acts, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policy, administrative practice or commentary may supply model content or proof premises. External references inside constitutional text remain opaque.

## Required gates

1. **Source traceability:** every active declaration points to a constitutional source span or an enacted amendment provision.
2. **No external premises:** no case-law doctrine or ordinary statutory/regulatory rule appears in the active Lean dependency graph.
3. **Constitution-only tooling:** ontology, mapping, validators, CI and reports require no external legal artefacts.
4. **Complete coverage:** all constitutional provisions, unnumbered operative text, schedules and annexures have honest source-to-model status.
5. **Amendment lineage:** each enacted amendment effect is linked to its constitutional target; commencement remains unresolved where amendment text leaves it to an external instrument.
6. **Exact-head verification:** the full Lean build and source-scope guards pass on the final documentation/model head.

## Known remediation targets

See [SCOPE_AUDIT.md](SCOPE_AUDIT.md). In particular, remove remaining judgment-derived Section 9 models and external statutory/regulatory models from the active dependency graph. Reconcile ontology and CI inputs. Recompute coverage after removal.

## Stop condition

Do not claim completion on the strength of compilation or historical coverage counters alone. If any active model premise depends on an excluded source, formalisation remains incomplete.


## Current coverage stop condition

The current audit records 1,579 numbered MODELLED clauses and zero PARTIAL clauses; 41 standalone unnumbered operative spans are also MODELLED. The former detailed-rights module remains quarantined. The source-only replacements use the Constitution and enacted constitutional amendments alone. The 1,620/0/80 clause/text counts represent full operative source-to-model coverage; the 80 UNASSESSED records are non-operative metadata/structural/superseded records.


The remediation work is tracked explicitly in `CLAUSE_REMEDIATION_QUEUE.tsv` (129 numbered clauses) and `UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv` (0 remaining partial unnumbered text spans). Their exact-parity validators are part of the active CI workflow; no PARTIAL clause or text span may disappear from the queue without a source-traceable completion record.
