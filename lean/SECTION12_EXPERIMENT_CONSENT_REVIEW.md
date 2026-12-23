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

The separate eighteen-entry `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` also records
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

The Lean record now separately formalises both statutory pathways and all five s 71(3)(b) ministerial refusal constraints. It distinguishes the fact of ministerial consent from the validity of the Minister's or delegate's authority; the latter remains an externally evidenced input. No conclusion is drawn that a representative's consent invariably satisfies the constitutional phrase "their informed consent".

The South African Government's Act portal records sections 11 and 71 as commencing on 1 March 2012 under Proclamation 11 of 2012 (Gazette 35081). The commencement notice is an operative primary source, not merely a date inferred from the Act's portal summary.

The amendment trace was checked against both subsequent Acts identified by the official NHA portal:

- **National Health Amendment Act 12 of 2013:** its operative amendments concern NHA sections 1, 21, 25 and 47 and the substitution of Chapter 10. Its sections 2 and 3 (the NHA sections 21 and 25 amendments) commenced on 1 September 2014; the remainder commenced on 2 September 2013. It does not amend sections 11 or 71.
- **National Health Insurance Act 20 of 2023:** its Schedule includes amendments to the NHA, including section 1 and specified institutional/administrative provisions, but does not amend sections 11 or 71. Section 59 requires presidential proclamation for commencement, potentially on different dates. The official South African Government Act page currently labels commencement 'To be proclaimed'. It is therefore recorded here as enacted but uncommenced, not as operative amendment law.

This establishes a bounded conclusion: on the official instruments located for this review, no post-2003 amendment to the text of NHA sections 11 or 71 has been identified. It does **not** establish that the entire NHA has been consolidated or that no other relevant regulation, notice, delegated instrument or later proclamation exists. The 2003 Act copy remains the base text for these two sections, read with the 2012 commencement proclamation and the separate regulations/guidelines. The official government portal's Act page and the 2013 SAFLII consolidation are not, by themselves, a post-2023 consolidated NHA text.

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

Further formalisation remains required for ongoing consent, withdrawal, data/specimen reuse, incidental findings, emergency/deferred consent, and capacity/representation. The distinct statutory therapeutic and non-therapeutic minor pathways are now separately modelled in Lean; their legal application and the guideline/statute tensions remain under review. The Guidelines' version history must be tracked: v3.2 includes May 2026 changes, including removal of section 4.3.2 on heritable human genome editing pending further stakeholder engagement.

## 7. Minor research: statutory pathways and guidance tensions

### 7.1 National Health Act section 71

Section 71(2) and section 71(3) create materially different pathways:

- **Therapeutic research (s 71(2)):** the research must be in the minor's best interests, conducted in the prescribed manner, have parent/guardian consent, and—if the minor is capable of understanding—the minor's consent.
- **Non-therapeutic research (s 71(3)(a)):** the research must be conducted in the prescribed manner and have ministerial consent, parent/guardian consent and—if the minor is capable of understanding—the minor's consent.
- **Ministerial limits (s 71(3)(b)):** the Minister may not consent where the objectives can be achieved with adults; the research is not likely to improve scientific understanding of the minor's condition to the extent of significant benefit to the minor or other minors; the reasons for consent are contrary to public policy; the research poses significant risk; or some risk exists without potential benefit significantly outweighing it.

The statutory text uses the word "consent" for the minor where capable. The 2024 Guidelines note that, generally, a minor provides assent unless a statutory exception applies. This terminology difference is recorded rather than silently harmonised.

### 7.2 GN R.719 and ministerial delegation

The 2014 Regulations define therapeutic research by the prospect of direct benefit to the participant and non-therapeutic research by the absence of direct benefit to that participant coupled with the prospect of generalisable knowledge. Regulation 4.1 provides a separate additional gate: adults must be inappropriate participants, and the research must fit one of three risk routes—no more than minimal risk; greater than minimal risk with a prospect of direct benefit; or a minor increase over minimal risk without direct benefit but with anticipated generalisable knowledge about the condition under study. This regulatory eligibility assessment does not itself grant ministerial consent or satisfy the participant/parental consent requirements in s 71. Regulation 7 requires ministerial consent under s 71(3)(a)(ii), or consent from a delegated authority under s 92(a), for non-therapeutic research with minors. The protocol is first reviewed by a registered HREC; the minister/delegate then considers the additional ministerial-consent application. The Regulations commenced on publication, 19 September 2014.

