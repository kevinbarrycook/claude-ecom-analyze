---
name: ecom-category-audit
description: Audit an ecommerce category / taxonomy page (e.g., /category/running-shoes, /c/laptops). Triple-frame scoring (Google SEO / AI citations / CRO). Use when the user runs /ecom-analyze category or passes a URL resolving to a product grid page that represents a taxonomy node (a product type). Category pages are the revenue workhorses of ecommerce SEO \u2014 they typically target the highest-commercial-intent keywords on the site.
---

# ecom-category-audit

Audit a category page. These are the highest-stakes commercial pages on an ecommerce site — they target head-term commercial keywords ("running shoes", "standing desks") and carry the bulk of non-branded organic revenue. A bad category page is the single most expensive SEO failure an ecommerce site can have.

## What makes a category page different

- It's a **listing page**, not a content page — the products *are* the content. Copy is secondary.
- It targets **commercial-intent head terms**, not long-tail informational queries.
- It is the **convergence point** for filtered navigation, faceted search, and programmatic landing pages.
- Its CRO mechanics are fundamentally different from a PDP or blog: it's about *helping people narrow down*, not about closing the sale.

## Signals to pull from the URL

Use `web_fetch`, then inventory:

- `<title>`, meta, canonical, `og:*`
- H1 — critical; should match the category term exactly or with a minor qualifier
- Introductory copy — is there any? Where does it sit (above grid, below grid, collapsed)? Word count?
- Product grid: count of products visible, per-row count, product card content (image, title, price, rating, badges)
- Filter/facet UI: which facets are exposed, do they URL-rewrite or fragment-only?
- Sort options
- Pagination pattern — paginated? infinite scroll? load-more button?
- Schema: `BreadcrumbList`, `ItemList`, `CollectionPage`
- Breadcrumb trail — visible? matches site taxonomy?
- Internal links: to parent category, sibling categories, related categories, top brands/filters
- Supporting content blocks: buying guides, FAQ, "how to choose" modules
- Trust signals on the page itself (shipping banner, return policy, reviews aggregation)

## Google pillar (33 points)

| Check | Points | What good looks like |
|---|---|---|
| Title tag | 3 | Exact category term + brand, 50–60 chars, no "Buy X Online" keyword stuffing |
| Meta description | 2 | Describes the selection + a differentiator (free shipping, brand count, etc.) |
| H1 matches category term | 3 | Exact match or very close; no creative H1s on category pages |
| Intro copy present | 3 | 100–300 words above or immediately below the grid providing topical context |
| Keyword coverage in copy | 2 | Primary term + semantic siblings (brands, subtypes, attributes) naturally |
| Canonical tag | 3 | Self-canonical, absolute URL; filter/sort parameter combos canonical to clean URL where appropriate |
| hreflang (if multi-market) | 2 | Present across localized category versions, `x-default`, reciprocal; full credit if single-market site |
| Internal linking | 3 | Links to parent category, 3+ sibling categories, 5+ top subcategories or brands |
| Breadcrumb schema | 2 | `BreadcrumbList` JSON-LD present and matches visible breadcrumb |
| ItemList / CollectionPage schema | 3 | `CollectionPage` or `ItemList` schema listing the products |
| URL structure | 1 | Clean `/category/running-shoes` not `/p.php?cat=47&session=...` |
| Pagination handling | 2 | `rel=next/prev` OR consolidated via canonical OR paginated pages self-canonical (not all canonicalized to page 1) |
| Faceted navigation indexability | 2 | Filters that create index-worthy pages (brand, subtype) are crawlable; parameter combinations that shouldn't be indexed have `noindex` or canonical |
| AI content smell test | 2 | Intro copy and buying-guide modules don't read as AI-generated. See `../ecom-analyze/references/ai-content-smell-test.md`. **If page reads as fully AI-generated, score caps at 70.** |

## AI citations pillar (33 points)

Category pages are surprisingly citable — LLMs answering "what brands make running shoes" or "what should I look for in a standing desk" will cite well-structured category pages *if* they include the signals.

