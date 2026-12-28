# Rebuilds updatePlugins.xml from the latest releases and pushes it. Each plugin's release.ps1 runs this; it can also be run by hand.
# Usage: ./publish.ps1   (PowerShell 7)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (git status --porcelain) { throw 'The plugin library has uncommitted changes; commit them first.' }
    git pull --ff-only --quiet
    if ($LASTEXITCODE) { throw 'git pull failed' }
    & (Join-Path $PSScriptRoot 'update.ps1')
    if (git status --porcelain updatePlugins.xml) {
        git commit --quiet -m 'Update plugin list' updatePlugins.xml
        if ($LASTEXITCODE) { throw 'git commit failed' }
    }
    git push --quiet origin HEAD
    if ($LASTEXITCODE) { throw 'git push failed' }
    Write-Host 'The plugin library is up to date.'
} finally { Pop-Location }
