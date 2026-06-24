$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F2 PRODUCT SHELL ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

git checkout -b phase-f2-frontend-product-shell

New-Item -ItemType Directory -Force -Path "src\config" | Out-Null
New-Item -ItemType Directory -Force -Path "src\lib\api" | Out-Null
New-Item -ItemType Directory -Force -Path "src\lib\auth" | Out-Null
New-Item -ItemType Directory -Force -Path "src\lib\rbac" | Out-Null

@"
export const routes = {
  public: {
    home: '/',
    about: '/about',
    pricing: '/pricing',
    contact: '/contact',
  },
  auth: {
    platformLogin: '/auth/platform/login',
    tenantLogin: '/auth/tenant/login',
    organizationLogin: '/auth/organization/login',
  },
  platform: {
    dashboard: '/platform/dashboard',
    profile: '/platform/profile',
    users: '/platform/users',
    roles: '/platform/roles',
    permissions: '/platform/permissions',
    tenants: '/platform/tenants',
    tenantTypes: '/platform/tenant-types',
    countries: '/platform/countries',
    genericStatuses: '/platform/generic-statuses',
    organizationTypes: '/platform/organization-types',
    platformFeatures: '/platform/platform-features',
    platformPlans: '/platform/platform-plans',
    tenantSubscriptions: '/platform/tenant-subscriptions',
  },
  tenant: {
    dashboard: '/tenant/dashboard',
    profile: '/tenant/profile',
    organizations: '/tenant/organizations',
    users: '/tenant/users',
    publicSite: '/tenant/public-site',
    sitePages: '/tenant/site-pages',
    organizationFeatures: '/tenant/organization-features',
    organizationPlans: '/tenant/organization-plans',
    organizationSubscriptions: '/tenant/organization-subscriptions',
  },
  organization: {
    dashboard: '/organization/dashboard',
    profile: '/organization/profile',
    settings: '/organization/settings',
    users: '/organization/users',
  },
} as const;
"@ | Out-File "src\config\routes.ts" -Encoding utf8

@"
import { routes } from './routes';

export type WorkspaceType = 'platform' | 'tenant' | 'organization';

export type NavItem = {
  label: string;
  href: string;
  permission?: string;
};

export const platformNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.platform.dashboard },
  { label: 'Platform Profile', href: routes.platform.profile },
  { label: 'Users', href: routes.platform.users, permission: 'platform.users.read' },
  { label: 'Roles', href: routes.platform.roles, permission: 'iam.roles.read' },
  { label: 'Permissions', href: routes.platform.permissions, permission: 'iam.permissions.read' },
  { label: 'Tenants', href: routes.platform.tenants, permission: 'tenants.read' },
  { label: 'Tenant Types', href: routes.platform.tenantTypes },
  { label: 'Countries', href: routes.platform.countries },
  { label: 'Generic Statuses', href: routes.platform.genericStatuses },
  { label: 'Organization Types', href: routes.platform.organizationTypes },
  { label: 'Platform Features', href: routes.platform.platformFeatures },
  { label: 'Platform Plans', href: routes.platform.platformPlans },
  { label: 'Tenant Subscriptions', href: routes.platform.tenantSubscriptions },
];

export const tenantNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.tenant.dashboard },
  { label: 'Tenant Profile', href: routes.tenant.profile },
  { label: 'Organizations', href: routes.tenant.organizations },
  { label: 'Tenant Users', href: routes.tenant.users },
  { label: 'Public Site', href: routes.tenant.publicSite },
  { label: 'Site Pages', href: routes.tenant.sitePages },
  { label: 'Organization Features', href: routes.tenant.organizationFeatures },
  { label: 'Organization Plans', href: routes.tenant.organizationPlans },
  { label: 'Organization Subscriptions', href: routes.tenant.organizationSubscriptions },
];

export const organizationNavigation: NavItem[] = [
  { label: 'Dashboard', href: routes.organization.dashboard },
  { label: 'Organization Profile', href: routes.organization.profile },
  { label: 'Settings', href: routes.organization.settings },
  { label: 'Users', href: routes.organization.users },
];
"@ | Out-File "src\config\navigation.ts" -Encoding utf8

@"
import axios from 'axios';

export const apiClient = axios.create({
  baseURL: process.env.NEXT_PUBLIC_API_BASE_URL || 'http://localhost:8000',
  withCredentials: true,
  headers: {
    'Content-Type': 'application/json',
  },
});

apiClient.interceptors.response.use(
  (response) => response,
  (error) => {
    return Promise.reject(error);
  }
);
"@ | Out-File "src\lib\api\client.ts" -Encoding utf8

