# Future Hooks

Data sources this skill does not use in v0.1, but has been designed to accommodate later.

## Why this doc exists

URL-only audits are the MVP because they work anywhere without setup. But some of the most valuable audit signals require real data: ranking position, conversion rate, Core Web Vitals field data, AI citation frequency. This document describes the planned integration points so that:

1. When someone asks "why didn't you check ranking?", there's a clear answer
2. When the skill is extended, the integration points are already thought through
3. Contributors have a roadmap

## Planned integrations

### Google Search Console (GSC)

**What it adds:** actual query-level performance — impressions, clicks, CTR, average position for the audited URL.

**What it enables:**
- "This page targets 'running shoes' (inferred) — but it actually ranks for 'trail running shoes for beginners'. Retarget."
- "CTR is 0.8% at position 4 — title/meta need work more than rankings do."
- "This page has 47 ranking queries under position 10 — low-hanging fruit cluster."

**Integration shape:** A GSC MCP server or OAuth flow that returns Search Analytics data for the URL. Report template has a section that lights up when this data is available.

### Google Analytics 4 (GA4)

**What it adds:** actual behavior — bounce rate, time on page, pages per session, conversions attributed to the URL.

**What it enables:**
- PDP audit: "Page-to-cart rate is 2.1% vs site-wide PDP average of 6.4% — something on this page is failing."
- Blog audit: "77% of organic sessions to this post bounce without visiting any commercial page — the commercial hand-off is measurably broken."
- Category audit: "Filter usage is <5% of sessions — the filter UI may be invisible to users."

**Integration shape:** GA4 Data API via service account credentials. URL-based filter on all metrics.

### PageSpeed Insights / CrUX

**What it adds:** actual Core Web Vitals (LCP, CLS, INP) — field data from real users, not lab tests.

**What it enables:**
- Mark pages failing CWV thresholds as critical defects
- Correlate slow LCP with expected CRO impact (benchmarks exist)
- Distinguish "lab fast but field slow" from genuine performance issues

**Integration shape:** Free PageSpeed Insights API (no auth needed for basic use) → retrieve CrUX summary for the URL.

### AI citation tracking

**What it adds:** does this page actually get cited by LLMs, for what prompts, how often.

**What it enables:**
- Move the AI pillar from "should be citable" to "is citable"
- Compare against competitor pages ranked on the same prompts
- Identify "citable but not cited" pages (schema is right but authority/trust is low)

**Integration shape:** external tools — Profound, Peec.ai, ZAVI (Zen AI Visibility Engine), or similar. Most require API access or a CSV export.

### Raw HTML dump

**What it adds:** reliable audit of SPA and heavily-JS-rendered sites where `web_fetch` returns a shell.

**What it enables:**
- Accurate PDP audits on headless Shopify sites (Hydrogen, etc.)
- Accurate category audits on faceted-search SPAs
- Any site where `web_fetch` returns < 1KB of body text on a page that clearly has content

**Integration shape:** user pastes HTML or uploads a file. Skill inspects the raw HTML directly.

### Screaming Frog / Sitebulb crawl exports

**What it adds:** full-site context — this page's internal links in, orphan status, duplicate-content siblings.

**What it enables:**
- Multi-URL batch audits (v0.2+)
- "This PDP has 3 internal links, its sibling PDPs average 47 — it's under-linked"
- Cannibalization detection across categories

**Integration shape:** CSV import of crawl data.

## Integration pattern

Each hook follows this pattern:

1. A reference doc under `references/integrations/<source>.md` explaining auth, data shape, rate limits
2. A sub-skill (if needed) under `skills/ecom-analyze-<source>/` that handles the fetch
3. Additions to each page-type audit sub-skill that describe how to weave the new data into the existing rubric
4. Optional sections in `templates/audit-report.md` that render only when data is present

The current template is designed with those optional sections already in mind — look for the "Not scored (flagged for future)" section, which becomes "Live data" when hooks are wired in.

## What gets scored vs what gets reported

The scoring rubrics stay out of 100 regardless of how much extra data is available. Extra data enriches the **diagnosis** and **priority fixes**, not the score. Otherwise pages audited with more data would look artificially better or worse than URL-only audits, which would make the skill inconsistent.
