# Page Type Router

How to decide which audit to run when the user gives a URL without specifying.

## Priority order

1. Explicit user intent ("audit this product page")
2. URL pattern
3. DOM content after fetch

If (1) exists, use it and skip to the sub-skill. Otherwise (2) and (3) together.

## URL pattern heuristics

These are strong signals, not certainties — different platforms use different conventions.

| URL pattern | Likely page type |
|---|---|
| `/product/`, `/products/`, `/p/`, `.html` with SKU-like slug | Product |
| `/category/`, `/c/`, `/shop/`, `/collection/` (Shopify default) | Category or collection |
| `/collections/all`, `/shop/all` | Category (main grid) |
| `/brands/`, `/designers/`, `/manufacturers/` | Collection (brand) |
| `/collections/holiday-*`, `/gift-guides/`, `/lookbook/` | Collection (themed) |
| `/blog/`, `/articles/`, `/stories/`, `/guides/`, `/resources/`, `/journal/` | Blog |
| `/how-to-*`, `/what-is-*`, `/why-*`, `/best-*`, `/vs-*` slugs | Blog |

Platform-specific notes:

- **Shopify:** `/collections/<handle>/products/<handle>` or `/products/<handle>`. `/collections/<handle>` is either a category or collection depending on the handle semantics. Shopify uses "collection" generically for both.
- **WooCommerce:** `/product/<slug>` and `/product-category/<slug>` by default; sites often rewrite these.
- **BigCommerce:** `/categories/<slug>` and product URLs typically at the site root.
- **Magento / Adobe Commerce:** `.html` suffixes common on both categories and products.

## DOM content checks (after fetch)

If URL pattern is ambiguous, inspect the DOM:

### Product page indicators (any 2 of these → product)
- Visible price (typically `.price`, `[itemprop="price"]`, or in Product schema)
- Add-to-cart button
- Variant selectors (size, color swatches)
- `Product` JSON-LD schema present
- Single H1 that is a product name (not a category term)
- Reviews block or rating

### Category / collection page indicators
- Product grid with 4+ product cards
- Filter/facet UI visible
- Pagination present
- `CollectionPage` or `ItemList` schema

To distinguish **category** from **collection** once you know it's a listing page, look at:
- H1: category-term-only ("Running Shoes") → category; themed or branded name ("Summer 2026", "Nike Store") → collection
- Intro copy tone: taxonomic and factual → category; narrative and campaign-driven → collection
- URL: brand name or theme in path → collection; taxonomy term → category

### Blog / article indicators
- Long-form body copy (500+ words) with paragraph structure
- Author byline visible
- Publish date / last-updated date
- `Article` or `BlogPosting` schema
- H1 that's a full sentence or question, not a product/category noun phrase

## When to ask

If after URL pattern + DOM check you still have ambiguity (common on headless sites, unusual architectures, or pages that blend types):

Ask the user. One sentence is fine:

> "This URL could be a collection page or a product page. The grid of 3 items suggests collection, but there's also a price and add-to-cart button. Which audit would you like me to run?"

Don't guess when guessing costs you the entire audit's validity.

## Edge cases

**Homepage.** This audit system doesn't cover homepage audits in v0.1. Flag and offer to use the closest page type (usually not a great fit) or note that a homepage audit is planned.

**Cart / checkout pages.** Not in scope for v0.1. Flag explicitly.

**Search results page.** Treat as category for scoring, but flag that search pages have different indexability patterns (usually `noindex`).

**Landing pages for paid traffic.** These are typically collection-like. Use the collection audit but note the grade may be misleading because landing pages optimize for a narrow paid-traffic funnel, not organic.

**PLPs with a single product.** If "category" URL returns only one product, treat as category page scoring, but the "product density" CRO checks will fail. Flag to user — it's probably a category that's been over-pruned or a filter combination.
