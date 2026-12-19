# Core ontology — South African constitutional law

**Ontology ID:** `ZA-CONST-CORE`  
**Version:** 1.0.0  
**Status:** ACTIVE — canonical conceptual vocabulary  
**Scope:** Constitutional source material, legal norms, institutions, rights, duties, powers, interpretation, evidence and formal verification in this repository.

## 1. Purpose and authority

This ontology is the repository's shared conceptual contract. It supplies stable meanings and relationships for concepts that recur across the constitutional text corpus, legal registers, Lean model, audit records and public-facing explanations.

Use it whenever a document, register, data structure, theorem or explanation needs to refer to a concept defined here. A local document may add a narrower term, but must not silently redefine a core term. If a genuinely distinct concept is needed, add it here with a stable identifier, definition, category, relationships and scope note before using it as a repository-wide concept.

The ontology describes the domain; it does not itself establish the content of South African law. Legal conclusions must still be traced to constitutional text, enacted amendments, commencement instruments, binding or persuasive authority, and any stated factual premises. The ontology is not a substitute for those sources.

## 2. Modelling principles

1. **Source is not law-in-force.** A source artefact records a text at a place and time. Its legal effect depends on enactment, commencement, repeal, transition and applicable temporal rules.
2. **Law is not interpretation.** A legal norm, a proposition about its meaning, and an interpretive assessment are distinct objects.
3. **Interpretation is not fact.** A legal standard and the evidence or factual findings used to apply it must remain distinguishable.
4. **Model is not authority.** A Lean definition is a formal representation of a proposition; it does not become law by being encoded or compiled.
5. **Proof is conditional.** A theorem establishes a derivation from its definitions and premises. It does not independently validate the source, interpretation, evidence or factual truth of those premises.
6. **Actors and roles are contextual.** A natural person, juristic person, state, organ of state or institution may occupy different roles in different provisions. Do not collapse the underlying entity into the role it occupies.
7. **Normative force is not semantic completeness.** Words such as “must”, “may” and “is entitled” are linguistic indicators. They do not alone specify trigger, scope, conditions, exceptions, addressee or consequence.
8. **Time is explicit.** Every claim about operative law must identify the relevant temporal frame where enactment, commencement, amendment, suspension, repeal or transition may matter.
9. **No false equivalence.** Rights, interests, duties, powers, competences, permissions, prohibitions, remedies and procedures are related but non-interchangeable concepts.
10. **Open texture remains visible.** Standards such as reasonableness, fairness, necessity and proportionality require a recorded assessment; they must not be presented as mechanically decidable merely because a type exists.

## 3. Core entity classes