The official NHREC **2015 Operational Guidelines for Ministerial Consent** state that the Minister delegated the power to RECs that passed the audit and achieved full NHREC registration, with further REC delegations to be communicated as registration was achieved. They say therapeutic minor research does not require this additional ministerial review. A primary instrument has now been located: the one-page Minister of Health letter hosted by the South African Medical Research Council, addressed to the MRC Ethics Committee chairperson (REC reference REC-050809-22-RA Level 02), delegates the s 71(3)(a)(ii) power under s 92(a)(ii), conditional on s 73 NHREC registration and adherence to NHREC research-ethics norms and standards. The handwritten date appears to read 7 October 2014 and is recorded provisionally. The SAMRC guideline page independently describes the delegation and its conditions. This closes the instrument gap for the named MRC Ethics Committee only. It does not establish that every NHREC-registered REC holds delegated authority, nor does it prove the MRC committee's continuing compliance, continuing delegation, or absence of later variation or revocation. The NHREC list dated 23 October 2026 identifies SAMRC-HREC as Registered, providing current evidence of the registration condition at that date. It does not establish compliance with every delegation condition, that the delegation remains in force, or that it has not been varied or revoked. The 2015 document itself refers to law reform of s 71 as a medium-term objective; it is not an amendment.

### 7.3 2024 Guidelines: independent minor choice

The 2024 Guidelines distinguish parental permission from the minor's own factual choice. Section 3.2.2.2 says parental/guardian permission is sought for the child to be approached, but the factual decision whether to participate belongs to the child; a child who declines cannot be overridden by a parent. Section 3.2.2.4 contemplates REC-approved independent choice in special circumstances, especially sensitive contexts, and identifies older adolescents (especially 16 years and older) as a particularly relevant group. It says generally only minimal-risk research is suitable. Those qualifiers ("especially" and "generally") are not categorical age and risk thresholds. The application must evidence community-stakeholder engagement and support; the REC considers the ethical justification and evidence and is not obliged to grant the requested waiver. If it accepts the justification and community support, it may waive written parental permission and must document the process. The Lean record now keeps older-adolescent status and minimal-risk status as contextual factors, rather than hard prerequisites, while preserving special circumstances, community engagement/evidence, REC approval, waiver and documentation as distinct propositions. A separate theorem establishes that a supported request does not guarantee REC approval.

**Unresolved statutory tension:** sections 71(2)(c) and 71(3)(a)(iii) expressly require parent/guardian consent; where the minor can understand, the adjacent provisions also require the minor's consent. The Guidelines' independent-choice route and parental-permission waiver cannot simply be treated as an implied amendment or automatic exception to those statutory requirements. The legal source and scope of any exception under the Act must be established. The Lean model records independent choice/REC waiver separately and does not treat either as satisfying the statutory parent/guardian-consent field.

The same discipline applies to the 2024 Guidelines' general waiver and alternative-format provisions: they expressly acknowledge that the NHA requires written consent. A REC decision to approve oral consent or a waiver is not, without further legal analysis, proof that the statutory s 71 written-consent condition has been displaced.

### 7.4 Children's Act interface — bounded result

The Children's Act 38 of 2005 must be considered, but its health-consent provisions must not be imported wholesale into research law:

- Section 129 regulates consent to medical treatment and surgical operations. Its child-self-consent route uses an age-over-12 threshold plus sufficient maturity and mental capacity to understand the treatment implications; other subsections provide parent/guardian, emergency, Minister and court routes.
- Sections 130 and 134 provide separate rules for HIV testing and access to contraceptives. They are specific statutory pathways, not a general rule authorising independent minor consent to research.
- Section 71(1) of the National Health Act expressly begins with a notwithstanding-any-other-law clause and specifically governs research or experimentation on a living person. On the sources reviewed, the Children's Act treatment-consent provisions do not themselves supply an exception to the NHA's research-specific consent requirements.
- The age-over-12 rule in Children's Act s 129 is therefore not silently imported into the NHA s 71 research model. The latter's own capable-of-understanding condition remains a separate statutory input.
- **Section 9 (best interests paramount):** the current Department of Justice-hosted consolidated text reproduces the section without an amendment annotation and records commencement on 1 July 2007. The section imposes a paramount best-interests standard in matters concerning care, protection and well-being; it is not framed as a consent mechanism.
- **Section 31 (major decisions):** the same consolidated text reproduces the section without an amendment annotation and records commencement on 1 July 2007. Under s 31(1), a holder of parental responsibilities and rights must give due consideration to the child's views and wishes, taking age, maturity and development into account, before specified major decisions. Section 31(1)(b)(iv) expressly includes a decision likely significantly to change, or adversely affect, the child's health or general well-being. This is a child-participation constraint on the decision-maker; it does not on its face transfer the legal power to consent to the child or replace the specific NHA s 71 requirements.
- **Amendment trace:** the Department of Justice consolidated text's amendment table identifies the amending instruments and commencement dates through 28 May 2025. Its section-specific text marks amendments where they occur (for example s 24 and s 45), but carries no amendment note under ss 9 or 31. The 2022 Amendment Act's own section numbers must not be confused with the corresponding section numbers of the principal Act. On this bounded source review, no amendment to principal Act ss 9 or 31 is identified in the listed commenced instruments. This is a source-reconciliation finding, not a claim that either provision supplies an independent research-consent exception.
- Sections 9 and 31 therefore remain relevant contextual duties in the s 71 analysis; neither is treated as a substitute for the express NHA consent gates.

The provision-level reading is checked against the Department of Justice's current-hosted Act PDF, which reproduces s 129 in the consolidated text, and against the official amendment/commencement record. The Government portal lists Children's Amendment Act 17 of 2022 among the amendments. Its two commencement tranches are now verified: Proclamation 142 of 2023 brought sections 1, 2, 3, 6, 7, 8(a)–(d), 9, 10, 13 and 14 into force on 8 November 2023; Proclamation 263 of 2025 brought sections 4, 5, 8(e), 11 and 12 into force on 28 May 2025. Neither tranche amends Children’s Act s 129. This narrows the 2022-amendment concern for the s 129 treatment-consent rule. It does not establish that every relevant provision (including ss 9 and 31) has been reconciled against every earlier amending instrument, nor does the presence of a current-hosted PDF alone substitute for an instrument-level amendment trace. HC-006 remains bounded source review, not a legal conclusion that the Children’s Act supplies a research-consent exception.

### 7.5 Bounded modelling result

The Lean module contains a separate Section71MinorResearchSafeguards record for the two statutory pathways and the five ministerial non-consent restrictions, plus Section71RegulationMinorResearchEligibility for the distinct R.719 reg 4.1 risk routes. The non-therapeutic pathway separately requires a recorded valid-authority condition, so the existence of a consent decision cannot itself prove that the decision-maker held delegated power. It includes theorem boundary checks for the parent/minor consent gates, adult-alternative/significant-risk bars, the regulatory adult-participant and condition-knowledge gates, and the non-substitution of reg 4.1 eligibility for ministerial consent. A separate Section71MinorGuidelineDeparture record prevents independent minor choice or a parental-permission waiver from being silently conflated with statutory consent. Older-adolescent status (especially 16+) and minimal-risk status are recorded as contextual factors, not categorical gates, because the Guidelines say "especially" and "generally". The request predicate requires special circumstances and evidenced community engagement/support; REC approval and documentation remain separate. One theorem shows that a written-permission waiver can coexist with parental consent; a second countermodel shows that a recorded REC-approved independent-choice route can coexist with the statutory parent/guardian-consent field being unsatisfied while the capable minor's own consent is present. These are non-implication results, not a conclusion that the guideline route is lawful or unlawful under s 71. These are structural tests of the recorded requirements, not factual determinations or a complete interpretation of the Children’s Act, POPIA, s 92 delegation law, or all research regulations.

### 7.6 Regulation 4.1 is an independent eligibility gate

