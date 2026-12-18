# Constitution & Lean — GitHub Pages site

This standalone public-facing site is built with Jekyll from this directory. It is intentionally separate from the repository's existing multilingual Constitution publication and its FTP/SSH deployment workflow.

## Local build

The site uses the same Jekyll dependency already declared in the repository root:

```sh
bundle install
bundle exec jekyll build --source pages --destination _site-pages
bundle exec jekyll serve --source pages --destination _site-pages
```

## Deployment

`.github/workflows/pages.yml` builds this directory and deploys the generated static site using GitHub Pages Actions. The site is published at the repository's GitHub Pages URL. The existing root-level Jekyll publication and its deployment workflow are not changed.

## Design and accessibility

Responsive editorial layout, semantic HTML, keyboard skip link, mobile navigation, reduced-motion handling, progressive enhancement, image alt text, and no JavaScript dependency for core content. Decorative photography is loaded from Unsplash; the South African flag is included as a local vector asset.
