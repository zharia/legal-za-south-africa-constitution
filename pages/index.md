---
title: A Constitution for everyone
seo_title: "South Africa's Constitution — Made Legible to Everyone"
description: "Explore the Constitution of the Republic of South Africa: its founding values, Bill of Rights, institutions and the possibilities of formalising constitutional rules in Lean."
keywords:
  - "South African Constitution"
  - "Constitution of the Republic of South Africa"
  - "Bill of Rights"
  - "constitutional democracy"
  - "Lean 4"
  - "formal verification"
  - "constitutional law"
seo_image: "https://images.unsplash.com/photo-1577948000111-9c970dfe3743?auto=format&fit=crop&w=1200&h=630&q=85"
seo_image_alt: "Union Buildings in Pretoria, seat of South Africa's national executive"
---
<section class="hero">
  <div class="hero-inner">
    <img class="hero-flag" src="{{ '/assets/images/sa-flag.svg' | relative_url }}" alt="South African flag" width="76" height="51" fetchpriority="high">
    <span class="eyebrow">The Republic · The supreme law</span>
    <h1>A nation is stronger when its people can read its rules.</h1>
    <p>South Africa's Constitution is more than a legal text. It is the architecture of our democracy: a promise of dignity, freedom, equality and accountable public power. This project makes that architecture easier to explore—and asks what becomes possible when parts of it are expressed in machine-checkable logic.</p>
    <p class="hero-note">An independent educational project—not legal advice. The repository’s pinned source corpus is a historical snapshot; consult the current official text for legal use.</p>
    <div class="hero-actions"><a class="button" href="{{ '/explore/' | relative_url }}">Explore the Constitutional Atlas <span>→</span></a><a class="button ghost" href="{{ '/constitution/' | relative_url }}">Discover the Constitution</a></div>
  </div>
</section>
<section class="section">
  <div class="wrap split">
    <div data-reveal class="reveal"><span class="kicker">A shared inheritance</span><h2>Not merely a document. A framework for how we live together.</h2><p class="lead">Adopted in 1996, the Constitution establishes the Republic's founding values, distributes public authority, protects rights and provides mechanisms through which power can be questioned.</p><p>Its promises are neither self-executing nor self-preserving. They require institutions, public understanding, lawful conduct and continuing scrutiny.</p><a class="button" href="{{ '/constitution/' | relative_url }}">Explore the constitutional order →</a></div>
    <div class="image-panel" role="img" aria-label="South African landscape beneath a vast sky"><span class="caption">One republic. Many voices. A common law.</span></div>
  </div>
</section>
<section class="section status-strip"><div class="wrap"><div class="section-intro"><span class="kicker">Accepted formalisation · 28 December 2026</span><h2>Every operative constitutional clause accounted for.</h2><p>The Constitution-only source-to-model inventory is complete. The new six-view Constitutional Atlas makes the structure, exact text, explicit references, section 239 defined terms and enacted amendment effects explorable. The model remains a research representation, not an authoritative consolidation or legal opinion.</p></div><div class="stat-row"><div class="stat"><strong>1,579 / 1,579</strong><span>Numbered clauses modelled</span></div><div class="stat"><strong>41</strong><span>Standalone unnumbered operative spans modelled</span></div><div class="stat"><strong>18 · 101</strong><span>Amendment Acts validated · amendment effects linked</span></div><div class="stat"><strong>125 · 192</strong><span>Explicit section references · defined-term occurrences</span></div></div><p class="small-note"><a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/lean/COVERAGE_REPORT.md">Coverage report</a> · <a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/lean/FORMALIZATION_STATUS.md">Formalisation status</a> · <a href="https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286">Lean verification</a> · <a href="https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319187888">Pages deployment</a></p></div></section>
<section class="section dark">
  <div class="wrap"><div class="section-intro"><span class="kicker">A constitution you can interrogate</span><h2>From words on a page to structure you can inspect.</h2><p>Alongside the source text, this repository contains a Constitution-only Lean 4 formalisation. Its accepted source-to-model inventory covers all 1,579 numbered clauses and 41 standalone unnumbered operative text spans, with no PARTIAL operative clauses. Exact-head CI passed on 28 December 2026. The Atlas offers a relationship graph, sunburst structure, source reader, amendment timeline, chapter matrix and native chord diagram. The model's scope, source qualifications and proof limitations remain explicit.</p></div>
    <div class="grid">
      <article class="card" data-reveal><span class="number">01</span><h3>Explore the Atlas</h3><p>Navigate the 244 indexed sections, inspect three evidence-backed relationship layers, and follow the amendment record through six coordinated views.</p><a href="{{ '/explore/' | relative_url }}">Open the Constitutional Atlas →</a></article>
      <article class="card" data-reveal><span class="number">02</span><h3>Read the law</h3><p>Understand the Preamble, founding values, Bill of Rights, institutions, provinces, municipalities and public finance.</p><a href="{{ '/constitution/' | relative_url }}">The constitutional landscape →</a></article>
      <article class="card" data-reveal><span class="number">03</span><h3>Inspect the model</h3><p>See how provisions, conditions, powers and relationships can be represented in a proof assistant.</p><a href="{{ '/formalisation/' | relative_url }}">Lean, explained →</a></article>
      <article class="card" data-reveal><span class="number">04</span><h3>Imagine the utility</h3><p>Explore traceability, consistency checks, amendment impact analysis and new forms of civic technology.</p><a href="{{ '/possibilities/' | relative_url }}">What becomes possible →</a></article>
    </div>
  </div>