| Check | Points | What good looks like |
|---|---|---|
| Answer-first intro | 5 | The intro copy answers "what is this category and what's in it" in the first 50 words |
| Entity clarity | 4 | The category name, parent taxonomy, and what's included are explicitly stated |
| Brand/subtype listing | 5 | The page names the brands or subtypes it carries (either in copy or visible nav), not just products |
| Buying guide module | 5 | A "how to choose" / "what to look for" block with 3+ factors, written as scannable prose or lists |
| FAQ block with schema | 4 | 3+ Q&A pairs addressing common pre-purchase questions, with `FAQPage` schema |
| Specificity in copy | 4 | Concrete: price ranges, size ranges, material types, use cases \u2014 not "we offer a wide variety" |
| Attribute / facet disclosure | 3 | The facets visible on the page (brand, price, size, color, etc.) are indexable signals \u2014 they tell an LLM what dimensions matter |
| Author / brand authority | 3 | Brand authority signals present (years in business, specialization, expert curation claim) |

## CRO pillar (34 points)

Category-page CRO is about **narrowing friction** — getting a browser from "many options" to "these 3 options" without making them leave.

| Check | Points | What good looks like |
|---|---|---|
| Above-fold product density | 5 | 4+ products visible without scroll on desktop; at least 2 on mobile |
| Product card completeness | 5 | Each card shows: image, title, price (or "from"), rating, at minimum. Missing price or rating on a card is a serious CRO leak |
| Filter usability | 5 | Filters are visible (not buried in a modal), URL-rewriting (so users can share/bookmark filtered views), and apply without full page reload |
| Sort options | 3 | At minimum: popularity/bestseller, price asc/desc, newest, rating. Default sort is not "featured" with no signal of what that means |
| Scarcity / urgency signals | 3 | Where truthful: stock levels, "X sold in last 24h", "only 3 left" \u2014 never fabricated |
| Trust bar | 3 | Visible shipping threshold, return policy, customer service hours \u2014 usually header or just below H1 |
| No dead grid | 4 | Empty-state and zero-result filter combos return helpful suggestions, not a blank page |
| Navigation clarity | 3 | User can see where they are (breadcrumb) and where they came from (parent category link), and can jump sideways (sibling categories) |
| Mobile experience | 3 | Filter UI works on mobile without covering the products; product cards stack to 2 columns not 1 on reasonable phone widths |

## How to run

1. Fetch URL via `web_fetch`.
2. Walk all three checklists.
3. Flag any of the red flags below.
4. Sum the three pillars.
5. Pick top 5 fixes by `impact / effort`.
6. Render report using `../ecom-analyze/templates/audit-report.md`.

## Red flags that automatically cap the score at 70

- H1 doesn't match the category term (H1 says "Shop Now" or "Welcome")
- Zero intro copy and no buying guide (pure grid with no indexable text beyond product titles)
- All filter parameters are `noindex`'d when some clearly have search demand (brand, type)
- Pagination canonicalizes every page to page 1 (deep-inventory products never get crawled)
- No `BreadcrumbList` schema AND no visible breadcrumb
- Products listed without prices visible on card
- Product grid is entirely JavaScript-rendered with no server-rendered fallback (LLM crawlers like GPTBot, ClaudeBot, and PerplexityBot largely don't execute JavaScript — a JS-only grid is invisible to them, which makes the page un-citable regardless of other signals)
- Page content reads as fully AI-generated (heavy em-dash use, multiple tropes from `../ecom-analyze/references/ai-content-smell-test.md`, uniform rhythm, predictable tri-colon structure) — automatic cap at 70 regardless of other scores

## Reference docs to load if needed

- `../ecom-analyze/references/ai-citation-signals.md` — for AI pillar scoring
- `../ecom-analyze/references/cro-signals.md` — for CRO pillar scoring, category-specific heuristics
- `../ecom-analyze/references/ecommerce-schema.md` — for BreadcrumbList, CollectionPage, ItemList patterns

## Output

Use the report template at `../ecom-analyze/templates/audit-report.md`.
