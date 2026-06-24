# FELLAH Frontend Refoundation F1 - Destructive controlled with archive
$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND REFOUNDATION F1 ===" -ForegroundColor Green

$root = Get-Location
$legacy = Join-Path $root "_legacy_modernize_reference"
$docs = Join-Path $root "docs\frontend-foundation"

New-Item -ItemType Directory -Force -Path $legacy | Out-Null
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "Checking git status..."
git status

Write-Host "Creating branch..."
git checkout -b phase-f1-frontend-refoundation-shell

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

Write-Host "Archiving Modernize demo routes..."

Move-ToLegacy ".\src\app\(DashboardLayout)\apps"
Move-ToLegacy ".\src\app\(DashboardLayout)\charts"
Move-ToLegacy ".\src\app\(DashboardLayout)\dashboards"
Move-ToLegacy ".\src\app\(DashboardLayout)\forms"
Move-ToLegacy ".\src\app\(DashboardLayout)\icons"
Move-ToLegacy ".\src\app\(DashboardLayout)\react-tables"
Move-ToLegacy ".\src\app\(DashboardLayout)\sample-page"
Move-ToLegacy ".\src\app\(DashboardLayout)\tables"
Move-ToLegacy ".\src\app\(DashboardLayout)\theme-pages"
Move-ToLegacy ".\src\app\(DashboardLayout)\ui-components"
Move-ToLegacy ".\src\app\(DashboardLayout)\widgets"
Move-ToLegacy ".\src\app\api"
Move-ToLegacy ".\src\app\frontend-pages"
Move-ToLegacy ".\src\app\landingpage"

Write-Host "Archiving demo store slices..."

Move-ToLegacy ".\src\store\apps"
Move-ToLegacy ".\src\store\counter"

Write-Host "Creating FELLAH target folders..."

$folders = @(
  "src\app\(public)",
  "src\app\(public)\pricing",
  "src\app\(public)\about",
  "src\app\(public)\contact",

  "src\app\(platform)\platform\dashboard",
  "src\app\(platform)\platform\profile",
  "src\app\(platform)\platform\users",
  "src\app\(platform)\platform\roles",
  "src\app\(platform)\platform\permissions",
  "src\app\(platform)\platform\countries",
  "src\app\(platform)\platform\generic-statuses",
  "src\app\(platform)\platform\tenant-types",
  "src\app\(platform)\platform\organization-types",
  "src\app\(platform)\platform\tenants",
  "src\app\(platform)\platform\platform-features",
  "src\app\(platform)\platform\platform-plans",
  "src\app\(platform)\platform\tenant-subscriptions",

  "src\app\(tenant)\tenant\dashboard",
  "src\app\(tenant)\tenant\profile",
  "src\app\(tenant)\tenant\organizations",
  "src\app\(tenant)\tenant\users",
  "src\app\(tenant)\tenant\public-site",
  "src\app\(tenant)\tenant\site-pages",
  "src\app\(tenant)\tenant\organization-features",
  "src\app\(tenant)\tenant\organization-plans",
  "src\app\(tenant)\tenant\organization-subscriptions",

  "src\app\(organization)\organization\dashboard",
  "src\app\(organization)\organization\profile",
  "src\app\(organization)\organization\settings",
  "src\app\(organization)\organization\users",

  "src\app\auth\platform\login",
  "src\app\auth\tenant\login",
  "src\app\auth\organization\login",

  "src\modules\auth",
  "src\modules\iam",
  "src\modules\platform-management",
  "src\modules\tenant-management",
  "src\modules\organization-management",
  "src\modules\subscription-management",
  "src\modules\shared",

  "src\components\ui",
  "src\components\forms",
  "src\components\tables",
  "src\components\charts",
  "src\components\navigation",
  "src\components\layout",

  "src\lib\api",
  "src\lib\auth",
  "src\lib\i18n\messages\fr",
  "src\lib\i18n\messages\ar",
  "src\lib\i18n\messages\en",
  "src\lib\rbac",
  "src\lib\session",
  "src\lib\errors",

  "src\store\app",
  "src\store\auth",
  "src\store\ui"
)

