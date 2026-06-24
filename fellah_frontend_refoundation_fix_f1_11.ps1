$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.11 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "Replacing StoreProvider with minimal SSR-safe Redux provider..."

@"
'use client';

import type { ReactNode } from 'react';
import { Provider } from 'react-redux';
import { store } from './store';

type Props = {
  children: ReactNode;
};

export function StoreProvider({ children }: Props) {
  return <Provider store={store}>{children}</Provider>;
}
"@ | Out-File ".\src\store\providers.tsx" -Encoding utf8

@"
# FELLAH FRONTEND REFOUNDATION F1.11 FIX REPORT

Status: EXECUTED

## Fix
- Replaced src/store/providers.tsx with a minimal SSR-safe Redux Provider.
- Removed any dependency on PersistGate / persistor / legacy Modernize provider logic.
- Root layout now relies on a plain React-Redux Provider only.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_11_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): replace legacy store provider with minimal SSR-safe redux provider"

Write-Host "=== F1.11 DONE ===" -ForegroundColor Green