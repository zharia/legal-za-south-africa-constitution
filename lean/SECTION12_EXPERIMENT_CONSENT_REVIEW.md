# Section 12(2)(c) — informed consent and experimentation authority review

**Status:** initial source reconciliation and formal assessment implemented; clause remains `PARTIAL / HISTORICAL_SOURCE_ONLY`.

## 1. Constitutional rule

Section 12(2)(c) protects everyone against being subjected to medical or scientific experiments without their informed consent. Section 37(5) expressly identifies section 12(2)(c) as one of the protected non-derogable extents. The mapping is limited to this paragraph; it does not make all of section 12 non-derogable.

The constitutional predicate is represented by four distinct inputs:
- a living-person subject;
- a medical or scientific experiment;
- the person being subjected to that experiment; and
- absence of informed consent.

The model does not purport to resolve the complete judicial meaning of "medical or scientific experiments", the threshold for being "subjected to" an experiment, or every possible boundary case.

## 2. Distinguish experimentation from treatment

The constitutional text does not say that every medical treatment is an experiment. Sections 6–8 of the National Health Act regulate information, informed consent for health services and participation in treatment decisions. Those provisions are relevant to clinical consent but must not be imported wholesale as the definition of section 12(2)(c).

The model therefore permits a medical treatment event with no experiment predicate to remain outside the section 12(2)(c) prohibition, without expressing any conclusion about whether the treatment complies with sections 6–8, section 12(2)(b), the common law or other law.

## 3. National Health Act 61 of 2003

### Section 71

Section 71 applies to research or experimentation on a living person and provides that it may only be conducted in the prescribed manner and with written consent after the person has been informed of the objects of the research/experimentation and possible positive or negative consequences for their health.

### Section 11 experimental-purpose health services

The separate eight-entry `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` also records
section 11. Before a health establishment provides a health service for
experimental or research purposes, section 11 requires prior written
authorisation by the user, the responsible treating provider, the head of the
health establishment, and the relevant health research ethics committee or
authorised delegate. This multi-party authorisation is distinct from section
71's written consent of the person for research or experimentation on a
living person. The model records all four authorisations and the experimental-
purpose health-service condition separately; a theorem witness demonstrates
that this section 11 route does not itself satisfy section 71's personal
written-consent requirement.

The model records separately:
- written consent;
- disclosure of the objects;
- disclosure of possible positive health consequences;
- disclosure of possible negative health consequences; and
- compliance with the prescribed manner.

Section 71 also has distinct minor pathways:
- therapeutic research: best interests, prescribed conditions, parent/guardian consent and the minor's consent if capable of understanding;
- non-therapeutic research: prescribed conditions, Ministerial consent, parent/guardian consent and the minor's consent if capable, subject to statutory limits on Ministerial consent.

The current model records the existence of minor safeguards and the separate consent actors, but does not yet formalise every statutory condition or risk-benefit prohibition. No conclusion is drawn that a representative's consent invariably satisfies the constitutional phrase "their informed consent".

The South African Government's Act portal records sections 11 and 71 as commencing on 1 March 2012 under Proclamation 11 of 2012 (Gazette 35081). The commencement notice is an operative primary source, not merely a date inferred from the Act's portal summary.\n\nThe amendment trace was checked against both subsequent Acts identified by the official NHA portal:\n\n- **National Health Amendment Act 12 of 2013:** its operative amendments concern NHA sections 1, 21, 25 and 47 and the substitution of Chapter 10. Its sections 2 and 3 (the NHA sections 21 and 25 amendments) commenced on 1 September 2014; the remainder commenced on 2 September 2013. It does not amend sections 11 or 71.\n- **National Health Insurance Act 20 of 2023:** its Schedule includes amendments to the NHA, including section 1 and specified institutional/administrative provisions, but does not amend sections 11 or 71. Section 59 requires presidential proclamation for commencement, potentially on different dates. The official South African Government Act page currently labels commencement 'To be proclaimed'. It is therefore recorded here as enacted but uncommenced, not as operative amendment law.\n\nThis establishes a bounded conclusion: on the official instruments located for this review, no post-2003 amendment to the text of NHA sections 11 or 71 has been identified. It does **not** establish that the entire NHA has been consolidated or that no other relevant regulation, notice, delegated instrument or later proclamation exists. The 2003 Act copy remains the base text for these two sections, read with the 2012 commencement proclamation and the separate regulations/guidelines. The official government portal's Act page and the 2013 SAFLII consolidation are not, by themselves, a post-2023 consolidated NHA text.

## 4. Regulations relating to Research with Human Participants, GN R.719 (2014)

The Regulations:
- require health research involving human participants to follow national ethical guidelines at minimum;
- require appropriate consent processes and independent review by a registered health research ethics committee;
- require researchers to submit proposals for ethics approval before commencing where the Regulations apply;
- provide additional protections for vulnerable participants, minors, adults with decision-making incapacity and persons in dependent relationships;
- identify research information to be disclosed, including purpose, methods, alternatives, risks, expected benefits, freedom to decline or withdraw without penalty or reason, confidentiality, contact details, incentives, sponsor, conflicts and relevant approvals.