</section>
<section class="breather"><div class="wrap"><span class="eyebrow">The constitutional idea</span><blockquote>“The Republic of South Africa is one, sovereign, democratic state.”</blockquote><p>Section 1 · Founding provision</p></div></section>
<section class="section">
 <div class="wrap"><div class="section-intro"><span class="kicker">Explore by theme</span><h2>The great questions of our constitutional order.</h2><p>The Constitution is a connected system. Each chapter has its own subject, but none exists in isolation.</p></div>
 <div class="image-accordion">
  <details open><summary style="--panel:url('https://images.unsplash.com/photo-1529107386315-e1a2ed48a620?auto=format&fit=crop&w=900&q=80')">Rights & dignity</summary><p>Equality, human dignity, life, freedom, privacy, expression, association, education, access to courts and the limitations framework.</p></details>
  <details><summary style="--panel:url('https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=900&q=80')">Institutions & power</summary><p>Parliament, the President, Cabinet, courts, independent institutions and the rules that make public authority accountable.</p></details>
  <details><summary style="--panel:url('https://images.unsplash.com/photo-1473448912268-2022ce9509d8?auto=format&fit=crop&w=900&q=80')">Provinces & local government</summary><p>Co-operative government, provincial competence, municipalities and the allocation of responsibilities across spheres.</p></details>
  <details><summary style="--panel:url('https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=900&q=80')">Public accountability</summary><p>Public finance, administration, security services, Chapter 9 institutions and mechanisms of oversight.</p></details>
 </div></div>
</section>
<section class="section blue">
 <div class="wrap split"><div><span class="kicker">The formalisation project</span><h2>Precision without pretending that law is simple.</h2><p>A proof assistant can verify that a theorem follows from its formal premises. It cannot, by itself, decide what an ambiguous constitutional phrase ought to mean, establish disputed facts, or confer legal authority on a model.</p><p>The discipline lies in making assumptions visible, keeping sources traceable, and refusing to disguise gaps as certainty.</p><a class="button" href="{{ '/project/' | relative_url }}">Read the project's scope →</a></div><div><div class="code-panel"><span class="muted">-- A deliberately simple illustration</span><br>theorem supremacy_is_explicit<br>  (h : Constitution.supremeLaw = true) :<br>  Constitution.supremeLaw = true := by<br>  exact h<br><br><span class="muted">-- A proof checks the formal statement.<br>-- The legal meaning still depends on the model.</span></div><p class="small-note">Illustrative Lean-like notation, not a quotation from the repository's theorem library.</p></div></div>
</section>
<section class="section tight"><div class="wrap"><div class="section-intro"><span class="kicker">Begin here</span><h2>Curiosity is a constitutional virtue.</h2><p>Read the source, inspect the formalisation, challenge the assumptions, and help make the model more exact.</p><div class="hero-actions"><a class="button" href="https://github.com/zharia/legal-za-south-africa-constitution">View the repository ↗</a><a class="button" href="{{ '/possibilities/' | relative_url }}">Explore the opportunities →</a></div></div></div></section>
