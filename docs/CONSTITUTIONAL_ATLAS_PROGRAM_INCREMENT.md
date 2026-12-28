# Constitutional Atlas — Product Specification and Program Increment

**Document status:** Approved programme baseline for implementation planning  
**Prepared:** 28 December 2026  
**Repository:** zharia/legal-za-south-africa-constitution  
**Target:** Existing Jekyll / GitHub Pages public site  
**Visualisation engine:** Apache ECharts 6.1.0; native chord series is used  
**Programme shape:** 8 two-week sprints; 16 weeks; one integrated release  
**Delivery rule:** Work directly on master unless the repository owner explicitly authorises another branch. No pull request is implied by this plan.

---

## 1. Executive intent

The Constitutional Atlas turns the existing Constitution explorer into a coherent, source-traceable environment for understanding both the Constitution's internal structure and the relationships that the constitutional text itself establishes.

The Atlas has two equally important modes:

1. **Explore the Constitution:** navigate the complete constitutional hierarchy from instrument to chapter, section, subsection and paragraph; read the text; inspect its provenance and amendment history.
2. **Explore relationships:** move through explicit textual references, structural containment, enacted amendment effects and verified defined-term relationships, with the evidence for every displayed relationship available to the reader.

The experience is an interactive constitutional reference, not a legal-advice system, interpretive engine, case-law research product or replacement for the official publication. ECharts is the visual interaction engine; it is not the source of legal truth.

The design objective is a beautiful, distinctive and intelligible constitutional atlas: dark ink-blue visualisation surfaces, restrained azure and cyan, warm gold for amendment lineage and selected landmarks, fine connecting geometry, legible editorial typography, measured animation and a persistent reading context.

Every meaningful visual mark must be actionable. Selecting a node, edge, ribbon, matrix cell, timeline event, section or subsection must reveal the underlying constitutional record or navigate to it. No chart is to be decorative data theatre.

## 2. Scope and non-negotiable boundaries

### 2.1 Admissible legal source universe

The only admissible legal sources for constitutional content and legal relationship claims are:

- The Constitution of the Republic of South Africa, 1996.
- The text of enacted constitutional Amendment Acts, and only their provisions that amend the Constitution.

The source corpus already pinned in the repository remains the working research snapshot. Its historical and non-consolidated status must remain visible. The Atlas must link to the official government Constitution publication for readers seeking the authoritative publication.

### 2.2 Explicit exclusions

The programme must not import, search, model, cite as authority, or derive relationships from:

- Ordinary Acts or subordinate legislation.
- Regulations, proclamations, notices, separate commencement instruments or administrative instruments.
- Court judgments, case law, judicial doctrine or litigation summaries.
- Policy, administrative practice, commentary, textbooks, articles or external legal databases.
- Political, institutional or policy analysis not stated in the constitutional source text.

A constitutional provision may refer to an external law or institution. The Atlas may display that reference as text, but must not import or model the external instrument or its contents.

### 2.3 No invented legal relationships

The current explorer contains gold editorial thematic pathways. These are discovery aids, not exhaustive or authoritative legal cross-references. They must not be silently relabelled as legal relationships.

Every edge in the new relationship dataset must have one of the explicit relationship classes defined in section 7. Every edge must carry evidence and provenance. If the evidence is absent, the edge is not eligible for display as a constitutional relationship.

Analytical or inferred relationships are excluded from the production relationship graph for this programme. The data contract reserves a classification value for future use, but production validators must reject such records unless a later, separately approved programme changes this rule.

### 2.4 Existing formalisation remains intact

The accepted source-to-model formalisation is complete. This programme is a public-site and data-presentation increment. It must not weaken, rewrite or reinterpret Lean proofs, coverage gates, amendment replay, source hashes or formalisation acceptance criteria.

The existing 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED inventory, 243 canonical sections, separate section 230A index entry, 18 enacted constitutional Amendment Acts and 101 amendment effects remain the accepted baseline. The 80 UNASSESSED records remain classified as non-operative annotations, metadata, structure or superseded material; they must not be presented as missing operative provisions.

### 2.5 Explicit exclusions from the product increment

No user accounts, saved profiles, cloud database, server-side application, AI interpretation, comment system, legal advice, external legal search, translation programme, or replacement of the existing Jekyll deployment is included. The Atlas remains a static, client-side GitHub Pages product.

---

## 3. Product outcomes and measurable success

The release is accepted only when all outcomes below are met.

| Outcome | Acceptance measure |
|---|---|
| Complete structural navigation | All 14 chapters and all 244 canonical index entries (sections 1–243 plus 230A) are represented exactly once. |
| Text-first section exploration | Every indexed section opens a dedicated reader state with source link, source context and hierarchy. |
| Relationship exploration | Every production edge is typed, evidence-backed, provenance-bearing and navigable in both directions. |
| Synchronous views | Selecting a section updates the reader, graph focus, hierarchy selection, URL and context panel without inconsistent state. |
| Amendment exploration | All 18 enacted constitutional Amendment Acts and 101 accepted amendment effects are represented from repository records; unresolved commencement dates remain explicitly unresolved. |
| Chapter-level comparison | The 14 × 14 chapter matrix is derived from the same relationship dataset as the graph and chord view. |
| Accessible equivalent | All chart interactions have a keyboard-operable list/table or equivalent controls; charts are not the sole access path. |
| Responsive experience | Core journeys work at 360 CSS px, 768 CSS px, 1024 CSS px and 1440 CSS px viewport widths. |
| Performance | Initial explorer interaction is usable within 3 seconds on the defined CI/browser test profile after assets are available; data and rendering budgets in section 13 are met. |
| Source fidelity | No text is silently modernised, consolidated, paraphrased or replaced with generated explanation. |
| Regression safety | CI verifies schema, identities, coverage, relationship evidence, amendment coverage, deep links, accessibility smoke checks and rendered Pages assets. |
| Deployment | GitHub Pages builds and deploys successfully; rendered site smoke tests pass. |

The programme must report actual measurements. A green build alone is not evidence that a user journey works.

## 4. Audiences and primary jobs

### 4.1 Curious reader

Wants to understand how the Constitution is organised, locate a provision, and discover nearby provisions without needing to know legal terminology.

### 4.2 Student, educator or researcher

Wants to move between chapters, inspect subsection structure, compare provisions, follow explicit references and understand amendment history with source evidence.

### 4.3 Legal or public-sector professional

Wants a fast, source-traceable route to a provision, its textual connections, its amendment lineage and the exact repository source record. The Atlas must not imply that it is a current consolidated legal publication.

### 4.4 Accessibility-first reader

Wants all structural and relationship information through keyboard controls, readable text, semantic lists and tables, screen-reader labels and reduced-motion behaviour without requiring pointer interaction.

## 5. Information architecture and navigation model

### 5.1 Global application shell

The Atlas is a dedicated full-width experience inside the existing public site. It must retain the site's header, footer, brand, canonical metadata, baseurl handling and responsive conventions, but its main exploration workspace may use a dark visual surface distinct from the editorial pages.

Desktop layout:

- **Top application bar:** Atlas name, global search, view selector, help/legend control and reset control.
- **Left navigation rail:** searchable chapter/section hierarchy; collapsible; width 260–320 px.
- **Main canvas:** selected visualisation or text reader; minimum usable height 620 px on desktop.
- **Right context inspector:** selected item summary, evidence, relationships, source links and contextual actions; width 300–360 px.
- **Bottom status strip:** active chapter/section, active filters, visible node/edge counts and source-snapshot notice.

