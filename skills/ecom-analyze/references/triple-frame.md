# The Triple Frame

Every ecom-analyze audit scores a page on three pillars. This is the "why" behind that structure.

## The three pillars

**Google pillar (~33 pts).** Does this page deserve to rank, and can Google understand it?

**AI citations pillar (~33 pts).** If an LLM is asked a question this page could answer, would it cite this page?

**CRO pillar (~34 pts).** Will this page actually convert traffic into revenue — or a meaningful next step toward it?

## Why these three, and why equal weights

Ecommerce SEO used to be a two-sided problem: rank the page, convert the visitor. The AI search era broke that model. A page that ranks on Google today may never see organic clicks tomorrow if LLMs answer the query directly from a competitor's structured content. And a page that gets cited by an LLM but offers no clean conversion path just leaks referred traffic.

The equal-ish weighting (33/33/34) is deliberate. Skewing the rubric toward any one pillar creates blind spots:

- All-Google rubric → misses AI-citation-optimized competitors
- All-AI rubric → over-invests in citability for pages that won't convert
- All-CRO rubric → ignores the upstream traffic problem

Treating the three as peers forces balanced pages that perform in all three surfaces.

## What makes this different from generic SEO audits

Most audits score pages against a single frame (usually Google SEO) and bolt CRO on as a footnote. This audit treats them as peers from the rubric up. That means:

- A page with beautiful SEO but no commercial hand-off is **not** a "90/100 with minor CRO polish" — it's a 60-something because the CRO pillar is a third of the grade.
- A PDP with no `Product` schema can't score above 85 — that one defect loses ~5 points across Google *and* AI pillars.
- Pages that rank but don't convert, or convert but don't rank, get realistic scores that reflect the real business problem.

## The "can't be unknowable" rule

The triple frame only grades what Claude can see from the URL (and any future data hooks). It does not guess about:

- Actual ranking position (requires GSC or SERP tracking data)
- Actual conversion rate (requires GA4 / Shopify analytics)
- Actual revenue attribution (requires ecommerce tracking + attribution model)
- Actual AI citation frequency (requires tools like Profound, Peec.ai, or ZAVI-style tracking)

When the user asks for those, explicitly flag them as "not available in URL-only mode" and point to the `future-hooks.md` reference for where they'll plug in later.

## How the pillars interact

These pillars are not independent. Many signals boost two or three at once:

- `Product` schema → Google pillar (rich results eligibility) **and** AI pillar (entity parsing)
- Answer-first intro copy → AI pillar (citability) **and** CRO pillar (user gets the answer before bouncing)
- Buying guide module on a category page → Google pillar (thin-content prevention) **and** AI pillar (citable guide) **and** CRO pillar (decision support)

When scoring, credit each signal in every pillar where it belongs. Do not over-credit or under-credit; the rubric was calibrated on the assumption that multi-pillar signals count in each pillar.

## The CRO pillar gets 34 not 33

Because scoring must total 100, one pillar takes the extra point. CRO gets it because:

1. On ecommerce, CRO has the most direct line to revenue
2. CRO is the most commonly *under-weighted* pillar in existing audits, so the extra point is a corrective

This is a minor stylistic choice, not a philosophical one. Changing it to 33/34/33 or 34/33/33 would not meaningfully change any audit outcome.
