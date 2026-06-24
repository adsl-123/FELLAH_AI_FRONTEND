$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.9 DIAGNOSTIC ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host ""
Write-Host "1) Searching for fontWeightBold usage..." -ForegroundColor Cyan
$fontMatches = Get-ChildItem -Path ".\src" -Recurse -Include *.ts,*.tsx,*.js,*.jsx |
    Select-String -Pattern "fontWeightBold"

if ($fontMatches) {
    $fontMatches | ForEach-Object {
        Write-Host ("[fontWeightBold] " + $_.Path + ":" + $_.LineNumber)
    }
} else {
    Write-Host "No direct fontWeightBold usage found in src"
}

Write-Host ""
Write-Host "2) Searching for typography theme access..." -ForegroundColor Cyan
$themeMatches = Get-ChildItem -Path ".\src" -Recurse -Include *.ts,*.tsx,*.js,*.jsx |
    Select-String -Pattern "theme\.typography|typography\."

if ($themeMatches) {
    $themeMatches | ForEach-Object {
        Write-Host ("[theme-typography] " + $_.Path + ":" + $_.LineNumber + " => " + $_.Line.Trim())
    }
} else {
    Write-Host "No typography theme access found"
}

Write-Host ""
Write-Host "3) Searching for baselightTheme / theme providers..." -ForegroundColor Cyan
$providerMatches = Get-ChildItem -Path ".\src" -Recurse -Include *.ts,*.tsx |
    Select-String -Pattern "baselightTheme|ThemeProvider|createTheme"

if ($providerMatches) {
    $providerMatches | ForEach-Object {
        Write-Host ("[theme-provider] " + $_.Path + ":" + $_.LineNumber + " => " + $_.Line.Trim())
    }
}

Write-Host ""
Write-Host "4) Listing current app routes..." -ForegroundColor Cyan
Get-ChildItem ".\src\app" -Recurse -Filter "page.tsx" |
    ForEach-Object { Write-Host $_.FullName }

Write-Host ""
Write-Host "5) Running build and capturing log..." -ForegroundColor Cyan
npm run build *>&1 | Tee-Object -FilePath "$docs\F1_9_build_diagnostic.log"

Write-Host ""
Write-Host "6) Writing diagnostic summary..." -ForegroundColor Cyan

@"
# FELLAH FRONTEND REFOUNDATION F1.9 DIAGNOSTIC

Generated to isolate SSR theme failure:
- searched fontWeightBold
- searched theme typography usage
- listed theme providers
- captured full build log

Main target:
TypeError: Cannot read properties of undefined (reading 'fontWeightBold')
during static page generation.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_9_DIAGNOSTIC.md" -Encoding utf8

Write-Host ""
Write-Host "=== F1.9 DIAGNOSTIC DONE ===" -ForegroundColor Green
Write-Host "Review docs/frontend-foundation/F1_9_build_diagnostic.log"