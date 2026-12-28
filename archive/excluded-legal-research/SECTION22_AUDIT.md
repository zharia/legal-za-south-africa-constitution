# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

Preserved for provenance only; not an admissible source, active model, ontology mapping, proof premise, CI input or completion criterion.

Original path: `lean/SECTION22_AUDIT.md`.

---

# Section 22 — freedom of trade, occupation and profession

**Audit date:** 23 December 2026  
**Status:** PARTIAL — historical source baseline only  
**Source baseline:** pinned English snapshot, `en/02.md`, section heading lines 118–121 and operative text line 120.

## Operative structure

Section 22 contains one unnumbered provision with two linked but distinct propositions:

1. Every citizen has the right to choose their trade, occupation or profession freely.
2. The practice of a trade, occupation or profession may be regulated by law.

The first proposition defines a citizen-held freedom of choice. The second is a permissive constitutional recognition of legal regulation directed at practice. It is not textually a duty to regulate, nor does it state that every regulatory scheme is valid merely because it appears in legislation.

## Existing Lean representation

Located in `SouthAfricaConstitution/Rights/Detailed.lean`:

- `TradeOccupationProfessionRight` and `TradeOccupationProfessionRight.guaranteed`
- `Section22UniversalTradeOccupationProfessionRight`
- `section22_every_citizen_may_choose_trade_occupation_or_profession_freely`
- `Section22UniversalTradeOccupationProfessionRight.atPerson`
- `section22_universal_model_instantiates_compact_person_record`
- `TradeOccupationProfessionRegulation` and `TradeOccupationProfessionRegulation.permitted`

The citizen-indexed model preserves the right-holder qualification. The choice entitlement is separately represented from the regulation record. The latter currently expresses a condition that represented regulation must be authorised by law.

## Semantic findings and limits

| Question | Finding |
|---|---|
| Right-holder | Citizen qualification is explicit in the person-indexed structure and theorem. |
| Protected activity | Choosing a trade, occupation or profession is represented as the entitlement. |
| Practice regulation | Kept separate from the choice entitlement. |
| Regulatory modality | The source says practice *may* be regulated; the current predicate is a legality condition on represented regulation, not a complete formal model of the permissive power itself. |
| Legal authority | The model requires regulation to be authorised by law. |
| Validity of a particular scheme | Not established. Existence of legal authority alone does not prove constitutional validity. |
| Doctrinal content | Meaning and scope of freedom, occupational entry/qualification rules, and professional regulation require further legal analysis. |
| Temporal/current law | Amendment, commencement, savings, current consolidated text and applicable statutory regimes remain to be reconciled. |
| Application | No factual assessment of any regulator, profession or individual is made. |

## Register classification

Section 22 is an **unnumbered section-level provision**, not one of the 239 numbered Chapter 2 clause-audit records. It is therefore correctly represented in `CLAUSE_COVERAGE.tsv` by a section-heading row and a separate `clause / 22 / text` source-span row. It must not be inserted as an extra numbered-clause record in `CHAPTER2_CLAUSE_AUDIT.tsv` or `CLAUSE_REMEDIATION_QUEUE.tsv`.

The attempted insertion was rejected by the existing validator because it raised the numbered audit count from 239 to 240. The extra records have been removed; the validator was not changed.

## Required next work

1. Formalise the permissive regulatory power explicitly, without converting it into a duty to regulate.
2. Prove the distinction between freedom to choose and regulation of practice; do not infer that regulating practice extinguishes or negates the choice entitlement.
3. Establish the exact relation, if any, between section 22 and section 36 for particular limitations, based on authoritative doctrine rather than assumption.
4. Reconcile current statutory regimes, amendments and commencement dates relevant to occupational access and professional regulation.
5. Add bounded case-law propositions and evidence requirements before any application assessment.
6. Verify the new declarations and audit artefact through full Lean CI and repository guards.

No semantic closure or current-law certification is claimed.


## Formalisation increment — permissive regulation boundary

Added two Lean declarations immediately after `TradeOccupationProfessionRegulation.permitted`:

- `TradeOccupationProfessionRegulation.noRegulation`, a countermodel with no practice regulation and no claimed statutory authorisation.
- `section22_regulation_is_not_mandatory`, proving the model does not require every practice to be regulated.
- `section22_no_regulation_satisfies_regulatory_legality_condition`, proving the unregulated case satisfies the model's legality implication.