At 1024 px and below, the left rail and inspector become independently toggled drawers. At 768 px and below, the reader becomes the default full-width content state; charts occupy their own full-width view and never force a three-column layout. At 360 px, controls wrap or move into a labelled overflow menu; horizontal page overflow is prohibited.

### 5.2 Primary navigation

The primary view selector contains exactly these six views:

1. Atlas — relationship graph.
2. Structure — sunburst hierarchy.
3. Read — constitutional text reader.
4. Amendments — amendment timeline and lineage.
5. Chapter matrix — chapter relationship heatmap.
6. Chapter chord — chapter-to-chapter relationship chord view.

A selected provision remains selected when switching views. Filters remain active only where semantically applicable; each view must visibly disclose which filters are active and provide a one-action clear/reset control.

### 5.3 Persistent selection model

The application has one canonical selection state:

- selected chapter ID, optional;
- selected section ID, optional;
- selected subsection path, optional;
- selected relationship ID, optional;
- selected amendment ID, optional;
- active view;
- active relationship-type filters;
- active chapter filter;
- search query;
- graph neighbourhood depth.

Only one section can be the primary selected section at a time. A relationship selection may identify both source and target sections, but must not silently replace the primary section. Selection changes must synchronise all views.

### 5.4 URL and browser history

The URL is a shareable representation of the user's current navigational state. Use query parameters:

- view: atlas | structure | read | amendments | matrix | chord
- chapter: canonical integer
- section: canonical section identifier, preserving suffixes such as 230A
- subsection: stable subsection path
- relationship: stable relationship ID
- amendment: stable amendment ID
- depth: 1 or 2 for graph neighbourhood depth
- rel: comma-separated relationship classes
- q: URL-encoded search query

Rules:

- Invalid parameters are ignored safely and replaced by a valid default state.
- Selecting a section updates the URL using history.replaceState for transient filter changes and history.pushState for deliberate navigation.
- Back and forward restore the prior view and selection.
- Copy-link action copies the canonical current URL.
- Every section must have a stable deep link that works on a fresh page load.
- No state is stored in cookies or local storage in this increment.

## 6. Design system and visual direction

### 6.1 Design principles

- Editorial clarity before ornament.
- Visual depth without visual noise.
- Distinguish legal evidence from navigation structure.
- Consistent meaning for colour, line style, shape and labels.
- Animation communicates a state transition; it must never delay access to content.
- Never encode relationship type by colour alone.

### 6.2 Palette

Use these fixed tokens on the dark Atlas workspace:

| Token | Value | Use |
|---|---|---|
| atlas-ink | #020A13 | deepest background |
| atlas-navy | #071A2B | primary canvas |
| atlas-panel | #0C2236 | cards, panels and toolbars |
| atlas-panel-raised | #12324B | selected/raised surfaces |
| atlas-blue | #174D72 | structural accents |
| atlas-azure | #4D91C6 | ordinary structural nodes |
| atlas-cyan | #75C9E8 | focus and hover |
| atlas-horizon | #8FC5E8 | readable highlights |
| atlas-gold | #E6B34A | enacted amendment lineage and primary landmarks |
| atlas-paper | #F5F2EB | primary text on dark surfaces |
| atlas-muted | #A9BAC8 | secondary text |
| atlas-line | #29445A | separators and neutral edges |
| atlas-danger | #E17B73 | errors only; never a relationship category |

Gold must not be used for ordinary cross-references if it is also reserved for amendment effects. Editorial pathways, if retained in a clearly separate discovery layer, use a distinct neutral-violet token and must be labelled editorial.

### 6.3 Typography

- Use the existing DM Sans for interface controls and body text.
- Use the existing Playfair Display for editorial display headings only.
- Constitutional text uses a highly legible serif or sans-serif reading face with line-height 1.65–1.8 and a comfortable measure of 60–78 characters.
- Chart labels use DM Sans; minimum 12 CSS px at normal desktop scale and 11 px only for non-essential dense labels.
- Do not use all-caps for long labels.
- Text contrast must meet WCAG 2.2 AA.

### 6.4 Chart surface

All charts use a consistent dark chart surface, quiet grid lines, minimal axes, high-contrast tooltip panels and consistent focus outlines. Tooltips must not cover the selected node's context inspector. Charts must resize without reinitialising unnecessarily.

### 6.5 Motion

- Standard selection transition: 180–260 ms.
- View transition: 220–320 ms.
- Graph settling animation: no more than 700 ms on initial render; disable continuous layout animation after settling.
- Reduced-motion preference: disable non-essential transitions, force-layout animation and animated emphasis; selection must still be immediate.
- No auto-rotating, auto-panning or automatic graph movement after the initial layout.

## 7. Canonical constitutional data model

The visualisation layer must consume a validated, generated data bundle. Charts must not parse legal prose or infer relationships at runtime.

### 7.1 Stable identifiers

- Instrument ID: constitution-za-1996.
- Chapter ID: chapter-N, where N is 1–14.
- Section ID: section-N, where N is the canonical section number string. Suffixes are preserved: section-230A.
- Subsection ID: section-N-subsection-X, where X is the exact hierarchical path encoded with stable separators.
- Amendment ID: amendment-act-<year>-<number>, with the identifier sourced from the repository's canonical amendment manifest.
- Relationship ID: rel-<source-id>-<type>-<target-id>-<evidence-key>; generated deterministically from canonical endpoints, type and evidence key.

IDs are not display labels. A change in title, line number or display wording must not change an ID.

### 7.2 Instrument and chapter records

Instrument record fields: id, title, shortTitle, sourceSnapshotDate, sourceRepositoryPath, officialPublicationUrl, scopeNotice.

Chapter record fields: id, number, title, shortTitle, sourcePath, firstSectionId, lastSectionId, sectionIds[].

### 7.3 Section record

Every section record contains:

- id
- number (string; preserve suffixes)
- title (canonical navigation title)
- chapterId
- chapterNumber
- sourcePath
- sourceHeadingLine (integer or null)
- sourceHeadingText (exact source heading)
- sourceSnapshotLabel
- sourceUrl
- canonicalOrder (integer)
- parentId (chapter ID)
- childIds[] (subsections/paragraphs only when exact source hierarchy has been parsed and verified)
- sourceStatus (one of pinned-source, canonical-navigation-correction)
- sourceNotes[] (zero or more provenance notes)
- amendmentIds[] (zero or more enacted amendment IDs)

The index must preserve the existing 244-entry identity set. It must not create a fictitious section for a chapter caption, schedule heading or source annotation.

### 7.4 Text fragment record

A text fragment is an exact source span, not a generated paraphrase.

Fields: id, sectionId, parentFragmentId, ordinalPath, label, text, sourcePath, startLine, endLine, fragmentKind, sourceHash.

fragmentKind is one of section-lead-in, subsection, paragraph, subparagraph, item, schedule-unit, annexure-unit, unnumbered-operative-span, non-operative-annotation. Non-operative annotations are not rendered as operative constitutional text.

Fragment hierarchy is emitted only where the source parser can establish the hierarchy deterministically. If parsing is uncertain, retain the complete section source link and do not invent nested structure.

### 7.5 Relationship record — normative schema

Every relationship record must contain:

