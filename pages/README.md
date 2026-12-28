# Constitution & Lean — GitHub Pages site

This standalone public-facing site is built with Jekyll from this directory. It remains separate from the repository's multilingual Constitution publication and FTP/SSH deployment workflow.

## Local build

```sh
bundle install
bundle exec jekyll build --source pages --destination _site-pages
bundle exec jekyll serve --source pages --destination _site-pages
```

## Search and social metadata

The shared layout emits a unique descriptive title and meta description, canonical absolute URL, language and crawler directives, Open Graph metadata, Twitter/X large-image cards, and Schema.org JSON-LD describing the website and each page. Each page has tailored keywords, a social image and descriptive image alt text. The layout also advertises the generated sitemap.

The `jekyll-sitemap` plugin generates `sitemap.xml`. The root `robots.txt` permits indexing and advertises the sitemap. New pages should provide a distinctive `title`, concise factual `description`, relevant `keywords`, and (where appropriate) `seo_image` and `seo_image_alt`. Avoid keyword stuffing and never imply that the formal model is legally authoritative or complete.

## Deployment

`.github/workflows/pages.yml` builds this directory and deploys it through GitHub Pages Actions. The existing root-level publication and its deployment workflow are not changed.

## Design, performance and accessibility

Responsive editorial layout with page-specific hero photography, prominent locally rendered South African flag, semantic HTML, keyboard skip link, visible focus indicators and a searchable constitutional mega-menu. Repository links and source deep-links must target `zharia/legal-za-south-africa-constitution`; keep the configured Pages base URL aligned with that repository name. The menu indexes every chapter and section from the same JSON source as the explorer, supports direct chapter/section deep links, Escape dismissal, focus return and responsive desktop/mobile layouts. The site displays the accepted 28 December 2026 formalisation status and links to the current repository reports. Reduced-motion handling and progressive enhancement are retained. Reveal effects never hide content when JavaScript is unavailable. Content images use lazy loading and asynchronous decoding; the landing-page flag is eagerly loaded. A branded, no-index 404 page provides recovery paths. Core content remains available without JavaScript.


## Interactive constitutional explorer

The public site includes a searchable chapter/section explorer at `/explore/`. Its source index is `assets/data/constitution-map.json`, generated from the repository's English contents file. Apache ECharts renders the chapter/section network; the same index is exposed as a keyboard-operable, searchable chapter and section list. Gold network links are editorial thematic pathways for discovery, not exhaustive or authoritative legal cross-references. Keep the source provenance and historical-corpus caveat visible when extending the graph. ECharts is loaded from the pinned jsDelivr 5.5.1 distribution.


## Constitutional Atlas programme

The next planned evolution of the explorer is specified in [docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md](../docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md). It defines the six-view experience (relationship Atlas, structural sunburst, section reader, amendment timeline, chapter matrix and native ECharts chord), shared data contracts, evidence rules, navigation state, accessibility, responsive behaviour, performance budgets, CI gates and eight two-week implementation sprints.

The six-view Constitutional Atlas is now the primary explorer, linked prominently from the homepage and constitutional introduction. The former map and thematic pathway assets remain as a compatibility/fallback layer until the new Atlas passes exact-head CI and public browser acceptance. Do not treat existing gold editorial pathways as authoritative legal cross-references. The production relationship graph distinguishes 125 evidence-backed textual references from 192 exact occurrences of the three terms expressly defined in section 239; enacted amendment effects are a separate relationship type and timeline. The Constitution and its enacted constitutional Amendment Acts remain the exclusive legal source boundary.


## Constitutional Atlas — implementation

The former editorial pathway network has been superseded as the primary relationship experience by the six-view Constitutional Atlas at `/explore/`. Its generated data bundle is produced from the canonical section map, provision coverage register, pinned English source files and constitutional amendment replay. It contains 244 source-spanned section records, evidence-backed explicit references, and the 18-Act / 101-effect amendment history. See the repository's [Atlas user guide](../docs/CONSTITUTIONAL_ATLAS_USER_GUIDE.md), [data model](../docs/CONSTITUTIONAL_ATLAS_DATA_MODEL.md) and [execution log](../docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md).

The existing `constitution-map.json` remains the canonical navigation source and the old explorer may remain available as a fallback asset, but its editorial pathways are not legal relationship edges and are not counted in the Atlas.
