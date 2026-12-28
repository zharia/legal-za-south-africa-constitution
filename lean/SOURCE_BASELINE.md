# Constitutional source baseline

## Controlling scope

The sole source object is the Constitution of the Republic of South Africa, 1996, together with the provisions of the eighteen enacted constitutional Amendment Acts that insert, substitute, amend, repeal or otherwise alter the Constitution.

No ordinary Act, regulation, proclamation, notice, erratum, subordinate instrument, judicial decision, case-law interpretation, commentary, policy or administrative practice is independently retrieved, researched, formalised or used to fill a gap. A reference to another law or instrument that appears in the Constitution or an Amendment Act is represented only as a bounded textual dependency. Its contents and legal operation are not examined.

Proposed amendment Bills are not enacted constitutional amendments and are not part of the source corpus. Separate commencement instruments are excluded. If an Amendment Act makes commencement dependent on a separate instrument, or does not itself establish a commencement date, the date remains unresolved; no external default rule is applied.

## Constitutional text corpus

- Repository source directory: en/
- Source inventory: 33 English Markdown files.
- Source manifest: SOURCE_MANIFEST.tsv.
- The manifest pins the Git blob ID of every English Markdown file and is checked against the exact tracked en/ file set.
- Historical source text is preserved; it is not silently rewritten to resemble a later consolidated version.
- Source changes require an explicit review, a committed source revision and a corresponding manifest refresh.

## Constitutional amendment corpus

- Source inventory: eighteen enacted constitutional Amendment Acts.
- Source manifest: AMENDMENT_SOURCE_MANIFEST.tsv.
- Each record contains the Amendment Act's own Gazette PDF and its SHA-256.
- Amendment effects are recorded in AMENDMENT_REPLAY.tsv, with 101 ordered source-to-Lean records.
- No separate commencement instrument is included in the active source manifest.
- Commencement is recorded only where the Amendment Act text itself supplies it. Otherwise it remains unresolved.

## Known text-to-amendment discrepancies

These are source-reconciliation issues between the pinned constitutional text corpus and the enacted constitutional amendment text. They are not invitations to consult external legal materials.

1. **Section 6:** the pinned Chapter 1 source contains the earlier language list. The Eighteenth Amendment text supplies the substituted twelve-language list, including South African Sign Language. The Amendment Act's separate commencement condition remains unresolved in this source-bounded project.
2. **Section 169(2):** the pinned Chapter 8 transcription differs from the replacement wording printed in the Seventeenth Amendment. The Lean model preserves the Amendment Act's replacement payload and records the transcription discrepancy rather than silently rewriting the pinned source.
3. **Schedule 3 Part B item 3:** the pinned consolidated transcription omits the qualifying-new-party democratic exception contained in the Fourteenth Amendment's substituted text. The amendment text remains separately represented; the source discrepancy is not silently repaired.

**Disposition:** all three discrepancies are reconciled in the active model through the enacted Amendment Act payloads and the 101-effect amendment replay. They remain recorded as historical source-provenance differences, not unmodelled operative constitutional text. The pinned English corpus is preserved unchanged.

Any additional discrepancy must be tied to the exact constitutional provision and the exact provision of an enacted constitutional Amendment Act. Do not use a later consolidation, court decision, implementing Act or separate instrument to fill missing text.

## Known section-heading transcription defects

The pinned English Markdown corpus contains 243 canonical section records. Its six heading anomalies are explicitly mapped by the generated clause register; they do not create missing numbered-clause records or justify changing operative wording:

| Canonical section | Pinned source | Recorded defect | Treatment |
|---|---|---|---|
| 36 | `en/02.md` | Heading is numbered 26 | Explorer displays canonical §36; raw source heading remains flagged. |
| 52 | `en/04.md` | Heading is numbered 53 | Explorer displays canonical §52; raw source heading remains flagged. |
| 95 | `en/05.md` | Missing period after the section number | Explorer displays canonical §95; punctuation defect remains flagged. |
| 146 | `en/06.md` | Heading omits its section number | Explorer displays canonical §146; raw omission remains flagged. |
| 192 | `en/09.md` | Heading is numbered 193 | Explorer displays canonical §192; raw source heading remains flagged. |
| 226 | `en/13.md` | Heading omits its section number | Explorer displays canonical §226; raw omission remains flagged. |

These are structural/transcription anomalies in the pinned English corpus. All six are now normalized in the public navigation layer without altering source text. The explorer contains 244 unique entries: canonical section numbers 1–243 plus the separately indexed suffix-preserving section 230A. Its Pages CI validator checks the exact number set, uniqueness, corrected titles and absence of non-section headings. The underlying pinned source limitations remain visible and auditable.

## Verification boundary

A passing source-baseline check proves only that the recorded source files match their pinned Git object IDs and that the manifest covers the tracked English Markdown corpus. A passing amendment validator proves that the eighteen Amendment Act sources and their 101 amendment-effect records link to Lean declarations. Neither check determines commencement where the Amendment Act text itself leaves it unresolved, nor does it certify factual implementation or legal currency outside the constitutional text.
