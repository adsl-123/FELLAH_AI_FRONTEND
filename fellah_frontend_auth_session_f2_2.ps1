$ErrorActionPreference = "Stop"

Write-Host "=== FELLAH FRONTEND F2.2 AUTH UI + SESSION WIRING ===" -ForegroundColor Green

$docs = "docs\frontend-foundation"
New-Item -ItemType Directory -Force -Path $docs | Out-Null

Write-Host "1) Creating branch..."
git checkout -b phase-f2-2-auth-session

Write-Host "2) Creating auth folders..."
New-Item -ItemType Directory -Force -Path "src\components\auth" | Out-Null
New-Item -ItemType Directory -Force -Path "src\components\layout" | Out-Null

Write-Host "3) Rewriting auth slice..."

@"
import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import type { AuthUser, AuthWorkspace } from '@/lib/auth/auth.types';

type AuthState = {
  isAuthenticated: boolean;
  workspace: AuthWorkspace | null;
  user: AuthUser | null;
  loading: boolean;
  error: string | null;
};

const initialState: AuthState = {
  isAuthenticated: false,
  workspace: null,
  user: null,
  loading: false,
  error: null,
};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    loginStart(state) {
      state.loading = true;
      state.error = null;
    },
    loginSuccess(
      state,
      action: PayloadAction<{ user: AuthUser; workspace: AuthWorkspace }>
    ) {
      state.loading = false;
      state.error = null;
      state.isAuthenticated = true;
      state.user = action.payload.user;
      state.workspace = action.payload.workspace;
    },
    loginFailure(state, action: PayloadAction<string>) {
      state.loading = false;
      state.error = action.payload;
      state.isAuthenticated = false;
      state.user = null;
      state.workspace = null;
    },
    logoutSuccess(state) {
      state.isAuthenticated = false;
      state.workspace = null;
      state.user = null;
      state.loading = false;
      state.error = null;
    },
    clearAuthError(state) {
      state.error = null;
    },
  },
});

export const {
  loginStart,
  loginSuccess,
  loginFailure,
  logoutSuccess,
  clearAuthError,
} = authSlice.actions;

export default authSlice.reducer;
"@ | Out-File "src\store\auth\authSlice.ts" -Encoding utf8

Write-Host "4) Creating login form component..."

@"
'use client';

import { FormEvent, useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  Alert,
  Box,
  Button,
  Card,
  CardContent,
  Stack,
  TextField,
  Typography,
} from '@mui/material';
import { login } from '@/lib/auth/auth.service';
import type { AuthWorkspace } from '@/lib/auth/auth.types';
import { useDispatch, useSelector } from '@/store/hooks';
import {
  loginFailure,
  loginStart,
  loginSuccess,
} from '@/store/auth/authSlice';
import { routes } from '@/config/routes';

type LoginFormProps = {
  workspace: AuthWorkspace;
  title: string;
  description: string;
};

function getRedirectPath(workspace: AuthWorkspace): string {
  if (workspace === 'platform') return routes.platform.dashboard;
  if (workspace === 'tenant') return routes.tenant.dashboard;
  return routes.organization.dashboard;
}

export default function LoginForm({
  workspace,
  title,
  description,
}: LoginFormProps) {
  const router = useRouter();
  const dispatch = useDispatch();
  const auth = useSelector((state) => state.auth);

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  async function handleSubmit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    dispatch(loginStart());

    try {
      const response = await login({
        email,
        password,
        workspace,
      });

      dispatch(
        loginSuccess({
          user: response.user,
          workspace,
        })
      );

      router.push(getRedirectPath(workspace));
    } catch {
      dispatch(loginFailure('Identifiants invalides ou serveur indisponible.'));
    }
  }

  return (
    <Box
      sx={{
        minHeight: '100vh',
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        p: 3,
        bgcolor: 'background.default',
      }}
    >
      <Card sx={{ width: '100%', maxWidth: 460 }}>
        <CardContent>
          <Stack spacing={3}>
            <Box>
              <Typography variant="h4" fontWeight={700}>
                {title}
              </Typography>
              <Typography color="text.secondary" mt={1}>
                {description}
              </Typography>
            </Box>

            {auth.error ? <Alert severity="error">{auth.error}</Alert> : null}

            <Box component="form" onSubmit={handleSubmit}>
              <Stack spacing={2}>
                <TextField
                  label="Email"
                  type="email"
                  value={email}
                  onChange={(event) => setEmail(event.target.value)}
                  fullWidth
                  required
                />

                <TextField
                  label="Mot de passe"
                  type="password"
                  value={password}
                  onChange={(event) => setPassword(event.target.value)}
                  fullWidth
                  required
                />

                <Button
                  type="submit"
                  variant="contained"
                  size="large"
                  disabled={auth.loading}
                >
                  {auth.loading ? 'Connexion...' : 'Se connecter'}
                </Button>
              </Stack>
            </Box>
          </Stack>
        </CardContent>
      </Card>
    </Box>
  );
}
"@ | Out-File "src\components\auth\LoginForm.tsx" -Encoding utf8

