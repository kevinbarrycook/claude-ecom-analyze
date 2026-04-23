# ecom-analyze

[![Claude Code Skill](https://img.shields.io/badge/Claude_Code-Skill-blueviolet)](https://docs.anthropic.com/en/docs/claude-code)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

A Claude Code skill for auditing ecommerce pages. Runs triple-frame audits on blog posts, category pages, collection/brand pages, and product pages — scoring every page on **Google SEO**, **AI citation readiness**, and **CRO/conversion**.

Platform-agnostic. Feed it a URL, get a scored audit.

## Why this exists

Most ecommerce SEO audits grade pages against a single frame — usually classic Google SEO — and bolt CRO on as a footnote. That worked when the only question was "will this rank in Google search results." In the AI search era, it's not enough:

- A page that ranks on Google today may never see organic clicks tomorrow if LLMs answer the query from a competitor's structured content.
- A page that gets cited by an LLM but offers no clean conversion path just leaks referred traffic.
- A page with beautiful SEO and AI-ready schema that has no commercial hand-off is still a cost center.

`ecom-analyze` treats Google SEO, AI citations, and CRO as peers. Every page is graded on all three, with weights calibrated so a page that wins on one pillar but loses on another gets a realistic score.

## Commands

| Command | Audits |
|---|---|
| `/ecom-analyze blog <url>` | Blog post / resource hub article |
| `/ecom-analyze category <url>` | Category / taxonomy page (product grid) |
| `/ecom-analyze collection <url>` | Collection / brand / curated page |
| `/ecom-analyze product <url>` | Product detail page (PDP) |

If you give a URL without specifying the page type, the skill will infer it from the URL pattern and DOM content. If it can't tell, it'll ask.

## Scoring

Every audit produces a score out of 100 across three pillars:

| Pillar | Points | Frame |
|---|---|---|
| Google SEO | 33 | Does this page deserve to rank, and can Google understand it? |
| AI citations | 33 | If an LLM is asked a question this page could answer, would it cite this page? |
| CRO / conversion | 34 | Will this page convert traffic into revenue or a meaningful next step? |

Scoring bands:

| Band | Score | Meaning |
|---|---|---|
| Exceptional | 90–100 | Best-in-class; minor polish only |
| Strong | 80–89 | Solid; fixable gaps |
| Acceptable | 70–79 | Works but leaves money on the table |
| Below standard | 60–69 | Significant rework needed |
| Rewrite | <60 | Don't patch; rebuild the page |

### Critical defects (score auto-caps at 70)

Certain defects are serious enough that they cap the score at 70 regardless of the rest of the rubric. Examples:

- Product description is manufacturer boilerplate (duplicate-content risk)
- Page content reads as fully AI-generated (see the AI content smell test)
- No `Product` schema on a PDP
- H1 mismatch on a category page
- `noindex` meta tag on a page with clear commercial intent

A critical defect is flagged prominently in the report and is always the #1 priority fix.

## Quick start

### Option 1: Clone and install

```bash
git clone https://github.com/kevinbarrycook/claude-ecom-analyze.git
cd ecom-analyze
chmod +x install.sh && ./install.sh
```

### Option 2: Windows PowerShell

```powershell
git clone https://github.com/kevinbarrycook/claude-ecom-analyze.git
cd ecom-analyze
.\install.ps1
```

Restart Claude Code after installing. Then run:

```
/ecom-analyze product https://example.com/products/running-shoes-v1
```

## What the audit covers

### Google SEO pillar (33 pts)

Title, meta, H1, heading hierarchy, keyword coverage, canonical handling, hreflang (if multi-market), internal linking (commercial and content), external citations, image SEO, schema markup, **AI content smell test**, URL structure, and freshness signals. Specific checks vary by page type — PDPs weigh Product/Offer schema more heavily, category pages weigh pagination and faceted-navigation indexability, blog posts weigh commercial hand-off linking.

### AI citations pillar (33 pts)

Answer-first formatting, entity clarity, citation capsules (short quotable fact blocks), FAQ structure with `FAQPage` schema, scannable structure, specificity (named products/sources/numbers), author or expertise signal, and schema for AI parsing. The core question for every check: *would an LLM be able to extract a clean, attributable answer from this page?*

### CRO pillar (34 pts)

Page-type-specific conversion mechanics:

- **Blog:** commercial hand-off, contextual product mentions, above-fold next-step, mid-content CTA, end-of-post next step, intent match, trust signal proximity, no dead ends
- **Category:** above-fold product density, product card completeness, filter usability, sort options, scarcity/urgency (truthful only), trust bar, no dead grid, navigation clarity, mobile experience
- **Collection:** hero-to-grid balance, featured/curated picks, filter relevance, cross-sell placement, campaign urgency, brand trust signals, path to parent category
- **Product (PDP):** buy box above fold, imagery, price clarity, stock availability, trust signals near ATC, reviews visibility and credibility, objection handling, variant usability, upsell/cross-sell relevance

## Architecture

```
ecom-analyze/
├── .claude-plugin/
│   └── plugin.json                        # Plugin metadata
├── skills/
│   ├── ecom-analyze/                      # Main orchestrator
│   │   ├── SKILL.md                       # Routes all 4 commands
│   │   ├── references/                    # 7 on-demand reference docs
│   │   │   ├── triple-frame.md
│   │   │   ├── ai-citation-signals.md
│   │   │   ├── ai-content-smell-test.md
│   │   │   ├── ecommerce-schema.md
│   │   │   ├── cro-signals.md
│   │   │   ├── page-type-router.md
│   │   │   ├── output-format.md
│   │   │   └── future-hooks.md
│   │   └── templates/
│   │       ├── audit-report.md            # Canonical report structure
│   │       └── priority-fixes.md          # Impact × effort ranking
│   ├── ecom-blog-audit/SKILL.md
│   ├── ecom-category-audit/SKILL.md
│   ├── ecom-collection-audit/SKILL.md
│   └── ecom-product-audit/SKILL.md
├── agents/
│   ├── ecom-seo-auditor.md                # Google pillar specialist
│   ├── ecom-ai-auditor.md                 # AI citations pillar specialist
│   └── ecom-cro-auditor.md                # CRO pillar specialist
├── docs/                                  # Detailed documentation
├── install.sh                             # Unix/macOS installer
├── install.ps1                            # Windows installer
├── uninstall.sh
├── uninstall.ps1
├── LICENSE
└── README.md
```

## Data sources

**v0.1 is URL-only.** You hand the skill a URL, Claude fetches the live page, and the audit runs off what's observable in the markup. This works anywhere with no setup.

**Hooks for later** (documented in `skills/ecom-analyze/references/future-hooks.md`):

- Google Search Console data (actual ranking position, query-level performance)
- Google Analytics 4 data (actual conversion rate, bounce, session paths)
- PageSpeed Insights / CrUX (actual Core Web Vitals field data)
- AI citation tracking (Profound, Peec.ai, ZAVI-style tools)
- Raw HTML dump (for SPA sites where `web_fetch` returns a shell)

The scoring rubric stays at 100 regardless — extra data enriches the **diagnosis**, not the score. This keeps audits consistent whether run with rich data or URL-only.

## What this skill does not do

- It does not crawl entire sites. One URL at a time. (Multi-URL batching is on the roadmap.)
- It does not write the fixes inline with the audit — it *diagnoses*. Ask for rewrites as a follow-up and the skill will offer specific options.
- It does not grade outside the triple frame. Accessibility, mobile-responsiveness, page-speed lab scores, and similar concerns are real but outside this skill's scope.
- It does not cover homepage, cart, or checkout pages in v0.1.

## Uninstall

Unix/macOS:

```bash
chmod +x uninstall.sh && ./uninstall.sh
```

Windows:

```powershell
.\uninstall.ps1
```

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI installed and configured
- No additional dependencies

## Documentation

- [Installation guide](docs/INSTALLATION.md)
- [Command reference](docs/COMMANDS.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## Contributing

Contributions welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT License. See [LICENSE](LICENSE) for details.
