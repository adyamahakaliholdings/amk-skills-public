Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$original = $env:USERPROFILE
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
try {
    $env:USERPROFILE = $tmp
    $claude = Join-Path $tmp '.claude\skills'
    New-Item -ItemType Directory -Path (Join-Path $claude 'big-three') -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $claude 'big-three\SKILL.md') -Value 'original'

    & (Join-Path $root 'install.ps1')

    foreach ($agent in @('.claude', '.codex', '.gemini')) {
        foreach ($skill in (Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Directory)) {
            if (-not (Test-Path -LiteralPath (Join-Path $skill.FullName 'SKILL.md'))) { continue }
            $target = Join-Path (Join-Path (Join-Path $tmp $agent) 'skills') $skill.Name
            $entry = Get-Item -LiteralPath $target -Force
            if (($entry.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -eq 0) {
                throw "not a link: $target"
            }
            if (-not (Test-Path -LiteralPath (Join-Path $target 'SKILL.md'))) {
                throw "missing linked skill: $target"
            }
        }
    }

    & (Join-Path $root 'install.ps1')
    $backups = @(Get-ChildItem -LiteralPath $claude -Force | Where-Object { $_.Name -like 'big-three.bak-*' })
    if ($backups.Count -ne 1) { throw "expected one backup, found $($backups.Count)" }
    if ((Get-Content -LiteralPath (Join-Path $backups[0].FullName 'SKILL.md')) -ne 'original') {
        throw 'backup content changed'
    }
    $tool = @(Get-ChildItem -LiteralPath (Join-Path $root 'toolkit') -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') })
    if ($tool.Count -lt 2) { throw 'expected at least two toolkit skills' }
    foreach ($agent in @('.claude', '.codex', '.gemini')) {
        foreach ($skill in $tool) {
            if (Test-Path -LiteralPath (Join-Path (Join-Path (Join-Path $tmp $agent) 'skills') $skill.Name)) { throw "toolkit skill installed by default: $($skill.Name)" }
        }
    }
    & (Join-Path $root 'install.ps1') -Toolkit $tool[0].Name
    foreach ($agent in @('.claude', '.codex', '.gemini')) {
        $dir = Join-Path (Join-Path $tmp $agent) 'skills'
        if (-not (Test-Path -LiteralPath (Join-Path (Join-Path $dir $tool[0].Name) 'SKILL.md'))) { throw 'single toolkit skill missing' }
        if (Test-Path -LiteralPath (Join-Path $dir $tool[1].Name)) { throw 'extra toolkit skill installed' }
    }
    & (Join-Path $root 'install.ps1') -All
    foreach ($agent in @('.claude', '.codex', '.gemini')) {
        foreach ($skill in $tool) {
            $target = Join-Path (Join-Path (Join-Path $tmp $agent) 'skills') $skill.Name
            if (-not (Test-Path -LiteralPath (Join-Path $target 'SKILL.md'))) { throw "toolkit skill missing with -All: $($skill.Name)" }
        }
    }

    if ($env:GITHUB_ACTIONS -or (Get-Command node -ErrorAction SilentlyContinue)) {
        & node (Join-Path $root 'scripts/skills-index.mjs') $root
        if ($LASTEXITCODE -ne 0) { throw 'skills-index.json is missing or stale' }
    }
    Write-Host 'all Windows tests passed'
} finally {
    $env:USERPROFILE = $original
    if (Test-Path -LiteralPath $tmp) {
        # Remove links first so cleanup never follows them into the repository.
        foreach ($agent in @('.claude', '.codex', '.gemini')) {
            $dir = Join-Path (Join-Path $tmp $agent) 'skills'
            if (Test-Path -LiteralPath $dir) {
                foreach ($entry in (Get-ChildItem -LiteralPath $dir -Force)) {
                    if (($entry.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
                        [System.IO.Directory]::Delete($entry.FullName)
                    }
                }
            }
        }
        Remove-Item -LiteralPath $tmp -Recurse -Force
    }
}