| Stable ID | Concept | Definition and boundary |
|---|---|---|
| `ZA-CONST:SourceArtifact` | Source artefact | An identifiable text or record with provenance, issuer, date/version and location. Examples include the constitutional text, an amendment Act, proclamation, Gazette, judgment or official record. |
| `ZA-CONST:Provision` | Provision | A uniquely addressable constitutional unit: preamble element, chapter, section, subsection, paragraph, schedule item or other source span. A provision is not itself a complete semantic rule. |
| `ZA-CONST:LegalInstrument` | Legal instrument | An instrument with a legally relevant form and status, such as the Constitution, an Act, proclamation or regulation. A Bill is a proposal and must not be classified as enacted law. |
| `ZA-CONST:TemporalState` | Temporal state | The status of a provision or instrument at a specified time, including enacted, not-yet-commenced, in-force, amended, repealed, suspended, expired or transitional. |
| `ZA-CONST:LegalNorm` | Legal norm | A legally operative normative proposition attributable to a source and temporal state. It may impose, permit, prohibit, confer, constitute or regulate. |
| `ZA-CONST:NormativeElement` | Normative element | A component of a norm, such as addressee, conduct, trigger, condition, qualification, exception, standard, consequence or temporal scope. |
| `ZA-CONST:Actor` | Actor | An entity capable of occupying a legally relevant role, including a natural person, juristic person, State or public institution. |
| `ZA-CONST:Institution` | Institution | An organised public body or constitutional institution with a legally defined identity, composition, function or status. |
| `ZA-CONST:LegalRole` | Legal role | The capacity in which an actor participates in a particular legal relation, such as right-holder, duty-bearer, decision-maker, applicant, respondent or oversight body. A role is not a separate actor. |
| `ZA-CONST:ProtectedInterest` | Protected interest | The interest, value or legal position that a right or norm is directed to protect; it is not automatically a freestanding right. |
| `ZA-CONST:Right` | Right | A legally protected claim, freedom, entitlement or status held by a recognised holder, subject to its constitutional scope and qualifications. |
| `ZA-CONST:Duty` | Duty | A legally required act, omission, restraint, protection or positive measure owed by an identified bearer within a defined scope. |
| `ZA-CONST:Power` | Power | A legally conferred ability to alter legal relations or produce legally recognised effects, subject to conditions and limits. |
| `ZA-CONST:Competence` | Competence | A legally allocated field or capacity of authority, including legislative, executive, judicial or administrative jurisdiction. Competence is not synonymous with an unrestricted power. |
| `ZA-CONST:Permission` | Permission | A legally allowed course of conduct. Permission does not by itself impose a duty to act. |
| `ZA-CONST:Prohibition` | Prohibition | A legal norm forbidding specified conduct in its defined scope. |
| `ZA-CONST:Procedure` | Procedure | A legally regulated sequence or set of requirements governing how an act, decision or institutional process is performed. |
| `ZA-CONST:Remedy` | Remedy | A legally available response to a violation, threatened violation or other recognised legal condition, including declaratory, prohibitory, mandatory or other appropriate relief. |
| `ZA-CONST:LegalStandard` | Legal standard | An evaluative or open-textured criterion used to determine legal sufficiency or permissibility, such as reasonableness, fairness, necessity or proportionality. |
| `ZA-CONST:Authority` | Authority | A source relied upon to support a legal proposition, with kind, legal weight, citation, pinpoint and precedential status recorded. |
| `ZA-CONST:LegalProposition` | Legal proposition | A bounded claim about the content, operation or interpretation of law, attributed to one or more authorities and scoped to its holding or persuasive force. |
| `ZA-CONST:Interpretation` | Interpretation | A reasoned account of the meaning or application of a legal text or norm, with method, authorities, assumptions, scope and review status. |
| `ZA-CONST:Evidence` | Evidence | Material relied upon to establish or contest a factual proposition or evaluative assessment. Evidence is not itself a legal rule or a judicial finding. |
| `ZA-CONST:FactualPremise` | Factual premise | A proposition about circumstances, conduct or events assumed, alleged, evidenced or found for a particular analysis. Its epistemic status must be explicit. |
| `ZA-CONST:Assessment` | Assessment | A scoped evaluation applying legal standards and norms to identified premises, evidence and context, with outcome and uncertainty recorded. |
| `ZA-CONST:FormalModel` | Formal model | A typed or logical representation of a legal norm, interpretation, relationship or assessment. It is a model of the domain, not an independent legal authority. |
| `ZA-CONST:FormalDeclaration` | Formal declaration | A Lean definition, structure, inductive type, predicate, theorem or other declaration implementing part of a formal model. |
| `ZA-CONST:FormalProposition` | Formal proposition | A proposition expressed in the formal system and available to be established by a proof. |
| `ZA-CONST:Proof` | Proof | A kernel-checked derivation establishing a formal proposition from declared definitions and premises. |
| `ZA-CONST:AuditRecord` | Audit record | A traceable record of source mapping, legal review, semantic coverage, proof review, discrepancy or status. |

## 4. Normative structure

A complete semantic representation of a legal norm should identify, where applicable:

- **source and provision** — exact source artefact, version and provision span;
- **normative operator** — obligation, prohibition, permission, entitlement, conferral, constitution or procedure;
- **bearer / addressee** — actor or class of actors to whom the norm applies;
- **holder / beneficiary** — actor or class of actors whose right, interest or legal position is protected, where applicable;
- **conduct or legal effect** — required, forbidden, permitted or authorised act, omission or consequence;
- **trigger** — event or circumstance activating the norm;
- **conditions and qualifications** — elements that delimit when or how it applies;
- **exceptions and defences** — circumstances that disapply, qualify or excuse the general rule;
- **standard** — evaluative criteria governing compliance or validity;
- **consequence / remedy** — legal effect of compliance, breach, invalidity or other trigger;
- **relationships and cross-references** — dependencies on other provisions, instruments or legal propositions;
- **temporal scope** — relevant enactment, commencement, amendment, transition and duration.

Not every norm has every element. Absence must be represented as not applicable, not identified, unresolved or omitted from the current model; it must not be silently treated as satisfied.

## 5. Canonical relationships

