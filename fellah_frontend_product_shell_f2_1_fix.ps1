$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F2.1 LAYOUT SYNTAX FIX ===" -ForegroundColor Green

@"
'use client';

import { Box } from '@mui/material';
import type { NavItem } from '@/config/navigation';
import FellahTopbar from './FellahTopbar';
import FellahSidebar from './FellahSidebar';

type FellahWorkspaceLayoutProps = {
  title: string;
  navItems: NavItem[];
  children: React.ReactNode;
};

export default function FellahWorkspaceLayout({
  title,
  navItems,
  children,
}: FellahWorkspaceLayoutProps) {
  return (
    <Box sx={{ display: 'flex', minHeight: '100vh' }}>
      <FellahTopbar title={title} />
      <FellahSidebar navItems={navItems} />
      <Box
        component="main"
        sx={{
          flexGrow: 1,
          p: 4,
          pt: 12,
          bgcolor: 'background.default',
          minHeight: '100vh',
        }}
      >
        {children}
      </Box>
    </Box>
  );
}
"@ | Out-File "src\components\layout\FellahWorkspaceLayout.tsx" -Encoding utf8

npm run lint
if ($LASTEXITCODE -ne 0) { throw "Lint failed. Commit aborted." }

npm run build
if ($LASTEXITCODE -ne 0) { throw "Build failed. Commit aborted." }

git add .
git commit -m "fix(frontend): stabilize F2 workspace layout syntax"

Write-Host "=== F2.1 FIX DONE ===" -ForegroundColor Green