# Amendment source reconciliation tranche: A07, A09, A10 and A11

**Audit date:** 23 December 2026  
**Branch:** `master`  
**Scope:** primary Gazette text review of the four amendment instruments and targeted source-image verification where the PDF text layer is defective. This is not a full PDF-to-Lean literal diff or a complete semantic certification.

## A07 — Act 61 of 2001 (Seventh Amendment)

The Gazette instrument's own title is *Constitution of the Republic of South Africa Second Amendment Act, 2001*. The Citation of Constitutional Laws Act 5 of 2005 replaces that title with *Seventh Amendment Act of 2001*. The replay's ordinal is therefore a later statutory short-title normalisation; the Gazette title remains part of source provenance.

The source text was checked against the ten replay effects. The central changes are correctly distinguished:
- sections 73, 77 and 120: national and provincial money-Bill introduction/classification/scope/procedure rules remain separate;
- section 163(b): organised local government procedures include consultation, NCOP participation and participation in the s 221(1)(c) list process;
- section 216: Treasury must enforce compliance with s 216(1) measures and may stop transfers for serious or persistent material breach; the provincial-transfer condition is separately constrained;
- section 217(3): the procurement-policy implementation framework becomes obligatory;
- section 221: the FFC is reduced/reconstituted to nine presidential appointees, with distinct Premiers' and organised local-government list routes;
- sections 226(4), 228(1)(b) and 230: provincial direct-charge/municipal-payment framework, bounded provincial surcharge authority, and provincial borrowing rules are kept distinct from municipal s 230A.

The split commencement is preserved: sections 1, 2, 3, 5, 6, 8, 9 and 10 commenced on 26 April 2002; sections 4 and 7 (ss 163 and 221) commenced on 1 December 2003. The delayed provisions must not be projected backwards into the earlier period.

## A09 — Act 21 of 2002 (Ninth Amendment)

The Gazette's short title is *Second Amendment Act, 2002*; the Citation of Constitutional Laws Act 5 of 2005 renames it the Ninth Amendment Act. The Gazette text confirms all three replay effects:

1. Section 61(2)(b) requires a provincial legislature whose composition changes through party-membership changes, mergers, subdivision or subdivision-and-merger to recalculate permanent/special delegate allocations under national legislation and appoint permanent delegates on party nominations within 30 days.
2. Section 62(3)(b) adds a distinct endpoint: a permanent delegate's term expires on the day before replacement appointments under s 61(2)(b)(ii) take effect.
3. Schedule 3 Part B item 3 retains the ordinary descending-vote allocation for equal surpluses, but adds a separate democratic-allocation route where a tied party arose from membership changes/subdivision and did not contest the last provincial election.

These provisions are historical after the Fourteenth Amendment removed the party-change provisions. They must not be treated as current floor-crossing authority.

## A10 — Act 2 of 2003 (Tenth Amendment)

The Gazette's original title is *Constitution of the Republic of South Africa Amendment Act, 2003*; the 2005 Citation of Constitutional Laws Act supplies the ordinal *Tenth Amendment Act of 2003*. The source review confirms the crucial separate schedule lineages:

- The existing municipal Schedule 6A (inserted by the Eighth Amendment) has item 9 deleted and is renumbered Schedule 6B.
- A new, separate national/provincial Schedule 6A is inserted after Schedule 6.
- Sections 46(1) and 105(1) become subject to the new national/provincial Schedule 6A; sections 47(3) and 106(3) add the conditional party-change exception.
- The new Schedule's 10% threshold applies to ordinary party changes and departing subdivisions, but not a merger simpliciter. Ordinary windows are 1–15 September in the second and fourth 365-day years after the relevant legislature election; written Speaker notices/confirmations, once-per-window limits, member-consent protections and the four-month party-registration consequence are separate conditions.
- The Act's consequential amendments address previous-Constitution Schedule 2 vacancy/party-name provisions, repeal Act 22 of 2002, and update statutory references to the municipal Schedule 6B.

The two Schedule 6A lineages must never be conflated: municipal Schedule 6A → Schedule 6B → Fifteenth Amendment repeal; national/provincial Schedule 6A → Fourteenth Amendment repeal. The replay preserves this distinction.

The official chronology records commencement on 20 March 2003. The Act's own section 10 makes commencement proclamation-dependent; retain the separately recorded official commencement source/chronology rather than infer the date from Gazette publication alone.

## A11 — Act 3 of 2003 (Eleventh Amendment)

The Gazette's title is *Second Amendment Act, 2003*; the Citation of Constitutional Laws Act 5 of 2005 renames it the Eleventh Amendment Act. The source review confirms the s 76(4)(b), s 100, s 103(1)(g) and s 139(1)–(8) effects.

**Important OCR correction:** the DOJ PDF text layer drops the leading digits in the NCOP disapproval period in s 100(2)(b), rendering it as “3 days”. The Gazette page image (page 4, Gazette pagination) clearly prints the deleted former “30” and inserted **“180 days”**. The consolidated Constitution also attributes the 180-day wording to section 2(c) of the Eleventh Amendment. The replay's 180-day statement is correct; the OCR text layer is not. The same page image confirms the separate s 139 controls: 28 days for the responsible Cabinet member, 180 days for NCOP approval/disapproval, and the distinct seven-day written-notice requirement for the specified intervention routes.

This is a concrete reason not to treat extracted PDF text as authoritative where the page image contradicts the OCR layer.

## Remaining work

- A07/A09/A10/A11 source summaries have been checked, but not every authored Lean predicate has been semantically tested against every actor, exception and temporal boundary.
- A07's delayed commencement and A10/A11 proclamation-based commencement records still require the full source instrument chain to be attached to the clause-level ledger.
- The A10 national/provincial Schedule 6A and municipal Schedule 6B models need a complete historical crosswalk against all later repeal/consequential instruments.
- Independent PDF extraction-to-Lean literal comparison remains outstanding. Page-image review is mandatory where OCR is corrupted.
- The 1,555 PARTIAL clause records remain a substantive audit backlog.

## Primary sources checked

- [Seventh Amendment Act 61 of 2001, Gazette 22932](https://www.justice.gov.za/legislation/acts/const7th-2001gg.pdf)
- [Ninth Amendment Act 21 of 2002, Gazette 23544](https://www.justice.gov.za/legislation/acts/const9th-2002gg.pdf)
- [Tenth Amendment Act 2 of 2003, Gazette 24597](https://www.justice.gov.za/legislation/acts/const10th-2003gg.pdf)
- [Eleventh Amendment Act 3 of 2003, Gazette 24744](https://justice.gov.za/legislation/acts/const11th-2003gg.pdf)
- [Citation of Constitutional Laws Act 5 of 2005](https://www.gov.za/documents/citation-constitutional-laws-act)
- [Consolidated Constitution, section 100 annotation](https://www.justice.gov.za/legislation/constitution/SAConstitution-web-eng.pdf)
- [Justice constitutional amendment chronology poster](https://www.justice.gov.za/constitution/docs/20years-comms-toolkit/20yearsConstitution-Amendments_poster.pdf)
