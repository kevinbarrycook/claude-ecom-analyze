#!/usr/bin/env bash
# ecom-analyze uninstaller for Unix/macOS

set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"

echo "ecom-analyze uninstaller"
echo "Target: ${CLAUDE_DIR}"
echo ""

echo "Removing skills..."
for skill in ecom-analyze ecom-blog-audit ecom-category-audit ecom-collection-audit ecom-product-audit; do
    dst="${SKILLS_DIR}/${skill}"
    if [ -d "${dst}" ]; then
        rm -rf "${dst}"
        echo "  - ${skill}"
    fi
done

echo ""
echo "Removing agents..."
for agent in ecom-seo-auditor.md ecom-ai-auditor.md ecom-cro-auditor.md; do
    dst="${AGENTS_DIR}/${agent}"
    if [ -f "${dst}" ]; then
        rm "${dst}"
        echo "  - ${agent}"
    fi
done

echo ""
echo "Done. Restart Claude Code to deactivate."