The three R.719 reg 4.1 risk routes are now represented separately from s 71's minor consent pathways. The regulatory test requires adults to be inappropriate participants plus one permitted risk route. A protocol satisfying reg 4.1 does not thereby acquire ministerial consent under s 71(3)(a)(ii), nor does it satisfy parent/guardian or capable-minor consent. The potential interpretive relationship between reg 4.1(d)'s generalisable-knowledge route and s 71(3)(b)(ii)'s significant-benefit wording remains open; the model records both without treating one as a gloss on the other.

### 7.7 POPIA: child data and special personal information

The POPIA interface requires a further distinction between permission to participate in research and lawful processing of the participant's information.

- Section 34 generally prohibits processing personal information concerning a child, subject to section 35. Section 35(1)(d) contains a specific historical/statistical/research route where the purpose serves a public interest and processing is necessary, or where asking for consent is impossible or disproportionate and sufficient privacy guarantees are provided.
- POPIA separately regulates personal information concerning a child under sections 34–35. A child's information is not automatically 'special personal information' merely because the data subject is a child. Health information is separately a special personal-information category under section 26(a). Where a child's information also falls within a section 26 special category, section 4(5) requires both the section 27 and section 35 regimes to apply. Section 27(1)(d) contains a parallel research-purpose authorisation with the public-interest/necessity or disproportionate-consent/safeguards alternatives. The 2024 Guidelines' parenthetical description of all minors' personal information as 'special personal information' is therefore imprecise as a statement of the Act's categories; the statutory text controls.
- The section 4(5) route is not satisfied merely by showing that section 35(1)(d) applies. The responsible party must also satisfy the applicable section 27 regime. The ordinary Chapter 3 lawful-processing conditions remain relevant, subject to the Act's provisions.
- Sections 27(2) and 35(2) provide separate Information Regulator authorisation routes. Each requires an application by the responsible party, public interest, appropriate safeguards and an authorisation by notice in the Gazette; ss 27(3) and 35(3) permit reasonable conditions. The Lean model now represents these routes independently and requires compliance with conditions where imposed. For child special personal information, the s 4(5) composition now permits either the general research route or the Regulator-authorisation route for each of ss 27 and 35, but still requires both statutory regimes. The ordinary Chapter 3 conditions remain independently applicable under s 4(5), subject to the Act's exemptions. This is not participation consent under NHA s 71.
- The model now represents section 27(1)(d) and section 35(1)(d) as separate propositions and composes them for the narrow section 4(5) child-special-data research exception. A counterexample theorem shows that a section 35 research basis alone does not establish the combined section 4(5) research exception.
- Neither POPIA data-processing authorisation is consent for participation under NHA section 71. The model retains that separation. Equally, POPIA's research-purpose exceptions mean that the 2024 Guidelines' broad statement that parental/guardian consent is required for processing children's personal information should not be read without the statutory exceptions in ss 35(1)(d), 27(1)(d) and 4(5).

This is a bounded reading of the statutory research routes, not a conclusion that all processing in a particular study is lawful. The data categories, purpose, necessity, public-interest basis, safeguards, responsible-party role, other Chapter 3 conditions and any applicable Regulator authorisation must be assessed on the facts.

### 7.8 Ongoing participation consent and withdrawal of stored material/data

The 2024 Guidelines distinguish two withdrawal decisions that must not be collapsed:

- Participation withdrawal: the consent information must explain that a participant may reverse the decision to participate and withdraw at any time without explanation or prejudice. The Guidelines describe consent as ongoing and require researchers to keep respecting the participant's willingness to remain involved.
- Storage/retention withdrawal: section 4.1.6 separately addresses withdrawal of consent to storage and retention. Where the effect of withdrawal is feasible, samples and/or data must be returned or destroyed, and further use is not permitted after withdrawal. Practical limitations may prevent withdrawal of some associated data, including in genomic research or where genomic/health information has already been processed or shared.
- Remaining human biological material: the Guidelines say that remaining HBM should always be capable of being destroyed or returned, even where associated data cannot be withdrawn. Consent documents should explain limitations and consequences and provide relevant withdrawal contact details.

The Lean model now separates Section71GuidelineParticipationWithdrawal from Section71GuidelineStorageWithdrawal. The former formalises cessation of future participation, withdrawal without explanation and absence of penalty/prejudice. The latter formalises cessation of further use and return/destruction of remaining HBM; where withdrawal is feasible it also requires return/destruction of samples and data, while an infeasible data withdrawal requires disclosed limitations and an independently lawful basis for continued retention. That last condition is a separate legal constraint, not a claim that the Guidelines themselves create a retention permission.