This closes a narrow logical ambiguity in the model: a permissive regulation limb must not be read as a universal duty to regulate. It does not establish the validity of any existing regulation, define occupational freedom's full doctrinal scope, or resolve the application of section 36. Lean workflow [51334781191](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51334781191) passed on commit `f3fac06f0f16bd23ed6c001b82a24dda1fe59770`. All 37 Lean build targets and repository guards passed, including exact Chapter 2 audit and remediation-queue parity. The two new theorems are verified.


## Authoritative doctrinal reconciliation — 23 December 2026

The case-law review materially expands the source model. The following propositions are now treated as the doctrinal baseline, not as assumptions derived from the bare text:

| Authority | Relevant holding / use in this audit |
|---|---|
| *Affordable Medicines Trust v Minister of Health* [2005] ZACC 3, paras 62–80, 92–94 | Section 22 protects both occupational choice and practice. Practice regulation is constitutionally permissible where rationally related to a legitimate government purpose and not infringing other Bill of Rights rights. If regulation objectively negatively affects choice, or limits another Bill of Rights right, section 36 applies. A measure cannot disguise an unconstitutional limitation as practice regulation. |
| *South African Diamond Producers Organisation v Minister of Minerals and Energy* [2017] ZACC 26, para 65 | Reaffirms the distinction between choice-affecting legislation (section 36 justification) and practice-only regulation (rationality plus no infringement of other Bill of Rights rights). |
| *Rafoneke v Minister of Justice and Correctional Services* [2022] ZACC 29, paras 72–73 | Confirms that section 22's express right-holder class is citizens; the text is silent as to non-citizens. The model's citizen predicate is retained and not universalised to every person. |
| *One Movement South Africa NPC v President* [2023] ZACC 42, paras 113–122, 243–244 | Reaffirms and applies the *Affordable Medicines* framework, including the distinction between choice and practice and the possibility of effective limits on occupational choice. |
| *Solidarity Trade Union v Minister of Health* [2026] ZACC 19, paras 79–90 and order | Applies the section 22 / section 36 framework to the National Health Act certificate-of-need scheme. The Court confirmed invalidity and severance of NHA sections 36–40 because the scheme was irrational and unjustifiably limited occupational choice. |

