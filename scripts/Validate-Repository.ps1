#requires -Version 5.1
<#
.SYNOPSIS
  Offline validation for CurrentDataRemovalFile repository structure and docs.

.DESCRIPTION
  Mirrors CI checks that do not require network package installs.
  Does not modify any files.
  Does not execute .bat launchers or start the application.

.NOTES
  Run from a clone of BenTheGreat101000/CurrentDataRemovalFile:
    .\scripts\Validate-Repository.ps1
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$failed = 0
$passed = 0

function Write-Pass([string]$Message) {
    Write-Host "PASS  $Message" -ForegroundColor Green
    $script:passed++
}

function Write-Fail([string]$Message) {
    Write-Host "FAIL  $Message" -ForegroundColor Red
    $script:failed++
}

$root = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path -LiteralPath (Join-Path $root 'README.md'))) {
    $root = (Get-Location).Path
}
Set-Location -LiteralPath $root
Write-Host "Validating repository at $root"
Write-Host ''

$required = @(
    'versions/V4.0 DataRemovalTracker-SelfContained.bat',
    'versions/README.md',
    'scripts/Validate-Repository.ps1',
    'README.md',
    'SECURITY.md',
    'CHANGELOG.md',
    'CONTRIBUTING.md',
    'SUPPORT.md',
    'ARCHITECTURE.md',
    'CODE_OF_CONDUCT.md',
    'ROADMAP.md',
    'RELEASING.md',
    'CITATION.cff',
    'LICENSE',
    'LICENSE-SUMMARY.md',
    'FILE-INDEX.md',
    'TROUBLESHOOTING.md',
    '.editorconfig',
    '.gitattributes',
    '.gitignore',
    '.markdownlint-cli2.jsonc',
    '.github/CODEOWNERS',
    '.github/dependabot.yml',
    '.github/PULL_REQUEST_TEMPLATE.md',
    '.github/workflows/tests.yml',
    '.github/workflows/link-check.yml',
    '.github/workflows/markdown-lint.yml',
    '.github/workflows/codeql.yml',
    '.github/workflows/release.yml'
)

Write-Host '=== Required files ==='
foreach ($f in $required) {
    if (-not (Test-Path -LiteralPath $f -PathType Leaf)) {
        Write-Fail "missing: $f"
    }
    elseif ((Get-Item -LiteralPath $f).Length -eq 0) {
        Write-Fail "empty: $f"
    }
    else {
        $len = (Get-Item -LiteralPath $f).Length
        Write-Pass "$f ($len bytes)"
    }
}

Write-Host ''
Write-Host '=== Documentation metadata ==='
$readme = Get-Content -Raw -LiteralPath 'README.md'
if ($readme -notmatch 'versions/V4\.0 DataRemovalTracker-SelfContained\.bat') {
    Write-Fail 'README missing V4 launcher path'
} else {
    Write-Pass 'README V4 launcher reference'
}
if ($readme -notmatch '127\.0\.0\.1:8765') {
    Write-Fail 'README missing dashboard address'
} else {
    Write-Pass 'README dashboard address'
}

$cl = Get-Content -Raw -LiteralPath 'CHANGELOG.md'
if ($cl -notmatch '(?m)^## \[4\.0\.0\]') {
    Write-Fail 'CHANGELOG missing 4.0.0 section'
} else {
    Write-Pass 'CHANGELOG 4.0.0 section'
}

$architecture = Get-Content -Raw -LiteralPath 'ARCHITECTURE.md'
if ($architecture -notmatch 'versions/V4\.0 DataRemovalTracker-SelfContained\.bat') {
    Write-Fail 'ARCHITECTURE missing V4 launcher path'
} else {
    Write-Pass 'ARCHITECTURE V4 launcher reference'
}

$citation = Get-Content -Raw -LiteralPath 'CITATION.cff'
if ($citation -notmatch '(?m)^version:\s*"?4\.0\.0"?\s*$') {
    Write-Fail 'CITATION version is not 4.0.0'
} else {
    Write-Pass 'CITATION version 4.0.0'
}

Write-Host ''
Write-Host '=== Encoding scan (Markdown) ==='
$mdFiles = @(
    Get-ChildItem -LiteralPath $root -Filter '*.md' -File
    Get-ChildItem -LiteralPath (Join-Path $root 'versions') -Filter '*.md' -File -ErrorAction SilentlyContinue
    Get-ChildItem -LiteralPath (Join-Path $root '.github') -Filter '*.md' -File -Recurse -ErrorAction SilentlyContinue
)
foreach ($md in $mdFiles) {
    $t = Get-Content -Raw -LiteralPath $md.FullName
    if ($t -match 'â€') {
        Write-Fail ("mojibake in " + $md.FullName.Substring($root.Length).TrimStart('\', '/'))
    }
    else {
        Write-Pass ("encoding OK: " + $md.Name)
    }
}

Write-Host ''
Write-Host '=== Launcher inventory (hash only; files not executed) ==='
$versionsDir = Join-Path $root 'versions'
$bats = @(Get-ChildItem -LiteralPath $versionsDir -Filter '*.bat' -ErrorAction SilentlyContinue)
if ($bats.Count -lt 1) {
    Write-Fail 'no .bat files found under versions/'
}
foreach ($bat in $bats) {
    if ($bat.Length -lt 1000) {
        Write-Fail ("launcher unexpectedly small: " + $bat.Name)
        continue
    }
    $h = (Get-FileHash -LiteralPath $bat.FullName -Algorithm SHA256).Hash
    Write-Pass ("BAT " + $bat.Name + " size=" + $bat.Length + " SHA256=" + $h.Substring(0, 16) + '...')
}

$v4 = Join-Path $versionsDir 'V4.0 DataRemovalTracker-SelfContained.bat'
if (Test-Path -LiteralPath $v4) {
    $head = Get-Content -LiteralPath $v4 -TotalCount 40 -ErrorAction SilentlyContinue
    $hasB64 = $false
    foreach ($line in $head) {
        if ($line -like '::B64:*') { $hasB64 = $true; break }
    }
    # Payload is usually near the end; scan a sample from the end as well
    if (-not $hasB64) {
        $all = [IO.File]::ReadAllLines((Resolve-Path -LiteralPath $v4).Path)
        foreach ($line in $all) {
            if ($line.StartsWith('::B64:', [StringComparison]::Ordinal)) {
                $hasB64 = $true
                break
            }
        }
    }
    if ($hasB64) {
        Write-Pass 'V4 launcher contains embedded ::B64: payload markers'
    }
    else {
        Write-Fail 'V4 launcher missing ::B64: payload markers'
    }
}

Write-Host ''
if ($failed -gt 0) {
    Write-Host ("FAILED checks: $failed  (passed: $passed)") -ForegroundColor Red
    exit 1
}
Write-Host ("All local validation checks passed. ($passed checks)") -ForegroundColor Green
exit 0
