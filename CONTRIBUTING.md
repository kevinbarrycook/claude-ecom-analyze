# Contributing to ecom-analyze

Thanks for your interest. Contributions are welcome — especially from people who actually audit ecommerce pages for a living.

## What's in scope

- **New checks** within the existing pillars, if you can defend them: what does the check measure, why is it page-level (not site-level), and what point value makes sense given the rubric totals.
- **Calibration fixes** to existing checks — clearer pass/fail criteria, better examples of what good vs. bad looks like.
- **New reference docs** that deepen coverage of existing checks without bloating SKILL.md files.
- **New page types** — homepage, cart, and checkout are on the roadmap.
- **Data source hooks** — GSC, GA4, CrUX, AI citation tracking tools. See `skills/ecom-analyze/references/future-hooks.md` for the integration pattern.

## What's out of scope (for now)

- Whole-site crawling. This is a page-level skill. Multi-URL batching is on the roadmap but full crawls are better handled by dedicated tools like Screaming Frog or Sitebulb.
- Generic SEO concepts that don't differentiate by page type. If the check applies equally to a blog post and a PDP, it probably belongs in a general SEO skill, not this one.
- Platform-specific tactics (Shopify-specific, BigCommerce-specific). The skill is platform-agnostic by design.

## How to propose a change

1. **Open an issue first** describing the change and the reasoning. Small fixes can skip straight to a PR; larger rubric changes benefit from discussion.
2. **Keep rubrics balanced.** Every pillar must still sum to its total (33 for SEO and AI, 34 for CRO). If you add a check worth N points, you need to trim N points from existing checks, and you should explain why the trim is warranted.
3. **Provide examples** — for new checks, include at least one "good" and one "bad" example of what the check is evaluating.

## Style

- Imperative voice in SKILL.md instructions ("Fetch the URL", not "You should fetch the URL")
- Specific over general — "H1 matches the category term exactly" beats "optimize H1"
- Explain *why* a check matters, not just what it checks
- Keep SKILL.md files under ~500 lines. Move depth into reference docs.

## Testing

Before submitting a PR, run the install script on a clean machine (or a test Claude Code setup) and run at least one audit on a real URL to verify the skill still works end-to-end.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
