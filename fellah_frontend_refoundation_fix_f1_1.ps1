# FELLAH Frontend Refoundation F1.1 Fix
$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1.1 FIX ===" -ForegroundColor Green

$root = Get-Location
$legacy = Join-Path $root "_legacy_modernize_reference"
$docs = Join-Path $root "docs\frontend-foundation"

New-Item -ItemType Directory -Force -Path $legacy | Out-Null
New-Item -ItemType Directory -Force -Path $docs | Out-Null

function Move-ToLegacy {
  param([string]$Path)
  if (Test-Path $Path) {
    $relative = $Path.Replace(".\", "")
    $target = Join-Path $legacy $relative
    $targetParent = Split-Path $target -Parent
    New-Item -ItemType Directory -Force -Path $targetParent | Out-Null
    Move-Item -Force $Path $target
    Write-Host "Archived: $Path -> $target"
  }
}

Write-Host "Archiving conflicting root pages..."
Move-ToLegacy ".\src\app\(DashboardLayout)\page.tsx"
Move-ToLegacy ".\src\app\page.tsx"

Write-Host "Archiving legacy template bootstrap..."
Move-ToLegacy ".\src\app\app.tsx"

Write-Host "Creating Fellah workspace layout..."

New-Item -ItemType Directory -Force -Path ".\src\components\layout" | Out-Null

@"
import Link from 'next/link';
import { Box, Drawer, List, ListItemButton, ListItemText, AppBar, Toolbar, Typography } from '@mui/material';

type NavItem = {
  label: string;
  href: string;
};

type FellahWorkspaceLayoutProps = {
  title: string;
  navItems: NavItem[];
  children: React.ReactNode;
};

const drawerWidth = 280;

export default function FellahWorkspaceLayout({
  title,
  navItems,
  children,
}: FellahWorkspaceLayoutProps) {
  return (
    <Box sx={{ display: 'flex', minHeight: '100vh' }}>
      <AppBar
        position="fixed"
        sx={{
          zIndex: 1201,
        }}
      >
        <Toolbar>
          <Typography variant="h6" noWrap>
            {title}
          </Typography>
        </Toolbar>
      </AppBar>

      <Drawer
        variant="permanent"
        sx={{
          width: drawerWidth,
          flexShrink: 0,
          '& .MuiDrawer-paper': {
            width: drawerWidth,
            boxSizing: 'border-box',
            pt: 8,
          },
        }}
      >
        <List>
          {navItems.map((item) => (
            <ListItemButton key={item.href} component={Link} href={item.href}>
              <ListItemText primary={item.label} />
            </ListItemButton>
          ))}
        </List>
      </Drawer>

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
"@ | Out-File ".\src\components\layout\FellahWorkspaceLayout.tsx" -Encoding utf8

Write-Host "Replacing Platform layout..."

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/platform/dashboard' },
  { label: 'Platform Profile', href: '/platform/profile' },
  { label: 'Users', href: '/platform/users' },
  { label: 'Roles', href: '/platform/roles' },
  { label: 'Permissions', href: '/platform/permissions' },
  { label: 'Tenants', href: '/platform/tenants' },
  { label: 'Tenant Types', href: '/platform/tenant-types' },
  { label: 'Countries', href: '/platform/countries' },
  { label: 'Generic Statuses', href: '/platform/generic-statuses' },
  { label: 'Organization Types', href: '/platform/organization-types' },
  { label: 'Platform Features', href: '/platform/platform-features' },
  { label: 'Platform Plans', href: '/platform/platform-plans' },
  { label: 'Tenant Subscriptions', href: '/platform/tenant-subscriptions' },
];

export default function PlatformLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Platform" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File ".\src\app\(platform)\layout.tsx" -Encoding utf8

Write-Host "Replacing Tenant layout..."

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/tenant/dashboard' },
  { label: 'Tenant Profile', href: '/tenant/profile' },
  { label: 'Organizations', href: '/tenant/organizations' },
  { label: 'Tenant Users', href: '/tenant/users' },
  { label: 'Public Site', href: '/tenant/public-site' },
  { label: 'Site Pages', href: '/tenant/site-pages' },
  { label: 'Organization Features', href: '/tenant/organization-features' },
  { label: 'Organization Plans', href: '/tenant/organization-plans' },
  { label: 'Organization Subscriptions', href: '/tenant/organization-subscriptions' },
];

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Tenant" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File ".\src\app\(tenant)\layout.tsx" -Encoding utf8

Write-Host "Replacing Organization layout..."

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';

const navItems = [
  { label: 'Dashboard', href: '/organization/dashboard' },
  { label: 'Organization Profile', href: '/organization/profile' },
  { label: 'Settings', href: '/organization/settings' },
  { label: 'Users', href: '/organization/users' },
];

export default function OrganizationLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Organization" navItems={navItems}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File ".\src\app\(organization)\layout.tsx" -Encoding utf8

Write-Host "Creating correction report..."

@"
# FELLAH FRONTEND REFOUNDATION F1.1 FIX REPORT

Status: EXECUTED

## Fixes
- Archived conflicting root page from DashboardLayout.
- Archived root redirect page to keep public homepage at '/'.
- Archived legacy app.tsx that imported Modernize mock API.
- Replaced dependency-heavy Modernize dashboard layout usage with a minimal FELLAH-safe workspace layout.
- Platform, Tenant, and Organization route groups now use FellahWorkspaceLayout.

## Goal
Restore green build after F1 refoundation.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_F1_1_FIX_REPORT.md" -Encoding utf8

Write-Host "Running build gate..."
npm run build

if ($LASTEXITCODE -ne 0) {
  throw "Build failed. Commit aborted."
}

Write-Host "Committing F1.1 fix..."
git add .
git commit -m "fix(frontend): stabilize Fellah refoundation shell build"

Write-Host "=== F1.1 DONE ===" -ForegroundColor Green