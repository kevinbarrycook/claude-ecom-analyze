# CRO Signals

Conversion rate optimization heuristics for ecommerce pages. Used by all four audits when scoring the CRO pillar.

## First principles

CRO on ecommerce comes down to four questions the page must answer, at minimum:

1. **Am I in the right place?** (Intent match)
2. **Can I trust this?** (Trust & credibility)
3. **Is this right for me?** (Fit & relevance)
4. **What do I do next?** (Clear action path)

Failure to answer any of these is a leak. The weight of each question depends on page type — a blog visitor's "am I in the right place" lasts 2 seconds; a PDP buyer's "can I trust this" dominates their entire session.

## Heuristics by page type

### Blog post CRO

The blog post is a **funnel entrance**, not a conversion surface itself. The conversion is "click to a commercial page". Key heuristics:

- **Contextual linking > banner CTAs.** A link inside a sentence ("the [Brooks Ghost 15](/products/brooks-ghost-15) has a 32mm stack height") outperforms a "Shop Now" banner by 3–5x on click-through.
- **Match CTA to intent.** Top-of-funnel posts ("what is a road bike") should offer a guide or quiz as next step. Bottom-of-funnel posts ("best road bikes under $2000") should link directly to products.
- **End-of-post dead-end tax.** Every post without an explicit next step costs a meaningful fraction of its session value.
- **Sidebar CTAs are background noise.** Users rarely look there. Don't give credit in the CRO score for sidebar-only CTAs.

### Category page CRO

The category page is a **narrowing funnel**. Shoppers arrive with partial intent and need to narrow to 1–3 candidates.

- **Filter prominence is the #1 CRO lever.** Filters buried in a mobile modal or below the fold tank conversion rate.
- **Default sort matters.** "Featured" with no signal of what "featured" means is low-trust. "Best selling" or "highest rated" signals popularity/quality.
- **Product card completeness.** Missing price, missing rating, or missing primary image on a card is each worth several percentage points of category CTR. A card without a rating on a product category where ratings are expected (e.g., apparel, electronics) is a serious leak.
- **Above-fold density.** Desktop should show 4+ products without scroll; mobile should show 2+. Hero banners eating the fold on category pages is an anti-pattern.
- **Zero-results and empty states.** Filter combinations that return zero products should offer "try removing this filter" or suggest broader filters — not a blank page.

### Collection / brand page CRO

The collection page is a **narrative + funnel hybrid**. Shoppers arrive with less precise intent and higher susceptibility to curation.

- **Hero should not eat the fold.** Even on a campaign page, the grid must be reachable in one or two scrolls max. Full-viewport heroes on mobile are conversion killers.
- **Curated picks reduce decision paralysis.** 2–5 featured products highlighted alongside the grid helps shoppers who arrived with "browse" intent.
- **Filters should match collection intent.** A gift collection needs "for him / her / kids" and "price range". A brand page needs "product type" and "new releases". Generic attribute filters (color, size) are less useful.
- **Campaign urgency (when truthful).** Seasonal collections benefit from honest urgency signals. Fabricated urgency ("only 2 left!" on every product across the site) erodes trust site-wide.

### Product page CRO (PDP)

The PDP is a **conversion surface**. This is where the sale closes. The entire buyer psychology plays out on this page.

Weight given to each heuristic roughly follows Baymard Institute's research:

- **Buy box above fold.** Title + price + variants + ATC all visible on first screen. On mobile, this is the single biggest PDP conversion lever.
- **Image gallery quality.** 5+ images, angles, scale shots, zoom, video. Products with fewer than 3 images convert at a meaningful discount.
- **Reviews.** Star rating + count near the top, review distribution visible, recent reviews visible without a click, verified-purchase indicators. A PDP for a category where reviews are expected but lacks them convert at roughly half the rate.
- **Trust signals near ATC.** Shipping timeline, return policy, payment method icons, security badge — within a glance of the ATC button. Not buried in a footer.
- **Variant usability.** Variant selectors that are actual selectors, not "call to inquire". Out-of-stock variants marked. Price/image updates on variant change.
- **Objection handling.** A visible FAQ or Q&A section addressing real buyer worries — sizing, compatibility, returns, warranty, shipping delays.
- **Urgency (when truthful).** Low-stock warnings only when actually low-stock. "X sold in last 24h" only when actually sold. Fabricated urgency is a short-term bump and long-term trust disaster.
- **Cross-sell relevance.** "Frequently bought together" that's genuinely frequent, not randomly high-margin. Poorly-targeted cross-sell is worse than no cross-sell.

## What does NOT earn CRO points

- Banners that say "Shop Now" or "Buy Today" with no context (ignored by most users)
- Pop-ups that block the page on load (actively harmful)
- Exit-intent offers that interrupt (small gain, bad experience)
- Personalization widgets that don't personalize (recommended products that are generic top-sellers)
- "We value your privacy" cookie modals that cover the CTA on mobile
- Chat widgets that nag unprompted

## The "is it measurable" check

Any CRO recommendation this skill outputs should pass this filter: *could we set up an A/B test for this?* If not, it's probably aesthetic, not CRO.

Valid tests: "move the reviews block above the buy box", "change default sort from Featured to Best Selling", "add a trust bar below the ATC button". Invalid tests: "make the page feel more premium", "improve the imagery". The latter are real concerns but they belong in a design review, not a CRO audit.
