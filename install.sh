#!/usr/bin/env bash
# ecom-analyze installer for Unix/macOS
# Copies skills to ~/.claude/skills/ and agents to ~/.claude/agents/

set -euo pipefail

REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"

echo "ecom-analyze installer"
echo "Installing from: ${REPO_DIR}"
echo "Target:          ${CLAUDE_DIR}"
echo ""

# Ensure Claude dirs exist
mkdir -p "${SKILLS_DIR}"
mkdir -p "${AGENTS_DIR}"

# Install skills
echo "Installing skills..."
for skill in ecom-analyze ecom-blog-audit ecom-category-audit ecom-collection-audit ecom-product-audit; do
    src="${REPO_DIR}/skills/${skill}"
    dst="${SKILLS_DIR}/${skill}"
    if [ ! -d "${src}" ]; then
        echo "  ! skipping ${skill} (source missing)"
        continue
    fi
    if [ -d "${dst}" ]; then
        echo "  - removing existing ${skill}"
        rm -rf "${dst}"
    fi
    cp -R "${src}" "${dst}"
    echo "  + ${skill}"
done

# Install agents
echo ""
echo "Installing agents..."
for agent_file in "${REPO_DIR}"/agents/*.md; do
    [ -f "${agent_file}" ] || continue
    name="$(basename "${agent_file}")"
    cp "${agent_file}" "${AGENTS_DIR}/${name}"
    echo "  + ${name}"
done

echo ""
echo "Done."
echo ""
echo "Restart Claude Code to activate ecom-analyze."
echo ""
echo "Usage:"
echo "  /ecom-analyze blog <url>"
echo "  /ecom-analyze category <url>"
echo "  /ecom-analyze collection <url>"
echo "  /ecom-analyze product <url>"
