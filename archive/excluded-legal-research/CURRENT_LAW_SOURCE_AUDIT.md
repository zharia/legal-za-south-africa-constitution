# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

This historical research artefact is preserved for provenance only. It is not an admissible source, active Lean module, ontology mapping, proof premise, CI input or completion criterion for the Constitution-only formalisation.

Original path: `lean/CURRENT_LAW_SOURCE_AUDIT.md`.

---

# Current-law source audit and consolidation limits

**Audit date:** 22 December 2026 (follow-up status reconciliation)  
**Purpose:** establish what the available official sources do and do not establish for a current-law baseline. This register is not a legal opinion.

## Executive finding

The Department of Justice's constitutional amendments index, marked **text as at 3 December 2026**, lists the Eighteenth Amendment Act 3 of 2023 as an enacted amendment and separately lists B13-2026 and B37-2026 as Bills. It is the best located official index for the instrument inventory and proposal status.

The Department's linked consolidated Constitution PDF (Act 108 of 1996) is not a current consolidated text for the Eighteenth Amendment. It records the Eighteenth Amendment in its commencement table as "a date to be proclaimed - see PENDLEX", and its section 6 text retains the pre-amendment language with notes that the substitutions await proclamation. This conflicts with the later official Proclamation 321 of 2026 and Erratum Notice 324 of 2026. The PDF's own download metadata dates it to 28 May 2025. It must therefore not be treated as a post-commencement consolidated text.

The Department's separate [Chapter 1 HTML page](https://www.justice.gov.za/legislation/constitution/chp01.html), retrieved on 22 December 2026, also still displays the pre-Eighteenth-Amendment eleven-language list in section 6(1) and the former separate "sign language" limb in section 6(5)(a). Although hosted on the official Justice site, that page is not synchronised with the later Act and commencement instruments. It must not be treated as the operative post-commencement wording for section 6. This is a further official-source discrepancy, not evidence that the Eighteenth Amendment failed to commence.

The Eighteenth Amendment Act was published in GG 49041 on 27 July 2023. Proclamation 321 was published in GG 54901 on 26 June 2026 and says the Act commences "with immediate effect". Erratum Notice 324, GG 54933, published 2 July 2026, supplies the omitted signature particulars and confirms signature at Pretoria on 26 March 2026. The DOJ Acts index records 26 March 2026. The primary documents establish both dates. The remaining uncertainty is the legal construction of "a date fixed by the President by proclamation in the Gazette": whether the operative date is the corrected signature date or Gazette publication. The model uses the amended section 6 text, which was operative no later than 26 June 2026, but does not encode a definitive historical commencement date.


## Follow-up status — 22 December 2026

The amendment replay now contains 101 effects across all eighteen enacted amendment Acts. This strengthens the historical change inventory but does not cure the consolidated-text limitation described above: the Department's linked consolidated PDF remains pre-commencement for the Eighteenth Amendment and must not be treated as current section 6 wording. The Lean model and replay use the amended twelve-language text while retaining the date discrepancy. The date is not conclusively resolved by the source audit; independent legal review is still required.

## Section 161 and the national municipal-privilege framework

Section 161 of the Constitution states that provincial legislation *may* provide privileges and immunities for Municipal Councils and their members, within the framework of national legislation. That constitutional authorisation must be read with section 28 of the Local Government: Municipal Structures Act 117 of 1998. Section 28(1) requires provincial legislation enacted in terms of section 161 to provide at least:

- councillors' freedom of speech in a Municipal Council and its committees, subject to the relevant Council's rules and orders under Constitution section 160(6);
- immunity from civil or criminal proceedings, arrest, imprisonment or damages for anything said in, produced before or submitted to the Council or its committees; and
- the same specified immunity for anything revealed as a result of such statements, productions or submissions.

