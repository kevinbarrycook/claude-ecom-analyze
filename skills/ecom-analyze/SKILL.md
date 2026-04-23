---
name: ecom-analyze
description: Ecommerce page audit system. Use whenever the user wants to audit, analyze, score, grade, or review an ecommerce blog post, category page, collection page, brand page, or product page (PDP). Trigger on any URL paired with words like "audit", "analyze", "review", "score", "grade", "check", "how's this page doing", "is this page optimized", or "what would you improve". Also trigger when the user says "/ecom-analyze". Runs a triple-frame audit grading pages on Google SEO, AI citation readiness (ChatGPT, Perplexity, Gemini, Claude, Google AI Overviews), and CRO/conversion signals.
---

# ecom-analyze

Ecommerce audit orchestrator. Routes four page-type audits, each graded on a triple-frame 100-point rubric covering Google SEO, AI citation readiness, and CRO.

## Commands

| Command | Page type | Use when |
|---|---|---|
| `/ecom-analyze blog <url>` | Blog post / article | Content pages on an ecommerce domain (guides, how-tos, comparisons, resource hub posts) |
| `/ecom-analyze category <url>` | Category / taxonomy page | Main shop-by-type pages with product grids (e.g., `/category/running-shoes`) |
| `/ecom-analyze collection <url>` | Collection / brand / curated page | Seasonal, themed, or brand-landing pages (e.g., `/collections/summer-2026`, `/brands/nike`) |
| `/ecom-analyze product <url>` | Product detail page (PDP) | Single-SKU or configurable product pages |

If the user gives a URL without specifying which audit, infer from URL pattern first, then from on-page content (grid of products → category/collection; single product with price + buy button → product; article with body copy → blog). If still ambiguous, ask.

## How to run an audit

1. **Route.** Pick the sub-skill from the table above. Read its `SKILL.md` before doing anything else — it contains the page-type-specific checklist and scoring rubric.
2. **Fetch.** Use `web_fetch` on the URL. If the page is heavily JS-rendered and `web_fetch` returns thin content, tell the user and ask whether they want to paste the raw HTML or skip to URL-visible signals only.
3. **Inspect.** Pull signals the sub-skill lists: title, meta, headings, schema, body copy, image alt, internal links, trust signals, etc.
4. **Score.** Run the three rubrics (Google / AI / CRO). Each pillar is worth ~33 points. Total out of 100.
5. **Report.** Render the output using `templates/audit-report.md`. Always include: the score, the three pillar scores, top 5 priority fixes ordered by impact × ease, and any "critical defects" (things that block indexation, citation, or purchase).
6. **Offer next steps.** After delivering the audit, offer: "Want me to rewrite the title + meta?" / "Want a schema block I can paste in?" / "Want the PDP copy rewritten with the gaps filled?"

## The triple frame

Every audit scores the same three pillars. The specific *signals* change per page type, but the **frame is constant** — this is what makes the system coherent.

**Google pillar (~33 pts)** — Does this page deserve to rank, and can Google understand it? Covers: crawlability, title/meta, heading hierarchy, keyword targeting, internal linking, schema markup, image SEO, URL structure, Core Web Vitals signals visible from markup.

**AI citations pillar (~33 pts)** — If an LLM is asked a question this page could answer, would it cite this page? Covers: direct-answer extractability, entity/attribute clarity, FAQ structure, citation-worthy specifics (numbers, dates, named sources), schema for AI parsing (Product, FAQPage, HowTo, Article), and whether the page gives an LLM something it can quote.

**CRO pillar (~34 pts)** — Will this page actually convert traffic into revenue or a meaningful next step? Covers: page-type-specific conversion mechanics — for a PDP that's buy-box clarity, trust signals, and objection handling; for a category page it's filter/sort usability, above-the-fold product density, and navigation clarity; for a blog post it's next-step CTA and how cleanly it hands traffic to commercial pages.

See `references/triple-frame.md` for the full philosophy and why each pillar gets weighted this way.

## Scoring integrity rules

These rules are mandatory. Violating them produces inconsistent reports.

