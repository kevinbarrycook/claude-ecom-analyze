# ecom-analyze installer for Windows (PowerShell)
# Copies skills to ~/.claude/skills/ and agents to ~/.claude/agents/

$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ClaudeDir = Join-Path $HOME ".claude"
$SkillsDir = Join-Path $ClaudeDir "skills"
$AgentsDir = Join-Path $ClaudeDir "agents"

Write-Host "ecom-analyze installer"
Write-Host "Installing from: $RepoDir"
Write-Host "Target:          $ClaudeDir"
Write-Host ""

# Ensure Claude dirs exist
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
New-Item -ItemType Directory -Force -Path $AgentsDir | Out-Null

# Install skills
Write-Host "Installing skills..."
$Skills = @("ecom-analyze", "ecom-blog-audit", "ecom-category-audit", "ecom-collection-audit", "ecom-product-audit")
foreach ($skill in $Skills) {
    $src = Join-Path $RepoDir "skills\$skill"
    $dst = Join-Path $SkillsDir $skill
    if (-Not (Test-Path $src)) {
        Write-Host "  ! skipping $skill (source missing)"
        continue
    }
    if (Test-Path $dst) {
        Write-Host "  - removing existing $skill"
        Remove-Item -Recurse -Force $dst
    }
    Copy-Item -Recurse -Path $src -Destination $dst
    Write-Host "  + $skill"
}

# Install agents
Write-Host ""
Write-Host "Installing agents..."
Get-ChildItem -Path (Join-Path $RepoDir "agents") -Filter "*.md" | ForEach-Object {
    $dst = Join-Path $AgentsDir $_.Name
    Copy-Item -Path $_.FullName -Destination $dst -Force
    Write-Host "  + $($_.Name)"
}

Write-Host ""
Write-Host "Done."
Write-Host ""
Write-Host "Restart Claude Code to activate ecom-analyze."
Write-Host ""
Write-Host "Usage:"
Write-Host "  /ecom-analyze blog <url>"
Write-Host "  /ecom-analyze category <url>"
Write-Host "  /ecom-analyze collection <url>"
Write-Host "  /ecom-analyze product <url>"
