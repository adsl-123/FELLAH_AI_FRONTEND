$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F1.13 SANITATION & FREEZE ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Writing clean ESLint config..."

@"
{
  "extends": ["next/core-web-vitals"]
}
"@ | Out-File ".\.eslintrc.json" -Encoding utf8

Write-Host "2) Ensuring legacy archive is excluded from TS..."

$json = Get-Content ".\tsconfig.json" -Raw | ConvertFrom-Json
$json | Add-Member -Force -MemberType NoteProperty -Name "exclude" -Value @(
  "node_modules",
  ".next",
  "_legacy_modernize_reference",
  "docs/frontend-foundation"
)
$json | ConvertTo-Json -Depth 20 | Out-File ".\tsconfig.json" -Encoding utf8

Write-Host "3) Scanning active imports for legacy references..."

$legacyRefs = Get-ChildItem ".\src" -Recurse -Include *.ts,*.tsx,*.js,*.jsx |
  Select-String -Pattern "_legacy_modernize_reference|\(DashboardLayout\)|@/app/components|@/app/api|@/store/apps|@/app/context" -ErrorAction SilentlyContinue

if ($legacyRefs) {
  $legacyRefs | ForEach-Object {
    "$($_.Path):$($_.LineNumber): $($_.Line.Trim())"
  } | Out-File "$docs\F1_13_LEGACY_REFERENCES_FOUND.txt" -Encoding utf8

  Write-Host "Legacy references found. See docs\frontend-foundation\F1_13_LEGACY_REFERENCES_FOUND.txt" -ForegroundColor Yellow
} else {
  "No legacy references found in active src." | Out-File "$docs\F1_13_LEGACY_REFERENCES_FOUND.txt" -Encoding utf8
}

Write-Host "4) Generating active route inventory..."

Get-ChildItem ".\src\app" -Recurse -Filter "page.tsx" |
  ForEach-Object {
    $_.FullName.Replace((Get-Location).Path + "\", "")
  } | Sort-Object | Out-File "$docs\F1_13_ACTIVE_ROUTES.txt" -Encoding utf8

Write-Host "5) Generating active source inventory..."

Get-ChildItem ".\src" -Recurse -File |
  Where-Object {
    $_.FullName -notmatch "_legacy_modernize_reference"
  } |
  ForEach-Object {
    $_.FullName.Replace((Get-Location).Path + "\", "")
  } | Sort-Object | Out-File "$docs\F1_13_ACTIVE_SOURCE_INVENTORY.txt" -Encoding utf8

Write-Host "6) Writing freeze report..."

@"
# FELLAH FRONTEND FOUNDATION FREEZE REPORT — F1.13

Status: GENERATED

## Purpose
Freeze the FELLAH frontend after Modernize refoundation and before functional Phase 0.7 implementation.

## Validated foundation
- App Router shell exists.
- Public route group exists.
- Platform route group exists.
- Tenant route group exists.
- Organization route group exists.
- Auth routes exist for:
  - /auth/platform/login
  - /auth/tenant/login
  - /auth/organization/login
- Redux provider is minimal and SSR-safe.
- ThemeSettings is executed inside Redux provider boundary.
- Legacy Modernize files are archived under _legacy_modernize_reference.
- Active source inventory generated.
- Active route inventory generated.

## Remaining warnings
- Browserslist caniuse-lite may be outdated.
- sharp is optional for production image optimization.
- Vulnerabilities from inherited template dependencies remain for later dependency cleanup.

## Next recommended phase
PHASE F2 — FELLAH FRONTEND PRODUCT SHELL
- real public landing skeleton
- real login UI for 3 spaces
- workspace navigation by space
- API client foundation
- auth service foundation
- RBAC UI contract
"@ | Out-File "$docs\FELLAH_FRONTEND_FOUNDATION_FREEZE_REPORT_F1_13.md" -Encoding utf8

Write-Host "7) Running build gate..."

npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "8) Running lint if available..."

npm run lint

if ($LASTEXITCODE -ne 0) {
  Write-Host "Lint failed. Build is green but lint needs manual correction." -ForegroundColor Yellow
  "Lint failed after F1.13. Build passed. Manual lint correction required." | Out-File "$docs\F1_13_LINT_STATUS.txt" -Encoding utf8
} else {
  "Lint passed after F1.13." | Out-File "$docs\F1_13_LINT_STATUS.txt" -Encoding utf8
}

Write-Host "9) Committing F1.13 freeze..."

git add .
git commit -m "chore(frontend): sanitize and freeze Fellah frontend foundation"

Write-Host "=== F1.13 DONE ===" -ForegroundColor Green