1. **The overall score equals the sum of the three pillar scores. No rounding mismatches.** If the pillars sum to 75.5, the overall score is 75.5 — not 76. If you round one, round all three. The header score and the score-breakdown table must match exactly.

2. **Half-point scoring is allowed for partial passes.** If a check is between "clearly pass" and "clearly fail", award half the point value and document the reason in the detailed findings ("Meta description present but 130 chars — short of 140–155 target" → 1.5/2). Quarter-points are not allowed — whole or half only.

3. **When a check is unknowable from available data, mark it N/A and redistribute the points.** If a page is heavily JS-rendered and a CRO check (e.g., "Product card completeness", "Filter usability") cannot be verified from the fetched HTML, do not guess. Mark the check `N/A (unknowable from fetched HTML — page is JS-rendered)` and redistribute those points proportionally across the verifiable checks in the same pillar so the pillar still totals its full weight. State clearly in the report that the pillar was scored against the verifiable subset.

4. **The total must still be out of 100.** Pillars retain their weights (33/33/34) regardless of how many checks were N/A.

## Scoring bands

| Band | Score | Meaning |
|---|---|---|
| Exceptional | 90–100 | Best-in-class; minor polish only |
| Strong | 80–89 | Solid; fixable gaps |
| Acceptable | 70–79 | Works but leaves money on the table |
| Below standard | 60–69 | Significant rework needed |
| Rewrite | <60 | Don't patch; rebuild the page |

## Reference docs (load on demand)

Don't load these upfront. Load only the file(s) relevant to the current audit:

- `references/triple-frame.md` — Philosophy of the three-pillar scoring system and weighting rationale
- `references/ai-citation-signals.md` — What makes a page citable by LLMs (answer-first formatting, citation capsules, entity markup)
- `references/ai-content-smell-test.md` — How to detect AI-generated copy (em-dash overuse, tropes, uniform rhythm); triggers auto-cap at 70 on fully-AI pages
- `references/ecommerce-schema.md` — JSON-LD patterns for Product, AggregateRating, Offer, BreadcrumbList, FAQPage, ItemList
- `references/cro-signals.md` — CRO heuristics per page type (trust, urgency, clarity, friction)
- `references/page-type-router.md` — Heuristics for inferring page type from URL + DOM when the user hasn't specified
- `references/output-format.md` — How to structure the final report, what to include, what to leave out
- `references/future-hooks.md` — Placeholder for GSC/GA4/HTML-dump integrations (currently URL-only)

## Templates

- `templates/audit-report.md` — The canonical report structure. Use this verbatim unless the user asks for a different format.
- `templates/priority-fixes.md` — Ranking framework for the top 5 fixes (impact × ease matrix).

## Data sources today

**URL-only.** The user hands `/ecom-analyze` a URL and Claude fetches the live page. That's the MVP.

**Hooks for later** (see `references/future-hooks.md`): Google Search Console data, GA4 behavior data, a raw HTML dump for pages where `web_fetch` struggles. The report template has optional sections that light up when those data sources are present.

## What this skill does not do

- It does not crawl entire sites. One URL at a time. (Multi-URL batching is a v0.2 feature.)
- It does not write the fixes inline with the audit — it *diagnoses*. The user asks for the rewrite as a follow-up, and the orchestrator offers that prompt explicitly.
- It does not grade outside the triple frame. If the user asks "is this page accessible?" or "is this mobile-responsive?" — those are real concerns but they belong to different skills. The orchestrator should say so and offer to flag them as separate follow-ups rather than smuggling them into the score.

## Failure modes to avoid

1. **Scoring the wrong page type.** A PDP scored with category-page criteria produces nonsense. Always confirm or infer the page type before loading a sub-skill.
2. **Citing thin markup as a score input.** If `web_fetch` returned near-empty content (common with SPA storefronts), say so and ask for HTML. Don't fabricate a score from the shell.
3. **Generic SEO advice.** The whole point of this skill is ecommerce-specific. "Add a title tag" is not useful. "Your PDP title is missing the brand token Google uses to cluster similar products, and the attribute that would disambiguate from the sibling SKU" is.
4. **Under-weighting CRO.** The CRO pillar is 34 points by design — equal footing with SEO. Do not treat it as a bonus section.