- id: stable unique relationship ID.
- sourceId: stable source section/fragment ID.
- targetId: stable target section/fragment ID.
- type: one of the relationship types below.
- evidence: one or more exact evidence records.
- provenance: source file, source hash, line range and repository revision.
- direction: directed or undirected.
- displayLabel: short user-facing label.
- verificationStatus: verified or excluded.
- createdBy: deterministic generator or human-reviewed manifest.
- sourceSnapshot: pinned source identifier.
- notes: optional factual explanation, never legal interpretation.

Evidence record fields: sourcePath, startLine, endLine, exactText, sourceHash, evidenceKind. exactText must be copied from the pinned admissible source. No generated summary may occupy exactText.

### 7.6 Allowed relationship classes

| Type | Definition | Direction | Rendering |
|---|---|---|---|
| explicit-cross-reference | A provision expressly identifies another constitutional section/provision by number or unambiguous textual reference. | Directed from referring provision to referenced provision. | Solid azure line with arrow. |
| defined-term | A term is expressly defined in the Constitution and the linked use is an exact, verified occurrence of that defined term. | Directed from definition to use; may be aggregated for display. | Dotted cyan line; distinct node/edge icon. |
| amendment-effect | An enacted constitutional Amendment Act provision changes, inserts, deletes or substitutes constitutional text in the identified provision. | Directed from amendment record to affected provision. | Gold line with arrow; amendment marker. |
| structural-containment | A section, subsection or paragraph is structurally contained by its parent in the constitutional text. | Directed parent-to-child. | Neutral thin line; normally represented by hierarchy rather than relationship graph. |
| editorial-pathway | Existing human-authored thematic navigation link, not a legal relationship. | Undirected or directed as recorded. | Separate optional layer, violet/neutral, off by default, explicitly labelled editorial. |

The production Atlas relationship graph defaults to the first three classes. Structural containment is represented by the Structure view; editorial pathways remain excluded. Editorial pathways are not included in default counts, matrix counts or chord weights.

No class named implied, related, dependent, interprets, limits, supports, implements or equivalent may be introduced in this programme.

### 7.7 Exact textual cross-reference extraction

The extraction pipeline must:

1. Read only the pinned Constitution source files in the repository.
2. Identify candidate section references using deterministic parsing rules.
3. Resolve candidate references against the canonical section identity register, preserving suffixes.
4. retain the exact source text and line range that contains the reference.
5. classify each candidate as accepted or rejected in a reviewable manifest.
6. require explicit validation for ambiguous references, ranges, plural references and references to external law.
7. reject unresolved targets from the production graph.
8. generate stable IDs and deterministic ordering.
9. fail CI if the source hash changes without re-running extraction/review.
10. never treat a mere shared subject, word or theme as a cross-reference.

A range such as sections 9 to 12 may generate one relationship per target only if the source wording unambiguously denotes that complete range. The evidence remains the exact same source span and the generated records share an evidence key. A reference to an external Act is recorded, if needed for source fidelity, as an opaque external textual reference and is not a relationship edge in this Atlas.

### 7.8 Defined-term relationships

Only definitions stated in the Constitution are eligible. The definition span and each occurrence span must be stored. Case-folding or stemming alone is insufficient to establish a relationship. Occurrences require exact lexical matching with approved inflection/possessive rules documented in the extraction manifest. Ambiguous common words are excluded. Defined-term edges are not legal conclusions about the term's application.

### 7.9 Amendment lineage data

Amendment records must be sourced from the existing canonical enacted-amendment manifest and ordered replay data. Fields:

- id
- actNumber
- actYear
- shortTitle
- enactmentDate (only if present in the accepted source manifest)
- sourcePath
- sourceHash
- affectedSectionIds[]
- effectIds[]
- commencementStatus
- commencementDate (nullable)
- commencementEvidence (nullable exact source evidence)
- notes

Each amendment effect contains: id, amendmentId, targetSectionId, effectKind (insert, delete, substitute, repeal, renumber, other-source-classified-effect), exactAmendingText, sourcePath, lineRange, order, beforeTextReference (nullable), afterTextReference (nullable), sourceHash.

Do not infer commencement from enactment date. Use only commencement evidence established by the Amendment Act text under the existing project boundary. The 97 unresolved dates remain null and display as “Commencement not established by the Amendment Act text in this source set.” Do not query or import separate commencement instruments.

### 7.10 Derived chapter relationship matrix

Matrix values are computed only from verified relationship records of the selected types. Each cell records:
- sourceChapterId
- targetChapterId
- relationshipCount
- countsByType
- relationshipIds[]

For directed relationships, source and target cells are directional. The diagonal contains within-chapter relationships. The default matrix counts explicit cross-references and defined-term relationships separately selectable; amendment effects are excluded from the default structural cross-reference matrix and may be included only through a separate visible toggle. Editorial pathways are always excluded.

### 7.11 Data bundle files

Generated public assets:

- assets/data/atlas/manifest.json — schema version, generation revision, source snapshot, counts, checksums.
- assets/data/atlas/chapters.json — canonical chapter hierarchy.
- assets/data/atlas/sections.json — canonical section index and reader metadata.
- assets/data/atlas/fragments.json — verified text hierarchy where available.
- assets/data/atlas/relationships.json — verified relationship edges and evidence.
- assets/data/atlas/amendments.json — amendment records and ordered effects.
- assets/data/atlas/matrix.json — derived chapter matrix.
- assets/data/atlas/search-index.json — compact searchable fields, never a substitute for source text.

The bundle is generated reproducibly from repository sources and checked into the repository. It is not hand-edited. A generation command must support a check mode that exits non-zero when committed generated assets are stale.

## 8. Experience specifications by view

### 8.1 View A — Constitutional Atlas (graph)

**Purpose:** answer “How is this provision connected to the rest of the Constitution?”

Initial state:
- 14 chapter nodes displayed as stable grouped regions.
- No individual section labels shown until zoomed or a chapter is expanded.
- The current selection, if any, is highlighted.
- Relationship type legend is visible.
- Graph is stable after initial layout; no perpetual movement.

Node types:
- Chapter: large ring/disk, chapter number and short title.
- Section: medium circle, canonical section number; title appears on hover/focus and in inspector.
- Amendment: gold diamond or hexagon, act short title and year.
- Text fragment: only shown at subsection detail depth; smaller outlined node.

Edge types use section 7.6 styles. Edge width represents count only when edges are explicitly aggregated; a single edge must not imply legal weight or importance.

Controls:
- Search.
- Chapter filter.
- Relationship-type toggles.
- Neighbourhood depth: 1 or 2.
- Expand/collapse chapter.
- Fit all.
- Re-centre selected.
- Reset.
- Toggle structural containment.
- Toggle editorial pathways, off by default and visually segregated.

Interactions:
- Click/keyboard activate chapter: expand/collapse its sections and select chapter.
- Activate section: select section and open inspector; Read action switches to reader.
- Activate edge: select edge; inspector displays relationship type, exact evidence, source location and target provision. Provide “Open source evidence” and “Open target section”.
- Activate amendment node: switch to Amendments view and select that Act.
- Hover/focus: highlight node and immediate adjacent edges; tooltip provides concise labels but not the only access to content.
- Double-click is not required for any function.
- Dragging is optional pointer enhancement; no essential function depends on drag.

