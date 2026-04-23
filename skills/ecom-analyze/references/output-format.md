# Output Format

How to structure the final audit report.

## Principles

1. **Score first, diagnosis second, fixes third, detail last.** People read reports in that order. Write them that way.
2. **Specific > general.** Every finding should name the specific element on the page it refers to.
3. **Impact × effort > score improvement.** Fixes are ranked by business impact and ease of implementation, not by how many points they'd add to the audit score. (A 3-point fix that takes 10 minutes beats an 8-point fix that requires a developer sprint.)
4. **Never pad.** If a page is genuinely good, the report should be short. Manufactured "areas for improvement" to look thorough is disrespectful to the user and to the work.
5. **No fabrications.** If a signal can't be observed from the fetched URL, say so explicitly. Do not guess.

## Scoring integrity rules

These rules are mandatory and apply to every audit:

1. **Overall score = sum of pillar scores.** No rounding mismatch between the header and the breakdown table. If the pillars sum to 75.5, the overall is 75.5 (not 76). Pick a precision and use it consistently.

2. **Half-point scoring is allowed for partial passes.** A check between "clearly pass" and "clearly fail" earns half the point value, with the reason documented in the detailed findings (e.g., "Meta description present but 130 chars — short of 140–155 target → 1.5/2"). Quarter-points are not allowed — whole or half only.

3. **Unknowable checks become N/A with redistribution.** When a check cannot be verified from the fetched data (e.g., the page is heavily JS-rendered and the CRO checks about product cards, filters, or mobile UI can't be assessed from the HTML), mark the check `N/A (unknowable from fetched HTML — page is JS-rendered)` in the detailed findings. Redistribute those points proportionally across the verifiable checks in the same pillar so the pillar still totals its full weight (33, 33, or 34). In the detailed-findings header for that pillar, note: "Scored against N verifiable checks of M total; X points redistributed."

4. **The total is always out of 100.** Pillars retain 33/33/34 weights regardless of N/A redistribution within them.

## Structure

Use `templates/audit-report.md` verbatim. It has these sections:

1. **Header** — URL, page type, audit date, overall score, band
2. **Executive summary** — 2–4 sentences. What is this page doing well, what's the single biggest problem.
3. **Score breakdown** — Three pillar scores + what's driving each
4. **Critical defects** — Any red flags that capped the score (if none, skip this section — don't pad)
5. **Top 5 priority fixes** — Ranked by impact × ease
6. **Detailed findings** — Pillar-by-pillar checklist with pass/fail and one-line notes
7. **Not scored (flagged for future)** — Things outside URL-only scope (live ranking, conversion rate data, etc.)
8. **Suggested next steps** — Explicit follow-up actions the skill can do

## Executive summary writing

Two to four sentences. Structure:

> This [page type] scores [X]/100 ([band]). [What it does well — one or two things]. The biggest problem is [the highest-impact defect], which is likely costing [specific business consequence if known, otherwise omit].

Example:

> This product page scores 76/100 (Acceptable). Imagery and trust signals near the buy box are strong, and schema markup is complete. The biggest problem is that the product description is the manufacturer's boilerplate copy, which means this PDP is likely duplicated across dozens of retailers — Google and AI systems both heavily discount duplicate content, so the page is unlikely to rank or be cited on its own merits.

## Top 5 priority fixes

Each fix has four lines:

> **Fix title.** One sentence describing what to do.
> **Where:** Specific element on the page (e.g., "the title tag", "the H1", "the FAQ block under the product description").
> **Why:** What problem this solves and which pillar it affects.
> **Effort:** Quick (< 1 hour), Medium (1–4 hours), or Dev (requires code/dev work).

Rank the fixes so the best impact-to-effort ratio is #1. If there's a critical defect (red flag), it's always #1 regardless of effort — criticals go first because they cap the score.

## Detailed findings format

For each pillar, a checklist with points earned, points possible, and a one-line explanation:

```
### Google pillar — 22/33

- Title tag (3/3): Clean, includes category term and brand.
- Meta description (1/2): Present but 168 chars, truncates in SERP.
- H1 matches intent (3/3): Single H1, matches category term exactly.
- Heading hierarchy (2/3): H2s are good, but two H3s used where H4s would be correct.
- ...
```

Don't editorialize in the checklist. Save opinions for the priority fixes section.

## "Not scored" section

Use this to explicitly call out things outside the current skill's scope. Examples:

> The following items are outside URL-only audit scope:
> - **Actual ranking position** — requires Google Search Console data.
> - **Actual conversion rate** — requires GA4 or ecommerce platform analytics.
> - **Core Web Vitals field data** — requires CrUX API or PageSpeed Insights.
> - **AI citation frequency** — requires tools like Profound, Peec.ai, or ZAVI-style tracking.
> These hooks are planned — see the skill's `future-hooks.md` reference for planned integrations.

This section is important because it manages expectations and distinguishes "this audit didn't check X" from "X is fine".

## Suggested next steps

End every report with 2–4 specific follow-up offers. Examples:

> - Want me to rewrite the title tag and meta description? (5 minutes, I'll give you 3 options.)
> - Want a complete `Product` schema block ready to paste in? (I have your pricing and review counts from the page.)
> - Want me to audit the parent category page too? (It'll give context for how this PDP fits in the IA.)

These are not generic — they should reference what was actually found on the page.

## Length targets

- **Concise audit** (page scoring 90+): 400–700 words total
- **Standard audit** (70–89): 800–1400 words
- **Deep audit** (<70 or many critical defects): 1500–2500 words

If the report runs long, it's usually because of padding in the detailed findings. Trim there first.
