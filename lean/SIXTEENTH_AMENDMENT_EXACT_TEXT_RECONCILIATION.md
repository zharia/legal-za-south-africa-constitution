# Sixteenth Amendment — exact Schedule 1A reference reconciliation

**Audit date:** 23 December 2026  
**Instrument:** Constitution Sixteenth Amendment Act of 2009, Government Gazette 32065, 26 March 2009.  
**Official Act source:** https://justice.gov.za/legislation/acts/const16th_2009gg.pdf  
**Official commencement source:** Proclamation R20 of 2009, Government Gazette 32091, 2 April 2009: https://www.gov.za/sites/default/files/gcis_document/201409/3209120rg9065.pdf

## Operative instruction

Section 1 amends Schedule 1A, as inserted by section 4 of the Twelfth Amendment and amended by section 1 of the Thirteenth Amendment, by two substitutions:

- Under “The Province of Gauteng”, replace “Map No. 4 of Schedule 1 to Notice 1998 of 2005” with “Map No. 4 in Notice 1490 of 2008”.
- Under “The Province of North West”, replace “Map No. 5 of Schedule 1 to Notice 1998 of 2005” with “Map No. 5 in Notice 1490 of 2008”.

The map numbers remain 4 and 5. The constitutional reference to the external notice changes. The Act does not reproduce the map sheets or their geometry.

## Source-to-replay-to-Lean mapping

| Act provision | Official Gazette source span | Constitutional target | Replay | Lean representation |
|---|---|---|---|---|
| s 1(a) | PDF page index 0, lines 19–27 | Schedule 1A, Gauteng | A16-01 | sixteenthGautengSchedule1AReference |
| s 1(b) | PDF page index 0, lines 19–30 | Schedule 1A, North West | A16-02 | sixteenthNorthWestSchedule1AReference |
| s 2 | PDF page index 1, lines 31–33 | Short title and proclamation-based commencement | Instrument metadata | No separate constitutional clause model required |

The official Gazette identifies the Act as published on 26 March 2009. Section 2 makes commencement proclamation-dependent. Proclamation R20/2009 in Gazette 32091 of 2 April 2009 fixes **3 April 2009** as the date the entire Act comes into operation (proclamation source lines 4–9).

## Lean check

The model uses SixteenthAmendmentSchedule1AReferenceSubstitution, whose field names distinguish the old Notice 1998 of 2005 reference from the new Notice 1490 of 2008 reference. The two records preserve Gauteng Map 4 and North West Map 5.

Added theorem sixteenth_amendment_exact_map_reference_payload, proving both province identities and the exact old/new map numbers. The existing theorem sixteenth_amendment_preserves_map_numbers_but_changes_notice_reference additionally proves that both records satisfy the external-reference-only validity condition.

## Scope and limitations

- [x] Identify both substitution instructions and their exact Schedule 1A targets.
- [x] Map both targets to replay rows A16-01/A16-02 and Lean declarations.
- [x] Record the official Gazette page/source spans.
- [x] Verify commencement through official Proclamation R20/2009, GG 32091.
- [x] Prove the exact map-number payload in Lean.
- [ ] Compare the complete Schedule 1A clause text mechanically, including punctuation and reference strings.
- [ ] Acquire exact source PDF bytes and compute SHA-256 hashes.
- [ ] Acquire and preserve the external Notice 1490 of 2008 and the referenced map sheets as separate source dependencies; this constitutional amendment does not itself contain their geometry.
