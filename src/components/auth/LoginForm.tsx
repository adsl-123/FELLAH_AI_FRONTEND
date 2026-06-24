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
