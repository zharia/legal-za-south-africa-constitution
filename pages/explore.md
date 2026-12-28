---
title: Constitutional Atlas
seo_title: "Explore South Africa's Constitution — Constitutional Atlas"
description: "Explore the structure, exact source text, explicit cross-references and amendment history of the Constitution of the Republic of South Africa."
keywords:
  - South African Constitution
  - constitutional atlas
  - constitutional sections
  - constitutional relationships
seo_image: "https://images.unsplash.com/photo-1577948000111-9c970dfe3743?auto=format&fit=crop&w=1200&h=630&q=85"
seo_image_alt: "Union Buildings in Pretoria"
---
<section class="page-hero" style="--hero-image: url('{{ page.seo_image }}')">
  <div class="wrap">
    <span class="eyebrow">The Constitutional Atlas</span>
    <h1>Explore the architecture of the Constitution.</h1>
    <p>Move through all fourteen chapters and 244 indexed sections. Follow explicit references between provisions, inspect the enacted amendment record, and read the exact pinned source text behind every section.</p>
  </div>
</section>
<section class="atlas-page" data-constitutional-atlas data-bundle-url="{{ '/assets/data/atlas/atlas-bundle.json' | relative_url }}">
  <div class="wrap">
    <div class="atlas-intro">
      <span class="kicker">A constitutional instrument, made navigable</span>
      <h2>Structure. Relationships. Text. Change.</h2>
      <p>The Atlas is a source-traceable exploration tool. The Chapters & provisions view is a navigable hierarchy of all fourteen chapters and their provisions. The Relationships view separately displays explicit constitutional section references and exact occurrences of the three terms defined in section 239; amendment effects are shown separately. Select a provision to read its formatted text inside the Atlas. These views do not infer legal meaning or replace the constitutional text.</p>
    </div>
    <div class="atlas-toolbar" role="search" aria-label="Search constitutional provisions">
      <label class="sr-only" for="atlas-search">Search section numbers, titles and exact source text</label>
      <input id="atlas-search" type="search" placeholder="Search sections, institutions, rights or exact wording…" autocomplete="off">
      <label class="sr-only" for="atlas-chapter-filter">Filter by chapter</label>
      <select id="atlas-chapter-filter"><option value="all">All chapters</option></select>
      <button id="atlas-reset" type="button">Reset exploration</button>
    </div>
    <div id="atlas-search-results" class="atlas-search-results" hidden aria-live="polite"></div>
    <p id="atlas-status" class="atlas-status" role="status" aria-live="polite">Loading the constitutional data bundle…</p>
    <nav class="atlas-tabs" aria-label="Constitutional Atlas views">
      <button type="button" data-atlas-view="atlas" aria-pressed="true">Relationships</button>
      <button type="button" data-atlas-view="structure" aria-pressed="false">Chapters &amp; provisions</button>
      <button type="button" data-atlas-view="read" aria-pressed="false">Read the text</button>
      <button type="button" data-atlas-view="amendments" aria-pressed="false">Amendments</button>
      <button type="button" data-atlas-view="matrix" aria-pressed="false">Chapter matrix</button>
      <button type="button" data-atlas-view="chord" aria-pressed="false">Chapter chords</button>
    </nav>
    <div class="atlas-layout">
      <div class="atlas-main-panel">
        <div id="atlas-chart-panel">
          <div class="atlas-chart-heading">
            <div><h3>Interactive constitutional visualisation</h3><p>Select any node, segment, event or matrix cell to inspect its source context.</p><p class="atlas-legend" aria-label="Relationship legend"><span><i class="atlas-legend-textual"></i> Section reference</span><span><i class="atlas-legend-defined"></i> Defined term</span><span><i class="atlas-legend-amendment"></i> Amendment effect</span></p></div>
            <label for="atlas-defined-terms"><input id="atlas-defined-terms" type="checkbox" checked> Defined terms</label>
            <label for="atlas-amendment-effects"><input id="atlas-amendment-effects" type="checkbox" checked> Amendment effects</label>
            <label for="atlas-depth">Relationship depth
              <select id="atlas-depth"><option value="1">Direct links</option><option value="2">Two steps</option></select>
            </label>
          </div>
          <div id="atlas-chart" role="img" aria-label="Interactive visualisation of constitutional structure and relationships"></div>
          <div id="atlas-semantic-list" class="atlas-semantic"></div>
        </div>
        <section id="atlas-reader-view" class="atlas-reader" hidden aria-labelledby="atlas-reader-heading">
          <span class="kicker">Pinned constitutional source</span>
          <h3 id="atlas-reader-heading">Read the provision</h3>
          <div id="atlas-reader-text">Select a section to read its complete source span.</div>
        </section>
      </div>
      <aside id="atlas-inspector" class="atlas-inspector" aria-live="polite" aria-label="Selected constitutional item">
        <span class="kicker">Source inspector</span>
        <h3 id="atlas-selection-title">Constitutional Atlas</h3>
        <p id="atlas-selection-meta" class="atlas-selection-meta">Select a section, chapter or amendment.</p>
        <div id="atlas-selection-text" class="atlas-selection-text"></div>
        <div id="atlas-relationships"></div>
      </aside>
    </div>
    <div class="callout explorer-note">
      <strong>Source and scope:</strong> The section index contains the 243 canonical section numbers plus separately indexed section 230A. The pinned English text is a historical source snapshot, not a verified consolidated statement of current law. The relationship graph includes exact occurrences of the three express definitions in section 239 and enacted amendment-effect links. The amendment view uses the repository's 18 enacted constitutional Amendment Act records and 101 recorded effects. Ninety-seven effect-level commencement records remain unresolved from the in-scope sources and are not assigned inferred dates. No ordinary legislation, separate commencement instruments, judgments, case law, commentary or policy are included.
    </div>
    <div class="page-links">
      <a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/en/0-3-contents.md">Open constitutional source contents ↗</a>
      <a href="https://www.gov.za/documents/constitution-republic-south-africa-1996">Official government Constitution ↗</a>
      <a href="{{ '/formalisation/' | relative_url }}">Formalisation and verification</a>
      <a href="{{ '/project/' | relative_url }}">Project methodology</a>
    </div>
  </div>
</section>
<link rel="stylesheet" href="{{ '/assets/css/constitutional-atlas.css' | relative_url }}">
<script src="https://cdn.jsdelivr.net/npm/echarts@6.1.0/dist/echarts.min.js" defer></script>
<script src="{{ '/assets/js/constitution-atlas.js' | relative_url }}" defer></script>