@"
export type AuthWorkspace = 'platform' | 'tenant' | 'organization';

export type LoginPayload = {
  email: string;
  password: string;
  workspace: AuthWorkspace;
};

export type AuthUser = {
  id: string;
  email: string;
  fullName?: string;
  permissions?: string[];
  roles?: string[];
};

export type LoginResponse = {
  user: AuthUser;
  accessToken?: string;
};
"@ | Out-File "src\lib\auth\auth.types.ts" -Encoding utf8

@"
import { apiClient } from '@/lib/api/client';
import type { LoginPayload, LoginResponse } from './auth.types';

export async function login(payload: LoginPayload): Promise<LoginResponse> {
  const response = await apiClient.post<LoginResponse>('/auth/login', payload);
  return response.data;
}

export async function logout(): Promise<void> {
  await apiClient.post('/auth/logout');
}

export async function getCurrentUser(): Promise<LoginResponse['user']> {
  const response = await apiClient.get<LoginResponse['user']>('/auth/me');
  return response.data;
}
"@ | Out-File "src\lib\auth\auth.service.ts" -Encoding utf8

@"
export function hasPermission(
  userPermissions: string[] | undefined,
  requiredPermission?: string
): boolean {
  if (!requiredPermission) {
    return true;
  }

  if (!userPermissions || userPermissions.length === 0) {
    return false;
  }

  return userPermissions.includes(requiredPermission);
}
"@ | Out-File "src\lib\rbac\permissions.ts" -Encoding utf8

@"
'use client';

import { AppBar, Box, Toolbar, Typography } from '@mui/material';

type FellahTopbarProps = {
  title: string;
};

export default function FellahTopbar({ title }: FellahTopbarProps) {
  return (
    <AppBar position="fixed" sx={{ zIndex: 1201 }}>
      <Toolbar>
        <Typography variant="h6" noWrap fontWeight={700}>
          {title}
        </Typography>
      </Toolbar>
    </AppBar>
  );
}
"@ | Out-File "src\components\layout\FellahTopbar.tsx" -Encoding utf8

@"
'use client';

import Link from 'next/link';
import { Drawer, List, ListItemButton, ListItemText } from '@mui/material';
import type { NavItem } from '@/config/navigation';

const drawerWidth = 280;

type FellahSidebarProps = {
  navItems: NavItem[];
};

export default function FellahSidebar({ navItems }: FellahSidebarProps) {
  return (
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
  );
}

export { drawerWidth };
"@ | Out-File "src\components\layout\FellahSidebar.tsx" -Encoding utf8

@"
'use client';

import { Box } from '@mui/material';
import type { NavItem } from '@/config/navigation';
import FellahTopbar from './FellahTopbar';
import FellahSidebar, { drawerWidth } from './FellahSidebar';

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
          ml: `${drawerWidth}px`,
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

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { platformNavigation } from '@/config/navigation';

export default function PlatformLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Platform" navItems={platformNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File "src\app\(platform)\layout.tsx" -Encoding utf8

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { tenantNavigation } from '@/config/navigation';

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Tenant" navItems={tenantNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File "src\app\(tenant)\layout.tsx" -Encoding utf8

@"
import FellahWorkspaceLayout from '@/components/layout/FellahWorkspaceLayout';
import { organizationNavigation } from '@/config/navigation';

export default function OrganizationLayout({ children }: { children: React.ReactNode }) {
  return (
    <FellahWorkspaceLayout title="FELLAH Organization" navItems={organizationNavigation}>
      {children}
    </FellahWorkspaceLayout>
  );
}
"@ | Out-File "src\app\(organization)\layout.tsx" -Encoding utf8

@"
# FELLAH FRONTEND PRODUCT SHELL — F2

Status: EXECUTED

## Added
- Central route registry.
- Central navigation registry.
- API client foundation.
- Auth service foundation.
- Auth type contracts.
- RBAC permission helper.
- Topbar component.
- Sidebar component.
- Workspace layout composition.

## Validation
- npm run lint
- npm run build

## Next phase
F2.1 — Auth UI Forms and Session Wiring
"@ | Out-File "$docs\FELLAH_FRONTEND_PRODUCT_SHELL_F2.md" -Encoding utf8

npm run lint
if ($LASTEXITCODE -ne 0) { throw "Lint failed. Commit aborted." }

npm run build
if ($LASTEXITCODE -ne 0) { throw "Build failed. Commit aborted." }

git add .
git commit -m "feat(frontend): add Fellah product shell foundation"

Write-Host "=== F2 DONE ===" -ForegroundColor Green