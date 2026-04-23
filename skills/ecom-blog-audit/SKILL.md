---
name: ecom-blog-audit
description: Audit an ecommerce blog post or article. Triple-frame scoring (Google SEO / AI citations / CRO). Use when the user runs /ecom-analyze blog or passes a URL that resolves to a content page (guide, how-to, listicle, comparison, resource hub article) on an ecommerce domain. The CRO lens here grades how well the post funnels readers to commercial pages \u2014 not just traffic generation.
---

# ecom-blog-audit

Audit an ecommerce content page. Different from a pure SEO blog audit: we care how well the post *hands traffic off to commercial pages*, because on an ecom site, a blog post that ranks but doesn't drive category/product visits is a leaky bucket.

## Signals to pull from the URL

Use `web_fetch` to get the page, then inventory:

- `<title>`, meta description, canonical, `og:*`, `twitter:*`
- H1 through H4 hierarchy (tree, not just a list)
- Schema blocks (`Article`, `BlogPosting`, `FAQPage`, `HowTo`, `BreadcrumbList`)
- Body word count, avg sentence length, paragraph count
- Presence and density of: numbered lists, bulleted lists, tables, images, videos, embedded charts
- All internal links — separated into **links to other blog posts** vs **links to commercial pages** (category/collection/product)
- Author byline, publish date, last-updated date
- External citations (links out to studies, docs, authoritative sources)
- FAQ block (explicit `<FAQPage>` schema or visually-formatted Q&A)
- CTA blocks above the fold, mid-content, end-of-content
- Presence of product cards, comparison widgets, or "shop this look" modules inline

## Google pillar (33 points)

| Check | Points | What good looks like |
|---|---|---|
| Title tag | 3 | 50–60 chars, primary keyword in first 40 chars, brand token at end, not clickbait |
| Meta description | 2 | 140–155 chars, secondary keyword present, implicit CTA, unique vs other posts |
| H1 matches intent | 2 | Single H1, matches the query intent (not just the title tag repeated) |
| Heading hierarchy | 2 | Logical H2 > H3 nesting, no skipped levels, scannable with subhead scanning |
| Keyword coverage | 2 | Primary + 2–4 semantically related terms appear naturally; not stuffed |
| Canonical tag | 3 | Self-canonical unless intentional, absolute URL, matches the indexed URL, no conflicts with robots directives |
| hreflang (if multi-market) | 2 | Present and self-referencing, includes `x-default`, reciprocal across languages; full credit if site is single-market |
| Internal linking to commercial | 3 | At least 2 links to category/product pages when contextually relevant |
| Internal linking to content | 2 | Links to 2+ related posts/guides (topic cluster health) |
| External citations | 2 | Links to authoritative sources where claims are made |
| Image SEO | 2 | Descriptive alt text, compressed, `loading="lazy"`, width/height set |
| Schema markup | 3 | Article or BlogPosting + FAQPage where applicable + BreadcrumbList |
| AI content smell test | 2 | Does not read as machine-generated. See `../ecom-analyze/references/ai-content-smell-test.md`. **If page reads as fully AI-generated, score caps at 70.** |
| URL structure | 1 | Short, hyphenated, no date/category cruft unless intentional |
| Freshness signals | 2 | Visible last-updated date, content reflects current year/version |

## AI citations pillar (33 points)

An LLM won't cite a page it can't extract clean answers from. Score this pillar on *extractability*.

| Check | Points | What good looks like |
|---|---|---|
| Answer-first paragraph | 5 | Direct answer to the post's core question in the first 50 words, before the hero image/TOC |
| Entity clarity | 4 | The page states clearly what it's about (brand, product category, use case) in a way an LLM can parse without context |
| Citation capsules | 4 | Short, quotable stat/fact blocks an LLM could lift (e.g., "Electric bikes sold in the US grew 269% between 2019 and 2022") with source attribution |
| FAQ structure | 4 | 3+ Q&A pairs with explicit `FAQPage` schema, questions written as real user queries |
| Scannable structure | 3 | Short paragraphs, clear subheads every 150\u2013300 words, lists for enumerable content |
| Specificity | 4 | Named products, named sources, specific numbers, dated events \u2014 not generic claims |
| No hedge language dominant | 2 | "Might", "could", "some say" not used as primary voice; commits to claims |
| Author/expertise signal | 3 | Visible author, credential, or first-hand experience signal (critical for E-E-A-T and AI trust) |
| Schema for AI parsing | 4 | Article + FAQPage + HowTo where applicable; schema actually validates |

## CRO pillar (34 points)

This is the differentiator. A blog post on an ecom site is a sales funnel entry point. If it ranks but doesn't convert readers into next-step visitors, it's a cost center.

| Check | Points | What good looks like |
|---|---|---|
| Commercial hand-off | 8 | The post links to the relevant category/product page(s) at least twice, in-context, not just in a "related products" sidebar |
| Contextual product mention | 5 | When a product category is mentioned, it's linked. Not "running shoes are great" but "[women's running shoes](link) are great" |
| Above-fold next-step | 4 | Reader can see at least one commercial CTA or contextual link without scrolling past the fold |
| Mid-content CTA | 4 | Natural in-content module (product card, comparison widget, "shop the look") \u2014 not just banner ads |
| End-of-post next step | 4 | Explicit next step: "Ready to shop?" / "See our top picks" / newsletter signup tied to commercial intent |
| Intent match | 3 | The CTA matches the post's intent. Top-of-funnel "what is X" post \u2192 soft next step (guide, quiz). Bottom-of-funnel "best X" post \u2192 direct product links |
| Trust signal proximity | 3 | Near commercial CTAs: reviews, ratings, or social proof visible without extra clicks |
| No dead ends | 3 | Every post ends with a next step. No pages that trap readers with no path forward |

## How to run

1. Fetch the URL via `web_fetch`.
2. Walk the Google checklist. Note which items pass/fail with a one-line reason each.
3. Walk the AI citations checklist. Same format.
4. Walk the CRO checklist. Same format.
5. Sum the three pillars.
6. Pick the top 5 fixes by `impact_score / effort_score` — the most bang-per-buck improvements.
7. Render the report using `../ecom-analyze/templates/audit-report.md`.

## Red flags that automatically cap the score at 70

These are "critical defects" — note them prominently in the report, don't let a high checklist score mask them:

- No internal links to any commercial page (not a blog post, a *lead magnet for competitors*)
- Thin content (<500 words) on a page with commercial intent
- `noindex` meta tag present (the page will never rank)
- Missing H1 or multiple H1s
- Page loads but body content is JS-rendered and `web_fetch` can't read it (massive AI citation risk)
- Publish date visible but is 3+ years stale with no "updated" date
- Page content reads as fully AI-generated (heavy em-dash use, multiple tropes from `../ecom-analyze/references/ai-content-smell-test.md`, uniform rhythm, predictable tri-colon structure) — automatic cap at 70 regardless of other scores

## Reference docs to load if needed

- `../ecom-analyze/references/ai-citation-signals.md` — when assessing AI pillar
- `../ecom-analyze/references/cro-signals.md` — when assessing CRO pillar
- `../ecom-analyze/references/ecommerce-schema.md` — if the post has product mentions that should be schema'd

## Output

Use the report template at `../ecom-analyze/templates/audit-report.md`. Fill every section. Do not invent signals that aren't in the fetched page. If something is unknowable from URL-only data (e.g., "is this actually driving revenue"), say so explicitly rather than guessing.