foreach ($folder in $folders) {
  New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

Write-Host "Creating common placeholder component..."

@"
import { Box, Typography } from '@mui/material';

type PlaceholderPageProps = {
  title: string;
  description?: string;
};

export default function PlaceholderPage({ title, description }: PlaceholderPageProps) {
  return (
    <Box>
      <Typography variant="h4" fontWeight={700} mb={1}>
        {title}
      </Typography>
      {description ? (
        <Typography color="text.secondary">
          {description}
        </Typography>
      ) : null}
    </Box>
  );
}
"@ | Out-File ".\src\components\ui\PlaceholderPage.tsx" -Encoding utf8

function Write-Page {
  param(
    [string]$Path,
    [string]$Title,
    [string]$Description
  )

@"
import PlaceholderPage from '@/components/ui/PlaceholderPage';

export default function Page() {
  return (
    <PlaceholderPage
      title="$Title"
      description="$Description"
    />
  );
}
"@ | Out-File $Path -Encoding utf8
}

Write-Host "Creating public pages..."

Write-Page ".\src\app\(public)\page.tsx" "FELLAH" "AI Agronomic Decision Support System."
Write-Page ".\src\app\(public)\pricing\page.tsx" "Pricing" "FELLAH subscription plans and service packaging."
Write-Page ".\src\app\(public)\about\page.tsx" "About FELLAH" "Precision agriculture platform for observations, decisions, and recommendations."
Write-Page ".\src\app\(public)\contact\page.tsx" "Contact" "Contact page placeholder."

Write-Host "Creating auth pages..."

Write-Page ".\src\app\auth\platform\login\page.tsx" "Platform Login" "Login page for FELLAH platform administrators."
Write-Page ".\src\app\auth\tenant\login\page.tsx" "Tenant Login" "Login page for tenant administrators."
Write-Page ".\src\app\auth\organization\login\page.tsx" "Organization Login" "Login page for organization users."

Write-Host "Creating Platform pages..."

Write-Page ".\src\app\(platform)\platform\dashboard\page.tsx" "Platform Dashboard" "Global FELLAH platform administration dashboard."
Write-Page ".\src\app\(platform)\platform\profile\page.tsx" "Platform Profile" "Platform settings and profile."
Write-Page ".\src\app\(platform)\platform\users\page.tsx" "Platform Users" "Manage platform users."
Write-Page ".\src\app\(platform)\platform\roles\page.tsx" "Roles" "Manage roles."
Write-Page ".\src\app\(platform)\platform\permissions\page.tsx" "Permissions" "Manage permissions."
Write-Page ".\src\app\(platform)\platform\countries\page.tsx" "Countries" "Manage reference countries."
Write-Page ".\src\app\(platform)\platform\generic-statuses\page.tsx" "Generic Statuses" "Manage shared statuses."
Write-Page ".\src\app\(platform)\platform\tenant-types\page.tsx" "Tenant Types" "Manage tenant types."
Write-Page ".\src\app\(platform)\platform\organization-types\page.tsx" "Organization Types" "Manage organization types."
Write-Page ".\src\app\(platform)\platform\tenants\page.tsx" "Tenants" "Manage tenants."
Write-Page ".\src\app\(platform)\platform\platform-features\page.tsx" "Platform Features" "Manage platform features."
Write-Page ".\src\app\(platform)\platform\platform-plans\page.tsx" "Platform Plans" "Manage platform plans."
Write-Page ".\src\app\(platform)\platform\tenant-subscriptions\page.tsx" "Tenant Subscriptions" "Manage tenant subscriptions."

Write-Host "Creating Tenant pages..."

Write-Page ".\src\app\(tenant)\tenant\dashboard\page.tsx" "Tenant Dashboard" "Tenant administration dashboard."
Write-Page ".\src\app\(tenant)\tenant\profile\page.tsx" "Tenant Profile" "Tenant profile and settings."
Write-Page ".\src\app\(tenant)\tenant\organizations\page.tsx" "Organizations" "Manage tenant organizations."
Write-Page ".\src\app\(tenant)\tenant\users\page.tsx" "Tenant Users" "Manage tenant users."
Write-Page ".\src\app\(tenant)\tenant\public-site\page.tsx" "Tenant Public Site" "Manage tenant public site."
Write-Page ".\src\app\(tenant)\tenant\site-pages\page.tsx" "Tenant Site Pages" "Manage public site pages."
Write-Page ".\src\app\(tenant)\tenant\organization-features\page.tsx" "Organization Features" "Manage organization-level features."
Write-Page ".\src\app\(tenant)\tenant\organization-plans\page.tsx" "Organization Plans" "Manage organization plans."
Write-Page ".\src\app\(tenant)\tenant\organization-subscriptions\page.tsx" "Organization Subscriptions" "Manage organization subscriptions."

Write-Host "Creating Organization pages..."

Write-Page ".\src\app\(organization)\organization\dashboard\page.tsx" "Organization Dashboard" "Organization workspace dashboard."
Write-Page ".\src\app\(organization)\organization\profile\page.tsx" "Organization Profile" "Organization profile."
Write-Page ".\src\app\(organization)\organization\settings\page.tsx" "Organization Settings" "Organization settings."
Write-Page ".\src\app\(organization)\organization\users\page.tsx" "Organization Users" "Manage organization users."

Write-Host "Creating layouts..."

@"
export default function PublicLayout({ children }: { children: React.ReactNode }) {
  return <>{children}</>;
}
"@ | Out-File ".\src\app\(public)\layout.tsx" -Encoding utf8

@"
import DashboardLayout from '../(DashboardLayout)/layout';

export default function PlatformLayout({ children }: { children: React.ReactNode }) {
  return <DashboardLayout>{children}</DashboardLayout>;
}
"@ | Out-File ".\src\app\(platform)\layout.tsx" -Encoding utf8

@"
import DashboardLayout from '../(DashboardLayout)/layout';

export default function TenantLayout({ children }: { children: React.ReactNode }) {
  return <DashboardLayout>{children}</DashboardLayout>;
}
"@ | Out-File ".\src\app\(tenant)\layout.tsx" -Encoding utf8

@"
import DashboardLayout from '../(DashboardLayout)/layout';

export default function OrganizationLayout({ children }: { children: React.ReactNode }) {
  return <DashboardLayout>{children}</DashboardLayout>;
}
"@ | Out-File ".\src\app\(organization)\layout.tsx" -Encoding utf8

Write-Host "Reworking root page..."

@"
import { redirect } from 'next/navigation';

export default function HomePage() {
  redirect('/platform/dashboard');
}
"@ | Out-File ".\src\app\page.tsx" -Encoding utf8

Write-Host "Creating minimal store slices..."

@"
import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type AppState = {
  language: 'fr' | 'ar' | 'en';
  direction: 'ltr' | 'rtl';
  sidebarOpen: boolean;
};

const initialState: AppState = {
  language: 'fr',
  direction: 'ltr',
  sidebarOpen: true,
};

const appSlice = createSlice({
  name: 'app',
  initialState,
  reducers: {
    setLanguage(state, action: PayloadAction<AppState['language']>) {
      state.language = action.payload;
      state.direction = action.payload === 'ar' ? 'rtl' : 'ltr';
    },
    setSidebarOpen(state, action: PayloadAction<boolean>) {
      state.sidebarOpen = action.payload;
    },
  },
});

export const { setLanguage, setSidebarOpen } = appSlice.actions;
export default appSlice.reducer;
"@ | Out-File ".\src\store\app\appSlice.ts" -Encoding utf8

@"
import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type WorkspaceType = 'platform' | 'tenant' | 'organization' | null;

type AuthState = {
  isAuthenticated: boolean;
  workspaceType: WorkspaceType;
  user: unknown | null;
};

const initialState: AuthState = {
  isAuthenticated: false,
  workspaceType: null,
  user: null,
};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    setAuthenticated(state, action: PayloadAction<boolean>) {
      state.isAuthenticated = action.payload;
    },
    setWorkspaceType(state, action: PayloadAction<WorkspaceType>) {
      state.workspaceType = action.payload;
    },
    setUser(state, action: PayloadAction<unknown | null>) {
      state.user = action.payload;
    },
    logout(state) {
      state.isAuthenticated = false;
      state.workspaceType = null;
      state.user = null;
    },
  },
});

