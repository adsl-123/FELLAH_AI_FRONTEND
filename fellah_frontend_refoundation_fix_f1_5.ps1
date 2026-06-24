$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.5 FIX ===" -ForegroundColor Green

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

Write-Host "Archiving legacy auth demo routes..."
Move-ToLegacy ".\src\app\auth\auth1"
Move-ToLegacy ".\src\app\auth\auth2"
Move-ToLegacy ".\src\app\auth\authForms"
Move-ToLegacy ".\src\app\auth\error"
Move-ToLegacy ".\src\app\auth\maintenance"

@"
# FELLAH FRONTEND REFOUNDATION F1.5 FIX REPORT

Status: EXECUTED

## Fix
- Archived Modernize auth demo routes auth1/auth2/authForms/error/maintenance.
- Kept only FELLAH auth routes:
  - /auth/platform/login
  - /auth/tenant/login
  - /auth/organization/login
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_5_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): remove legacy Modernize auth routes"

Write-Host "=== F1.5 DONE ===" -ForegroundColor Green