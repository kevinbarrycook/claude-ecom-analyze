# AI Content Smell Test

How to detect copy that reads as machine-generated. Used by all four audits when scoring the "AI content smell test" check in the Google pillar.

## Why this check exists

AI-generated copy is now pervasive on ecommerce sites — in blog posts, category intros, collection narratives, and product descriptions. Google has publicly stated they don't penalize AI content *per se*, but in practice:

- Content that reads as AI-generated is typically generic (no unique perspective, no first-hand experience, no specific numbers or sources)
- Generic content doesn't earn backlinks, doesn't earn citations from LLMs, and doesn't build trust with human readers
- Search quality updates since the March 2024 core update have consistently devalued sites where a large share of content displays the obvious AI tells

So the real issue isn't "AI content bad." The real issue is that **unedited AI output is a proxy for thin, unoriginal content**, and thin unoriginal content is a real ranking and citation risk.

This check flags the tells. It doesn't detect AI with certainty — it detects the rhythm and phrasing patterns that AI models produce by default when a human hasn't edited the output.

## The check, in practice

Read through the main body copy (blog post body, category intro, collection narrative, product description). Count tells from the five categories below. Calibrate:

- **0–1 tells:** Full points. Copy reads as human-written.
- **2–3 tells:** Partial points (roughly half). Some machine rhythm but not dominant.
- **4+ tells, or one dominant tell:** Zero points on the check. Note in the audit.
- **Reads as fully AI-generated (5+ tells, uniform from start to finish, no first-hand voice):** Zero points AND trigger the critical-defect auto-cap at 70.

## The five categories of tells

### 1. Em-dash overuse

LLMs love em dashes. A human writer uses em dashes sparingly — usually for interruption or emphasis. An AI uses them as the default way to extend a sentence.

**Rough calibration:**
- Fewer than 1 em dash per 300 words: normal
- 1–2 per 300 words: watch, but not a tell on its own
- 3+ per 300 words: strong tell
- Em dashes used to join clauses that a comma would handle fine: very strong tell

Example of the tell: "Running shoes come in many varieties — each suited to a different runner — and choosing the right pair — for your foot type and running style — is important."

### 2. Common AI tropes and phrases

Direct giveaways. If any of these appear, count each as one tell:

- "delve into", "dive into", "explore"
- "it's important to note", "it's worth noting", "it's crucial to understand"
- "in today's fast-paced world", "in the modern era", "in the ever-evolving landscape"
- "elevate your", "unlock the power of", "harness the", "transform your"
- "navigate the complexities", "navigate the world of"
- "whether you're a seasoned X or a beginner", "whether you're new to X or a veteran"
- "game-changer", "game-changing"
- "at the end of the day", "when all is said and done"
- "a testament to", "stands as a testament"
- "the realm of", "in the realm of"
- "robust", "comprehensive", "seamless", "cutting-edge", "innovative" — especially stacked together
- "not only... but also" (as the default contrast construction)
- "gone are the days of"
- Lists that end "and more" or "and beyond" (gesture at completeness without specifics)

One or two of these happen naturally. Three or more is a pattern.

### 3. Uniform rhythm and structure

AI output tends toward rhythmic regularity that human writing doesn't have:

- Paragraphs are nearly the same length (e.g., all 3–4 sentences)
- Sentences within paragraphs are similar length (e.g., all 15–20 words)
- H2 sections are nearly identical in length (e.g., every H2 has exactly 2 paragraphs)
- Lists have suspiciously uniform item length (every bullet roughly the same number of words)

Humans vary rhythm. They drop a one-sentence paragraph for emphasis, or stack a 40-word sentence next to a 6-word one. When every unit is the same size, the content is probably unedited AI.

### 4. Tri-colon and parallel structure addiction

AI output overuses three-item lists and parallel syntactic structures:

- "Efficient, reliable, and scalable" (triple adjectives)
- "From X to Y to Z" (triple prepositional)
- "Whether you're A, B, or C" (triple parallel)

One or two of these is fine — they're valid rhetorical devices. Three or more in close succession is a tell.

### 5. Voice flatness

The most reliable tell, hardest to false-positive:

- No "I" or first-person experience anywhere in a piece that plausibly should have it
- No specific dates, numbers, names, places — everything is general
- No opinion, no preference stated, no "this beats that because"
- No error, uncertainty, or hedged personal stance ("I initially thought X but realized Y")
- Generic anecdotes with no verifiable detail ("one customer told us...")

Human writers leak personality and specificity even in corporate copy. AI output, absent a strong voice prompt, is smooth and flat.

## Calibration examples

### Example 1: Clean human (full points)

> I've been putting miles on the Brooks Ghost 15 since February — about 340 miles total, mostly on asphalt, some on crushed gravel. My take: it's the most forgiving daily trainer I've run in the last three years. The 32mm stack absorbs more than the previous Ghost, the midsole feels consistent cold or warm, and the upper hasn't frayed at the heel collar. One caveat: the tongue is thinner than the Ghost 14, and on long runs past 15 miles I've felt lace pressure on the top of my foot. If you're narrow-footed or prone to lace bite, try them in-store first.

**Tells:** 0. First-person, specific numbers, named product, explicit preference, hedged caveat.

### Example 2: Two tells (partial)

> The Brooks Ghost 15 is a reliable daily trainer for runners of all levels. Whether you're a seasoned marathoner or a weekend jogger, this shoe offers comprehensive cushioning and a smooth transition. It's important to note that the 32mm stack provides more cushion than the previous Ghost 14, making it a great choice for long runs.

**Tells:** "runners of all levels" (generic), "Whether you're a seasoned... or a weekend..." (AI trope), "comprehensive" (flag word), "it's important to note" (AI trope). That's 4 — zero points on the check.

### Example 3: Critical-defect territory

> In today's fast-paced world of running, finding the right shoe is crucial. The Brooks Ghost 15 stands as a testament to Brooks's commitment to innovation — delivering a seamless blend of comfort, performance, and durability. Whether you're a seasoned marathoner or a beginner just starting out, this comprehensive running shoe has you covered — from casual jogs to race day and beyond. Let's delve into what makes the Ghost 15 a game-changer in the realm of neutral road shoes.

**Tells:** "in today's fast-paced world", "stands as a testament", em-dash-joined clauses (twice), "seamless blend", "seasoned... or beginner", "comprehensive", "from... to... and beyond", "delve into", "game-changer", "in the realm of". Ten+ tells in four sentences, no specific claim anywhere, no first-hand voice. **Auto-cap at 70.**

## What this check does NOT flag

- Short/terse copy that happens to use an em dash once. (This isn't about hunting phrases, it's about pattern.)
- Professional B2B marketing copy that follows style-guide conventions. (B2B copy can be flat by design; context matters.)
- Translated content. (Translation smoothness can look AI-like; verify the original language source if possible.)
- Content where the AI tells appear only in a small bounded section (e.g., one paragraph of boilerplate amid otherwise strong copy). Note it but don't trigger the cap.

## Calibration note

This check is deliberately calibrated to flag obvious AI output, not borderline cases. A skilled writer using AI as a drafting tool and editing thoroughly will produce content that passes this check — that's correct behavior. The check is designed to catch unedited or lightly-edited AI output, which is the actual ranking and trust risk.