Primary judgment links:
- [Affordable Medicines Trust](https://www.saflii.org/za/cases/ZACC/2005/3.html)
- [South African Diamond Producers Organisation](https://www.saflii.org/za/cases/ZACC/2017/26.html)
- [Rafoneke](https://www.saflii.org/za/cases/ZACC/2022/29.html)
- [One Movement South Africa](https://www.saflii.org/za/cases/ZACC/2023/42.html)
- [Solidarity Trade Union](https://www.saflii.org/za/cases/ZACC/2026/19.html) · [Constitutional Court case record](https://collections.concourt.org.za/items/b6bf4a37-d645-4515-ae57-8e787fc02667)

### Model refinement

Added `Section22PracticeRegulationAssessment` in `Rights/Detailed.lean`. It records legal authority, legitimate government purpose, objective rational connection, negative impact on occupational choice, interference with another Bill of Rights right, and a typed `LimitationAssessment`.

Its `constitutionallyPermissible` predicate requires: (1) legal authority; (2) a legitimate government purpose; (3) objective rational connection; and (4) section 36 justification whenever occupational choice is negatively affected or another Bill of Rights right is limited.

Three theorems expose those dependencies: `section22_choice_impairing_regulation_requires_section36`, `section22_other_right_limitation_requires_section36`, and `section22_unobjectionable_practice_regulation_requires_rationality`. This is an assessment schema, not a conclusion about any unnamed statute or profession. It does not decide whether a measure in fact affects choice, whether a purpose is legitimate, whether a rational connection exists, or whether the section 36 assessment is justified.

### Current-law consequence: National Health Act

The *Solidarity Trade Union* order declares NHA sections 36–40 inconsistent with the Constitution and invalid, and severs them from the Act. They must not be represented as operative certificate-of-need powers. The judgment does **not** invalidate the National Health Act as a whole, nor does it automatically invalidate unrelated professional licensing or accreditation regimes. Each such regime requires its own source, commencement, purpose, rationality, rights-impact and limitation analysis.

### Remaining work

1. Verify the new Lean declarations through the full integrated CI gate.
2. Add authority-linked assessment records and provenance to the repository's case-law register, if the existing schema supports them without conflating case holdings with constitutional source text.
3. Reconcile the current statutory instruments for selected occupational regimes, beginning with the NHA sections 36–40 severance and then separately identifying any extant NHA provisions and relevant professional statutes.
4. Formalise the objective choice-impact classification (including legal barriers and effective limits) as an evidential assessment, not as an automatic inference from the existence of regulation.
5. Keep section 22 `PARTIAL / HISTORICAL_SOURCE_ONLY` until current consolidated source coverage and the broader statutory/case-law audit are complete.

No general conclusion is made that all professional regulation is valid or invalid.


**Integrated verification of doctrinal model:** Lean workflow [51335328560](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335328560) passed on code commit `d702de9689d451122e5085b21760eb8ce18727c3`. All 37 Lean build jobs completed successfully; all 239 Chapter 2 numbered records, 243 section records, 1,700 clause/text records, exact 1,555-entry remediation-queue parity and the 101-effect amendment replay validated. The six source-heading defects remain explicit. The new section 22 assessment declarations therefore compile under the integrated repository gate. This verification establishes formal consistency of the encoded schema, not the truth of any real-world regulatory assessment.


### Choice-impact evidence refinement

Following *South African Diamond Producers Organisation* [2017] ZACC 26, paras 66–71, and *One Movement South Africa* [2023] ZACC 42, para 244, the model now distinguishes two routes by which occupational choice may be negatively affected:

- a **legal barrier** prohibiting entry into a trade or preventing a person from continuing to practise it; and
- an **effective limit** that makes practice so undesirable, difficult or unprofitable that the choice to enter is in fact constrained.

Added `Section22ChoiceImpactEvidence`, with an explicit objective-assessment premise and separate predicates for the two routes. Theorems `section22_legal_barrier_establishes_choice_impact` and `section22_effective_limit_establishes_choice_impact` show how each evidence route feeds the section 36 dependency in `Section22PracticeRegulationAssessment`. The model does not infer either route from regulation alone, and it does not decide whether the evidence in a real case establishes an impact.


**Choice-impact model verification:** integrated Lean workflow [51335666403](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51335666403) passed on commit `e2737a850109bc227bba333179bf11f8d73e0ed2`. All 37 Lean jobs completed; all 239 Chapter 2 numbered records, 243 section records, 1,700 clause/text records, exact 1,555-item remediation-queue parity and the 101-effect amendment replay validated. Six source-heading defects remain explicit. The legal-barrier/effective-limit evidence type and its theorems compile within the full integrated gate.


## Occupational-regime statutory reconciliation — Health Professions Act (23 December 2026)

The first bounded statutory-regime review is recorded in `lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md`, with instrument-level entries in `lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`. It covers HPA 56 of 1974, the 2007 Amendment Act, the NHI Act 20 of 2023's future HPA s 53 amendments, and selected 2026 subordinate instruments.

Key findings and qualifications:
- HPA ss 16–17, 24–25, 19/19A and 42–44 are identified as relevant entry, training, continuation and removal mechanisms; ss 33 and 61A supply important scope/rule-making powers. This is a target list for clause-level statutory review, not a conclusion that every mechanism is a limitation.
- The HPA's commencement metadata is inconsistent: the gov.za Act landing page says 16 October 1974, while a reproduced consolidated text identifies Proclamation R52 / Gazette 4594 / 21 February 1975. The primary proclamation remains to be retrieved; the audit records the discrepancy rather than silently choosing a date.
- The Health Professions Amendment Act 29 of 2007 commencement proclamation, P30 / Gazette 31252, fixes 1 August 2008 for specified provisions. The gov.za landing page currently says 1 August 2018, a ten-year discrepancy. The proclamation is the stronger primary evidence; the landing-page metadata defect is retained.
- NHI Act 20 of 2023, s 59, requires commencement by presidential proclamation. The official gov.za Act record says “To be proclaimed”. Its Schedule's HPA s 53 amendments are therefore not folded into the operative HPA text on the evidence located.
- The official notice index identifies several 2026 instruments, including scope-of-practice, registration-qualification, professional-board and disciplinary instruments. The inventory is a discovery baseline, not yet a complete Gazette-level current-law register.

Section 22 remains PARTIAL / HISTORICAL_SOURCE_ONLY. The statutory audit is SOURCE-MAPPED / PARTIAL; no HPA-wide current-law reconciliation or constitutionality conclusion is claimed.


**Statutory audit cross-reference:** the first bounded occupational-regime review is now in `lean/SECTION22_OCCUPATIONAL_REGIME_AUDIT.md` and `lean/SECTION22_OCCUPATIONAL_REGIME_REGISTER.tsv`. The HPA's original commencement has been reconciled to 21 February 1975 under Proclamation R52 / GG4594; the 16 October 1974 gov.za landing-page date is the Act's publication date. The full HPA amendment chain and its 2026 subordinate instruments remain open. The HPA review does not change the classification of section 22 itself: `PARTIAL / HISTORICAL_SOURCE_ONLY`.
