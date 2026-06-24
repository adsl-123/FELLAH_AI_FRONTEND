$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.6 FIX ===" -ForegroundColor Green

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

Write-Host "Archiving remaining Modernize demo components..."
Move-ToLegacy ".\src\app\components"

Write-Host "Recreating minimal app components folder..."
New-Item -ItemType Directory -Force -Path ".\src\app\components" | Out-Null

@"
# FELLAH FRONTEND REFOUNDATION F1.6 FIX REPORT

Status: EXECUTED

## Fix
- Archived src/app/components because it still referenced removed demo store slices.
- FELLAH now uses src/components/* as the new clean component foundation.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_6_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): archive remaining Modernize demo components"

Write-Host "=== F1.6 DONE ===" -ForegroundColor Green