Neighbourhood semantics:
- Depth 1 shows directly connected provisions from the selected section.
- Depth 2 shows provisions reachable through two verified edges, but only edges of currently enabled types.
- The interface must visually distinguish direct from second-hop edges.
- Cycles are deduplicated by stable node ID.
- The selected provision remains visually distinct from neighbours.
- No automatic “importance” ranking is inferred from degree.

Layout:
- Use ECharts graph with stable category/chapter grouping or a deterministic precomputed layout for the chapter overview.
- Force layout may be used for a local neighbourhood only, with bounded repulsion, fixed iteration/settling limits and no continuing animation.
- Preserve stable node positions between filter toggles where practical.
- Provide an alternative chapter-grouped layout if the force layout becomes unreadable.
- Use progressive rendering or aggregation only after measured thresholds; never hide the selected provision.

### 8.2 View B — Structural Explorer (sunburst and treemap)

**Purpose:** answer “How is the Constitution organised, and where does this provision sit?”

Primary visual: ECharts sunburst with levels:
1. Constitution.
2. Chapter.
3. Section.
4. Subsection/paragraph only where verified fragments exist.

Rules:
- Area encodes structural count of descendant canonical section/fragment records, not importance, rights value, legal force or word count.
- Chapter sectors have stable colours from a deterministic chapter palette.
- Section sectors inherit chapter hue with luminance variation.
- Amendment status may appear as a small overlay/marker, not as area.
- Selecting a segment synchronises all other views.
- Breadcrumb shows the path from instrument to selected node.
- Drill-up control is always visible.
- Tooltips show ID, title, chapter and descendant count.
- A list/tree equivalent is always available.
- Provide a treemap as an alternate layout only if usability testing demonstrates a benefit; it is not a separate top-level view.

### 8.3 View C — Section Reader

**Purpose:** answer “What does this provision say, how is it structured, and where is the source?”

Reader layout:
- Section number and canonical title.
- Chapter context and breadcrumb.
- Source-snapshot warning.
- Exact text, preserving paragraph order, numbering, punctuation and emphasis as stored in the pinned source.
- Nested subsections and paragraphs with stable anchors where source parsing is verified.
- Source file and line-range link.
- Official government publication link.
- Context actions: relationships, amendment history, copy deep link, copy source link.
- Side panel: direct relationships, amendment lineage, source notes and related chapter.

Reader rules:
- Never paraphrase constitutional text as if it were the text.
- Any editorial explanatory sentence is visibly labelled “Navigation note” or “Source note”.
- A fragment with uncertain boundaries is not split into guessed paragraphs.
- The reader may show the complete source file when no safe fragment-level rendering is available.
- Canonical navigation corrections (including the six registered heading anomalies) must be disclosed through source notes without modifying the pinned source.
- Search results and chart tooltips must open the reader at the exact section/fragment.
- Browser print view must include the provision, source citation and source-snapshot caveat.

### 8.4 View D — Amendment History

**Purpose:** answer “Which enacted constitutional amendments changed this provision?”

Primary visual: ECharts time-axis timeline or custom horizontal event layout, grouped by amendment Act. Dates are shown only when present in accepted source data.

Timeline:
- One event per enacted constitutional Amendment Act.
- Event marker links to the Act record.
- Selecting an Act highlights all its affected sections.
- Selecting a section filters the timeline to its amendment lineage.
- Multiple effects by one Act are grouped under that Act but remain individually inspectable.
- Event ordering follows the accepted amendment manifest order; where dates are unavailable, display the source-defined order and label it as such.
- No commencement date is fabricated from enactment date.
- Unresolved commencement status is explicit and visually distinct from a confirmed date.

Comparison:
- Provide a before/after comparison only when both exact text states are recoverable from accepted amendment payload/replay records.
- Show insertion, deletion and substitution separately.
- Preserve original punctuation and wording.
- Link each changed span to its Amendment Act source evidence.
- If a before/after comparison cannot be reconstructed with certainty, show the effect record and source link without generating a diff.

### 8.5 View E — Chapter Relationship Matrix

**Purpose:** answer “Where do explicit constitutional references connect chapters?”

Visual:
- 14 × 14 heatmap, with chapter numbers and short titles on both axes.
- Cell intensity represents verified relationship count for the currently selected relationship types.
- Show the exact count in the cell when selected and on tooltip.
- Distinguish zero from missing data.
- Diagonal cells represent within-chapter relationships.
- Row/column selection filters the Atlas graph.
- Cell activation opens a detail list of all contributing relationships, with source section, target section, relationship type and evidence.
- Provide a tabular equivalent with chapter names and counts.
- Provide a toggle for row-normalised proportion only as an additional view; raw counts are default.
- Do not label counts as importance, influence, hierarchy, strength or legal significance.

### 8.6 View F — Chapter Chord

**Purpose:** answer “How are chapters connected at an aggregate level?”

Visual:
- One arc per chapter, arranged in canonical chapter order.
- Ribbon width represents the number of verified directed relationships between the two chapters.
- Direction must be encoded. If the chosen chord implementation cannot preserve direction clearly, use paired directional ribbons or a directed flow alternative; do not collapse direction silently.
- Within-chapter relationships are shown separately or excluded from the chord and disclosed in its legend.
- Default chord weights include explicit cross-references only. Defined-term relationships and amendment effects have separate toggles.
- Editorial pathways are excluded.
- Selecting a ribbon opens the exact underlying relationship list and highlights those edges in the Atlas.
- Selecting an arc filters the matrix and Atlas to that chapter.
- Zero relationships are not drawn.
- The legend explains what ribbon width means and what it does not mean.

Implementation constraint:
- Pin Apache ECharts 6.1.0. The native chord series was introduced in ECharts 6.0.0 and is used for this view.
- Keep the version exact; verify the CDN artifact, chart regressions, native chord interactions and browser compatibility in CI.
- Do not add a second charting library or custom chord geometry when the native series satisfies the direction, weighting and interaction requirements.

## 9. Global search and discovery

Search indexes canonical section number, title, chapter title, exact constitutional text fragments where verified, defined-term labels and amendment Act short titles.

Search behaviour:
- Case-insensitive, Unicode-normalised matching.
- Exact section-number matches rank first.
- Exact title matches rank second.
- Exact phrase matches rank before token matches.
- Search results show result type, section/chapter, matching snippet and source-snapshot label.
- No semantic/AI search in this increment.
- Search never searches excluded legal sources.
- Search result activation updates canonical selection and deep link.
- Empty query shows recent navigation only within the current page session; do not persist personal history.
- No result state offers spelling-insensitive fallback only if deterministic and clearly labelled.

## 10. Technical architecture

### 10.1 Existing stack

- Jekyll static site in pages/.
- GitHub Pages Actions deployment.
- Apache ECharts is loaded from the pinned jsDelivr 6.1.0 distribution.
- Existing constitution-map.json remains the legacy explorer source until the generated Atlas bundle passes parity checks.
- No server-side runtime.

### 10.2 Proposed asset layout

