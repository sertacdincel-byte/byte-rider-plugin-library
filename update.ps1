# Merges the updatePlugins.xml of each plugin's latest GitHub release into one updatePlugins.xml.
# Any problem with any plugin stops the script before the file is written, so the library never loses a plugin silently.
# Usage: ./update.ps1   (PowerShell 7)
$ErrorActionPreference = 'Stop'
$entries = Get-Content (Join-Path $PSScriptRoot 'plugins.json') -Raw | ConvertFrom-Json
$merged = [Xml.XmlDocument]::new()
$merged.PreserveWhitespace = $true
$merged.LoadXml("<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<plugins>`n</plugins>`n")
$seen = @{}
$tmp = [IO.Path]::GetTempFileName()
try {
    foreach ($e in $entries) {
        if ($seen[$e.id]) { throw "$($e.id) is listed twice in plugins.json." }
        $seen[$e.id] = $true
        $feed = "https://github.com/$($e.repo)/releases/latest/download/updatePlugins.xml"
        Invoke-WebRequest $feed -OutFile $tmp -MaximumRetryCount 3 -RetryIntervalSec 5
        $doc = [Xml.XmlDocument]::new()
        $doc.PreserveWhitespace = $true
        $doc.Load($tmp)
        $nodes = @($doc.SelectNodes('/plugins/plugin'))
        if ($nodes.Count -ne 1) { throw "$feed has $($nodes.Count) plugins, expected 1." }
        $p = $nodes[0]
        $id = $p.GetAttribute('id'); $url = $p.GetAttribute('url'); $version = $p.GetAttribute('version')
        if ($id -cne $e.id) { throw "$feed describes '$id', expected '$($e.id)'." }
        if (-not $version) { throw "$feed has no version." }
        if (-not $p.SelectSingleNode('idea-version/@since-build')) { throw "$feed has no since-build." }
        if (-not $url.StartsWith("https://github.com/$($e.repo)/releases/download/")) { throw "$feed points outside its repository: $url" }
        Invoke-WebRequest $url -Method Head -MaximumRetryCount 3 -RetryIntervalSec 5 | Out-Null
        [void]$merged.DocumentElement.AppendChild($merged.CreateWhitespace('  '))
        [void]$merged.DocumentElement.AppendChild($merged.ImportNode($p, $true))
        [void]$merged.DocumentElement.AppendChild($merged.CreateWhitespace("`n"))
        Write-Host "$id $version"
    }
} finally { Remove-Item $tmp -ErrorAction SilentlyContinue }
$text = $merged.OuterXml -replace "`r`n", "`n"
[IO.File]::WriteAllText((Join-Path $PSScriptRoot 'updatePlugins.xml'), $text, [Text.UTF8Encoding]::new($false))
Write-Host "Wrote updatePlugins.xml with $($entries.Count) plugins"
