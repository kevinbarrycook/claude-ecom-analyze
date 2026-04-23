# Command Reference

## The four audit commands

| Command | Audits |
|---|---|
| `/ecom-analyze blog <url>` | Blog post / article |
| `/ecom-analyze category <url>` | Category / taxonomy page |
| `/ecom-analyze collection <url>` | Collection / brand / curated page |
| `/ecom-analyze product <url>` | Product detail page (PDP) |

## Inferring page type

If you pass a URL without specifying the audit type, the skill will infer the page type from URL pattern first, then from DOM content. If it can't tell, it'll ask.

```
/ecom-analyze https://example.com/running-shoes/mens
```

(The skill will infer "category" from the URL structure.)

## Output

Every audit produces a report with these sections:

1. **Header** — URL, page type, audit date, overall score, band
2. **Executive summary** — Two to four sentences: score, what works, biggest problem
3. **Score breakdown** — The three pillar scores (Google / AI / CRO)
4. **Critical defects** — Only shown if red flags triggered
5. **Top 5 priority fixes** — Ranked by impact × effort
6. **Detailed findings** — Full checklist for all three pillars
7. **Not scored** — Signals outside URL-only scope (GSC, GA4, CWV, etc.)
8. **Suggested next steps** — Specific follow-up offers

## Follow-up commands

After an audit, the skill offers specific follow-ups based on what was found. Common ones:

- "Rewrite the title and meta"
- "Generate a Product schema block"
- "Draft an FAQ block for the page"
- "Rewrite the description to remove AI tells"

You can also ask directly:

```
Rewrite the H1 and first 100 words so they pass the answer-first check
```

## Scoring quick reference

| Band | Score |
|---|---|
| Exceptional | 90–100 |
| Strong | 80–89 |
| Acceptable | 70–79 |
| Below standard | 60–69 |
| Rewrite | <60 |

Critical defects auto-cap the score at 70 regardless of the rest of the rubric. The most common triggers:

- Page content reads as fully AI-generated
- PDP description is manufacturer boilerplate
- Missing `Product` schema on a PDP
- H1 doesn't match the category term on a category page
- Page has a `noindex` meta tag

## Limitations in v0.1

- URL-only: no GSC/GA4/CrUX hooks yet (see `skills/ecom-analyze/references/future-hooks.md`)
- One URL at a time (no batch mode)
- No homepage, cart, or checkout audits
- Pages that are entirely JS-rendered may return a shell to `web_fetch`. If that happens, the skill will ask for raw HTML.