export const { setAuthenticated, setWorkspaceType, setUser, logout } = authSlice.actions;
export default authSlice.reducer;
"@ | Out-File ".\src\store\auth\authSlice.ts" -Encoding utf8

@"
import { createSlice, PayloadAction } from '@reduxjs/toolkit';

type UiState = {
  loading: boolean;
  message: string | null;
};

const initialState: UiState = {
  loading: false,
  message: null,
};

const uiSlice = createSlice({
  name: 'ui',
  initialState,
  reducers: {
    setLoading(state, action: PayloadAction<boolean>) {
      state.loading = action.payload;
    },
    setMessage(state, action: PayloadAction<string | null>) {
      state.message = action.payload;
    },
  },
});

export const { setLoading, setMessage } = uiSlice.actions;
export default uiSlice.reducer;
"@ | Out-File ".\src\store\ui\uiSlice.ts" -Encoding utf8

Write-Host "Replacing store.ts..."

@"
import { configureStore } from '@reduxjs/toolkit';
import CustomizerReducer from './customizer/CustomizerSlice';
import appReducer from './app/appSlice';
import authReducer from './auth/authSlice';
import uiReducer from './ui/uiSlice';

export const store = configureStore({
  reducer: {
    customizer: CustomizerReducer,
    app: appReducer,
    auth: authReducer,
    ui: uiReducer,
  },
});

