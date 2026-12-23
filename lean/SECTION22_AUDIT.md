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