Write-Host "5) Replacing login pages..."

@"
import LoginForm from '@/components/auth/LoginForm';

export default function PlatformLoginPage() {
  return (
    <LoginForm
      workspace="platform"
      title="Connexion Platform"
      description="Accès réservé aux administrateurs de la plateforme FELLAH."
    />
  );
}
"@ | Out-File "src\app\auth\platform\login\page.tsx" -Encoding utf8

@"
import LoginForm from '@/components/auth/LoginForm';

export default function TenantLoginPage() {
  return (
    <LoginForm
      workspace="tenant"
      title="Connexion Tenant"
      description="Accès réservé aux administrateurs tenant FELLAH."
    />
  );
}
"@ | Out-File "src\app\auth\tenant\login\page.tsx" -Encoding utf8

@"
import LoginForm from '@/components/auth/LoginForm';

export default function OrganizationLoginPage() {
  return (
    <LoginForm
      workspace="organization"
      title="Connexion Organization"
      description="Accès réservé aux utilisateurs d'organisation FELLAH."
    />
  );
}
"@ | Out-File "src\app\auth\organization\login\page.tsx" -Encoding utf8

Write-Host "6) Creating logout button..."

@"
'use client';

import { Button } from '@mui/material';
import { useRouter } from 'next/navigation';
import { logout } from '@/lib/auth/auth.service';
import { logoutSuccess } from '@/store/auth/authSlice';
import { useDispatch } from '@/store/hooks';
import { routes } from '@/config/routes';

export default function LogoutButton() {
  const router = useRouter();
  const dispatch = useDispatch();

  async function handleLogout() {
    try {
      await logout();
    } catch {
      // Local logout must still happen if API is unavailable.
    }

    dispatch(logoutSuccess());
    router.push(routes.public.home);
  }

  return (
    <Button color="inherit" onClick={handleLogout}>
      Logout
    </Button>
  );
}
"@ | Out-File "src\components\auth\LogoutButton.tsx" -Encoding utf8

Write-Host "7) Updating topbar with logout button..."

@"
'use client';

import { AppBar, Box, Toolbar, Typography } from '@mui/material';
import LogoutButton from '@/components/auth/LogoutButton';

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
        <Box sx={{ flexGrow: 1 }} />
        <LogoutButton />
      </Toolbar>
    </AppBar>
  );
}
"@ | Out-File "src\components\layout\FellahTopbar.tsx" -Encoding utf8

Write-Host "8) Creating auth guard placeholder..."

@"
'use client';

import { ReactNode } from 'react';
import { Alert } from '@mui/material';
import type { AuthWorkspace } from '@/lib/auth/auth.types';
import { useSelector } from '@/store/hooks';

type AuthGuardProps = {
  workspace: AuthWorkspace;
  children: ReactNode;
};

export default function AuthGuard({ workspace, children }: AuthGuardProps) {
  const auth = useSelector((state) => state.auth);

  if (!auth.isAuthenticated) {
    return (
      <Alert severity="warning">
        Session non initialisée. Le guard complet sera branché après validation backend.
      </Alert>
    );
  }

  if (auth.workspace !== workspace) {
    return (
      <Alert severity="error">
        Espace non autorisé pour cette session.
      </Alert>
    );
  }

  return <>{children}</>;
}
"@ | Out-File "src\components\auth\AuthGuard.tsx" -Encoding utf8

Write-Host "9) Writing F2.2 report..."

@"
# FELLAH FRONTEND AUTH SESSION — F2.2

Status: EXECUTED

## Added
- LoginForm shared component.
- Platform login page.
- Tenant login page.
- Organization login page.
- Redux auth session actions:
  - loginStart
  - loginSuccess
  - loginFailure
  - logoutSuccess
  - clearAuthError
- LogoutButton.
- Topbar logout action.
- AuthGuard placeholder.

## Backend contract expected
POST /auth/login
Payload:
{
  "email": "string",
  "password": "string",
  "workspace": "platform | tenant | organization"
}

Expected response:
{
  "user": {
    "id": "string",
    "email": "string",
    "fullName": "string",
    "permissions": ["string"],
    "roles": ["string"]
  },
  "accessToken": "string optional"
}

GET /auth/me
POST /auth/logout

## Validation
- npm run lint
- npm run build

## Next phase
F2.3 — API contract alignment with backend auth endpoints.
"@ | Out-File "$docs\FELLAH_FRONTEND_AUTH_SESSION_F2_2.md" -Encoding utf8

Write-Host "10) Running lint..."
npm run lint
if ($LASTEXITCODE -ne 0) { throw "Lint failed. Commit aborted." }

Write-Host "11) Running build..."
npm run build
if ($LASTEXITCODE -ne 0) { throw "Build failed. Commit aborted." }

Write-Host "12) Committing F2.2..."
git add .
git commit -m "feat(frontend): add auth login UI and session wiring"

Write-Host "=== F2.2 DONE ===" -ForegroundColor Green