# Troubleshooting

## Install issues

### The slash command isn't recognized after install

Claude Code picks up new skills on session start. Restart Claude Code, then try again. If it still doesn't work, check that the skills landed in the right place:

```bash
ls ~/.claude/skills/
# should include: ecom-analyze, ecom-blog-audit, ecom-category-audit,
#                 ecom-collection-audit, ecom-product-audit

ls ~/.claude/agents/
# should include: ecom-seo-auditor.md, ecom-ai-auditor.md, ecom-cro-auditor.md
```

### PowerShell refuses to run install.ps1

Windows execution policies block unsigned scripts by default. Bypass for this single run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Or set the policy for your user (one-time):

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Install fails with "permission denied" on Unix

Make sure the script is executable:

```bash
chmod +x install.sh
./install.sh
```

## Audit issues

### "The fetched content looks like a shell"

The page is likely rendered client-side (common with Shopify Hydrogen, BigCommerce Stencil, headless WooCommerce, and SPA frameworks). `web_fetch` sees the HTML shell but not the JS-rendered content.

Two options:

1. Open the page in a browser, save the rendered HTML (View Source after the page loads, or use browser dev tools), and paste it to Claude.
2. Wait — a v0.2 hook for raw HTML upload is planned.

### Scores seem too harsh

Check whether a critical defect triggered the auto-cap at 70. The report will name the defect prominently. Common triggers:

- Page content reads as fully AI-generated
- PDP description is manufacturer boilerplate
- Missing `Product` schema on a PDP
- H1 mismatch on a category page

If you disagree with the critical-defect classification, the skill is erring on the side of flagging. You can ask for the audit to be re-run with a specific defect dismissed:

```
Re-run the audit and don't treat the copy as AI-generated — I wrote it.
```

### Scores seem too generous

If a page is getting high scores but you know it's underperforming, remember that the skill grades what's visible in the markup, not actual ranking or conversion data. A page can have strong page-level signals and still underperform because of factors outside scope: domain authority, backlink profile, actual site speed, real user behavior.

The `Not scored` section of the report lists signals outside URL-only scope. Those are where the gap between rubric score and real-world performance typically lives.

### The audit picked the wrong page type

Force it by specifying explicitly:

```
/ecom-analyze category https://example.com/some-ambiguous-url
```

If the URL is genuinely ambiguous and the skill asks which audit to run, tell it directly.

### Claude tries to rewrite the page instead of auditing

The skill is designed to diagnose first and fix on request. If Claude jumps to rewriting, say:

```
Just give me the audit first. I'll ask for rewrites separately.
```

## Getting help

- Check the reference docs in `skills/ecom-analyze/references/` for the logic behind any check
- Check the sub-skill SKILL.md files for the full rubrics
- Open an issue on GitHub with the URL, the command you ran, and the output you got
