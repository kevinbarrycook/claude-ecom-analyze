---
name: ecom-collection-audit
description: Audit an ecommerce collection, brand, or curated landing page (e.g., /collections/summer-2026, /brands/nike, /shop/gift-guides/under-50). Triple-frame scoring (Google SEO / AI citations / CRO). Use when the user runs /ecom-analyze collection or passes a URL resolving to a curated page that groups products by theme, brand, season, occasion, or campaign rather than by strict taxonomy.
---

# ecom-collection-audit

Audit a collection / brand / curated landing page. These pages are related to but distinct from category pages — they're grouped by *narrative* (brand story, seasonal theme, gift occasion, curated pick) rather than by taxonomy. That changes everything about how they should be built and what they should target.

## Category vs collection — why they're separate audits

| | Category | Collection / brand |
|---|---|---|
| Organizing principle | Taxonomy (product type) | Theme / brand / occasion |
| Keyword target | Head commercial term | Mid/long-tail modified terms (brand, seasonal, occasion) |
| Content balance | Grid-dominant | Story + grid in roughly equal weight |
| Lifespan | Permanent | Often seasonal / campaign-bound |
| SEO priority | Must rank | Rank + brand storytelling + campaign conversion |
| Example | `/running-shoes` | `/brands/hoka`, `/collections/holiday-gifts-under-100` |

If in doubt, ask the URL: does it target a product type, or a theme? Theme → collection audit.

## Signals to pull from the URL

Use `web_fetch`, then inventory:

- `<title>`, meta, canonical
- H1 and any secondary headlines or subtitles
- **Hero / banner content** (image, video, copy) — collections almost always have a hero; categories often don't
- Brand or theme narrative copy — length, placement, tone
- Product grid: as with category, but often curated/smaller
- Schema: `CollectionPage`, `ItemList`, possibly `Brand` if this is a brand page
- Visible brand elements: logo, brand story, founder story, brand values
- Cross-sell to related collections or parent categories
- Editorial content: lookbooks, editorial photography, "shop the look", styling notes
- Expiry / seasonality signals (does the page signal when it's valid? "Summer 2026")

## Google pillar (33 points)

| Check | Points | What good looks like |
|---|---|---|
| Title tag | 2 | Includes collection/brand name + qualifier (brand + "official store", collection + year/season) |
| Meta description | 2 | Campaign hook + key selling point; distinct from category meta style |
| H1 | 2 | Matches collection/brand name; for brand pages, typically just the brand name |
| Narrative copy | 4 | 200–500 words of theme-specific copy; tells the brand story or collection concept |
| Keyword coverage | 2 | Brand name + variations, theme terms, associated product types appear naturally |
| Canonical tag | 3 | Self-canonical, absolute URL; seasonal/campaign pages canonical to the evergreen version if one exists |
| hreflang (if multi-market) | 2 | Present across localized versions of the collection/brand, `x-default`, reciprocal; full credit if single-market site |
| Internal links | 3 | Links to parent category, related collections, featured PDPs within the collection |
| Breadcrumb schema | 2 | `BreadcrumbList` present, reflects collection's place in IA |
| CollectionPage schema | 3 | `CollectionPage` schema with `hasPart` / `ItemList` referencing products |
| Brand schema (if brand page) | 2 | `Brand` schema with `logo`, `url`, `sameAs` (socials), `description` |
| URL structure | 1 | `/brands/hoka` or `/collections/summer-2026` — not query parameters |
| Expiry handling | 2 | If seasonal/campaign: evergreen plan year-over-year, or a canonical/redirect plan when it expires |
| Image SEO | 1 | Hero image has alt text describing the collection/brand; lookbook images alt-tagged |
| AI content smell test | 2 | Narrative copy doesn't read as AI-generated. See `../ecom-analyze/references/ai-content-smell-test.md`. **If page reads as fully AI-generated, score caps at 70.** |

## AI citations pillar (33 points)

Collection/brand pages get cited when LLMs answer brand-identity questions ("what does Hoka specialize in") and occasion/theme questions ("best gift ideas under $100"). This is a *high-value AI citation surface* that most sites neglect.

| Check | Points | What good looks like |
|---|---|---|
| Brand / theme declaration | 5 | First 50 words state unambiguously what the brand/collection *is* \u2014 not marketing fluff |
| Entity clarity | 4 | Explicit entity markers: brand name, founding year, specialization, parent company if relevant |
| Specificity | 5 | Concrete claims: "founded 2009 in France", "carbon-plated trail running shoes", "47 gift ideas under $100" \u2014 facts an LLM can lift |
| Featured product callouts | 4 | Named hero products with concrete attributes \u2014 gives LLMs a "which product should I buy" answer |
| Narrative coherence | 3 | The collection has a thesis (who it's for, why these products, what problem it solves) \u2014 not just "our favorites" |
| Editorial dates / recency | 3 | Seasonal collections signal their validity window ("Updated for Summer 2026") \u2014 helps LLMs avoid citing stale collections |
| Schema for entity recognition | 4 | `Brand` schema for brand pages, `CollectionPage` + `ItemList` with real product references |
| Citable quotables | 5 | At least one "stat capsule" or "hero fact" block: "Trusted by 200,000 customers since 2015" |

## CRO pillar (34 points)

Collection-page CRO is about **intent alignment** — a shopper landing on "Gifts for Dad Under $100" has a very different mental state than one landing on "Standing Desks". The page should match that state.

| Check | Points | What good looks like |
|---|---|---|
| Hero matches intent | 5 | The hero visual and copy immediately confirm "yes, this is the collection you came for" |
| Narrative-to-grid balance | 4 | Story at the top, but products reachable without excessive scrolling. Hero should not eat the entire viewport. |
| Featured / curated picks | 5 | 2\u20135 pre-curated picks highlighted above or alongside the grid \u2014 reduces decision paralysis |
| Filter relevance | 4 | Filters match the collection's intent: gift collection shows "for him/her/kids", "under $X"; brand page shows "product type", "new releases" |
| Product card completeness | 4 | Same bar as category: image, title, price, rating minimum |
| Cross-sell placement | 4 | "You might also like" or "Related collections" placed after grid, not above |
| Campaign urgency (where truthful) | 3 | Seasonal collections show honest urgency (ending date, holiday countdown) \u2014 never fabricated |
| Brand trust signals | 3 | For brand pages: reviews/ratings aggregation, "years carrying this brand", "authorized retailer" badge where applicable |
| Path to parent category | 2 | Clear way to escape to the broader category ("see all running shoes") \u2014 collection shouldn't trap visitors |

## How to run

1. Fetch URL via `web_fetch`.
2. Determine whether it's brand / seasonal / thematic — the schema recommendation changes.
3. Walk all three checklists.
4. Flag red flags below.
5. Sum pillars.
6. Pick top 5 fixes.
7. Render report.

## Red flags that automatically cap the score at 70

- Hero takes up 100% of viewport and product grid requires scroll past it (especially on mobile)
- Collection is seasonal but has no expiry plan — page will still show "Summer 2024" in 2026
- Brand page with no brand schema AND no visible brand story (just a filtered grid)
- Fewer than 4 products in the collection (too thin to justify a page)
- Narrative copy is generic marketing language with no concrete claims (LLMs won't cite, Google sees thin content)
- No link back to parent category or main shop
- Product grid is entirely JavaScript-rendered with no server-rendered fallback (LLM crawlers like GPTBot, ClaudeBot, and PerplexityBot largely don't execute JavaScript — a JS-only grid is invisible to them, which makes the page un-citable regardless of other signals)
- Page content reads as fully AI-generated (heavy em-dash use, multiple tropes from `../ecom-analyze/references/ai-content-smell-test.md`, uniform rhythm, predictable tri-colon structure) — automatic cap at 70 regardless of other scores

## Reference docs to load if needed

- `../ecom-analyze/references/ai-citation-signals.md`
- `../ecom-analyze/references/cro-signals.md`
- `../ecom-analyze/references/ecommerce-schema.md` — specifically Brand, CollectionPage, ItemList patterns

## Output

Use the report template at `../ecom-analyze/templates/audit-report.md`.