These are research-governance and consent-process requirements. Ethics committee approval is not participant consent; participant consent is not ethics committee approval. The Lean model makes that non-substitution explicit.

## 5. 2024 South African Ethics in Health Research Guidelines

The NHREC/NDoH 2024 third-edition v3.2 Guidelines are issued under section 72 of the NHA. The Department of Health describes them as establishing binding minimum norms and standards for health and health-related research involving human participants in South Africa.

The source register records the official landing page and version. The PDF's operative provisions have now been reviewed at sections 3.1.10, 3.1.10.1, 3.1.10.2, 3.2.2 and 3.2.5. Informed consent is described as a voluntary, information-based process rather than merely a signature; it may be ongoing and renegotiated as research develops. Participants should be told that they may decline without penalty and may withdraw without explanation or prejudice, subject to clear explanation where data/samples cannot later be withdrawn. REC-approved waivers and alternative formats are contemplated for specified circumstances. The Guidelines also require context-sensitive assessment of comprehension, communication, undue influence, minors and adults with factual decision-making incapacity.

**Statutory tension requiring resolution:** section 71 of the NHA says research or experimentation on a living person may only be conducted in the prescribed manner and with written consent. The 2024 Guidelines discuss REC-approved waivers of consent and alternative formats, including oral consent in justified cases, while acknowledging that the NHA requires written consent. The Guidelines cannot simply be assumed to amend or displace the Act. The legal scope of the waiver/format provisions in relation to s71-covered experimentation, and their effect under the constitutional guarantee, remains unresolved. The Lean model therefore records an REC waiver or alternative format separately; neither is treated as constitutional informed consent or as an automatic exception to s71.

## 6. Consent quality — modelling boundary

The Lean assessment records, independently:
- specificity to the experiment;
- voluntariness;
- participant understanding;
- assessment of capacity or any legally relevant representation route;
- disclosure of the objects;
- disclosure of possible positive health consequences; and
- disclosure of possible negative health consequences.

These are evidence dimensions for review, not a declaration of an exhaustive constitutional test. A signature alone does not prove comprehension, voluntariness or disclosure. Conversely, the model does not decide every legally permissible route where a participant cannot personally consent.

Further formalisation remains required for ongoing consent, withdrawal, therapeutic/non-therapeutic distinctions, data/specimen reuse, incidental findings, emergency/deferred consent, and capacity/representation. The Guidelines' version history must be tracked: v3.2 includes May 2026 changes, including removal of section 4.3.2 on heritable human genome editing pending further stakeholder engagement.

## 7. Authorities and legal currency

The current authority review is primarily statutory and regulatory. The ten-entry `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` records the NHA provisions, the 2013 amending Act, the enacted-but-uncommenced NHI Act and its targeted NHA Schedule effect, R.719 Regulations, 2024 Guidelines and three bounded case-law references. The register deliberately distinguishes authority types and limits the case-law entries: *Castell* concerns treatment disclosure; *Broude* expressly did not decide its correctness; *Oliver* did not decide a section 12(2)(c) merits claim.

No binding Constitutional Court test for the full scope of "medical or scientific experiments" or "informed consent" has been established by this initial review. That is an outstanding research task, not a premise silently filled by the model.

## 8. Source-reconciliation result (23 December 2026)\n\nThe targeted amendment/commencement trace is now recorded in the canonical ten-entry authority register. Sections 11 and 71 both commenced on 1 March 2012 under Proclamation 11 of 2012. The 2013 National Health Amendment Act did not amend either provision. The NHI Act 20 of 2023 contains future amendments to the NHA but its Schedule does not amend either section 11 or section 71; section 59 makes the Act commencement-proclamation dependent, and the official Government portal currently records it as 'To be proclaimed'.\n\n**Bounded result:** the source record supports continuing to model the original NHA text of ss 11 and 71 as operative for this review, subject to their regulations and later delegated instruments. It does not support calling the entire NHA fully consolidated or treating the NHI Act's future amendments as currently operative. The source gap is narrowed, not closed.\n\n## 9. Outstanding work

1. Obtain or reconstruct a fully consolidated NHA text with provision-level provenance. The targeted check found no amendment to ss 11 or 71 in Act 12 of 2013 or the uncommenced NHI Act Schedule, but this is not a complete Act-wide consolidation or proof that every relevant delegated instrument has been found.
2. Extract the full 2024 Guidelines provisions on consent, capacity, vulnerable participants, withdrawal, waiver and research with minors/adults lacking decision-making capacity.
3. Formalise the distinct section 71 therapeutic and non-therapeutic minor pathways, including the statutory limits on Ministerial consent.
4. Review binding and persuasive case law on experimentation, consent, bodily integrity, capacity, waiver and withdrawal.
5. Determine the legal boundary between clinical treatment, innovation, clinical trials, research, and medical/scientific experimentation without assuming they are coextensive.
6. Reconcile sections 8, 12(2)(b), 12(2)(c), 36 and 37(5), and the applicable statutory regimes.
7. Keep clause status `PARTIAL / HISTORICAL_SOURCE_ONLY` until source reconciliation, doctrine review and independent legal review are complete.
