# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

Preserved for provenance only. This historical research artefact is not an admissible source, active model, ontology mapping, proof premise, CI input or completion criterion.

Original path: `lean/SECTION7_METHOD.md`.

---

# Section 7(2) duty-assessment method

## Purpose and limits

`SECTION7_DUTY_MATRIX.tsv` is a structured assessment work queue. It enumerates
27 principal Bill of Rights guarantees against the four verbs in section 7(2):
respect, protect, promote and fulfil. The resulting 108 cells represent the
textual right/duty domain of section 7(2); they are not 108 findings that each
duty requires the same concrete measure, or that every positive component is
triggered in every factual setting.

The general duty is constitutionally attached to the rights in the Bill of
Rights. The nature, content and extent of the response required are determined
from the implicated right, its holder and qualifications, the conduct or
omission, and the circumstances. In particular, a context-specific finding
that a particular positive measure is not required must not be recast as a
categorical exclusion of one of the four section 7(2) duties from that right.

A cell may be marked `NOT_APPLICABLE` only in relation to an identified
factual/legal assessment context and a reasoned proposition about the
particular duty or measure in issue. It may not be used to declare that a
duty is categorically absent from a right. The matrix now records that bounded
context separately from evidence and reasoning. Absence of an assessment is
never a finding of inapplicability.

## Section 8(2): private duty-bearer domain

The Lean type `Section8PrivateDutyBearer` is deliberately distinct from the
broader `DutyBearer` ontology. It contains only natural persons and juristic
persons, the two classes named in section 8(2). State institutions remain
within section 8(1)'s public binding route and cannot be supplied as a private
duty-bearer in a section 8(2) assessment. The type restriction does not mean
that every natural or juristic person is bound in every matter: applicability
and extent still depend on the nature of the right and the nature of the duty,
as the subsection expressly provides. This is a category constraint, not a
finding about any particular actor or dispute.

## Section 7(3): limitation-source routes

Section 7(3) recognises limitations contained in or referred to in section 36, as well as limitations contained elsewhere in the Bill of Rights. `Section7LimitationRoute` keeps these routes distinct; an `elsewhereInBillOfRights` reference is restricted to another Chapter 2 provision (sections 7–39 other than section 36). `BillOfRightsLimitationReference` records the right and source route without presuming that a limitation applies, is justified under section 36, or is factually engaged. The source-route model is not an exhaustive inventory of every right-specific limitation.

## Doctrinal orientation

The Lean model now classifies respect as a negative duty and protect,
promote and fulfil as positive duties, with compile-time theorem checks. This
broad polarity classification follows the Constitutional Court's description
in Sonke Gender Justice (2020) paras 40–41. It does not determine which duties
are engaged in any particular factual context.

The Constitutional Court has held that section 7(2) imposes both positive and
negative duties. In `Sonke Gender Justice NPC v President of the Republic of
South Africa` [2020] ZACC 26, paras 40–41, the Court describes:

- **Respect:** the negative duty on the state not to perform an act that
  infringes a Bill of Rights guarantee.
- **Protect:** the positive duty to provide appropriate protection through
  laws and structures, including preventing interference with rights by
  others.
- **Fulfil:** in appropriate circumstances, positive measures assisting
  individuals and communities to gain access to and enjoy the full
  realisation of the relevant rights.
- **Promote:** measures such as awareness-raising and education concerning
  rights.

The judgment explains that the starting point for determining the nature and
extent of section 7(2) obligations is the implicated right itself. The duty
must therefore not be reduced to a generic checklist detached from the
guarantee.


### Right-specific protective authority: life (section 11)

*Carmichele v Minister of Safety and Security and Another* [2001] ZACC 22,
paras 44–45, supplies an initial Constitutional Court authority pointer for
the section 11 **protect** inquiry. The Court held that the State and its
organs are bound not to infringe the rights to life, dignity and freedom and
security, and that in appropriate circumstances a positive component
requires appropriate protection through laws and structures. In discussing
the right to life, the judgment adopted the proposition that preventive
operational measures may be required in well-defined circumstances where an
individual's life is at risk from another person's criminal acts.