The model deliberately does not infer that withdrawing from participation automatically requires deletion of all previously collected data, or that practical inability to delete data authorises further use. Those questions require the protocol, consent terms, POPIA retention basis and facts about whether data/material remain identifiable or have been shared.

## 8. Authorities and legal currency

The current authority review is primarily statutory and regulatory. The eighteen-entry `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` records the NHA provisions, the 2013 amending Act, the enacted-but-uncommenced NHI Act and its targeted NHA Schedule effect, R.719 Regulations, 2024 Guidelines and four bounded case-law references. The register deliberately distinguishes authority types and limits the case-law entries: *Castell* concerns treatment disclosure; *Broude* expressly did not decide its correctness; *Oliver* did not decide a section 12(2)(c) merits claim.

No binding Constitutional Court test for the full scope of "medical or scientific experiments" or "informed consent" has been established by this initial review. That is an outstanding research task, not a premise silently filled by the model.

## 9. Source-reconciliation result (23 December 2026)

The targeted amendment/commencement trace is now recorded in the canonical eighteen-entry authority register. Sections 11 and 71 both commenced on 1 March 2012 under Proclamation 11 of 2012. The 2013 National Health Amendment Act did not amend either provision. The NHI Act 20 of 2023 contains future amendments to the NHA but its Schedule does not amend either section 11 or section 71; section 59 makes the Act commencement-proclamation dependent, and the official Government portal currently records it as 'To be proclaimed'.

**Bounded result:** the source record supports continuing to model the original NHA text of ss 11 and 71 as operative for this review, subject to their regulations and later delegated instruments. It does not support calling the entire NHA fully consolidated or treating the NHI Act's future amendments as currently operative. The source gap is narrowed, not closed.

## 10. Outstanding work

1. Obtain or reconstruct a fully consolidated NHA text with provision-level provenance. The targeted check found no amendment to ss 11 or 71 in Act 12 of 2013 or the uncommenced NHI Act Schedule, but this is not a complete Act-wide consolidation or proof that every relevant delegated instrument has been found.
2. Current registration of SAMRC-HREC is verified by the NHREC list dated 23 October 2026. Verify its ongoing compliance with every condition in the s 92(a)(ii) instrument, whether the delegation remains in force and whether it has been varied or revoked; obtain equivalent instruments for any other REC claiming delegated authority.
3. Complete legal analysis of the tension between s 71's express parent/guardian-consent wording and the 2024 Guidelines' independent-minor-choice and written-parental-permission waiver route. The 2022 Children's Amendment Act commencement tranches are now verified against Proclamations 142 of 2023 and 263 of 2025; neither amends s 129. Continue instrument-level verification for any other potentially relevant Children's Act provisions and delegated instruments; the current official consolidated text and amendment table support a bounded no-amendment finding for ss 9 and 31. The s 129 treatment-consent rule is not treated as a general research-consent exception.
4. Extend the POPIA model from the research-specific routes to the remaining Chapter 3 lawful-processing conditions and their exceptions; examine the Information Regulator's practical application guidance, including how Gazette authorisations and imposed conditions are administered. The separate ss 27(2)/35(2) authorisation routes and their s 4(5) interaction are now represented, but no specific authorisation is inferred without its Gazette notice and evidence of compliance.
5. Continue formalising the remaining 2024 Guidelines provisions on consent quality, capacity, vulnerable participants, waiver, assent and research involving adults who lack decision-making capacity. Participation withdrawal and withdrawal of consent to store/retain material or data have now been modelled as separate pathways.
6. Review binding and persuasive case law on experimentation, consent, bodily integrity, capacity, waiver and withdrawal.
7. Determine the legal boundary between clinical treatment, innovation, clinical trials, research, and medical/scientific experimentation without assuming they are coextensive.
8. Reconcile sections 8, 12(2)(b), 12(2)(c), 36 and 37(5), and the applicable statutory regimes.
9. Keep clause status `PARTIAL / HISTORICAL_SOURCE_ONLY` until source reconciliation, doctrine review and independent legal review are complete.