- pages/assets/js/atlas/app.js — application bootstrap and state coordinator.
- pages/assets/js/atlas/state.js — canonical selection and URL state.
- pages/assets/js/atlas/data-loader.js — schema-versioned bundle loader and validation.
- pages/assets/js/atlas/views/atlas-graph.js — graph view.
- pages/assets/js/atlas/views/structure-sunburst.js — hierarchy view.
- pages/assets/js/atlas/views/section-reader.js — text reader renderer.
- pages/assets/js/atlas/views/amendment-timeline.js — amendment timeline.
- pages/assets/js/atlas/views/chapter-matrix.js — heatmap and detail table.
- pages/assets/js/atlas/views/chapter-chord.js — chord visualisation.
- pages/assets/js/atlas/components/inspector.js — selected-item context panel.
- pages/assets/js/atlas/components/search.js — search UI.
- pages/assets/js/atlas/components/legend.js — relationship legend.
- pages/assets/js/atlas/components/a11y.js — keyboard and live-region helpers.
- pages/assets/data/atlas/ — generated JSON bundle.
- pages/assets/css/atlas.css — isolated Atlas styling.
- scripts/atlas/ — deterministic extraction, generation and validation tools.
- tests/atlas/ — unit, schema, data and browser journey tests.

Existing site CSS and JS must not be rewritten wholesale. Atlas styling is isolated to avoid regressions in other pages.

### 10.3 Runtime responsibilities

Data generation and legal relationship validation happen before deployment. Browser runtime only:
- loads validated JSON;
- renders selected view;
- manages selection/filter/URL state;
- displays exact evidence and source links;
- synchronises views;
- provides accessible alternatives.

No legal text parsing, amendment replay, reference inference or source reconciliation is performed in the browser.

### 10.4 ECharts lifecycle

- Initialise each chart once when its view first becomes visible.
- Call resize on container dimension changes via ResizeObserver where supported, with a window resize fallback.
- Dispose charts when the application is torn down or when a view is permanently removed.
- Do not call echarts.init repeatedly on an existing element.
- Use setOption with deliberate replace/merge semantics; clear stale series and event handlers on view changes.
- Register chart event handlers once and remove them on disposal.
- Use canvas renderer by default; test SVG renderer for accessibility/print only if it offers a measurable benefit.
- Set explicit aria descriptions and decals where useful; never rely on ECharts aria output as the sole accessible alternative.
- Tooltips must escape all source-derived strings before HTML insertion.
- Use textContent/DOM construction for reader and inspector content; do not inject untrusted source strings into innerHTML.
- No arbitrary remote data loads after the page bundle has loaded.

### 10.5 Dependency and version policy

- Pin Apache ECharts 6.1.0; the native chord series is a concrete version requirement. Any later upgrade requires full visual and functional regression.
- Any upgrade must pin an exact version, document the reason, run all visual regression and functional tests, and update the Pages workflow checks.
- Do not introduce D3, Highcharts, Chart.js or another visualisation library.
- Do not introduce a frontend framework solely for this increment.
- If a small utility dependency is proposed, justify it in the architecture decision record and pin an exact version.

## 11. Accessibility requirements

Target WCAG 2.2 AA.

Mandatory:
- All controls are reachable and operable by keyboard.
- Focus order follows visual reading order.
- Focus indicators are visible and not obscured.
- Every chart has a descriptive accessible name and summary.
- Every graph node and edge has a keyboard-operable equivalent in a semantic list/table.
- The currently selected section is announced through a polite live region.
- Selection is not communicated by colour alone; use shape, line style, icon, label or text.
- Text contrast meets AA.
- Chart tooltips can be reached or their information is available in the inspector.
- No hover-only information.
- Reduced-motion preference is honoured.
- Touch targets are at least 44 × 44 CSS px for primary controls.
- Browser zoom to 200% does not hide content or controls.
- Screen-reader users can access the same relationship evidence and counts.
- The reader remains usable when ECharts fails to load.
- Charts may be unavailable without making the underlying index or reader unavailable.

Required manual checks: keyboard-only navigation, NVDA/Firefox or equivalent screen-reader smoke test, VoiceOver/Safari or equivalent where available, 200% zoom, reduced motion and mobile touch.

## 12. Responsive behaviour

Breakpoints:
- Wide: >= 1280 px — three-column shell.
- Desktop: 1024–1279 px — two-column shell with inspector drawer.
- Tablet: 768–1023 px — one main column with collapsible navigation and inspector drawers.
- Mobile: <= 767 px — view tabs, reader-first layout, full-width charts and bottom-sheet inspector.

The chart container must have a meaningful minimum height and resize after drawer changes. No chart may render into a zero-width hidden panel. On mobile, chart labels may be suppressed in favour of accessible tooltips and the linked list/table; selected items must remain identifiable.

## 13. Performance, reliability and security budgets

### 13.1 Budgets

- Initial compressed Atlas JavaScript (excluding ECharts vendor) <= 120 KB.
- Initial ECharts vendor transfer <= 1 MB compressed; verify actual pinned CDN payload in CI or release audit.
- Initial manifest + chapters + sections payload <= 250 KB compressed.
- Relationship data may be lazy-loaded after the graph view is selected; initial relationship payload target <= 500 KB compressed.
- Fragment text is loaded by chapter/section bundle or lazy file; do not eagerly load the entire constitutional text if it exceeds the budget.
- Initial chart render <= 1.5 seconds on CI reference browser after data fetch.
- First useful interaction <= 3 seconds after page navigation on the defined CI reference profile.
- No uncaught console errors on primary journeys.
- No layout shift that moves the selected control after interaction.
- Chart memory must be released on view teardown.

If measured source data exceeds a budget, use deterministic chunking by chapter and relationship type. Do not discard relationships or evidence to meet a budget.

### 13.2 Failure handling

- If ECharts fails, the section index, search, reader, source links and relationship tables remain available.
- If a bundle file fails, show a clear local error with retry and a link to the repository source; do not render partial relationships as complete.
- If schema version is unsupported, fail closed for charts and show the compatibility message.
- If an individual relationship record fails validation, CI must fail; runtime must not silently display it.
- If an amendment date is unknown, display unknown/unresolved rather than an invented date.
- Errors must not erase the user's selected section or query.

### 13.3 Security

- Treat all source-derived strings as untrusted display data.
- Escape chart tooltip HTML.
- Avoid unsafe innerHTML for dynamic source text.
- No secrets, tokens, credentials or personal data in the static bundle.
- No third-party analytics or tracking introduced.
- External links use rel="noopener noreferrer" when opened in a new tab.
- Content Security Policy may be added only after validating all existing Jekyll assets and fonts; it is not a release blocker for this PI.

## 14. Testing and quality gates

### 14.1 Data tests

- Exact 14 chapter identity set.
- Exact 244 section identity set: 1–243 plus 230A.
- No duplicate IDs, section numbers or canonical ordering.
- Every section maps to exactly one chapter.
- Every fragment maps to an existing section or parent fragment.
- Every relationship endpoint exists.
- Every relationship type is in the allowed enum.
- Every production relationship has non-empty exact evidence and source hash.
- Evidence line ranges are valid and exactText matches the pinned source span.
- No editorial pathway enters production legal counts.
- No analytical/inferred relationship enters production data.
- All 18 enacted Amendment Act records and 101 accepted effects are accounted for.
- Unknown commencement dates remain null and unresolved.
- Matrix values reproduce directly from relationships.
- Chord weights reproduce directly from the same relationship records.
- Generation is deterministic and check mode detects stale outputs.

### 14.2 Functional tests

