#requires -Version 5.1
# Local repository validation (mirrors CI checks that do not need network package installs).
# Does not modify any files. Does not execute .bat launchers.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path -LiteralPath (Join-Path $root 'README.md'))) {
    $root = (Get-Location).Path
}
Set-Location -LiteralPath $root
Write-Host "Validating repository at $root"

$required = @(
    'versions/V4.0 DataRemovalTracker-SelfContained.bat',
    'README.md', 'SECURITY.md', 'CHANGELOG.md', 'CONTRIBUTING.md', 'SUPPORT.md',
    'ARCHITECTURE.md', 'CODE_OF_CONDUCT.md', 'ROADMAP.md', 'RELEASING.md',
    'CITATION.cff', 'LICENSE', 'LICENSE-SUMMARY.md',
    'FILE-INDEX.md', 'TROUBLESHOOTING.md', '.editorconfig', '.gitattributes', '.gitignore'
)
$failed = 0
foreach ($f in $required) {
    if (-not (Test-Path -LiteralPath $f -PathType Leaf)) {
        Write-Host "FAIL missing: $f" -ForegroundColor Red
        $failed++
    }
    elseif ((Get-Item -LiteralPath $f).Length -eq 0) {
        Write-Host "FAIL empty: $f" -ForegroundColor Red
        $failed++
    }
    else {
        Write-Host "PASS $f"
    }
}

$readme = Get-Content -Raw -LiteralPath 'README.md'
if ($readme -notmatch 'versions/V4\.0 DataRemovalTracker-SelfContained\.bat') {
    Write-Host 'FAIL README missing V4 launcher path' -ForegroundColor Red
    $failed++
} else { Write-Host 'PASS README V4 reference' }

$cl = Get-Content -Raw -LiteralPath 'CHANGELOG.md'
if ($cl -notmatch '(?m)^## \[4\.0\.0\]') {
    Write-Host 'FAIL CHANGELOG missing 4.0.0' -ForegroundColor Red
    $failed++
} else { Write-Host 'PASS CHANGELOG 4.0.0' }

$citation = Get-Content -Raw -LiteralPath 'CITATION.cff'
if ($citation -notmatch '(?m)^version:\s*"?4\.0\.0"?\s*$') {
    Write-Host 'FAIL CITATION version' -ForegroundColor Red
    $failed++
} else { Write-Host 'PASS CITATION 4.0.0' }

Get-ChildItem -LiteralPath $root -Filter '*.md' -File | ForEach-Object {
    $t = Get-Content -Raw -LiteralPath $_.FullName
    if ($t -match [char]0x00E2) {
        # possible mojibake marker
    }
    if ($t -match 'â€') {
        Write-Host "FAIL mojibake in $($_.Name)" -ForegroundColor Red
        $failed++
    }
}

Get-ChildItem -LiteralPath (Join-Path $root 'versions') -Filter '*.bat' -ErrorAction SilentlyContinue | ForEach-Object {
    $h = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
    Write-Host ("BAT $($_.Name) SHA256=$($h.Substring(0,16))...")
}

if ($failed -gt 0) {
    Write-Host "FAILED checks: $failed" -ForegroundColor Red
    exit 1
}
Write-Host 'All local validation checks passed.' -ForegroundColor Green
exit 0
