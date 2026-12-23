# Thirteenth Amendment — exact Schedule 1A text reconciliation

**Audit date:** 23 December 2026  
**Instrument:** Constitution Thirteenth Amendment Act 23 of 2007, Government Gazette 30597, 14 December 2007.  
**Official primary source:** https://justice.gov.za/legislation/acts/const13th-2007gg.pdf  
**Comparator:** Constitution Twelfth Amendment Act of 2005, Government Gazette 28364, 23 December 2005: https://justice.gov.za/legislation/acts/const12th-2005gg.pdf

## Operative instruction

Section 1 of Act 23 of 2007 amends Schedule 1A, which had been inserted by section 4 of the Twelfth Amendment Act. It does so by substituting two provincial geographical-area determinations. Section 2 is the short-title provision. The Gazette identifies the instrument as Act 23 of 2007 and is dated 14 December 2007; the DOJ amendment chronology records that date as the commencement date.

The Act's operative amendment is confined to those two substitutions. This audit is confined to the operative Thirteenth Amendment Act and the Twelfth Amendment Act text used as the comparator. Judicial decisions, explanatory memoranda, and external commentary are not part of the source-to-model acceptance criteria.

## Source-to-replay-to-Lean mapping

| Act provision | Gazette source span | Operative target | Replay | Lean representation |
|---|---|---|---|---|
| s 1(a) | Printed p. 2; official PDF page 2; source lines 21–36 | Substitute Schedule 1A's Eastern Cape determination | A13-01 | `thirteenthEasternCapeSchedule1ASubstitution` |
| s 1(b) | Printed p. 2; official PDF page 2; source lines 37–52 | Substitute Schedule 1A's KwaZulu-Natal determination | A13-02 | `thirteenthKwaZuluNatalSchedule1ASubstitution` |
| s 2 | Printed p. 2; official PDF page 2; source lines 23–24 | Short title only | Recorded as Act metadata, not a constitutional text effect | No constitutional clause model required |

## Exact map-reference payload

The Thirteenth Amendment's replacement text is compared directly with Schedule 1A as inserted by section 4 of the Twelfth Amendment:

| Province | Twelfth Amendment original | Thirteenth Amendment substituted text | Result |
|---|---|---|---|
| Eastern Cape | Schedule 1 Map 3; Schedule 2 Maps 6–11 | Schedule 1 Map 3; Schedule 2 Maps 6–11 | Identical references |
| KwaZulu-Natal | Schedule 2 Maps 22–32; no Schedule 1 map | Schedule 2 Maps 22–32; no Schedule 1 map | Identical references |

The comparison is grounded in the official Twelfth Amendment Gazette: printed pp. 3–4, PDF pages 3–4, source lines 54–61 and 75–97; and the official Thirteenth Amendment Gazette: printed p. 2, PDF page 2, source lines 27–52.

The legal operation is nevertheless a formal substitution of existing constitutional text. It must not be collapsed into “no change”: the amendment enacted replacement Schedule 1A text even though the map references themselves are unchanged. Conversely, the substitution must not be described as a new cartographic allocation or as changing the underlying map sheets.

## Lean check

The existing model stores the original and substituted Schedule 1 / Schedule 2 map references separately and defines validity as:
- formal substitution of the existing determination; and
- equality of the original and substituted Schedule 1 map reference; and
- equality of the original and substituted Schedule 2 map list.

Added theorem `thirteenth_amendment_exact_schedule1a_replacement_payload`, which proves the exact two replacement payloads, including the Eastern Cape's Schedule 1 Map 3, KwaZulu-Natal's absence of a Schedule 1 map, and both complete Schedule 2 map lists.

## OCR/image quality note

The PDF text extraction renders the word “Map” at the end of the Eastern Cape list as “Ma”. Inspection of the official Gazette page image confirms the printed wording is “Map No. 11”. The Lean list and replay entry use the image-verified wording; the OCR artefact is not treated as an amendment-text variant.

## Scope and remaining work

- [x] Identify the exact amendment instruction and two substitution targets.
- [x] Record Gazette printed page and source-line spans.
- [x] Compare each replacement map-reference list with the Twelfth Amendment's original Schedule 1A list.
- [x] Link each target to its replay row and Lean declaration.
- [x] Prove the exact replacement payload in Lean
- [x] Keep the formalisation scope limited to the enacted amendment text and the constitutional text it changes.
- [ ] Add automated source-text extraction/equality checks for the full Schedule 1A clause text, including punctuation and map labels.
- [ ] Acquire exact source binaries and compute SHA-256 hashes.
- [ ] Continue the same source-to-replay-to-Lean procedure for the Fourteenth and Fifteenth Amendments.