| Relationship ID | From → To | Meaning |
|---|---|---|
| `ZA-CONST:hasSource` | LegalNorm → SourceArtifact | The norm is grounded in the identified source. |
| `ZA-CONST:locatedAt` | Provision → SourceArtifact | The provision occupies a specific span in a source artefact. |
| `ZA-CONST:partOf` | Provision → Provision | A provision is structurally contained in another provision or constitutional division. |
| `ZA-CONST:amends` | LegalInstrument → LegalInstrument / Provision | An instrument amends another instrument or identified provision. |
| `ZA-CONST:commencesAt` | LegalInstrument / Provision → TemporalState | The instrument or provision becomes operative at the identified time, subject to its terms. |
| `ZA-CONST:hasTemporalState` | LegalInstrument / LegalNorm → TemporalState | Records legal status for a specified time. |
| `ZA-CONST:addressedTo` | LegalNorm → Actor / LegalRole | Identifies the norm's addressee or bearer. |
| `ZA-CONST:heldBy` | Right → Actor / LegalRole | Identifies the holder of a right. |
| `ZA-CONST:owedBy` | Duty → Actor / LegalRole | Identifies the duty-bearer. |
| `ZA-CONST:protects` | Right / LegalNorm → Interest / Actor | Identifies the protected interest or beneficiary. |
| `ZA-CONST:confers` | LegalNorm → Power / Competence / Right | Records a legal conferral. |
| `ZA-CONST:constrainedBy` | Power / Competence / LegalNorm → LegalNorm / LegalStandard | Records a legal limit or condition. |
| `ZA-CONST:requires` | LegalNorm / Procedure → NormativeElement / Procedure | Records a required condition, step or element. |
| `ZA-CONST:qualifiedBy` | LegalNorm → Exception / Qualification / LegalStandard | Records a qualification or exception. |
| `ZA-CONST:interpretedBy` | LegalNorm → LegalProposition / Interpretation | Links a norm to an interpretive proposition or analysis. |
| `ZA-CONST:supportedBy` | LegalProposition / Assessment → Authority / Evidence | Records supporting legal authority or evidential material; the two kinds must remain distinguishable. |
| `ZA-CONST:appliesTo` | Assessment / LegalNorm → FactualPremise / Context | Defines the scope of application. |
| `ZA-CONST:mayGiveRiseTo` | Breach / LegalCondition → Remedy | Records a possible remedial consequence without presuming entitlement in every case. |
| `ZA-CONST:formalises` | FormalModel → LegalNorm / Interpretation / Assessment | Identifies what the formal model represents. |
| `ZA-CONST:implementedBy` | FormalModel → FormalDeclaration | Links a conceptual model to Lean declarations. |
| `ZA-CONST:proves` | Proof → FormalProposition | Identifies the proposition established by a proof. |
| `ZA-CONST:tracedBy` | Domain entity → AuditRecord | Links an entity to its source, model, review or coverage record. |

Relationships are directional. Do not infer an inverse, transitive closure, legal consequence or entailment unless it is expressly defined and justified.

## 6. Mandatory distinctions

The following distinctions are invariants of repository modelling:

| Distinction | Required treatment |
|---|---|
| Source artefact vs legal instrument | A text transcription is a source artefact; its legal status depends on the instrument and its provenance. |
| Enacted vs commenced | Enactment, assent, publication and commencement are separate events. |
| Historical text vs current law | Preserve historical wording and separately represent the operative text at the relevant date. |
| Provision vs norm | A source span may contain several norms, or structural text with no independently modelled norm. |
| Norm vs interpretation | Do not present an interpretive proposition as verbatim constitutional text. |
| Authority vs proposition | Cite the authority and record the precise proposition it supports; do not treat a case citation alone as a rule. |
| Holding vs obiter / concurrence / dissent | Preserve court, judgment, separate opinions, paragraph pinpoints and precedential weight. |
| Legal standard vs assessment | The standard is the criterion; the assessment is its application to context and premises. |
| Evidence vs fact | Evidence supports a factual proposition; it is not identical to the fact alleged or found. |
| Right vs duty | A right may correlate with duties, but the duty's bearer, content, scope and applicability must be separately modelled. |
| Power vs competence | A competence allocates jurisdiction or field; a power is a legally conferred capacity exercised within constraints. |
| Permission vs obligation | A permission does not imply a duty to exercise it. |
| Model vs law | Formal declarations are representations, not legal sources. |
| Proof vs truth of premises | A proof validates inference under premises, not the real-world truth or legal correctness of those premises. |
| Structural coverage vs semantic coverage | An index, type or declaration is not proof that the operative rule is fully represented. |

