$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.4 FIX ===" -ForegroundColor Green

$legacy = "_legacy_modernize_reference"
$docs = "docs\frontend-foundation"

New-Item -ItemType Directory -Force -Path $legacy | Out-Null
New-Item -ItemType Directory -Force -Path $docs | Out-Null

function Move-ToLegacy {
  param([string]$Path)
  if (Test-Path $Path) {
    $relative = $Path.Replace(".\", "")
    $target = Join-Path $legacy $relative
    $targetParent = Split-Path $target -Parent
    New-Item -ItemType Directory -Force -Path $targetParent | Out-Null
    Move-Item -Force $Path $target
    Write-Host "Archived: $Path -> $target"
  }
}

Write-Host "Archiving remaining DashboardLayout..."
Move-ToLegacy ".\src\app\(DashboardLayout)"

@"
# FELLAH FRONTEND REFOUNDATION F1.4 FIX REPORT

Status: EXECUTED

## Fix
- Archived remaining src/app/(DashboardLayout) because it still imported removed demo ecommerce store.
- FELLAH now uses its own minimal workspace layouts.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_4_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): remove remaining Modernize dashboard runtime dependencies"

Write-Host "=== F1.4 DONE ===" -ForegroundColor Green