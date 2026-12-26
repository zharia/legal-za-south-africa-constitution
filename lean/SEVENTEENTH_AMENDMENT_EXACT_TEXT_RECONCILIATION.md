# Seventeenth Amendment — exact-text source-to-model reconciliation

**Audit date:** 23 December 2026  
**Instrument:** Constitution Seventeenth Amendment Act, 2012, Act 72 of 2013, Government Gazette 36128, 1 February 2013.  
**Official Act source:** https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf  
**Commencement instrument recorded in source manifest:** Proclamation R35 of 2013, Government Gazette 36774, 22 August 2013. The Department of Justice consolidated amendment table records commencement on 23 August 2013 under section 11 and Proclamation R35. The official proclamation PDF URL is retained in the manifest/replay; its binary was not independently opened in this tranche.

## Operative instruction map

The Act's sections 1–10 make eleven separately registered constitutional effects. Section 11 is the short-title and proclamation-based commencement provision.

| Act section | Official Gazette PDF page index / source lines | Constitutional target | Replay | Lean effect field |
|---|---|---|---|---|
| 1 | P1, lines 26–32 | Insert s 165(6): Chief Justice heads judiciary and exercises responsibility for norms and standards for judicial functions of all courts. | A17-01 | chiefJusticeHeadsJudiciaryAndSetsCourtNormsAndStandards |
| 2(a)–(b) | P1, lines 33–44 | Substitute s 166(c) and (e): High Court of South Africa, high court of appeal for similar-status courts, and other courts established/recognised by Act. | A17-02 | singleHighCourtOfSouthAfricaAndSimilarStatusAppealCourtsRecognised |
| 3(a) | P2, lines 52–68 | Substitute s 167(3): Constitutional Court is highest court of Republic; jurisdiction includes constitutional matters and other matters on leave meeting the stated arguable-point/general-public-importance threshold; final jurisdictional decision. | A17-03 | constitutionalCourtHighestCourtInAllMattersWithLeaveForOtherMatters |
| 3(b) | P2, lines 69–74 | Substitute s 167(5): final decision on constitutional validity of Acts, provincial Acts and presidential conduct; confirmation required for specified invalidity orders. | A17-04 | constitutionalCourtConfirmsSpecifiedInvalidityOrders |
| 4 | P2, lines 75–87 | Substitute s 168(3): Supreme Court of Appeal appeals, labour/competition qualification set by Act, connected appeal issues and statutory referrals. | A17-05 | supremeCourtOfAppealJurisdictionReframedAsAppealsAndStatutoryReferrals |
| 5 | P2–P3, lines 88–117 | Substitute s 169: High Court of South Africa jurisdiction; Divisions, seats and jurisdictional assignment determined by Act. | A17-06 | highCourtOfSouthAfricaDivisionsAndSeatsStatutorilyDetermined |
| 6 | P3, lines 118–125 | Substitute s 170: other courts decide matters assigned by Act; lower-status courts may not rule on constitutionality of legislation or presidential conduct. | A17-07 | lowerStatusCourtsCannotRuleOnLegislationOrPresidentialConductValidity |
| 7 | P3, lines 126–133 | Amend s 172(2)(a): specified invalidity orders by the Supreme Court of Appeal, High Court of South Africa or similar-status court require Constitutional Court confirmation. | A17-08 | specifiedInvalidityOrdersRequireConstitutionalCourtConfirmation |
| 8 | P3, lines 134–140 | Substitute s 173: inherent process-protection/regulation and common-law development power for the Constitutional Court, Supreme Court of Appeal and High Court of South Africa, taking interests of justice into account. | A17-09 | superiorCourtsRetainInherentProcessAndCommonLawPower |
| 9 | P3, lines 141–155 | Substitute s 175: acting Deputy Chief Justice and Constitutional Court judge appointments; separate appointment rule for acting judges of other courts. | A17-10 | actingDeputyChiefJusticeAndActingJudicialAppointmentsRegulated |
| 10 | P4, lines 167–174 | Substitute s 178(1)(k): Judge President of the relevant High Court Division and the Premier of the province concerned, or their designated alternates, for JSC matters relating to that Division. | A17-11 | judicialServiceCommissionProvincialMembershipTiedToHighCourtDivision |
| 11 | P4, lines 175–177 | Short title and commencement by presidential proclamation. | Instrument metadata | No separate constitutional text effect |

## Commencement

Section 11 provides for commencement on a date determined by presidential proclamation. The DOJ consolidated amendment table identifies Proclamation R35 in GG 36774 of 22 August 2013 and records 23 August 2013 as the commencement date. The date is also recorded in the source manifest and all A17 replay rows.

**Provenance qualification:** the Act Gazette PDF was opened and source spans checked. The commencement proclamation is identified by number, Gazette and operative date; the official proclamation URL is recorded, but its binary was not independently retrieved in this tranche. Do not treat the proclamation binary/hash requirement as closed.

## Lean coverage assessment

The existing Lean structure SeventeenthAmendmentJudicialRestructuring contains eleven separate propositions, one for each replay effect, and theorem seventeenth_amendment_judicial_restructuring_effects projects all eleven from its validity condition. This provides a complete structural index of the Act's eleven constitutional effects.

