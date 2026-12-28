# Constitutional Atlas — Data Model and Evidence Rules

## Bundle

The browser consumes one deterministic JSON artifact:

**pages/assets/data/atlas/atlas-bundle.json**

The generator is **scripts/build-constitutional-atlas.py**. It reads:

- **pages/assets/data/constitution-map.json** — canonical navigation index (14 chapters; 243 numbered sections plus 230A).
- **lean/PROVISION_COVERAGE.tsv** — section-to-source/model mapping.
- **en/*.md** — pinned English constitutional text.
- **lean/AMENDMENT_REPLAY.tsv** — 101 enacted amendment effect records.

No browser-side parsing of source Markdown or legal instruments occurs.

## Canonical section record

Each section has a stable identifier **section-{number-lowercase}**, including **section-230a**. It records its canonical number, title, chapter identity, source path, one-based start/end line, Git blob SHA, heading-resolution method, coverage module, coverage note, source URL, exact source text and fragment fallback mode. Source headings are resolved by normalized title in canonical section-number order; the older map line hint is not blindly trusted because repeated headings can share the same title.

The generator verifies that each resolved heading title matches its canonical section title and derives the span to the next resolved section heading. The present pinned source representation supports whole-section fragments. The generator does not fabricate subsection or paragraph identifiers where the source Markdown does not provide deterministic boundaries. The whole-section fragment is the mandatory fallback.

## Relationship record

A textual-reference relationship contains:

- stable relationship ID;
- kind = textual_reference;
- source section and source chapter;
- target section and target chapter;
- target number and exact reference phrase;
- evidence path, one-based source line, exact source line text and source blob SHA.

The extractor recognises explicit section-reference syntax in constitutional provision text. It excludes Markdown headings, blockquoted editorial amendment notes, source-note markers and commencement annotation lines. References whose target does not exist in the canonical section inventory are rejected into the audit record and never rendered as accepted graph edges.

The current extraction rule is intentionally narrow. It does not infer relationships from shared subject matter, common vocabulary, institutional similarity, presumed legal dependency, or external sources. It does not claim that every possible cross-reference syntax has been detected; improvements require fixtures and source review.

Amendment-effect relationships are separately typed. They link an Amendment Act node to a constitutional section target when the effect's target field names a section. They do not masquerade as section-to-section textual references and are excluded from matrix/chord counts. The relationship graph renders these edges in gold and provides an independent visibility toggle.

## Amendment records

Each Amendment Act event groups replay rows by the amendment identifier prefix. It retains Gazette date, source URL, title, all replay effect fields, target section where determinable, the raw commencement field, and a normalized commencement date only when the replay record itself contains a date.

An unresolved record has a null normalized date and the explicit status unresolved_from_in_scope_source. The generator preserves all 97 unresolved effect-level commencement records.

## Aggregate semantics

The 14×14 matrix is computed from accepted textual-reference edges only. Matrix row = source chapter; matrix column = target chapter. Diagonal cells represent references within the same chapter. The chapter chord view uses the native ECharts chord series, off-diagonal counts and source-to-target direction.

## Validation

The generator's check mode compares the committed bundle byte-for-byte with a fresh deterministic build. The test suite checks section inventory, exact source spans, source hashes, relationship endpoints and evidence-line fidelity, amendment coverage, unresolved-date preservation, and matrix reconciliation.

Schema changes require a schema version increment, a documented migration, updated fixtures, and a corresponding update to the user guide and CI validators.


## Defined-term occurrence record

The generator extracts the quoted terms followed by “means” or “includes” in Constitution section 239. For each term, it records the definition source line and finds exact, case-insensitive phrase occurrences in other constitutional sections. Each occurrence stores its target section, source path, one-based line, exact line text, zero-based character span, source blob SHA, and a reference to the definition evidence.

The initial pinned corpus yields three definitions and 192 exact occurrences. This is a lexical occurrence index only: it does not assert that a term has the same legal meaning in every context, resolve contextual qualifications, or infer legal consequences. The graph displays these separately from explicit section references, and the user may toggle them off. Matrix and chord aggregates remain limited to explicit section references.


## Amendment source manifest linkage

The generator also reads **lean/AMENDMENT_SOURCE_MANIFEST.tsv**. Each of the 18 Amendment Act records retains the manifest's Act number, Gazette number/date, official primary-source URL, SHA-256, source verification status, hash status, commencement source and manifest commencement classification. Amendment-effect edges carry the corresponding primary-source URL and SHA-256. These source hashes identify the pinned source record; they do not convert a replay summary into a verbatim quotation.


## Performance budget

The uncompressed generated Atlas JSON bundle must remain at or below 1,500,000 bytes. The test suite enforces this ceiling. Browser acceptance also verifies that the semantic section list remains complete, the six visualisations initialise, and mobile layouts do not introduce horizontal page overflow. The graph only expands section-level neighbourhoods to the selected depth; the default chapter overview remains a compact chapter/Act graph.
