# FELLAH Frontend Foundation Audit - Non destructive
$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND FOUNDATION AUDIT ===" -ForegroundColor Green

$root = Get-Location
$docs = Join-Path $root "docs\frontend-foundation"
$backup = Join-Path $root "_modernize_reference"

New-Item -ItemType Directory -Force -Path $docs | Out-Null
New-Item -ItemType Directory -Force -Path $backup | Out-Null

Write-Host "Creating git branch..."
git checkout -b phase-f0-frontend-foundation-audit

Write-Host "Generating package audit..."
Get-Content .\package.json | Out-File "$docs\PACKAGE_JSON_SNAPSHOT.json" -Encoding utf8
npm audit --json | Out-File "$docs\NPM_AUDIT_RAW.json" -Encoding utf8

Write-Host "Generating route inventory..."
Get-ChildItem .\src\app -Recurse -Filter page.* |
  Select-Object FullName |
  Out-File "$docs\ROUTE_INVENTORY_RAW.txt" -Encoding utf8

Write-Host "Generating dashboard layout inventory..."
Get-ChildItem '.\src\app\(DashboardLayout)' -Recurse |
  Select-Object FullName |
  Out-File "$docs\DASHBOARD_LAYOUT_INVENTORY.txt" -Encoding utf8

Write-Host "Generating store inventory..."
Get-ChildItem .\src\store -Recurse |
  Select-Object FullName |
  Out-File "$docs\STORE_INVENTORY.txt" -Encoding utf8

Write-Host "Generating i18n inventory..."
Get-ChildItem .\src\utils\languages -Recurse |
  Select-Object FullName |
  Out-File "$docs\I18N_INVENTORY.txt" -Encoding utf8

Write-Host "Creating target Fellah folders..."
$folders = @(
  "src\app\(public)",
  "src\app\(platform)",
  "src\app\(tenant)",
  "src\app\(organization)",
  "src\app\auth\platform\login",
  "src\app\auth\tenant\login",
  "src\app\auth\organization\login",
  "src\modules\auth",
  "src\modules\iam",
  "src\modules\platform-management",
  "src\modules\tenant-management",
  "src\modules\organization-management",
  "src\modules\subscription-management",
  "src\modules\shared",
  "src\components\ui",
  "src\components\forms",
  "src\components\tables",
  "src\components\charts",
  "src\components\navigation",
  "src\components\layout",
  "src\lib\api",
  "src\lib\auth",
  "src\lib\i18n",
  "src\lib\rbac",
  "src\lib\session",
  "src\lib\errors",
  "src\store\app",
  "src\store\auth",
  "src\store\ui"
)

foreach ($folder in $folders) {
  New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

Write-Host "Creating blueprint files..."

@"
# FELLAH FRONTEND REFOUNDATION BLUEPRINT V1

Status: DRAFT
Source template: Modernize Next.js TypeScript Main
Mode: Non destructive preparation

## Objective
Transform Modernize from a demo admin template into the official FELLAH frontend foundation.

## Target Spaces
- Public
- Platform
- Tenant
- Organization

## Core Principles
- Keep Modernize as UI/design foundation.
- Do not keep demo apps as product routes.
- Replace template-centric routing with Fellah product-centric routing.
- Preserve i18n FR/AR/EN and prepare RTL.
- Prepare RBAC UI and FastAPI integration.

## Next execution phases
1. Dependency cleanup
2. Route cleanup
3. Store cleanup
4. i18n refoundation
5. Shell creation
6. Auth 3 spaces
7. Platform/Tenant/Organization pages
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_BLUEPRINT_V1.md" -Encoding utf8

@"
# KEEP REWORK DELETE MATRIX

## KEEP
- MUI theme
- Emotion
- RTL support
- i18n base
- vertical layout
- shared layout
- forms toolbox
- tables toolbox
- react-tables toolbox
- widgets
- CASL reference

## REWORK
- dashboards/modern
- auth pages
- account settings
- pricing pages
- layout shell
- store providers
- customizer

## DELETE LATER
- ecommerce
- chat
- contacts
- email
- notes
- tickets
- kanban
- demo blog
- mock APIs
- demo store slices
- counter slice
"@ | Out-File "$docs\KEEP_REWORK_DELETE_MATRIX.md" -Encoding utf8

@"
# FELLAH FRONTEND TARGET STRUCTURE

src/
  app/
    (public)/
    (platform)/
    (tenant)/
    (organization)/
    auth/
      platform/login/
      tenant/login/
      organization/login/
  modules/
    auth/
    iam/
    platform-management/
    tenant-management/
    organization-management/
    subscription-management/
    shared/
  components/
    ui/
    forms/
    tables/
    charts/
    navigation/
    layout/
  lib/
    api/
    auth/
    i18n/
    rbac/
    session/
    errors/
  store/
    app/
    auth/
    ui/
"@ | Out-File "$docs\TARGET_STRUCTURE.md" -Encoding utf8

Write-Host "Running build check..."
npm run build

Write-Host "Committing audit artifacts..."
git add .
git commit -m "docs(frontend): add Fellah foundation audit artifacts and target structure"

Write-Host "=== DONE ===" -ForegroundColor Green
Write-Host "Audit generated in: docs\frontend-foundation"