This is deliberately an authority pointer, not a completed test or model.
The judgment arose from particular police and prosecutorial omissions and a
delict claim. It does not impose strict liability, a guarantee against all
private violence, or an automatic operational duty whenever harm is
foreseeable. The precise risk threshold, knowledge, reasonableness, causation,
wrongfulness and later doctrinal treatment require further authority review
and a defined factual context. Accordingly only the 11 / life / protect
cell receives this additional citation; the other three life cells remain
without a proposition-specific Carmichele mapping. All four life cells
remain contextually and factually UNASSESSED.

Socio-economic rights require additional, right-specific analysis. In
`Government of the Republic of South Africa v Grootboom` [2000] ZACC 19 and
`Minister of Health v Treatment Action Campaign (No 2)` [2002] ZACC 15,
the Court considered the reasonableness of state measures, progressive
realisation, available resources where the constitutional text makes them
relevant, and the needs of people in urgent circumstances. These standards
must not be indiscriminately imported into rights whose text does not contain
the same qualifications.

`Mazibuko v City of Johannesburg` [2009] ZACC 28 further cautions against
courts substituting their preferred policy for the constitutional standard
and explains the role of reasonable legislative and other measures in
socio-economic rights adjudication.

`Glenister v President` [2011] ZACC 6, paras 189–196, confirms that
section 7(2), read with sections 8(1), 39(1)(b) and 231(2), requires reasonable
and effective measures. In the corruption context, the majority held that
the State must establish an anti-corruption mechanism with adequate
independence, including sufficient structural and operational autonomy and
protection against undue political interference. The State retains a choice
among reasonable institutional forms; the judgment does not prescribe one
blueprint. A bounded formalisation of this holding is now recorded in
`GlenisterAntiCorruptionMechanism` and the case-law register.
 
`Helen Suzman Foundation v President` [2014] ZACC 32, main judgment paras
9, 18–19, 32 and 72–75, confirms that the standard is adequate rather than
absolute independence. Locating the DPCI within SAPS and ministerial
oversight are not, without more, disqualifying; the question is whether
autonomy-protecting features secure adequate independence. Cameron J's
separate concurrence disagreed on the National Head's appointment and must
not be conflated with the main judgment. The bounded model in
`HSFInstitutionalIndependenceAssessment` preserves that distinction.


## Express right-specific implementation duties

Section 7(2)'s four general duties must not be collapsed with specific
implementation obligations imposed by the text of individual rights. The
Lean inventory `expressRightImplementationDuties` records ten express
mandatory provisions:

| Source | Right | Textual form retained |
|---|---|---|
| s 9(4) | Equality | National legislation must be enacted to prevent or prohibit unfair discrimination. |
| s 24(b) | Environment | Reasonable legislative and other measures to protect the environment. |
| s 25(5) | Property / land access | Reasonable legislative and other measures, within available resources, to foster conditions for equitable citizen access to land. |
| s 25(9) | Property / tenure | Parliament must enact the legislation referred to in s 25(6). |
| s 26(2) | Housing | Reasonable legislative and other measures, within available resources, for progressive realisation. |
| s 27(2) | Health, food, water and social security | Reasonable legislative and other measures, within available resources, for progressive realisation of each listed right. |
| s 29(1)(b) | Further education | Reasonable measures to make further education progressively available and accessible. |
| s 29(2) | Public-education language choice | The State must consider all reasonable educational alternatives, including single-medium institutions, taking account of equity, practicability and redress of past racial discrimination. |
| s 32(2) | Access to information | National legislation must be enacted to give effect to the right. |
| s 33(3) | Just administrative action | National legislation must give effect to the rights, provide for court/tribunal review, impose a State duty to give effect to the rights and promote efficient administration. |

The Lean catalogue preserves the differing legal forms and qualifications,
proves that its ten entries are distinct, and supplies a source-specific
membership theorem for each provision. It is a bounded inventory of express
implementation clauses, not a claim that these are the only positive
obligations anywhere in Chapter 2. It does not prove that the required laws
or measures have been enacted, that they are adequate or reasonable, or that
the State has complied.

Sections 23(5) and 23(6) are modelled separately as permissive legislative
powers: national legislation *may* regulate collective bargaining or
recognise union-security arrangements. The model does not convert either
permission into a duty to legislate. Likewise, the mandatory implementation
inventory does not silently transform every qualified right or every
legislative permission into an immediate State duty.