- Search exact section number, title and text phrase.
- Select chapter and expand/collapse sections.
- Select section from graph, tree, search, sunburst, matrix, chord and timeline.
- Open direct URL on a fresh page.
- Back/forward restores state.
- Filter by relationship type and clear filters.
- Neighbourhood depth 1 and 2.
- Edge activation shows evidence and source location.
- Amendment selection highlights all affected provisions.
- Unresolved commencement status displays correctly.
- Reader source link opens correct file and line.
- ECharts unavailable fallback retains all essential content.
- Mobile drawers and charts resize correctly.

### 14.3 Visual and accessibility tests

- Screenshot baselines for wide, desktop, tablet and mobile.
- No overlapping labels or clipped context panel.
- Selected state distinguishable in monochrome.
- Keyboard focus path across all six views.
- Live-region announcements.
- Reduced-motion test.
- 200% zoom test.
- Colour contrast automated checks plus manual review.

### 14.4 CI and release gates

The Pages workflow must:
1. Build Jekyll.
2. Validate generated bundle schema.
3. Validate canonical section identity set.
4. Validate relationship evidence and endpoints.
5. Validate amendment coverage and unresolved-date semantics.
6. Validate deterministic generated assets.
7. Run JavaScript unit tests.
8. Run browser journey smoke tests.
9. Verify rendered local links/assets and deep links.
10. Upload and deploy Pages only after all build gates pass.

The existing Lean workflow remains unchanged except that no Atlas asset may be introduced as a Lean dependency. Lean CI must continue to pass on the same commit as the release.

## 15. Programme Increment plan

### 15.1 Cadence and operating assumptions

- Eight sprints, each two weeks.
- Total planned duration: 16 weeks.
- One integrated programme increment; no partial feature is considered released merely because its chart renders.
- Sprint outcomes are demonstrable repository artefacts and tested user journeys.
- Dependencies are explicit; downstream work cannot invent data to bypass an unmet gate.
- Work is performed on master unless the repository owner explicitly authorises a branch.
- Every sprint updates this plan's execution log, MILESTONES.md and relevant README documentation.
- A sprint is complete only when its exit criteria pass in CI and its evidence is recorded.

### 15.2 Milestone overview

| Milestone | Sprint | Outcome | Exit gate |
|---|---|---|---|
| M0 — Product and data contract locked | Sprint 1 | Audited source inventory, schema, architecture decisions, visual prototype and baseline tests. | Contract reviewed; scope and relationship semantics enforced. |
| M1 — Verified data foundation | Sprints 2–3 | Generated chapters, sections, fragments, relationships and amendment bundle. | Data validators pass; no unsupported edge; exact coverage parity. |
| M2 — Atlas core and reader | Sprints 4–5 | Graph, selection state, deep links, inspector, structural view and section reader. | Cross-view synchronisation and accessible text journeys pass. |
| M3 — Constitutional change and aggregate views | Sprint 6 | Amendment timeline, matrix and chord. | Derived counts reconcile to canonical relationship/effect data. |
| M4 — Product hardening | Sprint 7 | Responsive, accessible, performant, failure-resilient integrated application. | All quality budgets and user journeys pass. |
| M5 — Release and acceptance | Sprint 8 | Public deployment, documentation, independent acceptance and maintenance handoff. | Pages deployed; release evidence published; all P0/P1 criteria pass. |

### 15.3 Sprint 1 — Discovery, audit and contract lock

**Goal:** establish the exact source/data/UI baseline and remove ambiguity before feature implementation.

Work items:
- S1.1 Audit current explorer page, JS, CSS, map JSON, Jekyll layout, deployment workflow and source links.
- S1.2 Audit canonical provision register, amendment manifest/replay data and source hashes.
- S1.3 Inventory existing editorial pathways; label them as editorial and exclude them from legal relationship counts.
- S1.4 Approve the canonical schema and relationship enum in sections 7.1–7.11.
- S1.5 Create architecture decision records for ECharts version/chord strategy, data generation, URL state and lazy loading.
- S1.6 Produce design prototype for desktop, tablet and mobile shells and each chart view.
- S1.7 Establish baseline browser screenshots, performance measurements and accessibility checks.
- S1.8 Add schema fixtures and failing tests for prohibited relationship types and missing evidence.

Acceptance:
- All source paths and generator inputs are identified.
- Existing 244-entry section index parity is proven.
- Apache ECharts 6.1.0 is pinned and the native chord series is used; chart regression and browser acceptance remain mandatory.
- No unresolved product decision remains for data identity, relationship meaning, URL state or visual semantics.
- Prototype demonstrates all six views and reader synchronisation without requiring complete data.

Deliverables:
- This specification.
- Architecture decision records.
- Data schema and validation fixtures.
- Design prototype/screenshot set.
- Baseline test report.

### 15.4 Sprint 2 — Canonical hierarchy and text fragments

**Goal:** generate the complete, stable navigational structure and safe text-reader data.

Work items:
- S2.1 Implement deterministic generator for 14 chapters and 244 canonical section records.
- S2.2 Preserve suffix-bearing section 230A and canonical corrections for registered heading anomalies.
- S2.3 Parse section/subsection/paragraph fragments only where source structure is deterministic.
- S2.4 Store exact source path, line ranges, source hashes and source snapshot metadata.
- S2.5 Generate chapters.json, sections.json, fragments.json and manifest.json.
- S2.6 Add check mode and deterministic output tests.
- S2.7 Add a static reader prototype for section 9 and representative provisions from different chapters, without special-case logic.
- S2.8 Add source links and official publication links.

Acceptance:
- Exact canonical identity set and chapter membership pass.
- No source wording is paraphrased or rewritten.
- Every rendered fragment maps to a valid exact source span.
- Uncertain fragment parsing falls back to whole-section source.
- Existing explorer remains functional during migration.

### 15.5 Sprint 3 — Relationship and amendment data foundation

**Goal:** establish an evidence-backed relationship graph and complete amendment lineage bundle.

Work items:
- S3.1 Implement candidate extraction for explicit constitutional section references.
- S3.2 Create reviewable accepted/rejected candidate manifest with exact evidence.
- S3.3 Validate reference resolution, ranges, suffixes, ambiguity and external-reference exclusions.
- S3.4 Extract the three express section 239 definitions and exact case-insensitive occurrences in other sections, preserving definition and occurrence evidence; do not infer contextual legal meaning.
- S3.5 Convert existing enacted Amendment Act manifest and 101 effect records into amendment bundle.
- S3.6 Preserve unresolved commencement dates as null with explicit status.
- S3.7 Generate relationships.json and amendments.json.
- S3.8 Generate chapter matrix aggregates from relationship records.
- S3.9 Add tests proving editorial pathways are excluded from legal edge counts and analytical edges are rejected.

Acceptance:
- Every production edge has exact source evidence, source hash, line range, endpoints and allowed type.
- No relationship is based solely on thematic similarity.
- All 18 Amendment Acts and 101 accepted effects reconcile.
- 97 unresolved commencement dates remain unresolved.
- Matrix counts are reproducible from the relationship dataset.
- Extraction report includes accepted, rejected and unresolved candidate totals.

### 15.6 Sprint 4 — Atlas graph and application state

**Goal:** deliver the primary relationship exploration experience.

