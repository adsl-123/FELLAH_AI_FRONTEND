$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F1.14.4 ESLINT INLINE COMMENT FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Removing obsolete eslint-disable comments from EmotionCache.tsx..."

$path = ".\src\utils\theme\EmotionCache.tsx"
$content = Get-Content $path -Raw

$content = $content `
  -replace "eslint-disable-next-line no-restricted-syntax", "" `
  -replace "eslint-disable-next-line react/no-danger", ""

[System.IO.File]::WriteAllText((Resolve-Path $path), $content, [System.Text.UTF8Encoding]::new($false))

Write-Host "2) Running lint..."
npm run lint

if ($LASTEXITCODE -ne 0) {
  throw "Lint failed. Commit aborted."
}

Write-Host "3) Running build..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

@"
# FELLAH FRONTEND F1.14.4 ESLINT INLINE COMMENT FIX REPORT

Status: EXECUTED

## Fix
- Removed obsolete ESLint inline comments from src/utils/theme/EmotionCache.tsx.
- Removed reference to missing rule react/no-danger.

## Validation
- npm run lint: PASS
- npm run build: PASS
"@ | Out-File "$docs\FELLAH_FRONTEND_F1_14_4_ESLINT_INLINE_REPORT.md" -Encoding utf8

Write-Host "4) Committing F1.14.4..."
git add .
git commit -m "chore(frontend): remove obsolete ESLint inline comments"

Write-Host "=== F1.14.4 DONE ===" -ForegroundColor Green