The canonical `SECTION7_DUTY_MATRIX.tsv` now carries these exact right-specific
source references in all four duty rows for the relevant rights. The matrix
therefore distinguishes the general section 7(2) inquiry from the express
implementation clauses in sections 9(4), 24(b), 25(5), 25(9), 26(2), 27(2),
29(1)(b), 29(2), 32(2) and 33(3). It also flags sections 23(5)–(6) as
permissive legislative powers, not mandatory duties. The matrix validator
requires these references to remain present. These source links do not imply
that each of the four general duties is independently engaged for every
right, nor that implementing legislation or measures exist, are adequate,
or have discharged a duty.

The clause audit and section review log link these declarations to the exact
source spans. The affected clauses remain PARTIAL and
`HISTORICAL_SOURCE_ONLY`; enactment, amendment/commencement, current-law,
authority and factual assessments remain open.

### Section 29: basic and further education

In *Governing Body of the Juma Musjid Primary School v Essay NO* [2011]
ZACC 13 para 37, the Constitutional Court distinguishes the immediately
realisable right to basic education in section 29(1)(a) from the right to
further education in section 29(1)(b), which the State must make progressively
available and accessible through reasonable measures. Section 29(1)(a) has no
internal progressive-realisation or available-resources limitation, although
it remains subject to a limitation that satisfies section 36. The model in
`EducationGuarantee.realisationMode` records these distinct modes and does
not import section 29(1)(b)'s resource/progressive-realisation qualification
into basic education.

This is a bounded proposition model. It does not set a complete service
standard, decide actual compliance or exhaust the horizontal-application
questions. *AB v Pridwin Preparatory School* [2020] ZACC 12 paras 85–89 is now represented
separately in `PridwinIndependentSchoolAssessment`: a private entity need not
establish or maintain an independent school, but a provider that voluntarily
provides basic education has a negative duty not to diminish the right and no
positive duty to continue providing it. The model preserves the s 8(2)
nature-of-right/duty inquiry and is limited to the majority's independent-school
context; it is not a universal horizontal-duty rule.

## Right-specific doctrinal starting points

`SECTION7_DUTY_FRAMEWORK.tsv` supplies a separate, 108-row doctrinal starting point for every right/duty pair. Each row records the general meaning of the relevant duty, a right-specific inquiry, and the principal constitutional/judicial authorities identified for that right. Socio-economic rights receive their own Grootboom/Treatment Action Campaign/Mazibuko references; property and access-to-courts rows carry narrower authority qualifications.

This supplementary framework is not a finding that a duty applies in every case. Every row deliberately retains `CONTEXTUAL_UNASSESSED` for applicability and `FACTUAL_UNASSESSED` for discharge. It is an analytical aid for subsequent legal review, not a completed assessment and not a substitute for a factual record. CI validates all 108 unique pairs, required authorities and those non-conclusive statuses.

## Formal duty-specific discharge model

`SouthAfricaConstitution.Rights.Section7DutyContent` now gives each of
the four duties a distinct proposition to be established:

- **Respect:** absence of unjustified State interference.
- **Protect:** reasonable protection against interference by private actors.
- **Promote:** rights-awareness and education measures.
- **Fulfil:** positive measures directed at realising the right.

`Section7DutyContent.dischargeCriterion` selects the criterion by the
specific duty. `Section7DutyDischargeRecord` requires evidence recorded
for an applicable duty to entail that duty's own criterion.
Theorems in `Rights.lean` preserve this separation, and CI guards their
names in the theorem-dependency check.

This formalises the distinct shape of the inquiry; it does not decide whether
a measure is reasonable, whether State conduct is unjustified, whether a
particular positive measure or protective response is required in a defined
context, or whether evidence is sufficient. Those remain right-specific legal
and factual determinations. The four general duties are attached to the Bill
of Rights guarantees by section 7(2); this model does not infer that every
possible measure or operational response under each duty is required in every
factual setting.

## Register fields