It is not a verbatim transcription of sections 165–178. In particular, the current structure compresses multi-part provisions (notably sections 166, 167, 168, 169 and 175) into summary predicates. The source-span table is therefore a traceability map, not proof of exact clause equality or of every qualification being represented.

## Verification checklist

- [x] Map all eleven replay effects A17-01–A17-11 to the Act's sections 1–10.
- [x] Record official Gazette page/source spans for every operative section.
- [x] Link every effect to the corresponding field in the existing Lean change-set structure.
- [x] Preserve section 11 as a separate commencement provision.
- [x] Record the R35/GG36774 commencement reference and 23 August 2013 date.
- [x] Verified the official DOJ Proclamation R35 PDF URL from the DOJ notice index and added it to the manifest. The previous URL was a 404 and has been replaced. The corrected binary's SHA-256 remains pending the dedicated hash run.
- [ ] Expand the compressed Lean predicates for sections 166, 167, 168, 169 and 175 where the source text contains distinct conditions.
- [x] Added `seventeenthAmendmentSourcePayloads` and theorem `seventeenth_amendment_exact_replacement_payloads` for the eleven distinct replacement/insertion payloads across Act sections 1–10 (section 3 contributes two payloads). The list retains the Gazette's square-bracketed deletion markers and internal line breaks; outer quotation delimiters and layout indentation are excluded.
- [ ] Independently compare the Lean payload register against extracted official PDF text and compute the Act/proclamation SHA-256 hashes.
- [ ] Compute and record the Act Gazette PDF SHA-256 hash.


## Fine-grained predicates for sections 166, 168, 169 and 175

Added `SeventeenthAmendmentSections166168169175`, with 23 separately exposed propositions, and theorem `seventeenth_amendment_sections166_168_169_175_conditions`.

| Act section | Official source spans | Separate conditions represented |
|---|---|---|
| 166 | Gazette PDF lines 35–40 | High Court of South Africa; statutory creation of a high court of appeal; appeal jurisdiction from similar-status courts; other courts established/recognised by Act; possible inclusion of similar-status and Magistrates' Courts. |
| 168(3) | lines 59–65 | Appeals from High Court/similar-status court; labour/competition exception to extent determined by Act; appeals only; connected issues; statutory referrals in defined circumstances. |
| 169 | lines 66–88 | Constitutional-matter jurisdiction and direct Constitutional Court exception; assignment to similar-status court; residual other matters; statutory Divisions; seats; jurisdiction allocation; Judge President; possible Deputy Judges President; other judges determined by national legislation. |
| 175 | lines 106–113 | Acting Deputy Chief Justice/Constitutional Court judge appointment for vacancy or absence; recommendation and concurrence; source pool for acting Deputy Chief Justice; other acting judges appointed after consultation with senior judge. |

These predicates increase clause-level traceability. They do not encode the complete legal meaning of each phrase or provide a verbatim string representation. In particular, “may” and “must”, exceptions, and cross-references still need literal source equality and further semantic checks. The source-span map is grounded in the official Act PDF: https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf.


## Literal source-payload register

The Lean source now carries an ordered list of eleven source payloads covering: section 165(6); section 166(c) and (e); section 167(3) and (5); section 168(3); section 169; section 170; section 172(2)(a); section 173; section 175; and section 178(1)(k). The list retains the amendment Gazette's square-bracketed deletion text and internal line breaks. The theorem `seventeenth_amendment_exact_replacement_payloads` proves that the ordered payload list equals its authored literal.

This is stronger than the earlier proposition-only representation, but it is not yet independent source verification: the literal list was authored from the official Gazette transcription, and a separate extraction comparison against the original PDF plus SHA-256 provenance remains required. Official Gazette source: https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf.


The official DOJ index lists the Seventeenth Amendment commencement as Proclamation R35, GG 36774, dated 22 August 2013, with commencement on 23 August 2013. The official binary URL now recorded is https://www.justice.gov.za/legislation/notices/2013/20130822-gg36774-nor35-const17th-commence.pdf. The prior manifest URL returned HTTP 404 and has been superseded.

## Section 169(2) source-transcription discrepancy — 26 December 2026

The pinned consolidated source transcription at en/08.md is preserved unchanged. It reads "one or two more seats in a Division" in paragraph (a), and "a seat with a Division" in paragraph (b). The enacted Constitution Seventeenth Amendment Act, 2012 (Act 72 of 2013), section 5, Government Gazette 36128, 1 February 2013, instead states "one or more seats in a Division" and "a seat within a Division" (official Gazette PDF, page 6). The enacted Act is the primary instrument for the substituted text. The DOJ consolidated Chapter 8 HTML/PDF repeats the conflicting transcription, so the repository records a source-transcription discrepancy rather than silently rewriting the pinned historical source.

The Section 169 formal model follows the enacted amendment wording: one or more seats per Division and jurisdiction assigned to a Division or a seat within a Division. It separately models the mandatory Judge President, the permission for one or more Deputy Judges President, and the statutorily determined number of other judges. The Deputy Judges President provision is permissive; the model does not require an appointment in every Division.

Primary source: https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf. Conflicting consolidated rendering: https://www.justice.gov.za/legislation/constitution/chp08.html.