Section 28(2) provides an interim default: until the contemplated provincial legislation has been enacted, those privileges apply to all Municipal Councils in the province concerned. Thus section 161 itself is permissive, but the national framework imposes minimum legislative requirements and prevents a protection gap pending provincial enactment.

The Constitutional Court's *Swartbooi* judgment treats the statutory privilege as applying to deliberations of the full Council in the course of its legitimate business, not only to legislative functions. *Dikoko* confirms the statutory wording's focus on Council and committee proceedings and leaves open whether protection extends to Council business outside those proceedings or to executive functions. The model must not silently resolve those open questions or treat the privilege as a general immunity for any councillor statement.

**Sources and currency limits**

- [Local Government: Municipal Structures Act 117 of 1998 — official South African Government Act page and original PDF](https://www.gov.za/documents/local-government-municipal-structures-act). The page records commencement on 1 February 1999.
- [Municipal Structures Act consolidated text, SAFlii (updated to 1 November 2022)](https://www.saflii.org/za/legis/consol_act/lgmsa1998425/). Section 28(1)–(2) contains the minimums and interim rule.
- [*Swartbooi and Others v Brink and Another (2)* [2003] ZACC 25](https://www3.saflii.org/za/cases/ZACC/2003/25.html), especially paragraphs 8–9 and 13–16.
- [*Dikoko v Mokhatla* [2006] ZACC 10](https://www3.saflii.org/za/cases/ZACC/2006/10.html), especially paragraphs 9–11, 32–41 and 50.

The available consolidated Act text is stated to be updated to 1 November 2022. The source comparison and Constitutional Court authorities establish the statutory framework and its interpretation, but do not establish a complete current inventory of provincial privilege Acts, their commencement and amendments, or whether every province has enacted legislation contemplated by section 28(1). Section 161 therefore remains historical-source-only for legal-currency purposes. The Lean model records the national minimum and interim fallback only; it does not determine the validity or application of a particular provincial provision.


## Section 161 — provincial enactment inventory (20 December 2026)

The first province-by-province source pass identifies two provincial enactments, but their currency evidence is unequal:

| Province | Identified legislation | Current verification |
|---|---|---|
| North West | North West Municipal Structures Act 3 of 2000, s 3 | Existence and section 3's municipal privilege effect are confirmed by *Dikoko* (2006). Act 4 of 2000 is listed as an amending Act, but its effect on section 3, commencement and the current consolidated text remain unverified. |
| Western Cape | Western Cape Privileges and Immunities of Councillors Act 7 of 2011, ss 2–4 | Assent, publication and commencement are recorded as 12–13 December 2011. The available version states that amendments published through 10 October 2025 are included. Official Gazette and amendment-by-amendment reconciliation remain outstanding. |
| Eastern Cape, Free State, Gauteng, KwaZulu-Natal, Limpopo, Mpumalanga, Northern Cape | No province-specific Act identified in this source pass | This is a research status, not a finding that no Act exists. For Free State, *Swartbooi* records non-commencement at the historical time of the 2000 resolutions only; it does not establish the current position. |

The North West source trail is *Dikoko v Mokhatla* [2006] ZACC 10, paragraphs 10–11 and 32, read with the provincial legislation index identifying Act 3 of 2000 and Act 4 of 2000. The judgment confirms that section 3 of the North West Act provided councillor speech and immunity protections corresponding to national section 28. The amendment's effect on section 3 has not been established.

A source-metadata discrepancy is recorded rather than silently normalised: the Western Cape Department of Local Government Annual Report 2023/24 lists the instrument as Act 2 of 2011, whereas the Act text, Gazette 6937 and the Provincial Legislature's 2018 Hansard identify it as Act 7 of 2011. The register follows the primary Act/Gazette identification and flags the annual-report reference as an apparent mis-citation requiring confirmation from the official Gazette record.

The Western Cape Act 7 of 2011 has a broader express scheme than the national minimum: section 2 addresses speech in council, committees, subcouncils and mayoral committees; section 3 addresses immunity, including protection connected with a councillor's dissent from specified decisions; section 4 regulates arrest and service of court documents in council precincts while relevant meetings are sitting. The 2024 Western Cape High Court judgment in *MEC for Local Government v Knysna Municipality* [2024] ZAWCHC 167 identifies sections 2 and 3 of the provincial Act and section 28 of the national Act. This is a High Court authority, not a Constitutional Court precedent.

The nine-province register is lean/SECTION161_PROVINCIAL_LEGISLATION.tsv; lean/scripts/check-section161-provincial-register.py validates one row per province and prevents an unverified search result from being reported as proof of non-enactment. The register deliberately distinguishes identified legislation and verified commencement; historical enactment evidence whose current status is unresolved; and provinces in which no enactment was identified during this review.

**Legal-currency conclusion:** the inventory is a source-reconciliation milestone, not a completed current-law opinion. In provinces where no provincial legislation has in fact been enacted, section 28(2) supplies the national statutory interim privileges. The present inventory does not yet establish that factual precondition province by province. Section 161 therefore remains HISTORICAL_SOURCE_ONLY.

Sources:
- [North West Municipal Structures Act 3 of 2000 — provincial legislation index](https://www.legalb.co.za/SAPROV/NW_Leg_Orig.htm) and [Act overview](https://www.legalb.co.za/SAPROV/NW/nw_2000_003_000-Ove-v20000726.html).
- [Dikoko v Mokhatla [2006] ZACC 10](https://www3.saflii.org/za/cases/ZACC/2006/10.html).
- [Western Cape Privileges and Immunities of Councillors Act 7 of 2011 — version metadata and text](https://media.lawlibrary.org.za/media/legislation/2399/source_file/13485ff57722378f/2011-7.pdf).
- [MEC for Local Government v Knysna Municipality [2024] ZAWCHC 167](https://www3.saflii.org/za/cases/ZAWCHC/2024/167.html).
- [Western Cape Department of Local Government Annual Report 2023/24](https://www.wcpp.gov.za/sites/default/files/DLG-%20Final%20Annual%20Report%202023-24.pdf).

## Source hierarchy and use

| Source | What it establishes | What it does not establish | Model treatment |
|---|---|---|---|
| Department of Justice Chapter 1 HTML page (retrieved 22 December 2026) | Provides an official online presentation of Chapter 1, sections 1–6. | Its section 6(1) and 6(5)(a) text still displays the pre-Eighteenth-Amendment eleven-language list and separate sign-language limb. | Historical/pre-amendment display only for section 6; not a current post-Eighteenth-Amendment consolidation. |
| Constitution, Act 108 of 1996, as amended through the Seventeenth Amendment (DOJ/Juta consolidated PDF, downloaded 28 May 2025) | Consolidated text and commencement history through the Seventeenth Amendment; section-by-section text and historical footnotes. | It does not incorporate the operative Eighteenth Amendment; its section 6 and PENDLEX note are stale after Proclamation 321/Erratum 324. | Historical consolidation baseline only; never the sole authority for current section 6. |
| Constitution Eighteenth Amendment Act 3 of 2023, GG 49041 | Exact amendments to section 6(1) and section 6(5)(a); commencement mechanism. | By itself, does not establish the later commencement date. | Primary amending text. |
| Proclamation 321 of 2026, GG 54901 | Presidential proclamation that the Eighteenth Amendment commences "with immediate effect"; Gazette publication 26 June 2026. | The published copy omitted signature particulars; it does not alone show the date of signature. | Primary commencement instrument, read with erratum. |
| Erratum Notice 324 of 2026, GG 54933 | Corrected signature particulars: Pretoria, 26 March 2026. | Does not expressly say that commencement operates retrospectively from signature. | Primary correction; signature date established, legal effect still requires construction. |
| DOJ amendments index (text as at 3 December 2026) | Inventory of enacted constitutional amendments and Bills then listed by Justice; lists B37-2026 as introduced 2 December 2026. | It is not itself a consolidated statutory text or proof that every linked text is up to date. | Status index, recheck before each release. |
| Official B37-2026 Bill | Proposed repeal of section 235 and its proposed commencement mechanism. | A Bill is not enacted law. | Not applied to the operative model unless enactment and commencement are verified. |
| Constitutional Court Library text | It expressly disclaims official-government status and says its text includes amendments only through the Seventeenth Amendment. | It is not a current post-Eighteenth-Amendment consolidation. | Historical cross-check only. |

## Required reconciliation protocol

1. Treat each enacted amendment Act and its commencement instrument as primary authority for the changes it makes.
2. Establish commencement provision by provision, preserving staggered commencement, delayed commencement, savings and transitional provisions.
3. Compare the result against the latest available consolidated text, but do not assume a consolidation is current merely because it is hosted by the Department of Justice.
4. Where the consolidation and later Gazette instruments conflict, record the conflict and use the enacted Act and commencement instrument, subject to unresolved questions of legal construction.
5. Keep Bills and draft Bills outside the operative model until enactment and commencement are established.
6. Preserve the original 1996/2005 source snapshot and record every post-baseline change in a separate amendment-to-model concordance.
7. Do not mark a Lean declaration current-law verified merely because it compiles or corresponds to a provision's historical wording.

## Official sources

- [Department of Justice — Amendments to the Constitution (text as at 3 December 2026)](https://justice.gov.za/constitution/amendments.html)
- [Department of Justice — Constitution Act 108 of 1996 consolidated PDF](https://www.justice.gov.za/legislation/acts/1996-108.pdf)
- [Department of Justice — Chapter 1 HTML page (pre-amendment section 6 wording as retrieved 22 December 2026)](https://www.justice.gov.za/legislation/constitution/chp01.html)
- [Constitution Eighteenth Amendment Act 3 of 2023, GG 49041](https://www.gov.za/sites/default/files/gcis_document/202307/49041-27-7-consteighteenthamendac32023.pdf)
- [Proclamation 321 of 2026 — commencement, GG 54901](https://www.gov.za/documents/notices/constitution-eighteenth-amendment-act-commencement-act-26-jun-2026)
- [Erratum Notice 324 of 2026, GG 54933](https://www.justice.gov.za/legislation/notices/notice_list.html)
- [Constitution Twenty-Fifth Amendment Bill B37-2026](https://justice.gov.za/legislation/bills/2026-B37-Constitution_25th_AB-PrivateMembersBill.pdf)
- [Constitutional Court Library — text and express disclaimer](https://www.concourt.org.za/index.php/about-us/the-constitution/the-text)

## Open work

- [ ] Complete the amendment-to-model concordance for every changed provision across all eighteen enacted instruments.
- [ ] Reconcile each affected Lean declaration against the relevant amending Act, commencement instrument, savings and transitional provisions.
- [ ] Establish a defensible legal conclusion on the Eighteenth Amendment commencement date, or retain the issue as explicitly unresolved after independent advice.
- [ ] Obtain a legally reviewed consolidated current-law source baseline; no located official consolidated PDF incorporates the Eighteenth Amendment.
- [ ] Recheck the Justice amendments index, Gazette and Parliament trackers immediately before any claim of current-law status.


## Section 161 provincial Gazette discovery and source-access audit (20 December 2026)

A second source pass tested whether the first inventory's seven NOT IDENTIFIED entries could be upgraded using open provincial-Gazette discovery sources. It did not establish any further provincial councillor-privilege enactment, and it does not establish that none exists.

- The South African Government's section 161 page confirms the constitutional provision; the Department of Public Service and Administration-hosted Municipal Structures Act consolidation reproduces section 28(1)–(2), including the province-specific interim fallback. These national sources establish the framework, not the enactment status of any province.
- SAFLII exposes a public index linking the provincial Gazette collections for all nine provinces. The index is a useful discovery route, but the search undertaken here did not exhaust the underlying provincial collections or verify every Gazette year and issue. It is therefore not a negative-evidence source.
- University law-library guides identify Sabinet's South African Provincial Gazettes (1995 onward) and Provincial Legislation collections as comprehensive searchable resources, including point-in-time legislation and linked Gazette material. Those are subscription databases; access to the full search corpus was not available in this review. The absence of results from ordinary open-web searches cannot substitute for that corpus search.
- The Western Cape Government maintains an official provincial-Gazette archive page with year/month groupings, including 2011. The exact official Gazette 6937 issue PDF was not retrieved in this pass. The Act's publication, assent and commencement particulars remain corroborated by the accessible Act text/version metadata, not upgraded to a direct official-Gazette citation.
- The North West original Act, Act 4 of 2000 and commencement notices remain unresolved. No official North West Gazette issue was located that could establish the exact publication or commencement chain.

**Register consequence:** the seven provinces remain `NOT_IDENTIFIED_IN_REVIEW`; North West remains historical enactment/current status unverified; Western Cape remains commencement verified with amendment-history reconciliation open. No province is classified as having no provincial Act. The interim operation of section 28(2) is consequently not assigned to any province on this evidence.

**Next evidential step:** search the province-specific Gazette collections in SAFLII and, where necessary, Sabinet Provincial Gazettes/Provincial Legislation; then obtain the primary Gazette PDFs and commencement instruments for every candidate Act. For Western Cape, retrieve Gazette 6937 and all amendments; for North West, retrieve the original Act, Act 4 of 2000 and commencement/repeal instruments. Until then Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY.

Sources:
- [South African Government — Constitution section 161](https://www.gov.za/documents/constitution/constitution-republic-south-africa-1996-chapter-7-local-government-07-feb)
- [Municipal Structures Act, section 28, DPSA-hosted consolidated PDF](https://www.dpsa.gov.za/ethicsofficerguide/resources/lg/Municipal%20Structures%20Act_up%20to%20Nov2022.pdf)
- [SAFLII — South African provincial Gazette index](https://www3.saflii.org/content/south-africa-index.html)
- [Sabinet — South African Provincial Gazettes and Provincial Legislation collections](https://discover.sabinet.co.za/products/provinciallegislation)
- [Western Cape Government — Provincial Government Gazette archive](https://www.westerncape.gov.za/department-premier/documents?folder=9784&media_category=9651)
- [University of KwaZulu-Natal law library guide — provincial Gazette research routes](https://libguides.ukzn.ac.za/c.php?g=771123&p=5531321)


## Section 161 provincial enactments — third source pass (20 December 2026)

This pass materially changes the provincial inventory. In addition to North West and Western Cape, primary Gazette or judicially corroborated evidence now identifies **Gauteng, Free State and Northern Cape** enactments. The prior statement that seven provinces remained unlocated is superseded: only Eastern Cape, KwaZulu-Natal, Limpopo and Mpumalanga remain NOT_IDENTIFIED_IN_REVIEW.

### Gauteng — Act 1 of 2002

Gauteng Provincial Gazette Extraordinary, Vol. 8 No. 90, dated 8 April 2002, publishes the **Privileges and Immunities of Councillors Act, 2002 (Act 1 of 2002)** under Premier's Notice No. 7. The Gazette records assent on 28 March 2002. Section 2(1) provides freedom of speech in council and committee meetings. Section 2(2) provides immunity for statements, material submitted and revelations, and also for lawful acts done under council authority. The Act additionally excludes protection for unlawful acts (s 2(3)); provides an exoneration mechanism for a councillor whose dissent is recorded in specified ultra vires/illegal matters (s 2(4)); regulates arrest and service of court documents during sittings and creates an offence (ss 2(5)–(6)); and protects specified confidential information (s 2(7)). No separate delayed commencement clause appears in the published Act; the constitutional publication rule in section 123 is relevant. Current amendments, repeal and consolidation remain unverified.

### Free State — Act 2 of 2002

The official Free State Provincial Gazette No. 50, dated 2 August 2002, publishes the **Free State Privileges and Immunities of Municipal Councillors Act, 2002 (Act 2 of 2002)**. Section 2 provides speech and immunity protections but expressly qualifies them by a public-interest requirement. *Swartbooi and Others v Brink and Another (2)* [2003] ZACC 25, para 9 footnote 7, records that the Act was published and came into effect on 2 August 2002; the Court also records that it was not yet in force when the 2001 council resolutions before it were adopted. This resolves the historical timing question, but not the Act's present amendment/repeal status. The public-interest limitation is a material textual departure from the unqualified minimum wording in Municipal Structures Act s 28(1), and requires a focused compatibility analysis; no conclusion on validity is made here.

### Northern Cape — Act 7 of 2000

LegalB's Northern Cape original-legislation index lists **Act 7 of 2000**, titled *Northern Cape Determination of Types of Municipalities and Regulation of Privileges and Immunities of Council Members Act*. The 2016 Constitutional Court heads of argument in *Democratic Alliance v Speaker of the National Assembly* independently identifies this enactment among provincial municipal-councillor privilege laws. A UFS-hosted reproduction of Northern Cape Provincial Gazette Extraordinary No. 555, dated 22 September 2000, contains a definition referring to the same Act but uses a variant title (“…Regulation of Privileges and Immunities of Municipal Council Members Act”). That Gazette is not the Act's complete text. The precise official title, privilege provisions, publication/commencement instrument and current status therefore remain open. This is a positive enactment identification, not a completed source verification.

### Revised province inventory

- Positively identified: Free State, Gauteng, Northern Cape, North West and Western Cape.
- Not identified in this review: Eastern Cape, KwaZulu-Natal, Limpopo and Mpumalanga. This remains a bounded search finding, not proof of non-enactment.
- North West Act 3 of 2000 and its Act 4 of 2000 amendment/current status remain unresolved.
- Western Cape Act 7 of 2011 commencement remains supported by available Act/version metadata; Gazette 6937 and the full amendment chain still require primary-source reconciliation.

### Section 28(2) consequence

For Free State, the Constitutional Court supplies a clear historical transition: the national s 28(2) fallback applied to the 2001 events because the Free State Act had not yet commenced, and the provincial Act came into effect on 2 August 2002. For Gauteng and Northern Cape, the enactments are now identified, but the exact commencement and current survival/repeal status still require verification. The same current-status qualification remains for North West and Western Cape. No province-by-province present-day conclusion about the operation of s 28(2) is made. The four unlocated provinces cannot be treated as provinces in which no Act has been enacted.

Sources:
- [Gauteng Provincial Gazette Extraordinary No. 90, 8 April 2002, Act 1 of 2002](https://archive.opengazettes.org.za/archive/ZA-GT/2002/provincial-gazette-ZA-GT-vol-8-no-90-dated-2002-04-08.pdf).
- [Free State Provincial Gazette No. 50, 2 August 2002, Act 2 of 2002](https://www.fsonline.fs.gov.za/wp-content/uploads/2025/02/Free-State-Privileges-and-Immunities-of-Municipal-Councillors-Act-No-2-of-2002.pdf).
- [Swartbooi [2003] ZACC 25](https://www3.saflii.org/za/cases/ZACC/2003/25.html).
- [Northern Cape original legislation index](https://www.legalb.co.za/SAPROV/NC_Leg_Orig.htm).
- [Democratic Alliance v Speaker — Constitutional Court heads of argument (2016)](https://www.saflii.org/za/cases/ZACC/2016/8hoa.pdf).
- [Northern Cape Provincial Gazette Extraordinary No. 555, 22 September 2000 (UFS-hosted reproduction)](https://scholar.ufs.ac.za/server/api/core/bitstreams/787918b1-ec2c-4b33-83f4-4b5eb107595e/content).
- [Municipal Structures Act, section 28](https://www.gov.za/sites/default/files/gcis_document/201409/a117-980.pdf#page=17).

**Classification:** this is a significant improvement in enactment identification, not a legal-currency closure. Section 161 remains PARTIAL / HISTORICAL_SOURCE_ONLY pending primary-text, commencement, amendment/repeal and compatibility review.


## Screening municipal by-laws from province-wide section 161 enactments (20 December 2026)

A further Gazette check screened apparent privileges-and-immunities hits in Eastern Cape and KwaZulu-Natal. Neither hit establishes a province-wide provincial Act under section 161:

- **Eastern Cape:** Provincial Gazette Extraordinary No. 3328 (22 January 2015) publishes amended rules and procedures by-laws of the Municipality of Port St Johns under a Local Authority Notice. The by-law's s 85 concerns privileges and immunities, and its text preserves protections under Municipal Structures Act s 28. This is municipal subordinate legislation, not an Eastern Cape provincial Act. It cannot be used to mark the province as having enacted section 161 legislation.
- **KwaZulu-Natal:** Provincial Gazette Extraordinary No. 894 (12 February 2013) publishes a Greater Kokstad Municipality by-law on powers, privileges and immunities of the Municipal Council. The Gazette contents classify it as a municipal notice; it is not a province-wide provincial Act. The appearance of this document in the provincial Gazette archive is therefore a false positive for the present inventory question.
- A 2020 KwaZulu-Natal Gazette result also contains councillor privilege language, but it concerns a municipal meeting procedure context and does not on its own establish provincial legislation.

These examples illustrate why a Gazette keyword match is not enough: the issuer and legal form must be classified. The Eastern Cape and KwaZulu-Natal rows remain NOT_IDENTIFIED_IN_REVIEW. Limpopo and Mpumalanga also remain NOT_IDENTIFIED_IN_REVIEW; no province-wide Act was positively located in this pass. This is not a finding of non-enactment in any of the four provinces.

Sources:
- [Eastern Cape Provincial Gazette Extraordinary No. 3328 — Port St Johns municipal rules by-law](https://www.saflii.org/za/gaz/ZAECPrGaz/2015/6.pdf).
- [KwaZulu-Natal Provincial Gazette Extraordinary No. 894 — Greater Kokstad municipal notices and by-law](https://archive.opengazettes.org.za/archive/ZA-NL/2013/provincial-gazette-ZA-NL-vol-7-no-894-dated-2013-02-12.pdf).

**Register consequence:** five provincial enactments identified; four remain unlocated in the present review. No section 28(2) fallback conclusion is made for the four unlocated provinces because the search is not exhaustive.


## Section 22 — National Health Act certificate-of-need provisions (23 December 2026)

The Constitutional Court's final judgment in *Solidarity Trade Union and Others v Minister of Health and Others* [2026] ZACC 19 (CCT 240/24), delivered 18 May 2026, confirms the order declaring sections 36–40 of the National Health Act 61 of 2003 inconsistent with the Constitution and invalid, and severs those provisions from the Act. The order is operative; the former certificate-of-need scheme in those sections must not be modelled as a current statutory power or obligation.

The judgment records that the impugned provisions had not been brought into operation when the Court decided the confirmation application, and that the earlier attempted proclamation had been set aside in *South African Dental Association*. The invalidity order is nevertheless final and removes sections 36–40 from the Act. The remaining provisions of the NHA are not invalidated by this order. Nor does the order resolve the constitutionality or current status of unrelated health-profession registration, facility licensing, accreditation or other occupational regulation under separate statutory provisions.

**Primary sources:**
- [Constitutional Court case record and final judgment — CCT 240/24, [2026] ZACC 19](https://collections.concourt.org.za/items/b6bf4a37-d645-4515-ae57-8e787fc02667)
- [Judgment text, SAFLII](https://www.saflii.org/za/cases/ZACC/2026/19.html)
- [Parliament's contemporaneous confirmation of the order](https://www.parliament.gov.za/press-releases/media-statement-committee-health-notes-constitutional-court-judgment-national-health-act-provisions)

**Audit limit:** this is a bounded status correction for NHA sections 36–40, not a full consolidated-text audit of the National Health Act or all legislation regulating health occupations. Each other occupational regime requires separate examination of its enabling text, amendments, commencement, regulations, decision-making powers, rationality, rights impact and section 36 implications.


## Section 22 — Health Professions Act statutory-regime screening (23 December 2026)

A bounded HPA screening is now documented in `SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and `SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`.

The HPA's original commencement date is not yet reconciled: the official gov.za landing page labels 16 October 1974, while the reproduced consolidated Act identifies Proc R52 / GG4594 / 21 February 1975. Retrieve the original proclamation before assigning a definitive date. A separate metadata discrepancy exists for the Health Professions Amendment Act 29 of 2007: Proclamation 30 of 2008 / GG31252 determines 1 August 2008 for sections 1–13, 15, 17–29 and 31–58, while the gov.za landing page says 1 August 2018. The proclamation is treated as primary commencement evidence; the landing-page error remains logged.

The NHI Act 20 of 2023 Schedule would amend HPA s 53. Section 59 makes commencement proclamation-dependent, and the official gov.za record currently says “To be proclaimed”. The HPA s 53 Schedule substitutions are therefore pending commencement on the evidence presently located, not part of the operative HPA text in this audit.

The 2026 official notice index identifies new HPA subordinate instruments affecting biokinetics scope, medical laboratory scientist qualifications, professional-board constitution and disciplinary fines. Their complete Gazette texts and amendment/repeal histories remain to be individually reconciled. This screening does not establish the constitutionality or current validity of every HPA registration or scope restriction.


**HPA commencement correction:** Proclamation R52 of 1975, Government Gazette 4594 (21 February 1975), has now been located. It brings the Health Professions Act 56 of 1974 into operation on publication. The 16 October 1974 date on the gov.za Act landing page is the original Act publication date in Gazette 4445, not commencement. The commencement is therefore reconciled; the full amendment and subordinate-instrument audit remains open. Primary Gazette reproduction: https://www.lac.org.na/laws/GGsa/rsagg4594.pdf.


## NHI Act 20 of 2023 — post-judgment commencement status (23 December 2026)

The Constitutional Court dismissed the public-participation challenges in *Board of Healthcare Funders NPC v Speaker of the National Assembly; Premier of the Western Cape Government v Chairperson of the NCOP* [2026] ZACC 44 on 27 November 2026. The decision concerns the legislative participation process under Constitution ss 59(1)(a), 72(1)(a) and 118(1)(a); it does not itself commence the NHI Act and does not decide the substantive constitutionality of the NHI scheme or its occupational-regulation amendments. The judgment records that the Act had not been put into operation.

Section 59 of the NHI Act continues to require a presidential proclamation. The official gov.za Act page continues to state “To be proclaimed”. No commencement proclamation was located in this review. The Schedule amendments to HPA s 53 and Allied Health Professions Act s 38A are therefore not treated as operative as at 23 December 2026. This status must be rechecked against the Gazette before any later-date legal application.

Sources: [2026] ZACC 44 (https://www3.saflii.org/za/cases/ZACC/2026/44.html); [official NHI Act page](https://www.gov.za/documents/acts/national-health-insurance-act-20-2023-english-afrikaans-16-may-2024); [Presidency statement, 24 February 2026](https://www.gov.za/news/media-statements/presidency-national-health-insurance-act-litigation-24-feb-2026).