| Field | Meaning |
|---|---|
| `section`, `right`, `state_duty` | Stable key for the guarantee/duty pair. |
| `applicability_status` | `UNASSESSED`, `APPLICABLE` or `NOT_APPLICABLE` in the identified assessment context only. |
| `discharge_status` | `UNASSESSED`, `DISCHARGED`, `NOT_DISCHARGED` or `NOT_APPLICABLE`. |
| `legal_authority` | Constitutional provisions and, when assessed, binding authority with pinpoint references. |
| `assessment_context` | The defined factual/legal setting and alleged state conduct or omission to which any reviewed outcome is limited. Required for every reviewed row; blank while unassessed. |
| `factual_evidence` | Evidence relevant to the identified state conduct, omission or protective framework. |
| `reasoning` | The link between the right, duty, legal test, evidence and conclusion. |
| `review_status` | Source, legal or independent review stage. |
| `reviewer`, `review_date` | Accountability and audit trail for a completed review. |
| `notes` | Scope limits, unresolved questions and other caveats. |

## Assessment discipline

1. Identify the exact constitutional guarantee, its bearer, content, internal
   qualifications and any express positive duties in its text.
2. Identify the relevant state actor and conduct or omission. Distinguish
   direct state interference from a failure to protect against private
   interference, and from a failure to take positive measures.
3. Determine what the right/duty combination requires in the defined
   context. Distinguish the general section 7(2) duty from a context-specific
   positive measure or protective obligation. Do not turn the absence of a
   particular trigger or measure into a categorical exclusion of a duty from
   the right.
4. Select the applicable doctrinal standard from the right's text and binding
   authority. Resource availability, progressive realisation, reasonableness,
   urgency and minimum-core arguments must be treated only where the relevant
   constitutional text and precedent support them.
5. Record evidence and reasoning separately. A source citation alone is not
   factual evidence; a factual assertion alone is not legal reasoning.
6. Do not mark a duty discharged or breached without a defined factual
   record. A source-only review cannot establish compliance in the Republic.
7. Record contrary authority and uncertainty. Escalate contested or
   open-textured interpretations for independent South African legal review.

## Binding authorities to integrate

The Constitutional Court authority inventory is recorded in `CASE_LAW_REGISTER.tsv`
and validated by `scripts/check-case-law-register.py`. Its nineteen entries are
classified as thirteen `TARGETED_PROPOSITION_MODELLED`, one
`INTERPRETIVE_LINEAGE_MODELLED` and five `INITIAL_REFERENCE_ONLY`. These are
bounded proposition models, not complete integrations of the judgments,
exhaustive later-treatment reviews or findings about present facts.

The separate `HEALTH_CONSENT_AUTHORITY_REGISTER.tsv` records eight primary
statutory, regulatory, guideline and non-Constitutional-Court sources. It is
validated by `scripts/check-health-consent-register.py`. Its mixed authority
types are deliberately kept outside the Constitutional Court register and
none is represented as a completed constitutional test.

- `Sonke Gender Justice NPC v President of the Republic of South Africa and
  Others` [2020] ZACC 26, paras 40–41 (nature of the four section 7(2)
  duties; positive and negative character; right-specific starting point).
  <https://www.saflii.org/za/cases/ZACC/2020/26.html>
- `Government of the Republic of South Africa and Others v Grootboom and
  Others` [2000] ZACC 19 (reasonableness and progressive realisation in the
  section 26 context).
  <https://collections.concourt.org.za/items/51047f51-7980-4932-8c51-05e62379ee90>
