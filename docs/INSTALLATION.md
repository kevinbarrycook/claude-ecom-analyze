# Installation Guide

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI installed and configured
- macOS, Linux, or Windows 10/11 with PowerShell 5.1+

## Unix / macOS

```bash
git clone https://github.com/kevinbarrycook/claude-ecom-analyze.git
cd ecom-analyze
chmod +x install.sh
./install.sh
```

## Windows (PowerShell)

```powershell
git clone https://github.com/kevinbarrycook/claude-ecom-analyze.git
cd ecom-analyze
.\install.ps1
```

If PowerShell blocks execution, run it with:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

## Manual install

If you prefer to install manually:

1. Copy the five directories in `skills/` into `~/.claude/skills/`
2. Copy the three `.md` files in `agents/` into `~/.claude/agents/`
3. Restart Claude Code

Directory structure after install:

```
~/.claude/
├── skills/
│   ├── ecom-analyze/
│   ├── ecom-blog-audit/
│   ├── ecom-category-audit/
│   ├── ecom-collection-audit/
│   └── ecom-product-audit/
└── agents/
    ├── ecom-seo-auditor.md
    ├── ecom-ai-auditor.md
    └── ecom-cro-auditor.md
```

## Verify install

Start a Claude Code session and run:

```
/ecom-analyze product https://example.com/products/sample
```

If Claude asks what page type you want audited or starts fetching the URL, the skill is working. If the slash command isn't recognized, Claude Code may need to be restarted to pick up the new skills.

## Uninstall

Unix/macOS:

```bash
chmod +x uninstall.sh && ./uninstall.sh
```

Windows:

```powershell
.\uninstall.ps1
```

Or delete the directories manually from `~/.claude/skills/` and the files from `~/.claude/agents/`.
