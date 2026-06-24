$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.7 FIX ===" -ForegroundColor Green

$legacy = "_legacy_modernize_reference"
$docs = "docs\frontend-foundation"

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

Move-ToLegacy ".\src\app\context"

New-Item -ItemType Directory -Force -Path ".\src\app\context" | Out-Null

@"
# FELLAH FRONTEND REFOUNDATION F1.7 FIX REPORT

Status: EXECUTED

## Fix
- Archived legacy Modernize contexts:
  - InvoiceContext
  - kanbancontext
- These contexts referenced archived DashboardLayout demo types.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_7_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): archive legacy Modernize contexts"

Write-Host "=== F1.7 DONE ===" -ForegroundColor Green