- `Minister of Health and Others v Treatment Action Campaign and Others
  (No 2)` [2002] ZACC 15, especially paras 32–37 and 99–100 (reasonable
  measures, socio-economic rights, and the state's constitutional duties).
  <https://www.saflii.org/za/cases/ZACC/2002/15.html>
- `Mazibuko and Others v City of Johannesburg and Others` [2009] ZACC 28,
  especially paras 61–66 (reasonableness review and institutional role).
  <https://www.saflii.org/za/cases/ZACC/2009/28.html>
- `Glenister v President of the Republic of South Africa and Others` [2011]
  ZACC 6, paras 190–192 (positive section 7(2) duties and international law).
  <https://collections.concourt.org.za/items/c51a41d7-60fe-41df-9395-35d7be5b5cef/full>
- `Governing Body of the Juma Musjid Primary School and Others v Essay N.O. and Others` [2011] ZACC 13, para 37 (immediate realisation of basic education distinguished from progressive availability/accessibility of further education). <https://www.saflii.org/za/cases/ZACC/2011/13.pdf>
- `Dawood and Others v Minister of Home Affairs and Others; Shalabi and Others v Minister of Home Affairs and Others; Thomas and Another v Minister of Home Affairs and Others` [2000] ZACC 8, paras 35–37 (section 10 dignity as both a foundational value and an enforceable right; the State's interference with the ability to enter and sustain permanent intimate relationships in the case was assessed primarily through dignity). This is an initial reference for the section 10 / respect cell, not a complete dignity test or factual conclusion. <https://www.saflii.org/za/cases/ZACC/2000/8.html>
- `Carmichele v Minister of Safety and Security and Another` [2001] ZACC 22, paras 44–45 (bounded initial pointer for the section 11 / protect inquiry; positive protective obligations may arise in defined circumstances). <https://www.saflii.org/za/cases/ZACC/2001/22.html>
- `H v Fetal Assessment Centre` [2014] ZACC 34, unanimous judgment, paras 59–60 and 80–81. The Court recognises reproductive decision-making and security in/control over the body as constitutionally protected interests relevant to free and informed choice in the prenatal-diagnosis context. The case decided only that the child's potential wrongful-life claim should not be finally rejected on exception; it did not determine that the alleged negligence independently violated section 12(2)(a) or (b), and left the claim's ultimate existence and elements for further proceedings. This is contextual right-content authority, not a standalone subsection test or a section 7(2) duty holding; it is not assigned to a duty cell. <https://www.saflii.org/za/cases/ZACC/2014/34.html>
- `AB and Another v Minister of Social Development` [2016] ZACC 43, Khampepe J (minority) paras 65–72; Nkabinde J (majority) paras 307–318. Khampepe J's minority reasons describe section 12(2) as a freestanding right to bodily and psychological integrity, recognise that non-consensual interference with decisional autonomy may injure psychological integrity, and distinguish reproductive decision-making under s 12(2)(a) from bodily security/control under s 12(2)(b). Nkabinde J's majority reasons separately reject the specific s 12(2)(a) challenge to the statutory genetic-link requirement in the surrogacy scheme. The broader minority analysis is not binding ratio; the majority's fact-specific conclusion is not a general denial of psychological-integrity protection. This is a right-content authority pointer, not a section 7(2) duty holding, and is deliberately not assigned to a duty cell. <https://www.saflii.org/za/cases/ZACC/2016/43.html>
- `S v Baloyi and Others` [1999] ZACC 19, para 11 (section 12(1)(c), read with section 7(2), directly obliges the State to protect everyone against private or domestic violence; paras 12–13 explain the overlapping rights and broader constitutional context). This is an initial pointer for section 12 / protect, not a complete domestic-violence standard or a determination of the later Domestic Violence Acts. <https://www.saflii.org/za/cases/ZACC/1999/19.html>
- `AB and Another v Pridwin Preparatory School and Others` [2020] ZACC 12, paras 85–89 (independent-school horizontal duties: no duty to establish/maintain a school; negative duty not to diminish basic education once voluntarily provided; no positive duty to continue providing it). <https://www.saflii.org/za/cases/ZACC/2020/12.html>

This is an initial doctrinal index, not an exhaustive case-law corpus or a
substitute for reading the full judgments and later treatment. Each
right-specific assessment still needs its own verified pinpoint authorities.

## Formal evidence model: what it does and does not establish

The Lean structure `Section7DutyEvidenceAssessment` is deliberately an evidence-inference schema, not a duty-discharge verdict. Its inputs include a right/duty pair, a contextual applicability proposition and an evidential premise. Its proof field requires both premises: only if the duty is engaged in the identified context and the evidential premise is accepted does it establish support for that duty's own criterion.

It does not establish:
- that the duty is applicable in the case;
- that the asserted evidence exists, is admissible, reliable or sufficient;
- that the State has complied with or breached the duty; or
- that the selected criterion exhausts the right-specific legal standard.

The matrix remains the assessment queue. A future assessed cell must separately record the bounded assessment context, the source of the applicable legal standard, the factual/evidential basis, the reasoning connecting evidence to criterion, the context-specific measure/engagement conclusion and the discharge/breach conclusion. A context-specific finding must not be presented as a categorical exclusion of a section 7(2) duty from a right.

## Current status

All 108 cells have constitutional source pointers to section 7(2) and the
corresponding Bill of Rights section. All remain `UNASSESSED`: no factual
compliance conclusion has been made. The CI validator enforces complete
unique coverage, valid status values, constitutional source pointers and
minimum evidentiary requirements for any row later marked reviewed.


## Section 12(2)(b)–(c): clinical consent and human research

The bounded source review distinguishes three legal settings that must not
be conflated:

1. **Ordinary health services:** National Health Act 61 of 2003 (NHA)
   sections 6–8 govern user information, informed consent and participation
   in decisions. Section 6 requires information about health status, available
   diagnostic procedures and treatment options, their benefits, risks, costs
   and consequences, and the right to refuse. Section 7 generally prohibits
   provision without informed consent, subject to its enumerated exceptions,
   and requires reasonable steps to obtain consent. Section 7(3)'s definition
   of informed consent is framed for that statutory section and refers to a
   specified health service and the information in section 6. Section 8
   separately protects participation in personal health and treatment
   decisions. Ordinary treatment is not, without more, an experiment.
2. **A health service for experimental or research purposes:** NHA section 11
   requires the establishment to inform the user of the experimental/research
   character and requires prior written authorisation from the user, the
   responsible treating provider, the head of the establishment and the
   relevant research ethics committee (or authorised delegate). Section 11
   is not interchangeable with section 71.
3. **Research or experimentation on a living person:** NHA section 71 requires
   the prescribed manner and the person's written consent after information
   about the research objectives and possible positive or negative health
   consequences. It supplies additional safeguards for therapeutic and
   non-therapeutic research involving minors. Sections 72–73 establish the
   NHREC and require access to a registered research ethics committee, with
   protocol review and approval functions. Ethics approval is not a substitute
   for the participant's own statutory consent.

Sections 11 and 71 commenced on 1 March 2012. The 2014 Regulations relating to
research with human participants (GN R.719, Government Gazette 38000) require
registered-committee review of human-participant health-research proposals
and compliance with committee decisions. The 2024 South African Ethics in
Health Research Guidelines are issued under NHA section 72; the Department of
Health describes them as setting minimum national norms and standards for
human-participant health research. Their detailed provisions and any
subsequent amendments still require clause-level review.

The common-law informed-consent line is relevant but does not itself define
section 12(2)(c). In *Castell v De Greef* 1994 (4) SA 408 (C), the Cape
Provincial Division full bench adopted a patient-oriented material-risk
disclosure approach. The materiality inquiry asks whether a reasonable person
in the patient's position would likely attach significance to the risk, or
whether the practitioner knew or ought reasonably to have known that this
particular patient would likely do so. *Castell* predates the 1996 Constitution
and the NHA, and concerned consent to treatment, not experimentation.

In *Broude v McIntosh and Another* [1998] ZASCA 28; 1998 (3) SA 60 (SCA),
the Supreme Court of Appeal questioned the conceptual soundness of pleading
medical intervention as assault merely because a material risk was not
disclosed, but expressly declined to decide the point because it had not been
argued and was unnecessary to the result. It also expressly found it
unnecessary to decide whether *Castell* was correctly decided. *Broude* must
therefore not be described as approving or overruling *Castell*.

In *Oliver N.O. v MEC for Health: Western Cape Provincial Department of Health
and Another* [2022] ZAWCHC 208, para 30, the High Court reproduced section
12(2) but held that the pleaded medical-negligence facts did not allege
threatened bodily integrity or subjection to medical/scientific experiments
without consent. It is a negative boundary example, not a merits
interpretation of section 12(2)(c).

The review did not identify a Constitutional Court merits judgment defining
the elements of section 12(2)(c), nor a higher-court decision applying it to
an actual non-consensual experiment. This is a bounded search result, not
proof that no such authority exists. The statutory scheme supplies important
positive-law requirements, but the constitutional meaning of "medical or
scientific experiments", the relationship between sections 11 and 71, and the
scope of informed consent under subsection (c) remain open doctrinal tasks.
No section 7(2) duty cell is assigned on this source review alone.

**Temporal caution:** the official government page for the National Health
Insurance Act 20 of 2023 states that the Act is "to be proclaimed". Although
the National Health Act page lists it as an amendment, no commencement of
that amending Act was identified in this bounded review. The NHA text used
here is the official 2004 Gazette text, cross-checked against the government's
commencement information; a full current consolidated-text and amendment
audit remains open.
