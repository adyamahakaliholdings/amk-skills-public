# Links the core skills into the user's agent skill directories.
# -All adds every toolkit skill; -Toolkit <name> adds one toolkit skill.
param(
    [switch]$All,
    [string]$Toolkit
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root = [System.IO.Path]::GetFullPath($PSScriptRoot).TrimEnd('\', '/')
$profileDir = $env:USERPROFILE
if ([string]::IsNullOrWhiteSpace($profileDir)) {
    throw 'USERPROFILE is not set.'
}
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Get-Entry([string]$Path) {
    # GetItem sees regular entries and most links; enumerate the parent to also find broken links.
    $parent = [System.IO.Path]::GetDirectoryName($Path)
    $leaf = [System.IO.Path]::GetFileName($Path)
    if (-not [System.IO.Directory]::Exists($parent)) { return $null }
    foreach ($entry in (Get-ChildItem -LiteralPath $parent -Force)) {
        if ($entry.Name -eq $leaf) { return $entry }
    }
    return $null
}

$skillDirs = @()
if ($PSBoundParameters.ContainsKey('Toolkit')) {
    if ($Toolkit -notmatch '^[a-z0-9][a-z0-9_-]*$') { throw "Invalid skill name: $Toolkit" }
    $chosen = Join-Path (Join-Path $root 'toolkit') $Toolkit
    if (-not (Test-Path -LiteralPath (Join-Path $chosen 'SKILL.md') -PathType Leaf)) {
        throw "Unknown toolkit skill: $Toolkit. See toolkit/INDEX.md."
    }
}
if (-not $Toolkit) {
    $skillDirs += @(Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Directory)
} else {
    $skillDirs += Get-Item -LiteralPath (Join-Path (Join-Path $root 'toolkit') $Toolkit)
}
if ($All) {
    if ($Toolkit) { $skillDirs += @(Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Directory) }
    $skillDirs += @(Get-ChildItem -LiteralPath (Join-Path $root 'toolkit') -Directory | Where-Object { $_.Name -ne $Toolkit })
}

foreach ($agent in @('.claude', '.codex', '.gemini')) {
    $dest = Join-Path (Join-Path $profileDir $agent) 'skills'
    if (-not [System.IO.Directory]::Exists($dest)) {
        New-Item -ItemType Directory -Path $dest -Force | Out-Null
    }

    foreach ($skill in $skillDirs) {
        if (-not (Test-Path -LiteralPath (Join-Path $skill.FullName 'SKILL.md') -PathType Leaf)) { continue }
        $source = $skill.FullName
        $target = Join-Path $dest $skill.Name
        if ($target -eq $source) { continue }

        $existing = Get-Entry $target
        $backup = $null
        if ($null -ne $existing) {
            $isLink = ($existing.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0
            if ($isLink) {
                $linkTarget = @($existing.Target)[0]
                if ($linkTarget -and ($linkTarget.TrimEnd('\', '/') -eq $source.TrimEnd('\', '/'))) {
                    Write-Host "unchanged: $target"
                    continue
                }
            }

            $backup = "$target.bak-$stamp"
            $n = 0
            while ($null -ne (Get-Entry $backup)) {
                $n += 1
                $backup = "$target.bak-$stamp-$n"
            }
            if ($existing.PSIsContainer) {
                [System.IO.Directory]::Move($target, $backup)
            } else {
                [System.IO.File]::Move($target, $backup)
            }
            Write-Host "backup: $backup"
        }

        try {
            try {
                New-Item -ItemType SymbolicLink -Path $target -Value $source -ErrorAction Stop | Out-Null
            } catch {
                # Windows symbolic links need Developer Mode or elevation.
                # Directory junctions work without either.
                if ($null -ne (Get-Entry $target)) { throw }
                New-Item -ItemType Junction -Path $target -Value $source -ErrorAction Stop | Out-Null
                Write-Host "junction (symbolic links unavailable): $target"
            }
            Write-Host "linked: $target -> $source"
        } catch {
            if ($null -ne $backup -and $null -eq (Get-Entry $target)) {
                if ($existing.PSIsContainer) {
                    [System.IO.Directory]::Move($backup, $target)
                } else {
                    [System.IO.File]::Move($backup, $target)
                }
            }
            throw
        }
    }
}
