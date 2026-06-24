$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.3 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "Excluding legacy archive from TypeScript..."

$json = Get-Content ".\tsconfig.json" -Raw | ConvertFrom-Json
$json | Add-Member -Force -MemberType NoteProperty -Name "exclude" -Value @(
  "node_modules",
  ".next",
  "_legacy_modernize_reference"
)
$json | ConvertTo-Json -Depth 20 | Out-File ".\tsconfig.json" -Encoding utf8

Write-Host "Replacing store providers..."

@"
'use client';

import { Provider } from 'react-redux';
import { store } from './store';

export function StoreProvider({ children }: { children: React.ReactNode }) {
  return <Provider store={store}>{children}</Provider>;
}
"@ | Out-File ".\src\store\providers.tsx" -Encoding utf8

Write-Host "Creating F1.3 report..."

@"
# FELLAH FRONTEND REFOUNDATION F1.3 FIX REPORT

Status: EXECUTED

## Fixes
- Excluded _legacy_modernize_reference from TypeScript checks.
- Replaced legacy redux-persist provider with clean Redux StoreProvider.
- Removed dependency on persistor export.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_3_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing F1.1/F1.2/F1.3 accumulated fixes..."
git add .
git commit -m "fix(frontend): stabilize Fellah refoundation build"

Write-Host "=== F1.3 DONE ===" -ForegroundColor Green