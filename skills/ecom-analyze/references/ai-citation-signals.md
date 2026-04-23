# AI Citation Signals

What makes a page citable by LLMs (ChatGPT, Perplexity, Claude, Gemini, Google AI Overviews). Used by all four audits when scoring the AI pillar.

## The core insight

LLMs cite pages that make it *easy* for them to extract a clean, attributable answer. The extraction happens in seconds during inference — the model can't "work at it." If a page buries the answer, wraps it in hedge language, or depends on JS-rendered content, the model skips it.

That means AI citation optimization is fundamentally about **extractability**, not about keyword density or backlinks.

## The six citation signals

### 1. Answer-first formatting

The direct answer to the page's core question appears in the first 50 words. Before the hero image. Before the table of contents. Before the "in this article we will discuss..." intro.

**Bad:** "Running shoes come in many varieties, each suited to different runners. Whether you're a beginner or a seasoned marathoner..."

**Good:** "The best running shoes for beginners are cushioned neutral trainers with at least 25mm stack height. Top picks: Brooks Ghost 15, Hoka Clifton 9, ASICS Gel-Nimbus 25. Here's why:"

The "good" version can be lifted verbatim and cited. The "bad" version can't.

### 2. Citation capsules

Short, quotable fact blocks LLMs can extract with attribution. Ideal format:

> **[Specific fact]** — [source]

Examples:
- "US electric bike sales grew 269% between 2019 and 2022 (Light Electric Vehicle Association)"
- "Standing desks reduce lower-back pain by 32% in users with chronic pain (University of Waterloo, 2021)"
- "Carbon-plated running shoes improve running economy by 4% on average (Nike-commissioned study, 2017)"

A page with 3–5 of these scattered through it becomes LLM-bait. A page with zero is passed over.

### 3. Entity clarity

LLMs parse the web as an entity graph. If a page is ambiguous about what it's about, it doesn't enter the graph cleanly.

**Entity clarity signals:**
- Proper nouns named explicitly (brand, product, person, place)
- Category explicitly stated ("this guide covers [category]")
- Parent/child relationships stated ("Trail running shoes are a subcategory of running shoes")
- Disambiguation where needed ("Jordan (the brand), not Jordan (the country)")

For ecommerce specifically: brand name + product type + key attribute should appear together at least once in natural prose.

### 4. FAQ with schema

`FAQPage` JSON-LD is the single highest-leverage AI citation signal available. Pages with valid FAQPage schema are ~28% more likely to be cited in AI answers (observed across ZAVI tracking data on B2B sites).

Requirements:
- 3+ Q&A pairs
- Questions written as real user queries, not marketing rephrasing
- Answers are complete — a user should be able to read *only* the answer and have their question resolved
- Schema validates (use Google's Rich Results Test or schema.org validator)

### 5. Specificity

Generic copy doesn't get cited because there's nothing to cite. An LLM won't say "according to [site], running shoes are great." It will say "according to [site], the Hoka Clifton 9 has a 32mm stack height and weighs 8.7oz."

Specificity means:
- Named products with model numbers or SKUs
- Named sources (research papers, industry bodies, primary sources)
- Specific numbers (percentages, dimensions, dates, years)
- Dated events ("as of January 2026", "introduced in 2022")

### 6. Schema for AI parsing

Beyond FAQPage, ecommerce-relevant schemas that AI systems reliably parse:

- **Product** + Offer + AggregateRating + Review — for PDPs
- **Article** / BlogPosting with author, datePublished, dateModified — for blog posts
- **CollectionPage** + ItemList — for category/collection pages
- **Brand** — for brand pages
- **HowTo** — for instructional content
- **BreadcrumbList** — for hierarchy parsing

Schema is not a substitute for clean prose. It's an amplifier. A page with great schema and terrible copy won't get cited; a page with great copy and no schema gets cited less than it should.

## Things that *reduce* citation likelihood

- Content rendered entirely client-side (LLMs often see the shell only)
- Hedge-heavy prose ("some experts suggest", "it's generally believed")
- Marketing voice in informational contexts ("discover the magic of...")
- Walls of text with no scannable structure
- Duplicate content (boilerplate manufacturer descriptions, syndicated copy)
- Content behind interaction gates (expand-to-read, tabs that require click to reveal important copy)
- Contradictory information across a site (brand claims "since 1962" on one page, "founded 1965" elsewhere)

## Platform-specific notes

Different AI systems have different biases, but 80% of citation optimization is universal. Where they differ:

- **Perplexity** weights recency heavily — date signals matter more
- **ChatGPT browsing / AI Overviews** prefers canonical, well-linked content — domain authority echoes through
- **Claude** historically prefers primary-source citations and academic-style references
- **Gemini / AI Overviews** tied tightly to Google's index — classic SEO signals carry over

Optimizing for extractability, specificity, and schema covers all four. Don't chase platform-specific tactics unless there's strong measured evidence they matter for a given client.
