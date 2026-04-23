# Changelog

All notable changes to ecom-analyze will be documented in this file.

## [0.1.0] - 2026-04-23

Initial release.

### Added

- Main orchestrator skill (`ecom-analyze`) routing four page-type audits
- Four page-type audit sub-skills:
  - `ecom-blog-audit` — blog posts and resource hub articles
  - `ecom-category-audit` — category / taxonomy pages
  - `ecom-collection-audit` — collection / brand / curated pages
  - `ecom-product-audit` — product detail pages (PDPs)
- Triple-frame 100-point scoring system (33 Google SEO + 33 AI citations + 34 CRO)
- Seven on-demand reference docs covering:
  - Triple-frame philosophy and weighting
  - AI citation signals (extractability, entity clarity, citation capsules)
  - AI content smell test (em-dash overuse, AI tropes, uniform rhythm)
  - Ecommerce schema patterns (Product, Offer, CollectionPage, Brand, FAQPage, BreadcrumbList)
  - CRO signals per page type
  - Page type router (URL + DOM heuristics)
  - Output format
  - Future hooks (GSC, GA4, CrUX, AI citation tracking, raw HTML)
- Two templates: audit report, priority-fixes ranking
- Three specialized agents (SEO, AI citations, CRO)
- Critical-defect auto-caps at 70 for:
  - Pages reading as fully AI-generated
  - PDPs using manufacturer boilerplate descriptions
  - Additional per-page-type red flags
- Unix/macOS and Windows installers and uninstallers
- Documentation covering installation, commands, architecture, troubleshooting

### Scope

- URL-only audits in v0.1 (no GSC/GA4/HTML hooks yet)
- Single-URL audits (multi-URL batching deferred to v0.2)
- No homepage, cart, or checkout audits in v0.1
