# Priority Fixes Ranking Framework

How to pick and rank the top 5 fixes in every audit.

## The impact \u00d7 effort matrix

Every issue found during an audit gets two scores:

**Impact (1\u20135)** \u2014 How much does fixing this move the needle?
- 5: Unblocks a critical defect; removes a score cap; major business impact
- 4: High-leverage change affecting multiple pillars or a major pillar check
- 3: Solid improvement, single-pillar, noticeable
- 2: Minor improvement, cosmetic or edge-case
- 1: Nice-to-have

**Effort (1\u20135)** \u2014 How hard is it to ship?
- 5: Trivial (< 15 minutes, no dev, no approval)
- 4: Quick (15 min \u2013 1 hour, content/config only)
- 3: Medium (1\u20134 hours, light dev or cross-functional)
- 2: Substantial (dev sprint, design review, approval chain)
- 1: Major (platform change, data migration, architectural)

**Score:** `impact \u00d7 effort`. Highest score = highest priority.

## Override: critical defects rank first

If the audit triggered a red flag that capped the score at 70, that fix is #1 regardless of impact \u00d7 effort score. Rationale: the cap means the page's real score is suppressed until the defect clears. Fix it first, then the rest of the improvements start counting.

## Selection rules

1. Never include more than one "same category" fix in the top 5 unless the page's biggest problem is concentrated there. (Don't fill the list with five schema fixes.)
2. Try to cover all three pillars in the top 5 when possible. (If one pillar is a 30/33 and another is 15/33, the 15/33 pillar probably deserves 2\u20133 of the fixes.)
3. The #5 slot is flexible. If there isn't a compelling 5th fix, use 3 or 4. Don't pad to hit "top 5".

## Format each fix this way

> ### N. <Fix title, 3\u20137 words>
>
> **What:** <One sentence. Imperative. "Add...", "Rewrite...", "Move...">
> **Where:** <Specific location on the page. "The title tag", "The H1", "The FAQ block under the product description">
> **Why:** <One or two sentences. What problem this solves and which pillar(s) it affects.>
> **Effort:** <Quick | Medium | Dev>

"Quick" = < 1 hour, no dev. "Medium" = 1\u20134 hours, possibly light dev. "Dev" = needs engineering time.

## Examples of good vs bad fix descriptions

**Bad:**
> Improve SEO on the page.

Too vague, no specific action, not implementable.

**Good:**
> ### 1. Rewrite the title tag with the category term in front
>
> **What:** Change the title from "Welcome to Our Running Shoes Collection | BrandName" to "Men's Running Shoes \u2014 Free Shipping | BrandName".
> **Where:** `<title>` tag in the page head.
> **Why:** The current title buries the primary commercial keyword and uses filler language ("Welcome to Our"). This drops CTR in SERPs and weakens Google's understanding of the page's topic.
> **Effort:** Quick

Specific, implementable, explains the why, sets expectation for effort.

## When a "fix" is actually a question

Sometimes the audit reveals something that isn't a straightforward fix \u2014 it's a strategic question. Example: "This PDP is for a product that's out of stock indefinitely. Redirect, keep, or no-index?"

These go in "Suggested next steps" at the bottom of the report, not in priority fixes. Priority fixes are concrete actions. Strategic questions deserve a conversation.
