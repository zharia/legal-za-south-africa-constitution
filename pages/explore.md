---
title: Explore the Constitution
seo_title: "Explore the South African Constitution — Interactive Chapter & Section Map"
description: "Explore the structure of South Africa's Constitution through a searchable section index, an interactive relationship map and accessible chapter navigation."
keywords:
  - South African Constitution explorer
  - constitutional sections
  - Bill of Rights
  - constitutional structure
seo_image: "https://images.unsplash.com/photo-1577948000111-9c970dfe3743?auto=format&fit=crop&w=1200&h=630&q=85"
seo_image_alt: "Union Buildings in Pretoria"
---
<section class="page-hero" style="--hero-image: url('{{ page.seo_image }}')">
  <div class="wrap"><span class="eyebrow">A constitution you can navigate</span><h1>Explore the constitutional system.</h1><p>Move from chapter to section, follow thematic pathways, and see how the constitutional text is organised. The map is an exploratory aid; its thematic connections are editorial navigation, not claims of legal cross-reference.</p></div>
</section>
<section class="section constitution-explorer-section">
  <div class="wrap">
    <div class="section-intro"><span class="kicker">Interactive explorer</span><h2>Find the provision. See its context.</h2><p>Search by section number or subject, narrow the view to a chapter, or select a node in the network. Every provision links back to the repository's English source text.</p></div>
    <div class="explorer-toolbar" role="search" aria-label="Search the Constitution">
      <label class="explorer-search"><span class="sr-only">Search sections</span><input id="constitution-search" type="search" placeholder="Search a section, right, institution or phrase…" autocomplete="off"></label>
      <label class="explorer-filter"><span class="sr-only">Filter by chapter</span><select id="chapter-filter"><option value="all">All chapters</option></select></label>
      <button class="explorer-reset" id="explorer-reset" type="button">Reset view</button>
    </div>
    <div class="explorer-stats" id="explorer-stats" aria-live="polite"><span>Loading the constitutional index…</span></div>
    <div class="explorer-layout">
      <section class="explorer-map-panel" aria-labelledby="map-heading">
        <div class="explorer-panel-heading"><div><span class="kicker">The structure</span><h3 id="map-heading">Constitutional network</h3></div><span class="map-hint">Select a node · drag to arrange · scroll to zoom</span></div>
        <div id="constitution-network" data-index-url="{{ '/assets/data/constitution-map.json' | relative_url }}" role="img" aria-label="Interactive network map of constitutional chapters and sections. An equivalent searchable section list follows." aria-describedby="map-description"></div>
        <p id="map-description" class="small-note">Chapter nodes organise their sections. Fine connecting lines show editorial thematic pathways between related provisions; they are not exhaustive legal citations.</p>
      </section>
      <aside class="explorer-detail" id="section-detail" aria-live="polite" aria-label="Selected provision">
        <span class="kicker">Selected provision</span><p class="detail-empty">Choose a chapter or section in the map or list to inspect it here.</p>
      </aside>
    </div>
    <section class="explorer-index" aria-labelledby="index-heading">
      <div class="explorer-panel-heading"><div><span class="kicker">Accessible index</span><h3 id="index-heading">Browse by chapter and section</h3></div><span class="small-note">Works without the network visualisation</span></div>
      <div id="constitution-index" class="chapter-index">
        <p class="small-note">The chapter index will appear here. If interactive scripts are unavailable, use the source contents page below.</p>
      </div>
    </section>
    <div class="callout explorer-note"><strong>About the source:</strong> the explorer is a navigation index reconciled against the repository's canonical provision register. It includes the 243 canonical section numbers plus the separately indexed, suffix-preserving section 230A. Where the pinned English snapshot repeats a section label or omits a heading number, the explorer uses the canonical section number for navigation (including sections 52, 146, 192 and 226) without rewriting the underlying source text. The English corpus remains a historical source snapshot, not a verified consolidated statement of current law. Consult the official government publication for the current authoritative text.</div>
    <div class="page-links"><a href="https://github.com/zharia/legal-za-south-africa-constitution/blob/master/en/0-3-contents.md">Open the source contents ↗</a><a href="https://www.gov.za/documents/constitution-republic-south-africa-1996">Official government Constitution ↗</a><a href="{{ '/constitution/' | relative_url }}">Constitution overview</a></div>
  </div>
</section>
<script src="https://cdn.jsdelivr.net/npm/echarts@5.5.1/dist/echarts.min.js" defer></script>
<script src="{{ '/assets/js/constitution-explorer.js' | relative_url }}" defer></script>
