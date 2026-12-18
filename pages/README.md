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

Responsive editorial layout with page-specific hero photography, prominent locally rendered South African flag, semantic HTML, active-page navigation, keyboard skip link, visible focus indicators, Escape/outside-click mobile menu dismissal, reduced-motion handling and progressive enhancement. Reveal effects never hide content when JavaScript is unavailable. Content images use lazy loading and asynchronous decoding; the landing-page flag is eagerly loaded. A branded, no-index 404 page provides recovery paths. Core content remains available without JavaScript.