Work items:
- S4.1 Implement the global Atlas application shell and six-view navigation.
- S4.2 Implement canonical selection state and URL synchronisation.
- S4.3 Implement chapter-grouped graph overview.
- S4.4 Implement section neighbourhood graph with depth 1 and 2.
- S4.5 Implement edge-type styling, legends, filters and source evidence inspector.
- S4.6 Implement node/edge keyboard alternatives and semantic relationship list.
- S4.7 Implement graph reset, fit, recenter, chapter expand/collapse and stable layout.
- S4.8 Preserve and redirect existing explore query parameters where feasible.

Acceptance:
- Graph nodes/edges are derived only from generated bundle.
- All edges open exact evidence.
- Direct and second-hop relationships are visually distinct.
- Graph does not continuously move after settling.
- Selection and URL remain synchronised.
- Keyboard users can perform every graph action through equivalent controls.

### 15.7 Sprint 5 — Reader and structural explorer

**Goal:** make the Constitution itself as explorable as the relationship graph.

Work items:
- S5.1 Implement the full section reader with source and snapshot warnings.
- S5.2 Implement subsection/paragraph navigation for verified fragments.
- S5.3 Implement the structural sunburst with chapter/section/fragment drill-down.
- S5.4 Implement hierarchy breadcrumb and accessible tree/list alternative.
- S5.5 Synchronise reader, sunburst, graph, inspector, search and URL.
- S5.6 Implement source notes for canonical heading corrections.
- S5.7 Implement print-friendly section view and copy-link/source-link actions.
- S5.8 Implement robust no-ECharts fallback.

Acceptance:
- All 244 section records can be opened through the reader.
- Reader text matches pinned source spans.
- Structural area encodes descendant record count only.
- Selecting any structural segment updates all relevant views.
- Reader and index work when ECharts is unavailable.
- Source-snapshot limitation is visible without obscuring the text.

### 15.8 Sprint 6 — Amendments, matrix and chord

**Goal:** complete the temporal and aggregate relationship views.

Work items:
- S6.1 Implement amendment timeline from accepted amendment data.
- S6.2 Implement affected-section highlighting and amendment inspector.
- S6.3 Implement before/after comparison where exact text states are available.
- S6.4 Implement 14 × 14 chapter matrix and underlying relationship detail.
- S6.5 Implement chapter chord with explicit direction and evidence drill-through.
- S6.6 Use the native ECharts 6.1.0 chord series and verify direction, weighting and drill-through.
- S6.7 Add defined-term visibility toggle and preserve textual-reference-only matrix/chord aggregation.
- S6.8 Add tests for unknown commencement display and count parity.

Acceptance:
- Amendment events/effects reconcile to the accepted manifest and replay.
- No commencement date is inferred.
- Matrix and chord totals match the same selected relationship records.
- Direction is preserved in chord representation.
- Every matrix cell/ribbon opens its underlying relationships.
- No second charting library is introduced.

### 15.9 Sprint 7 — Integration, accessibility, responsive design and performance

**Goal:** make the integrated Atlas reliable and comfortable for public use.

Work items:
- S7.1 Complete wide, desktop, tablet and mobile layouts.
- S7.2 Implement keyboard navigation, focus management, live regions and semantic equivalents.
- S7.3 Test WCAG 2.2 AA contrast, 200% zoom, reduced motion and touch target size.
- S7.4 Implement lazy loading/chunking and performance budgets.
- S7.5 Add browser journey tests for all six views and cross-view selection.
- S7.6 Add screenshot regression baselines.
- S7.7 Add failure states for CDN, data bundle, schema and rendering failures.
- S7.8 Conduct source-fidelity audit on representative provisions from all 14 chapters and all amendment record types.
- S7.9 Fix all P0/P1 defects; document P2 issues with accepted disposition.

Acceptance:
- All defined viewport widths pass.
- All primary journeys pass automated browser tests.
- Keyboard-only and screen-reader smoke tests pass.
- Performance budgets pass or have a documented, owner-approved exception with no loss of data.
- No uncaught console errors on primary journeys.
- No P0/P1 defect remains.

### 15.10 Sprint 8 — Release, public acceptance and handover

**Goal:** deploy the finished Atlas and leave the repository with a complete operational record.

Work items:
- S8.1 Run full data generation and stale-output check.
- S8.2 Run all unit, data, browser, visual, accessibility and Pages checks.
- S8.3 Review live deployed pages at all target viewport sizes.
- S8.4 Verify all local links, source deep links, query-state links and official-source links.
- S8.5 Publish user guide, relationship legend, methodology, source limitations and data schema documentation.
- S8.6 Update README, pages README, MILESTONES and progress chronology.
- S8.7 Record release commit, Pages deployment run, screenshots, test outputs and remaining limitations.
- S8.8 Complete maintenance handoff and rollback instructions.

Acceptance:
- Exact-head CI passes.
- Pages build and deployment pass.
- Deployed artifact is inspected, not merely inferred from workflow success.
- All 244 entries are present exactly once.
- All production relationships pass evidence and endpoint validation.
- No P0/P1 defect remains.
- Release notes and maintenance instructions are committed.

---

## 16. Backlog priority and dependency map

### P0 — release blockers

- Canonical schema and stable IDs.
- Evidence-backed relationship dataset.
- Exact section coverage and source fidelity.
- Unified selection and URL state.
- Atlas graph and section reader.
- Accessible equivalent navigation.
- Amendment lineage accuracy.
- Matrix/chord count parity.
- Responsive layouts and CI validation.
- Deployment and public acceptance.

### P1 — required for the complete increment

- Sunburst structure view.
- Amendment before/after comparison where recoverable.
- Neighbourhood depth 2.
- Search across verified text fragments.
- Print-friendly reader.
- Visual regression and performance instrumentation.

### P2 — permitted polish, not a substitute for P0/P1

- Additional graph layout presets.
- Optional treemap alternative.
- Fine-grained transition polish.
- Additional export formats for selected relationship lists, provided exports preserve provenance and do not imply legal interpretation.

### Dependency chain

1. Source inventory and schema (S1).
2. Hierarchy/text bundle (S2).
3. Verified relationship/amendment bundle (S3).
4. Graph and state (S4).
5. Reader and sunburst (S5).
6. Timeline/matrix/chord (S6).
7. Integration and quality (S7).
8. Release and handoff (S8).

The reader can be prototyped in S2 but must not be considered complete until it is synchronised in S5. The graph shell can be prototyped in S1 but must not show production relationships until S3 validators pass.

## 17. Definition of Ready

A sprint item is ready only when:
- Its user outcome is stated.
- Its source/data inputs are identified.
- Its exact acceptance tests are written.
- Its dependency is complete or explicitly stubbed without fake legal data.
- Its accessibility behaviour is specified.
- Its failure behaviour is specified.
- Its effect on existing site routes and workflows is understood.

## 18. Definition of Done

A work item is done only when:
- Implementation is committed.
- Relevant automated tests pass.
- Source provenance is retained.
- Keyboard and responsive behaviour are implemented.
- Documentation is updated.
- No unrelated existing site behaviour regresses.
- The change is visible in a built/deployed artifact when it affects the public site.

A sprint is done only when all sprint acceptance criteria pass and the execution log is updated.

The PI is done only when every P0 and P1 acceptance criterion is met, all six views are integrated, the live deployment is inspected, and the release record is committed.

## 19. Release acceptance checklist

