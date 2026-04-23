---
name: ecom-product-audit
description: Audit an ecommerce product detail page (PDP). Triple-frame scoring (Google SEO / AI citations / CRO). Use when the user runs /ecom-analyze product or passes a URL resolving to a single-SKU or configurable product page (has a price, buy button, variant options). PDPs are where revenue actually closes, so the CRO pillar carries disproportionate real-world weight even though scoring is 33/33/34 like other page types.
---

# ecom-product-audit

Audit a product detail page. This is the page where money changes hands, so PDP quality directly = revenue. A PDP that's "fine on SEO but bad on trust signals" is worse than one "weaker on SEO but bulletproof on conversion" — the audit reflects that by holding the CRO pillar to a high bar.

## Signals to pull from the URL

Use `web_fetch`, then inventory:

- `<title>`, meta, canonical (critical on PDPs due to variant canonicalization issues)
- H1 — should be the product name, possibly with key attribute
- Product gallery: image count, whether videos or 360° views are present
- Price: displayed, "from $X" for variants, compare-at price
- Variant selectors (size, color, configuration)
- Stock status: in stock / out of stock / low stock
- Add-to-cart button visibility and positioning
- Product description: short (above fold) vs long (tabs or below fold)
- Bullet / feature list
- Technical specs — structured table or prose?
- Shipping info visibility
- Return policy visibility
- Reviews: count, average rating, review distribution, recent reviews visible?
- Q&A section
- Related products / cross-sell / upsell modules
- Schema: `Product`, `Offer`, `AggregateRating`, `Review`, `BreadcrumbList`
- Trust badges, security signals, payment method icons
- Social proof: "X people viewing", "X sold this week" — real or fabricated?

## Google pillar (33 points)

| Check | Points | What good looks like |
|---|---|---|
| Title tag | 2 | `[Product Name] \| [Brand or Key Attribute] \| [Site]` — 50–60 chars, primary product term at front |
| Meta description | 2 | Key benefits + price hook + shipping hook; 140–155 chars |
| H1 | 3 | Product name, no "Buy Now" decoration |
| Product description copy | 3 | 150+ words of unique copy. **Manufacturer boilerplate = automatic critical defect, score caps at 70.** |
| Specs table / structured data | 3 | Specs in a clean table or `<dl>` list — not a wall of prose |
| Image SEO | 2 | Descriptive alt text on all gallery images, compressed, primary image `<img>` with width/height |
| Schema: Product + Offer | 4 | Valid `Product` schema with `Offer` (price, priceCurrency, availability, priceValidUntil) |
| Schema: AggregateRating + Review | 3 | `AggregateRating` with ratingValue + reviewCount; at least one `Review` embedded |
| Canonical handling | 3 | Variants canonical to the canonical variant URL; no duplicate PDPs for color swatches indexed separately unless intentional; self-canonical absolute URL |
| hreflang (if multi-market) | 2 | Present across localized PDPs for the same product, `x-default`, reciprocal; full credit if single-market site |
| BreadcrumbList schema | 2 | Reflects path: Home > Category > Product |
| Internal linking | 2 | Links back to parent category and related products |
| AI content smell test | 2 | Description copy doesn't read as AI-generated. See `../ecom-analyze/references/ai-content-smell-test.md`. **If page reads as fully AI-generated, score caps at 70.** |

## AI citations pillar (33 points)

PDPs are *massively* citable by LLMs answering "which X should I buy" or "what are the specs of Y". Most PDPs leak this opportunity by hiding specs behind tabs, omitting structured data, or writing description copy that's pure marketing fluff LLMs can't extract facts from.