## 7. Mapping to the existing Lean architecture

The ontology is the conceptual authority; Lean modules are its executable/formal projections. Existing declarations should be mapped to these concepts rather than duplicated merely to mirror ontology labels.

| Ontology concept | Existing Lean location / representation | Mapping note |
|---|---|---|
| Provision | `SouthAfricaConstitution.ProvisionRef` in `lean/SouthAfricaConstitution.lean` | Addressing structure; clause paths and suffix-bearing provision identity remain in canonical coverage registers. |
| Actor / addressee | `Bearer`, `Rights.Holder`, `Rights.DutyBearer` | Distinct context-specific classifications; do not collapse them into one enumeration without a demonstrated need. |
| Normative element | `NormativeForce`, `NormativeAnnotation` | Annotation is classification, not complete semantic formalisation. |
| Founding value | `FoundingValue`, `foundingValueGroups` | Section 1 catalogue. |
| Right / duty | `Rights.Right`, `Rights.StateDuty`, `Rights.Section7DutyContent` and detailed rights models | Rights and section 7(2) duties are distinct typed concepts. |
| Authority / legal standard | `Interpretation.AuthorityKind`, `AuthorityWeight`, `InterpretiveAuthority`, `InterpretiveStandard` | Existing register structures preserve source kind, weight and open-textured standards. |
| Evidence / assessment | `Interpretation.EvidenceReference`, `StandardAssessment`, `AssessmentOutcome`, `ReviewState` | Assessments remain scoped and reviewable. |
| Formal model / proof | Domain structures, predicates and theorem declarations across `SouthAfricaConstitution.*` | The declaration-level dependency audit remains separately outstanding. |
| Source / temporal state | `SOURCE_MANIFEST.tsv`, `AMENDMENT_REGISTER.md`, `AMENDMENT_COMMENCEMENT_AUDIT.md`, `CURRENT_LAW_SOURCE_AUDIT.md` | Registers currently carry much of this provenance; do not imply a complete unified Lean representation exists. |

This mapping is intentionally descriptive. It does not assert that every ontology class has a complete Lean implementation. Gaps between ontology and implementation are work items, not grounds to weaken the ontology.

## 8. Referencing convention

Use the stable identifier when a reference must be unambiguous across files or tools. Use the preferred label in prose.

- Markdown: link to the relevant ontology section (for example, [Core entity classes](CORE_ONTOLOGY.md#3-core-entity-classes)); use the stable ID in data or cross-repository interfaces.
- TSV/CSV: use the stable ID in a dedicated `ontology_id` column when the record is genuinely about a core concept. Do not retrofit every row where the type is already unambiguous or where it would add noise.
- Lean: use existing domain namespaces and declarations; add a doc comment linking to the ontology ID for foundational or cross-cutting declarations when practical. Do not add stringly typed ontology IDs to runtime structures without a concrete consumer.
- Website: explain concepts in accessible language and link to the ontology where a technical definition or relationship is relevant.
- New domain term: propose it in the ontology first; record aliases, exclusions and relationships. Never reuse an identifier with a changed meaning.

## 9. Governance and change control

- This file is the canonical conceptual definition; `TERMS.tsv` is its compact machine-readable index; `MAPPING_REGISTER.tsv` records its application to repository artefacts and the status of each mapping.
- Version changes: **patch** for clarification without semantic change; **minor** for backward-compatible additions; **major** for changed or retired meanings or relationship semantics.
- Stable identifiers are immutable. Retired concepts remain listed with status `DEPRECATED` and a replacement pointer; identifiers are never recycled.
- A change affecting existing records, Lean declarations, audits or public explanations must update those consumers in the same workstream.
- Do not introduce an ontology class solely because a word appears in the Constitution. Classes represent reusable domain concepts, not a thesaurus of every noun.
- Do not introduce OWL/RDF or an external ontology runtime until a concrete interoperability or reasoning requirement justifies it. The current canonical format is this documented conceptual ontology plus the TSV index and the Lean formal model.
- Every substantive ontology change must be reviewed for legal-domain correctness, consistency with the source/authority distinctions above, and impact on existing model mappings.

## 10. Out of scope

This core ontology does not attempt to encode every doctrinal theory, factual scenario, legal test, individual constitutional provision or every term used in judgments. Those belong in provision-specific models, authority records or specialised extensions that reference this core. It does not determine disputed law, adjudicate evidence, or issue legal advice.