- [ ] 14 chapters and 244 canonical section entries, no duplicates or omissions.
- [ ] Stable section IDs, including 230A.
- [ ] Verified fragment hierarchy; uncertain parsing falls back safely.
- [ ] Every legal relationship has exact evidence, provenance and valid endpoints.
- [ ] Editorial pathways are visibly separate and excluded from legal counts.
- [ ] No inferred/analytical relationship in production.
- [ ] Graph supports local and chapter-wide exploration.
- [ ] Sunburst drill-down and accessible hierarchy work.
- [ ] Section reader shows exact source and source caveat.
- [ ] Amendment timeline includes all accepted Amendment Acts/effects.
- [ ] Unresolved commencement dates remain unresolved.
- [ ] Matrix counts reconcile with relationship data.
- [ ] Chord direction and weights reconcile with relationship data.
- [ ] All visual selections synchronise with reader, inspector and URL.
- [ ] Back/forward and copied deep links work.
- [ ] Keyboard, screen-reader, reduced-motion and zoom checks pass.
- [ ] Responsive checks pass at 360, 768, 1024 and 1440 px.
- [ ] Performance and failure budgets pass.
- [ ] CI validates data, browser journeys, rendered site and exact section inventory.
- [ ] Lean workflow remains green and unchanged in scope.
- [ ] Pages deployment passes and deployed artifact is inspected.
- [ ] README, user guide, methodology, milestones and handoff are current.

## 20. Operational maintenance after release

- Re-run generators whenever admissible source files or amendment manifests change.
- Do not update the pinned constitutional source snapshot without a source review and hash update.
- Any newly enacted constitutional Amendment Act is assessed only within the project's admissible source boundary.
- Any new relationship type requires a schema version change, written semantics, evidence rules, visual encoding, tests and approval.
- ECharts upgrades require a compatibility record and full visual/function regression.
- Monitor Pages build/deployment and broken-link checks.
- Preserve historical release bundles and release notes.
- Never silently alter relationship classifications or counts.
- Never claim the Atlas is an official consolidated text or legal interpretation.

## 21. Execution log

This section is updated at the end of each sprint with commit, changed files, CI run, test evidence, acceptance status and outstanding defects. Do not mark a sprint complete without those references.

| Sprint | Status | Commit | CI / evidence | Outstanding |
|---|---|---|---|---|
| S1 — Contract lock | Complete | Data contract, canonical schemas and architecture decision recorded | Deterministic generator and test suite passed in Pages CI | No outstanding implementation task |
| S2 — Hierarchy and fragments | Complete | 244 non-empty source-spanned sections; ordered heading resolution; whole-section fragments | Exact span, blob SHA and heading identity tests passed | Whole-section granularity is an explicit safe limitation |
| S3 — Relationships and amendments | Complete | 125 explicit references; 192 defined-term occurrences; 18 Acts; 101 effects; 72 section targets | Evidence, source manifest SHA and commencement invariants passed | Conservative syntax extraction; 97 commencement records remain unresolved |
| S4 — Atlas graph and state | Complete | Three relationship layers, independent toggles, deep links and evidence inspector | Chromium browser journey passed | No thematic or inferred relationship edges |
| S5 — Reader and structure | Complete | Exact source reader, 14-chapter sunburst and full semantic section index | Source fidelity, keyboard and axe checks passed | Whole-section reader units |
| S6 — Timeline, matrix and chord | Complete | Amendment chronology, directional 14×14 matrix and native ECharts chord series | Browser tests and aggregate reconciliation passed | Matrix/chord counts are textual-reference-only |
| S7 — Quality and integration | Complete | Responsive layouts, keyboard path, relationship legend, 1.5 MB data budget and axe WCAG 2.2 AA | Chromium desktop/mobile and graph/reader accessibility checks passed | No outstanding quality-gate task |
| S8 — Release and handoff | Complete | Public Pages deployment and release notes 1.0.0 | Pages build/deploy run 52339695950 passed; deployed artifact inspected | Maintenance-only after release |

## 22. Architecture decision register

| ID | Decision | Baseline |
|---|---|---|
| ADR-ATLAS-001 | Static-site architecture | Retain Jekyll and GitHub Pages; no backend. |
| ADR-ATLAS-002 | Visualisation library | Apache ECharts only; pin Apache ECharts 6.1.0; use native chord series (introduced in 6.0.0). |
| ADR-ATLAS-003 | Relationship authority | Only explicit, evidence-backed constitutional references, exact occurrences of the three terms defined in section 239, and enacted amendment effects. |
| ADR-ATLAS-004 | Canonical identity | Existing 14 chapters and 244 section entries; stable IDs preserve 230A. |
| ADR-ATLAS-005 | Generated data | Deterministic checked-in JSON bundle; browser does not parse legal sources. |
| ADR-ATLAS-006 | Application state | One canonical selection model synchronised to query-string deep links. |
| ADR-ATLAS-007 | Accessibility | WCAG 2.2 AA target; semantic alternatives mandatory for all charts. |
| ADR-ATLAS-008 | Scope | Constitution and enacted constitutional Amendment Acts only. |
| ADR-ATLAS-009 | Editorial pathways | Retained only as a separate, off-by-default discovery layer; excluded from legal counts. |
| ADR-ATLAS-010 | Commencement | Never inferred; unresolved dates remain explicitly unresolved. |

---

**End of programme specification.** Any deviation from this specification must be recorded as an explicit decision with rationale, affected acceptance criteria, data/schema impact and approval before implementation.


## 23. Implementation commencement record — 28 December 2026

The first integrated implementation is committed directly to `master`. See `docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md` for the detailed work record and verification distinctions.

Current generated data: 14 chapters; 244 section records; 125 accepted explicit textual-reference records; 18 enacted constitutional Amendment Acts; 101 replay effects; 72 effects with numbered section targets; 97 unresolved effect-level commencement records. The extractor is deliberately narrow and does not claim exhaustive discovery of all reference syntax.

The implementation contains six ECharts views, shared selection/URL state, an exact-source reader, evidence inspector, semantic navigation list, deterministic data generator and provenance tests. CI verification and live browser acceptance remain mandatory before the programme may be declared complete.


## 24. Final implementation and release acceptance — 28 December 2026

**Programme status: COMPLETE AND DEPLOYED.** All eight sprint exit gates have been satisfied. The release-candidate data bundle and six-view application passed deterministic generation, source/evidence invariants, Chromium browser journeys, keyboard navigation, mobile overflow checks, a 1.5 MB uncompressed bundle ceiling, and axe-core WCAG 2.2 AA checks on both graph and reader views.

- Deployed commit: fed1b2786a1b4603a263aa4392164f8c0e029303
- GitHub Pages build/deployment: https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52339695950
- Public explorer: https://zharia.github.io/legal-za-south-africa-constitution/explore/
- Deployed artifact: github-pages, 190,410 bytes; SHA-256 f2606fa4efb7912dfda730235d0a50184c23c7ec8b0d8ae1297c3fc06d8d45b7
- Generated Atlas bundle: 990,174 bytes uncompressed (within the 1,500,000-byte ceiling).

The release preserves the legal scope boundary and all explicit limitations: the pinned English source is a historical snapshot; reference extraction is conservative; defined-term links are lexical rather than interpretive; whole-section fragments are used; and 97 effect-level commencement records remain unresolved. No ordinary legislation, separate commencement instruments, judgments, case law, policy or inferred legal relationships were added.

The accepted Lean formalisation was not changed by this product increment. Future work is maintenance, source refresh and evidence-backed improvements only; it is not a continuation of the implementation programme.
