# Architecture

## Design principles

**Page-level, not site-level.** Every check must be answerable from a single URL's markup. Signals that require crawling the site (XML sitemap, robots.txt, llms.txt) are excluded by design.

**Triple-frame parity.** The three pillars (Google SEO, AI citations, CRO) are peers, not stacked. A page weak on one pillar cannot reach a high overall score by excelling on the others.

**URL-only MVP, rich-data roadmap.** v0.1 runs entirely from `web_fetch`. Future data sources (GSC, GA4, CrUX, raw HTML) plug into optional report sections without changing the scoring rubric.

**Diagnose, then fix.** The skill produces an audit. Fixes are offered as explicit follow-ups, not automatic output. This keeps audits fast and respects that a rewrite is a separate decision.

## Component overview

### Orchestrator (`skills/ecom-analyze/SKILL.md`)

The entry point. Recognizes the four audit commands, infers page type when ambiguous, and routes to the appropriate sub-skill.

### Sub-skills (`skills/ecom-*-audit/SKILL.md`)

Four page-type audits, one file each. Each contains:

- The rubric for all three pillars (checks, point values, pass criteria)
- A list of page-level signals to pull from the fetched markup
- Red flags that trigger critical-defect auto-caps
- Pointers to reference docs for deeper logic

Each sub-skill is self-contained: given a URL, it can run end to end without needing the others.

### Reference docs (`skills/ecom-analyze/references/`)

On-demand knowledge loaded by sub-skills when specific calibration is needed:

- `triple-frame.md` — Why the three pillars, why equal-ish weights
- `ai-citation-signals.md` — The six signals that drive LLM citation
- `ai-content-smell-test.md` — How to detect AI-generated copy
- `ecommerce-schema.md` — JSON-LD patterns for ecom-relevant schemas
- `cro-signals.md` — Conversion heuristics per page type
- `page-type-router.md` — URL and DOM heuristics for inferring page type
- `output-format.md` — How to structure the audit report
- `future-hooks.md` — Integration points for GSC, GA4, CrUX, AI tracking, raw HTML

### Templates (`skills/ecom-analyze/templates/`)

- `audit-report.md` — Canonical report structure used by every audit
- `priority-fixes.md` — Impact × effort ranking framework for the top 5 fixes

### Agents (`agents/*.md`)

Three specialized sub-agents the orchestrator can spawn for pillar-specific analysis:

- `ecom-seo-auditor.md` — Google pillar specialist
- `ecom-ai-auditor.md` — AI citations pillar specialist
- `ecom-cro-auditor.md` — CRO pillar specialist

Agents are optional. The orchestrator can run an audit without them, but spawning them gives more thorough per-pillar analysis on complex pages.

## Execution flow

1. User runs `/ecom-analyze <type> <url>` (or `/ecom-analyze <url>` for auto-detect).
2. Orchestrator routes to the correct sub-skill, loading `page-type-router.md` if inference is needed.
3. Sub-skill instructs Claude to fetch the URL, inventory signals, walk all three rubrics.
4. For complex pages, Claude may spawn one or more of the pillar agents for deeper analysis.
5. Reference docs are loaded as needed during scoring.
6. Claude aggregates the three pillar scores, identifies critical defects, and ranks fixes using `priority-fixes.md`.
7. The final report is rendered using `audit-report.md`.

## Progressive disclosure

Loading hierarchy:

1. **Always in context** — plugin metadata, orchestrator description
2. **Loaded when skill triggers** — orchestrator SKILL.md, routed sub-skill SKILL.md
3. **Loaded on demand** — reference docs relevant to the current audit
4. **Loaded only if needed** — agent files, only when the orchestrator decides to spawn one

This keeps the active context focused, which matters for long audits on complex pages.

## Extension points

The architecture supports extension in three directions:

### New page types

Add a new sub-skill directory (`skills/ecom-homepage-audit/`) following the same structure as the existing four. Register it in the orchestrator's routing table and page-type-router reference.

### New data sources

Follow the pattern described in `references/future-hooks.md`. Each data source becomes an optional enrichment: it adds new sections to the report but does not change the scoring rubric.

### New checks

Edit a sub-skill's SKILL.md to add a check. Rebalance existing check points so the pillar still sums to its total. Document the new check in the sub-skill and, if it needs deeper explanation, add a new reference doc.
