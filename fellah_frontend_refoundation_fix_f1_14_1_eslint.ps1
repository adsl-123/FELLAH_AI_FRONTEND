$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F1.14.1 PACKAGE + ESLINT FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Rewriting package.json as clean UTF-8 JSON..."

$pkg = Get-Content ".\package.json" -Raw | ConvertFrom-Json
$pkg.scripts.lint = "eslint ."
$json = $pkg | ConvertTo-Json -Depth 100
[System.IO.File]::WriteAllText((Resolve-Path ".\package.json"), $json, [System.Text.UTF8Encoding]::new($false))

Write-Host "2) Writing ESLint flat config..."

@"
const nextVitals = require('eslint-config-next/core-web-vitals');

module.exports = [
  ...nextVitals,
  {
    ignores: [
      '.next/**',
      'node_modules/**',
      '_legacy_modernize_reference/**',
      'docs/frontend-foundation/**'
    ],
  },
];
"@ | Out-File ".\eslint.config.js" -Encoding utf8

Write-Host "3) Removing legacy eslintrc to avoid config conflict..."
if (Test-Path ".\.eslintrc.json") {
  Remove-Item ".\.eslintrc.json" -Force
}

Write-Host "4) Running lint..."
npm run lint

if ($LASTEXITCODE -ne 0) {
  throw "Lint failed. Commit aborted."
}

Write-Host "5) Running build..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

@"
# FELLAH FRONTEND F1.14.1 ESLINT TOOLING REPORT

Status: EXECUTED

## Fixes
- Rewrote package.json as valid UTF-8 JSON.
- Replaced lint script with: eslint .
- Added ESLint flat config for ESLint v9.
- Removed .eslintrc.json to avoid config conflicts.

## Validation
- npm run lint: PASS
- npm run build: PASS
"@ | Out-File "$docs\FELLAH_FRONTEND_F1_14_1_ESLINT_TOOLING_REPORT.md" -Encoding utf8

Write-Host "6) Committing F1.14.1..."
git add .
git commit -m "chore(frontend): repair ESLint flat config and package json encoding"

Write-Host "=== F1.14.1 DONE ===" -ForegroundColor Green