export type AppState = ReturnType<typeof store.getState>;
export type AppDispatch = typeof store.dispatch;
"@ | Out-File ".\src\store\store.ts" -Encoding utf8

Write-Host "Creating i18n foundation..."

@"
export const supportedLocales = ['fr', 'ar', 'en'] as const;
export type SupportedLocale = typeof supportedLocales[number];

export const defaultLocale: SupportedLocale = 'fr';

export function getDirection(locale: SupportedLocale): 'ltr' | 'rtl' {
  return locale === 'ar' ? 'rtl' : 'ltr';
}
"@ | Out-File ".\src\lib\i18n\config.ts" -Encoding utf8

@"
{
  "app.name": "FELLAH",
  "common.dashboard": "Tableau de bord",
  "common.users": "Utilisateurs",
  "common.settings": "Paramètres"
}
"@ | Out-File ".\src\lib\i18n\messages\fr\common.json" -Encoding utf8

@"
{
  "app.name": "فلاح",
  "common.dashboard": "لوحة التحكم",
  "common.users": "المستخدمون",
  "common.settings": "الإعدادات"
}
"@ | Out-File ".\src\lib\i18n\messages\ar\common.json" -Encoding utf8

@"
{
  "app.name": "FELLAH",
  "common.dashboard": "Dashboard",
  "common.users": "Users",
  "common.settings": "Settings"
}
"@ | Out-File ".\src\lib\i18n\messages\en\common.json" -Encoding utf8

Write-Host "Creating refoundation report..."

@"
# FELLAH FRONTEND REFOUNDATION EXECUTION REPORT V1

Status: EXECUTED

## What changed
- Archived Modernize demo routes into _legacy_modernize_reference.
- Created FELLAH public/platform/tenant/organization route shell.
- Created auth routes for platform, tenant, and organization.
- Removed demo store slices from active store.
- Created minimal app/auth/ui store foundation.
- Created i18n foundation for FR/AR/EN.

## Important
This phase creates the shell only.
Business pages are placeholders.
FastAPI integration is not implemented yet.
"@ | Out-File "$docs\FELLAH_FRONTEND_REFOUNDATION_EXECUTION_REPORT_V1.md" -Encoding utf8

Write-Host "Running build..."
npm run build

Write-Host "Committing refoundation..."
git add .
git commit -m "refactor(frontend): execute Fellah refoundation shell"

Write-Host "=== F1 DONE ===" -ForegroundColor Green