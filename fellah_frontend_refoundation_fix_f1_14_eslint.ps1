$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F1.14 ESLINT TOOLING CLEANUP ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Replacing lint script in package.json..."

$pkg = Get-Content ".\package.json" -Raw | ConvertFrom-Json
$pkg.scripts.lint = "eslint . --ext .js,.jsx,.ts,.tsx"
$pkg | ConvertTo-Json -Depth 20 | Out-File ".\package.json" -Encoding utf8

Write-Host "2) Writing ESLint config..."

@"
{
  "extends": ["next/core-web-vitals"],
  "ignorePatterns": [
    ".next/",
    "node_modules/",
    "_legacy_modernize_reference/",
    "docs/frontend-foundation/"
  ]
}
"@ | Out-File ".\.eslintrc.json" -Encoding utf8

Write-Host "3) Running lint..."
npm run lint

if ($LASTEXITCODE -ne 0) {
  Write-Host "Lint still failed. Build will be checked, but commit aborted." -ForegroundColor Yellow
  npm run build
  throw "Lint failed. Commit aborted."
}

Write-Host "4) Running build..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

@"
# FELLAH FRONTEND F1.14 ESLINT TOOLING CLEANUP REPORT

Status: EXECUTED

## Fix
- Replaced deprecated next lint command with direct eslint command.
- Added ignorePatterns for:
  - .next
  - node_modules
  - _legacy_modernize_reference
  - docs/frontend-foundation

## Validation
- npm run lint: PASS
- npm run build: PASS
"@ | Out-File "$docs\FELLAH_FRONTEND_F1_14_ESLINT_TOOLING_REPORT.md" -Encoding utf8

Write-Host "5) Committing F1.14..."
git add .
git commit -m "chore(frontend): fix ESLint tooling after refoundation"

Write-Host "=== F1.14 DONE ===" -ForegroundColor Green