$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.12 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "Rebuilding RootLayoutClient with correct Redux -> Theme order..."

@"
'use client';

import type { ReactNode } from 'react';
import { ThemeProvider } from '@mui/material/styles';
import CssBaseline from '@mui/material/CssBaseline';
import { AppRouterCacheProvider } from '@mui/material-nextjs/v14-appRouter';
import { StoreProvider } from '@/store/providers';
import { ThemeSettings } from '@/utils/theme/Theme';

type Props = {
  children: ReactNode;
};

function ThemeShell({ children }: Props) {
  const theme = ThemeSettings();

  return (
    <ThemeProvider theme={theme}>
      <CssBaseline />
      {children}
    </ThemeProvider>
  );
}

export default function RootLayoutClient({ children }: Props) {
  return (
    <AppRouterCacheProvider>
      <StoreProvider>
        <ThemeShell>{children}</ThemeShell>
      </StoreProvider>
    </AppRouterCacheProvider>
  );
}
"@ | Out-File ".\src\app\RootLayoutClient.tsx" -Encoding utf8

@"
# FELLAH FRONTEND REFOUNDATION F1.12 FIX REPORT

Status: EXECUTED

## Root cause fixed
- ThemeSettings() was executed before StoreProvider mounted.
- ThemeSettings uses Redux state, so React-Redux context was null during prerender.

## Fix
- Introduced ThemeShell inside StoreProvider.
- ThemeSettings() is now called only after Redux Provider is mounted.
- Correct provider order is now:
  AppRouterCacheProvider -> StoreProvider -> ThemeShell -> ThemeProvider -> children
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_12_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): move ThemeSettings inside Redux provider boundary"

Write-Host "=== F1.12 DONE ===" -ForegroundColor Green