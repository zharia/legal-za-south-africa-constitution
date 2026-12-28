# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

This historical research artefact is preserved for provenance only. It is not an admissible source, active Lean module, ontology mapping, proof premise, CI input or completion criterion for the Constitution-only formalisation.

Original path: `lean/INTERPRETATION_REGISTER.md`.

---

# Interpretation register

This register governs the treatment of evaluative and open-textured constitutional
standards. The corresponding Lean record type is
`SouthAfricaConstitution.Interpretation.StandardAssessment`.

A standard is not made decidable merely by giving it a Boolean field. Each
assessment must identify its exact provision, legal question, factual context,
binding and persuasive authorities, evidence, assumptions, reasoning, outcome,
review state and assessment date. `unresolved` is a valid outcome.

## Register of standards requiring contextual evaluation

| Standard | Representative provisions | Required inputs | Current formal treatment |
|---|---|---|---|
| Reasonable / reasonableness | 24, 25, 26, 27, 29, 33, 36, 146, 152, 153, 195 | Purpose, context, evidence, alternatives, institutional capacity and relevant precedent | Explicit assessment input; no universal Boolean test |
| Justifiable | 36, 37 | Rights impact, purpose, evidence, alternatives, proportionality and constitutional context | Section 36 structure exists; case-specific assessment remains |
| Necessary | 36, 37, 44, 146 | Identified objective, causal connection, alternatives and degree of impairment | Explicit assessment input; no assumed necessity |
| Fair / procedural fairness | 9, 33, 34, 35, 36 | Affected interests, procedure, notice, hearing, reasons, context and applicable law | Rights and procedure structures exist; application remains contextual |
| Practicable / reasonably practicable | 6, 29 | Resources, institutional capacity, population, alternatives and access consequences | Explicit assessment input |
| Appropriate | 28, 35, 139, 216 | Purpose, affected persons, risk, available measures and statutory framework | Explicit assessment input |
| Effective / effectiveness | 41, 146, 195, 217 | Intended function, measurable performance, institutional context and evidence | Explicit assessment input |
| Adequate | 25, 26, 27, 28 | Minimum content, context, actual access, resources and affected person's circumstances | Explicit assessment input |
| Proportionality | 36 and related limitations | Legitimate purpose, rational connection, necessity and balance of impact | Analytical framework only; judicial application required |
| Public interest | 25, 55, 59, 80, 192, 217 | Constitutional purpose, affected interests, evidence and statutory context | Explicit assessment input |
| Interests of justice | 35, Schedule 6 item 17 | Fair-trial impact, reliability, prejudice, public interest and case context | Express exception represented; case-specific outcome unresolved |
| Rationality | 1(c), 44, 146, 195 | Legitimate governmental purpose and rational connection | Explicit assessment input |
| Good faith | 41, 146, 237 | Conduct, cooperation, candour, context and evidence | Explicit assessment input |
| Available resources | 25, 26, 27 | Actual resources, allocation, competing needs, reasonableness and progressive realisation | Resource qualification recorded; factual inputs remain |
| Within a reasonable period | Schedule 6 item 21; 231 | Start/end dates, complexity, legislative process and consequences of delay | Temporal facts recorded; evaluative threshold remains |

## Initial authorities for interpretive standards

These judgments are indexed as starting authorities, not completed doctrinal
integrations. Their full reasons, later treatment and contrary authority must
be reviewed before a provision-specific assessment can be treated as settled.

- **Investigating Directorate: Serious Economic Offences v Hyundai Motor
  Distributors** [2000] ZACC 12, paras 21–26: constitutional-conforming
  interpretation of legislation is required where the text reasonably permits
  it; the interpretive process must not be unduly strained and is distinct
  from reading-in or severance as a remedy.
  <https://collections.concourt.org.za/items/f45ba47c-41ef-48d2-9d95-f7b948ad2bbe>
- **Law Society of South Africa v President** [2018] ZACC 51, paras 72–78:
  section 231(1) negotiation/signature powers remain constrained by the
  Constitution and the Bill of Rights; sections 232–233 and international
  obligations form part of the interpretive context.
  <https://www.lssa.org.za/wp-content/uploads/2019/11/Law-Society-of-South-Africa-and-Others-v-President-of-the.pdf>

Both records remain `INITIAL_REFERENCE_ONLY` in `CASE_LAW_REGISTER.tsv`.

## Rules for formalisation

1. **Text first.** A statutory or constitutional phrase is not silently replaced by a judicial gloss.
2. **Authority hierarchy.** Constitutional text and valid amendments are primary law; binding precedent is distinguished from persuasive decisions, commentary and factual evidence.
3. **No hidden assumptions.** A premise introduced for modelling is labelled as an assumption and cannot be counted as legal authority.
4. **No false precision.** Where the legal standard depends on context, the model records the facts and the evaluator's reasoning instead of inventing a universal numerical threshold.
5. **Temporal correctness.** Each assessment must identify the law in force at the relevant time.
6. **Contrary authority.** Material conflicting authority must be recorded, not suppressed.
7. **Review status.** An assessment is not represented as settled merely because a model author supplied an outcome.
8. **Revisability.** New binding authority or corrected source text requires the assessment to be reopened.

## Current state

- [x] Lean schema records standard, authority type and weight, evidence references,
  assumptions, reasoning, outcome, review state and date.
- [ ] Populate provision-specific assessments with verified binding precedent.
- [ ] Add a case-law source register with neutral citations and pinpoint paragraphs.
- [ ] Have assessments independently reviewed by South African constitutional counsel.
