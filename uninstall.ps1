# ecom-analyze uninstaller for Windows (PowerShell)

$ErrorActionPreference = "Stop"

$ClaudeDir = Join-Path $HOME ".claude"
$SkillsDir = Join-Path $ClaudeDir "skills"
$AgentsDir = Join-Path $ClaudeDir "agents"

Write-Host "ecom-analyze uninstaller"
Write-Host "Target: $ClaudeDir"
Write-Host ""

Write-Host "Removing skills..."
$Skills = @("ecom-analyze", "ecom-blog-audit", "ecom-category-audit", "ecom-collection-audit", "ecom-product-audit")
foreach ($skill in $Skills) {
    $dst = Join-Path $SkillsDir $skill
    if (Test-Path $dst) {
        Remove-Item -Recurse -Force $dst
        Write-Host "  - $skill"
    }
}

Write-Host ""
Write-Host "Removing agents..."
$Agents = @("ecom-seo-auditor.md", "ecom-ai-auditor.md", "ecom-cro-auditor.md")
foreach ($agent in $Agents) {
    $dst = Join-Path $AgentsDir $agent
    if (Test-Path $dst) {
        Remove-Item -Force $dst
        Write-Host "  - $agent"
    }
}

Write-Host ""
Write-Host "Done. Restart Claude Code to deactivate."