| Check | Points | What good looks like |
|---|---|---|
| First-paragraph spec summary | 5 | The first 50 words of description state what the product *is* with concrete attributes (not "experience the ultimate"). |
| Named attributes | 5 | Material, size, weight, capacity, dimensions, compatibility stated explicitly and findable via keyword search on the page |
| Spec table structure | 4 | Specs in a table or definition list with clear labels \u2014 LLMs parse these reliably |
| FAQ block with schema | 4 | Real pre-purchase questions with schema \u2014 "does this fit X?", "what's in the box?", "is it waterproof?" |
| Unique copy | 3 | Description is unique to this retailer, not boilerplate manufacturer copy (LLMs discount duplicated content heavily) |
| Review content visibility | 4 | Review text (not just stars) visible on the page, not lazy-loaded via JS beyond initial fetch |
| Product schema completeness | 5 | `Product` with: name, brand, sku, gtin/mpn, category, image, description, offers, aggregateRating, review. All valid JSON-LD. |
| Comparison / differentiation | 3 | Explicit "this vs similar" or "who this is for / who it's not for" \u2014 gives LLMs a reason to cite this product over others |

## CRO pillar (34 points)

PDP CRO is the most-researched subfield of ecommerce UX. This rubric reflects the consensus heuristics (Baymard, NN/g), weighted by what actually moves conversion rate.

| Check | Points | What good looks like |
|---|---|---|
| Buy box above fold | 5 | Product title, price, variant selector, stock status, ATC button all visible without scroll on desktop AND mobile |
| Product imagery | 5 | 5+ images showing different angles, scale/context shot (not just studio), ability to zoom, videos if applicable |
| Price clarity | 4 | Price displayed prominently, any "from" / "starting at" qualifier explained, taxes/shipping calculation transparent |
| Stock / availability | 3 | Clear stock status. Low-stock urgency only if truthful |
| Trust signals near ATC | 4 | Shipping timeline, return policy, secure checkout badge, payment methods visible within one glance of the ATC button |
| Reviews visible and credible | 5 | Average rating + count near top, review distribution graph, recent reviews visible, verified-purchase indicators, ability to sort |
| Objection handling | 4 | Pre-purchase FAQ or "questions" section addressing real buyer worries \u2014 sizing, compatibility, returns, warranty |
| Variant usability | 2 | Variants are real options users can actually choose (not "call to inquire"); out-of-stock variants marked; variant price/image updates on selection |
| Upsell / cross-sell relevance | 2 | "Frequently bought together" / "complete the look" \u2014 genuinely related, not random high-margin filler |

## How to run

1. Fetch URL via `web_fetch`. If the PDP is a SPA (common with Shopify Hydrogen, BigCommerce Stencil, headless WooCommerce), the fetched content may be shell-only. Check for an empty `<body>` or missing price data — if so, ask the user for raw HTML or rendered DOM.
2. Walk all three checklists.
3. Flag red flags.
4. Sum pillars.
5. Pick top 5 fixes.
6. Render report.

## Red flags that automatically cap the score at 70

- No `Product` schema — the single biggest PDP SEO/AI-citation miss
- Price not visible on initial page load (requires a click or hover)
- Reviews absent or suppressed on a product category where buyers expect reviews
- Product description is manufacturer boilerplate (duplicate-content risk) — automatic cap at 70 regardless of other scores
- ATC button below the fold on mobile
- Out-of-stock product with no alternative path (no "notify me", no related-product suggestion)
- Page claims "5 sold in last hour" or similar but evidence suggests this is fabricated (these phrases appear on every PDP regardless of actual velocity)
- Page content reads as fully AI-generated (heavy em-dash use, multiple tropes from `../ecom-analyze/references/ai-content-smell-test.md`, uniform rhythm, predictable tri-colon structure) — automatic cap at 70 regardless of other scores

## Reference docs to load if needed

- `../ecom-analyze/references/ai-citation-signals.md`
- `../ecom-analyze/references/cro-signals.md` — PDP-specific section
- `../ecom-analyze/references/ecommerce-schema.md` — Product/Offer/Review patterns

## Output

Use the report template at `../ecom-analyze/templates/audit-report.md`.
