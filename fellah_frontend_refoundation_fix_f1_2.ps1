$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.2 FIX ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "Replacing root layout..."

@"
import type { Metadata } from 'next';
import { ReactNode } from 'react';
import { ThemeProvider } from '@mui/material/styles';
import CssBaseline from '@mui/material/CssBaseline';
import { AppRouterCacheProvider } from '@mui/material-nextjs/v14-appRouter';
import { baselightTheme } from '@/utils/theme/DefaultColors';
import { StoreProvider } from '@/store/providers';

import './global.css';

export const metadata: Metadata = {
  title: 'FELLAH',
  description: 'AI Agronomic Decision Support System',
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="fr">
      <body>
        <AppRouterCacheProvider>
          <StoreProvider>
            <ThemeProvider theme={baselightTheme}>
              <CssBaseline />
              {children}
            </ThemeProvider>
          </StoreProvider>
        </AppRouterCacheProvider>
      </body>
    </html>
  );
}
"@ | Out-File ".\src\app\layout.tsx" -Encoding utf8

@"
# FELLAH FRONTEND REFOUNDATION F1.2 FIX REPORT

Status: EXECUTED

## Fix
- Replaced root layout to remove dependency on archived src/app/app.tsx.
- Root layout now directly wires:
  - AppRouterCacheProvider
  - StoreProvider
  - MUI ThemeProvider
  - CssBaseline
  - global.css
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_2_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing F1.2 fix..."
git add .
git commit -m "fix(frontend): replace root layout after Modernize app bootstrap removal"

Write-Host "=== F1.2 DONE ===" -ForegroundColor Green