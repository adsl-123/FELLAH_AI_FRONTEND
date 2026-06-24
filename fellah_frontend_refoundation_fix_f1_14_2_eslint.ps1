$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F1.14.2 ESLINT FLATCOMPAT FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Updating lint script..."

$pkg = Get-Content ".\package.json" -Raw | ConvertFrom-Json
$pkg.scripts.lint = "eslint ."
$json = $pkg | ConvertTo-Json -Depth 100
[System.IO.File]::WriteAllText((Resolve-Path ".\package.json"), $json, [System.Text.UTF8Encoding]::new($false))

Write-Host "2) Writing FlatCompat ESLint config..."

@"
const { FlatCompat } = require('@eslint/eslintrc');

const compat = new FlatCompat({
  baseDirectory: __dirname,
});

module.exports = [
  {
    ignores: [
      '.next/**',
      'node_modules/**',
      '_legacy_modernize_reference/**',
      'docs/frontend-foundation/**'
    ],
  },
  ...compat.extends('next/core-web-vitals'),
];
"@ | Out-File ".\eslint.config.js" -Encoding utf8

Write-Host "3) Running lint..."
npm run lint

if ($LASTEXITCODE -ne 0) {
  throw "Lint failed. Commit aborted."
}

Write-Host "4) Running build..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

@"
# FELLAH FRONTEND F1.14.2 ESLINT TOOLING REPORT

Status: EXECUTED

## Fix
- Replaced invalid direct import of eslint-config-next/core-web-vitals.
- Used FlatCompat to load next/core-web-vitals with ESLint v9 flat config.
- Preserved ignores for legacy/archive/generated folders.

## Validation
- npm run lint: PASS
- npm run build: PASS
"@ | Out-File "$docs\FELLAH_FRONTEND_F1_14_2_ESLINT_TOOLING_REPORT.md" -Encoding utf8

Write-Host "5) Committing F1.14.2..."
git add .
git commit -m "chore(frontend): use FlatCompat for ESLint Next config"

Write-Host "=== F1.14.2 DONE ===" -ForegroundColor Green