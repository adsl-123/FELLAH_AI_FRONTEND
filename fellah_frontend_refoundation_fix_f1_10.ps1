$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.10 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

@"
'use client';

import type { ReactNode } from 'react';
import { ThemeProvider } from '@mui/material/styles';
import CssBaseline from '@mui/material/CssBaseline';
import { AppRouterCacheProvider } from '@mui/material-nextjs/v14-appRouter';
import { StoreProvider } from '@/store/providers';
import { ThemeSettings } from '@/utils/theme/Theme';

import './global.css';

export default function RootLayoutClient({ children }: { children: ReactNode }) {
  const theme = ThemeSettings();

  return (
    <AppRouterCacheProvider>
      <StoreProvider>
        <ThemeProvider theme={theme}>
          <CssBaseline />
          {children}
        </ThemeProvider>
      </StoreProvider>
    </AppRouterCacheProvider>
  );
}
"@ | Out-File ".\src\app\RootLayoutClient.tsx" -Encoding utf8

@"
import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import RootLayoutClient from './RootLayoutClient';

import './global.css';

export const metadata: Metadata = {
  title: 'FELLAH',
  description: 'AI Agronomic Decision Support System',
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="fr">
      <body>
        <RootLayoutClient>{children}</RootLayoutClient>
      </body>
    </html>
  );
}
"@ | Out-File ".\src\app\layout.tsx" -Encoding utf8

@"
# FELLAH FRONTEND REFOUNDATION F1.10 FIX REPORT

Status: EXECUTED

## Fix
- Replaced raw baselightTheme usage with ThemeSettings().
- Moved MUI ThemeProvider into client component RootLayoutClient.
- This restores full MUI theme creation and fixes fontWeightBold prerender error.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_10_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing accumulated F1 fixes..."
git add .
git commit -m "fix(frontend): restore full MUI theme provider after refoundation"

Write-Host "=== F1.10 DONE ===" -ForegroundColor Green