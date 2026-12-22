# Lean build, proof trust and reproducibility

## Pinned toolchain

The project pins Lean in `lean-toolchain`:

```text
leanprover/lean4:v4.37.1
```

The Lake project is defined in `lakefile.toml`. It declares one default library target,
`SouthAfricaConstitution`, and no `require` dependencies. The 17 Lean source files
import only `Lean` or another project module. There are no third-party Lean packages
to resolve or vendor. Accordingly, CI builds directly with `lake build`; it does
not run `lake update` or silently refresh a dependency manifest.

## Reproduction

From the `lean/` directory, with the pinned toolchain installed:

```sh
lake build
bash scripts/check-source-baseline.sh
bash -n scripts/update-source-baseline.sh
bash scripts/check-provision-index.sh
python3 scripts/check-provision-variants.py
python3 scripts/check-section7-matrix.py
python3 scripts/check-section7-framework.py
python3 scripts/check-case-law-register.py
python3 scripts/check-section161-provincial-register.py
python3 scripts/check-health-consent-register.py
python3 scripts/check-ontology.py
python3 scripts/check-clause-review-log.py
python3 scripts/check-chapter14-review-log.py
python3 scripts/check-chapter14-clause-audit.py
python3 scripts/check-chapter1-clause-audit.py
python3 scripts/check-preamble-audit.py
python3 scripts/check-chapter2-clause-audit.py
python3 scripts/check-chapter3-clause-audit.py
python3 scripts/check-chapter4-clause-audit.py
python3 scripts/check-chapter5-clause-audit.py
python3 scripts/check-chapter6-clause-audit.py
python3 scripts/check-chapter7-clause-audit.py
python3 scripts/check-chapter8-clause-audit.py
python3 scripts/check-chapter9-clause-audit.py
python3 scripts/check-chapter10-clause-audit.py
python3 scripts/check-chapter11-clause-audit.py
python3 scripts/check-chapter12-clause-audit.py
python3 scripts/check-chapter13-clause-audit.py
python3 scripts/check-amendment-register.py
python3 scripts/check-unnumbered-text-register.py
python3 scripts/check-theorem-dependencies.py
python3 scripts/check-schedule1a-map-register.py
python3 scripts/check-schedule-coverage.py
python3 scripts/generate-clause-coverage.py --check
python3 scripts/generate-coverage-report.py --check
python3 scripts/check-clause-coverage.py
python3 scripts/check-clause-remediation-queue.py
if grep -R -n -E '^[[:space:]]*(axiom|unsafe|sorry|admit)([[:space:]]|$)' --include='*.lean' .; then
  echo 'Unreviewed axiom, unsafe declaration, or unproven placeholder found in Lean sources.'
  exit 1
fi
```

CI runs this command sequence from the `lean/` directory. It also verifies the pinned 33-file English source manifest against every tracked English Markdown file; section/provision indexes; the section 7(2) matrix and framework; the section 161 and health-consent registers; ontology mappings; review logs; the Preamble and all fourteen chapter audits; the amendment and unnumbered-text registers; theorem dependencies; Schedule 1A and schedule coverage; generated clause and coverage reports; the remediation queue; and the absence of explicit `axiom`, `unsafe`, `sorry` or `admit` declarations in Lean source. Keep this reproduction list aligned with `.github/workflows/lean.yml` whenever either changes. A successful
run also publishes a GitHub Actions job summary with the toolchain and guard results.

## What the proof checker establishes

Lean elaborates declarations into proof terms. The Lean kernel checks theorem
proof terms against their stated types. The project does not use custom axioms,
unsafe declarations, admitted proofs or proof placeholders. The current source
audit also found no use of `native_decide`, `run_tac` or `implemented_by`.

The module import boundary and selected proof-dependency chains are documented in [THEOREM_DEPENDENCIES.md](THEOREM_DEPENDENCIES.md). The selected chains now include the *Doctors for Life* two-part participation minimum across the three legislative spheres and the unanimous CCT 251/25 information-sufficiency boundary in *Board of Healthcare Funders*; the split CCT 269/25 reasoning remains explicitly separate. This is a source-level map, not an exhaustive declaration-level dependency graph; the latter remains open.

The practical trusted computing base therefore includes:

1. the Lean kernel and the correctness of the Lean 4.37.1 toolchain binary;
2. Lean's `Init`/core and `Lean` standard-library environment used by the project;
3. the elaborator and tactic implementations insofar as they construct proof terms
   (the kernel still checks those terms);
4. the operating system, compiler/runtime and CI execution environment; and
5. the correctness of the source text, definitions, assumptions and interpretation
   supplied by the project authors.

The initial negative-consistency theorems demonstrate that selected section 7(2), section 36 and section 38 conclusions cannot be derived without required premises. They are not yet a comprehensive negative test suite. The absence of project axioms does not make the legal model self-validating. A
theorem proves a consequence of its formal premises; it does not establish that
those premises accurately capture current South African law or the facts of a
real dispute.

## Reproducibility limits

The Lean toolchain and project dependency declaration are pinned, and the
constitutional source snapshot is checked by Git blob ID. The GitHub Actions
runner label remains `ubuntu-latest`, and hosted runner images and action
implementations may change over time. The workflow is therefore reproducible at
the source/toolchain level but is not yet a hermetic, bit-for-bit reproducible
build environment. A fully hermetic build would require a pinned runner image,
pinned action commit SHAs, and an archived toolchain/container image.

## Current verification boundary

A successful build establishes that the encoded definitions and proofs compile.
It does not establish exhaustive clause coverage, correctness of every legal
interpretation, current-law status of every provision, or independent legal
approval. Those limitations are tracked in `PROGRESS.md`,
`FORMALIZATION_STATUS.md`, `COVERAGE_REPORT.md` and
`AMENDMENT_REGISTER.md`.
