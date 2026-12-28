# Constitutional Atlas — User Guide

## What the Atlas does

The Constitutional Atlas is a source-traceable interface for exploring the Constitution of the Republic of South Africa, 1996, and the effects recorded for its enacted constitutional Amendment Acts. It provides six coordinated views:

1. **Relationships** — a chapter overview and section-level neighbourhood graph. Select a section to inspect explicit references to and from that provision. Choose direct links or two-step neighbourhoods.
2. **Structure** — a sunburst hierarchy of the fourteen chapters and 244 indexed section entries. Select a chapter or section to move into its contents.
3. **Read the text** — the complete pinned source span for the selected section, with its exact repository line range.
4. **Amendments** — the eighteen enacted constitutional Amendment Acts in Gazette publication order, with their 101 recorded textual effects.
5. **Chapter matrix** — a fourteen-by-fourteen matrix showing counts of explicit section references from one chapter to another.
6. **Chapter chords** — a native ECharts chord diagram with directed chapter relationships. Chord width reflects the number of explicit cross-chapter references; arrowheads preserve direction.

## How to explore

- Search by section number, title, institution, right or exact phrase. Search results are drawn from the pinned source text.
- Use the chapter selector to narrow the index and relationship graph.
- Select a chart mark or a section in the semantic list to synchronise the inspector and current URL.
- Use the Read the text view to inspect the complete provision source span.
- Select an amendment event to inspect each replay effect and its primary Amendment Act source.
- Copy or bookmark the URL; the selected view, section, chapter or amendment is represented in the query string.
- Use the semantic section list below the charts when you prefer not to interact with a visualisation.

## Understanding relationship marks

The Atlas distinguishes three production relationship types: 125 explicit section-reference records, 192 exact occurrences of the three express section 239 definitions, and 101 amendment replay effects (72 with numbered section targets).

- **Explicit textual reference:** a constitutional provision expressly names another section or sections. The inspector displays the exact source line and links to it.
- **Defined-term occurrence:** an exact lexical occurrence of one of the three express terms defined in section 239 is linked to its occurrence section. The inspector links both the occurrence and the definition source line.
- **Enacted amendment effect:** an effect record from the constitutional Amendment Act replay is linked from its Amendment Act node to its section target where the target is a numbered constitutional section. Amendment edges are gold and can be hidden independently.

A relationship is not a conclusion about legal meaning, hierarchy, dependency, conflict or interpretation. The graph is directional: the source provision is the provision containing the reference, and the target is the provision named by that reference. Incoming and outgoing references are displayed separately.

The relationship graph defaults to all three relationship classes and provides independent toggles for defined-term and amendment-effect edges. The chapter matrix and native chapter chord view aggregate explicit textual references only; defined-term occurrences and amendment effects are not mixed into those counts. Amendment effects are shown in the amendment timeline and inspector, not mixed into textual-reference counts.

The chapter matrix uses discrete, high-contrast density bands rather than a linear gradient so low but non-zero counts remain distinguishable. Each cell displays its exact reference count; zero-reference cells use a subdued dot. The legend identifies the count bands, and the row/column labels state source and target direction.

## Source fidelity and limitations

- Section text is taken from the repository's pinned English source files and displayed without paraphrase.
- Each section record includes a source file, exact line range, source blob hash and coverage-register mapping.
- Where the source structure cannot be parsed into deterministic subsection fragments, the Atlas deliberately falls back to the complete section span. It does not invent subsection boundaries.
- The section index contains canonical sections 1–243 and the separately indexed section 230A.
- The pinned English corpus is a historical source snapshot, not an official consolidated statement of current law.
- The amendment timeline distinguishes Gazette publication from commencement. Unresolved commencement is explicitly shown as unresolved; the Atlas does not infer dates.
- The Atlas does not include ordinary Acts, separate commencement instruments, regulations, judgments, case law, commentary, policies, administrative practice or factual compliance.
- A chart is an exploration aid, not legal advice or an interpretation engine.

## Accessibility and fallback

All charts are accompanied by a semantic section list or an inspectable text panel. The relationship legend identifies solid blue section references, dotted cyan defined-term occurrences and gold amendment effects. The inspector exposes all indexed relationships for a selected section; it does not truncate a section's relationship inventory. The controls are native HTML buttons, selects and search inputs. Keyboard users can move between view controls and section links without manipulating the graph. Reduced-motion preferences suppress chart animation. If ECharts is unavailable, the searchable section list, source reader and repository links remain available.

## Data refresh

The generated bundle is built from the existing canonical section map, provision coverage register, English source files and amendment replay. Run the following from the repository root:

    python3 scripts/build-constitutional-atlas.py
    python3 scripts/build-constitutional-atlas.py --check
    python3 scripts/test-constitutional-atlas.py

A change to a source file or canonical register must regenerate the bundle and pass the evidence and coverage checks before publication.


## Technology and source verification

The visualisation engine is Apache ECharts 6.1.0, distributed under its Apache-2.0 licence. The chapter relationship view uses the native chord series introduced in ECharts 6.0.0. The amendment view links to each enacted Amendment Act's primary source and retains its source-manifest SHA-256 and verification status.

The generated bundle is deterministic. Source spans carry the pinned Git blob SHA; amendment records carry the manifest's primary-source SHA-256. CI regenerates the bundle in check mode, validates provenance and section coverage, checks JavaScript syntax, and runs Chromium browser journeys plus automated WCAG checks.
