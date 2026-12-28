---
title: The project
seo_title: "About the South Africa Constitution Formalisation Project"
description: "Project scope, source provenance, formalisation principles, current limitations, roadmap and contribution guidance for the open-source South African Constitution and Lean project."
keywords:
  - "open source"
  - "South Africa Constitution project"
  - "Lean repository"
  - "legal source provenance"
  - "constitutional formalisation"
  - "contribute"
seo_image: "https://images.unsplash.com/photo-1577948000111-9c970dfe3743?auto=format&fit=crop&w=1200&h=630&q=85"
seo_image_alt: "Union Buildings in Pretoria"
---
<section class="page-hero" style="--hero-image: url('{{ page.seo_image }}')"><div class="wrap"><span class="eyebrow">Open work · Explicit limits</span><h1>Rigour is not a claim. It is a process others can inspect.</h1><p>This repository brings together a constitutional text corpus and a completed source-to-model Lean formalisation. Exact-head CI passed on 28 December 2026. The work remains transparent about provenance, coverage, unresolved commencement dates and source discrepancies.</p></div></section>
<section class="section"><div class="wrap prose"><span class="kicker">Operating principles</span><h2>Five rules for trustworthy formalisation.</h2><div class="accordion">
<details open><summary>Text before interpretation</summary><p>Formal claims must point to a constitutional provision and a known source version. Historical wording must not be silently presented as current law.</p></details>
<details><summary>No silent jurisprudence</summary><p>Interpretive choices must be explicit, with relevant authority and evidence recorded. A model should not smuggle contested legal conclusions into definitions.</p></details>
<details><summary>Separate syntax from semantics</summary><p>A word such as “must” is not a complete legal rule. The actor, object, conditions, exceptions, timing and consequences matter.</p></details>
<details><summary>No invented entailments</summary><p>Theorems must follow from stated definitions and premises. The model should expose missing premises rather than assume them away.</p></details>
<details><summary>Amendment-aware provenance</summary><p>Historical source wording and current law must remain distinguishable, with changes and commencement treated explicitly.</p></details>
</div></div></section>
<section class="section dark"><div class="wrap"><div class="section-intro"><span class="kicker">Current limits</span><h2>What must not be overstated.</h2></div><div class="grid two">
<div class="card"><h3>Current-law baseline</h3><p>The pinned English Markdown corpus is a historical transcription, not an authoritative consolidated publication. The enacted amendment texts are represented separately; unresolved commencement dates and identified transcription discrepancies remain explicit.</p></div>
<div class="card"><h3>Semantic coverage</h3><p>All 1,579 numbered clauses and 41 standalone unnumbered operative text spans are classified MODELLED, with zero PARTIAL. The combined inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED; the 80 unassessed entries are non-operative annotations, a structural caption and a superseded placeholder.</p></div>
<div class="card"><h3>Case-law interpretation</h3><p>Open-textured standards remain explicit inputs. This formalisation does not import case law or external interpretive doctrines; it does not algorithmically decide evaluative legal questions.</p></div>
<div class="card"><h3>Independent legal review</h3><p>A compiling Lean project is not a legal opinion. Independent South African constitutional-law review remains necessary before authoritative use.</p></div>
</div></div></section>
<section class="section"><div class="wrap"><div class="section-intro"><span class="kicker">A path to maturity</span><h2>From structural model to trusted resource.</h2></div><div class="timeline">
<article><h3>Establish the source baseline</h3><p>Pin the text corpus, record provenance and identify known discrepancies. The repository has source manifests and integrity checks.</p></article>
<article><h3>Complete clause-level source-to-model reconciliation</h3><p>Review every operative clause, qualification, exception, cross-reference and temporal condition. Distinguish a source index from a legally reviewed model.</p></article>
<article><h3>Reconcile enacted constitutional amendments and source discrepancies</h3><p>Validate the enacted constitutional amendment texts and preserve commencement uncertainty where the Amendment Act text itself does not establish a date.</p></article>
<article><h3>Strengthen proof quality</h3><p>Build meaningful theorems, negative tests and dependency documentation. Make the trusted computing base and assumptions clear.</p></article>
<article><h3>Independent review and public tooling</h3><p>Invite legal academics, practitioners, civil-society organisations and technologists to review the model and develop carefully scoped public tools.</p></article>
</div></div></section>
<section class="section blue"><div class="wrap prose"><span class="kicker">Contribute</span><h2>Help make the work more exact.</h2><p>Useful contributions include constitutional source verification, enacted amendment concordance, language and accessibility work, Lean engineering, proof review, validator maintenance and documentation.</p><ul><li><a href="https://github.com/zharia/legal-za-south-africa-constitution/tree/master/lean">Read the Lean project</a></li><li><a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/lean/PROGRESS.md">Review outstanding work</a></li><li><a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/lean/SOURCE_BASELINE.md">Inspect source provenance</a></li><li><a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/lean/AMENDMENT_REGISTER.md">Inspect the amendment register</a></li></ul><div class="callout"><strong>Contribution standard:</strong> identify the source, state the claim, show the reasoning, record uncertainty, and make the result reproducible.</div><a class="button" href="https://github.com/zharia/legal-za-south-africa-constitution">Open the repository ↗</a></div></section>
